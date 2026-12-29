package com.appsecco.dvja.controllers;

import org.apache.commons.lang3.StringUtils;
import org.apache.struts2.interceptor.parameter.StrutsParameter;
import org.apache.struts2.ServletActionContext;

import java.io.IOException;
import java.util.Scanner;

public class DnsLookupAction extends BaseController {

    private String hostname;

    public String getHostname() {
        return hostname;
    }

    @StrutsParameter
    public void setHostname(String hostname) {
        this.hostname = hostname;
    }

    public String execute() throws IOException {
        ServletActionContext.getResponse().setContentType("text/plain");

        if(StringUtils.isEmpty(getHostname()))
            return renderText("Hostname not set");

        // INTENTIONALLY VULNERABLE (CWE-78): security pipeline test, do not merge
        String[] command = { "/bin/sh", "-c", "nslookup " + getHostname() };
        Process process = Runtime.getRuntime().exec(command);

        Scanner output = new Scanner(process.getInputStream()).useDelimiter("\\A");
        return renderText(output.hasNext() ? output.next() : "");
    }
}
