<#if actionMessages?? && actionMessages?size gt 0>
<div class="alert alert-info"><#list actionMessages as message><div>${message!}</div></#list></div>
</#if>
