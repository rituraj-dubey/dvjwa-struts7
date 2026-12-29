<div class="form-group">
<#if attributes.label??><label>${attributes.label}</label></#if>
<textarea class="form-control" name="${attributes.name!""}" placeholder="${(attributes.dynamicAttributes.placeholder)!""}">${attributes.nameValue!""}</textarea>
</div>
