package com.training.customesvc.dto;

public class LoginRequest {
    private String customerEmail;
    private String password;

    public LoginRequest() {}

    public LoginRequest(String customerEmail, String password) {
        this.customerEmail = customerEmail;
        this.password = password;
    }

    public String getCustomerEmail() { return customerEmail; }
    public void setCustomerEmail(String customerEmail) { this.customerEmail = customerEmail; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }
}

