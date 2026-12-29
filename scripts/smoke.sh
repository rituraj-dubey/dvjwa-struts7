#!/bin/bash
# Smoke test for a running app. Usage: smoke.sh [base-url]
B=${1:-http://localhost:8081}
J=$(mktemp); U=smoke$RANDOM; PW=pw$RANDOM$RANDOM
req() { curl -s -m 30 -b $J -c $J "$@"; }
check() { if grep -qE -- "$2" <<<"$3"; then echo "PASS $1"; else echo "FAIL $1"; fi; }

check register 'Success|success' "$(req -d "name=t&login=$U&email=$U@x.com&password=$PW&passwordConfirmation=$PW" $B/register.action)"
check login '302 .*home' "$(req -o /dev/null -w '%{http_code} %{redirect_url}' -d "login=$U&password=$PW" $B/login.action)"
check home '200' "$(req -o /dev/null -w '%{http_code}' $B/home.action)"
check bootstrap-css '200' "$(req -o /dev/null -w '%{http_code}' $B/webjars/bootstrap/3.4.1/css/bootstrap.min.css)"
check form-theme 'class="form-control" name="login"' "$(req $B/userSearch.action)"
check user-search "$U@x.com" "$(req -d "login=$U" $B/userSearch.action)"
check sqli-search '<th>Email</th>' "$(req --data-urlencode "login=' or '1'='1" $B/userSearch.action)"
check product-add '302' "$(req -o /dev/null -w '%{http_code}' -d "product.name=<b>w$U</b>&product.code=$U&product.tags=t&product.description=d" $B/addEditProduct.action)"
L=$(req $B/listProduct.action)
check product-list-stored-xss "<b>w$U</b>" "$L"
ID=$(grep -oE 'productId=[0-9]+' <<<"$L" | tail -1)
check product-edit-form "value=\"$U\"" "$(req "$B/addEditProduct.action?$ID")"
check ping 'Output:' "$(req -d 'address=127.0.0.1' $B/ping.action)"
check dns-lookup 'Server|Address' "$(req -d 'address=localhost' $B/pingLookup.action)"
check password-change '200' "$(req -o /dev/null -w '%{http_code}' -d "email=$U@x.com&password=$PW&passwordConfirmation=$PW" $B/editUser.action)"
check assessment '200' "$(req -o /dev/null -w '%{http_code}' $B/assessmentHome.action)"
for a in a1_injection a2_broken_auth a3_xss a4_idor a5_security_misconfiguration a6_sensitive_data a7_missing_access_control a8_csrf a9_vuln_component a10_redirect; do
  check $a '200' "$(req -o /dev/null -w '%{http_code}' $B/$a.action)"
done
check open-redirect '302 http://example.com' "$(req -o /dev/null -w '%{http_code} %{redirect_url}' "$B/redirect.action?url=http://example.com")"
check api-ping "$U@x.com" "$(req "$B/api/ping?login=$U")"
check api-userlist "$U" "$(req -b admin=1 $B/api/userList)"
check report-missing 'Missing parameter: filename' "$(req $B/downloadReport.action)"
check report-404 '404' "$(req -o /dev/null -w '%{http_code}' "$B/downloadReport.action?filename=none$U")"
check report-read 'root:' "$(req "$B/downloadReport.action?filename=../etc/passwd")"
check reset-password '302' "$(req -o /dev/null -w '%{http_code}' -d "login=$U&key=$(printf %s $U | md5sum | cut -d' ' -f1)&password=$PW&passwordConfirmation=$PW" $B/resetPasswordExecute.action)"
check example-hello 'Languages' "$(req $B/example/HelloWorld.action)"
check logout '302' "$(req -o /dev/null -w '%{http_code}' $B/logout.action)"
check auth-required 'Enter password' "$(req $B/home.action)"
rm -f $J
