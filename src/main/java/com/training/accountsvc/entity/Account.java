package com.training.accountsvc.entity;

import java.time.Instant;
import java.util.UUID;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.Id;

@Entity
public class Account {
	
	@Id
	@GeneratedValue
	private UUID accountId;
	
	private long accountNumber;
    private String accountType;
    private double balance;
    private UUID customerId;
    private Instant dateCreated; // Changed from Date to Instant
    private String status;
	
	
	
	
	public Account() {
		super();
		this.dateCreated = Instant.now(); 
		this.status = "Active";
	}
	
	/*
	 * public Account(long accountNumber, String accountType, double balance, UUID
	 * customerId) { this.accountNumber = accountNumber; this.accountType =
	 * accountType; this.balance = balance; this.customerId = customerId; }
	 */
	public UUID getAccountId() {
		return accountId;
	}
	public void setAccountId(UUID accountId) {
		this.accountId = accountId;
	}
	public long getAccountNumber() {
		return accountNumber;
	}
	public void setAccountNumber(long accountNumber) {
		this.accountNumber = accountNumber;
	}
	public String getAccountType() {
		return accountType;
	}
	public void setAccountType(String accountType) {
		this.accountType = accountType;
	}
	public double getBalance() {
		return balance;
	}
	public void setBalance(double balance) {
		this.balance = balance;
	}
	public UUID getCustomerId() {
		return customerId;
	}
	public void setCustomerId(UUID customerId) {
		this.customerId = customerId;
	}

	public Instant getDateCreated() {
		return dateCreated;
	}

	public void setDateCreated(Instant dateCreated) {
		this.dateCreated = dateCreated;
	}

	public String getStatus() {
		return status;
	}

	public void setStatus(String status) {
		this.status = status;
	}

	@Override
	public String toString() {
		return "Account [accountId=" + accountId + ", accountNumber=" + accountNumber + ", accountType=" + accountType
				+ ", balance=" + balance + ", customerId=" + customerId + ", dateCreated=" + dateCreated + ", status="
				+ status + "]";
	}
	
	
}
