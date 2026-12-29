<#if fieldErrors?? && fieldErrors?size gt 0>
<div class="alert alert-danger"><#list fieldErrors.keySet() as key><#list fieldErrors.get(key) as error><div>${error!}</div></#list></#list></div>
</#if>
