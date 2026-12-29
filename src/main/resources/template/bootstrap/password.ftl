<div class="form-group">
<#if attributes.label??><label>${attributes.label}</label></#if>
<input type="password" class="form-control" name="${attributes.name!""}" placeholder="${(attributes.dynamicAttributes.placeholder)!""}"/>
</div>
