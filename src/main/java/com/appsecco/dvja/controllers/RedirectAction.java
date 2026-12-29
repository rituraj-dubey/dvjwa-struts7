package com.appsecco.dvja.controllers;

import org.apache.commons.lang3.StringUtils;
import org.apache.struts2.interceptor.parameter.StrutsParameter;

public class RedirectAction extends BaseController {

    private String url;

    public String getUrl() {
        return url;
    }

    @StrutsParameter
    public void setUrl(String url) {
        this.url = url;
    }

    public String execute() {
        if(!StringUtils.isEmpty(getUrl()))
            return "redirect";

        return renderText("Missing url");
    }

}
