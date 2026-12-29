<div class="form-group">
<#if attributes.label??><label>${attributes.label}</label></#if>
<input type="text" class="form-control" name="${attributes.name!""}" value="${attributes.nameValue!""}" placeholder="${(attributes.dynamicAttributes.placeholder)!""}"/>
</div>
