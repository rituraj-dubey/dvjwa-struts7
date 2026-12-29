<#if actionErrors?? && actionErrors?size gt 0>
<div class="alert alert-danger"><#list actionErrors as error><div>${error!}</div></#list></div>
</#if>
