package com.training.customesvc.dto;

import java.util.UUID;

public class LoginResponse {
    private UUID customerId;
    private String message;


    public LoginResponse() {}

    public LoginResponse(UUID uuid, String message) {
        this.customerId = uuid;
        this.message = message;
    }

  
    public UUID getCustomerId() { return customerId; }
    public void setCustomerId(UUID customerId) { this.customerId = customerId; }

    public String getMessage() { return message; }
    public void setMessage(String message) { this.message = message; }
}

