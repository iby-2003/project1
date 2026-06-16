package com.training.accountsvc.dto;

import java.time.Instant;
import java.util.UUID;


public class Transaction {
	
	private UUID transactionId;
	
	private Long accountNumver;
	private String transactionType;
	private Instant dateTime;
	private Double amount;
	
	public Transaction() {
		super();
		this.dateTime = Instant.now();
	}
	
	public Transaction(UUID transactionId, Long accountNumver, String transactionType, Instant dateTime,
			Double amount) {
		super();
		this.transactionId = transactionId;
		this.accountNumver = accountNumver;
		this.transactionType = transactionType;
		this.dateTime = Instant.now();
		this.amount = amount;
	}
	
	
	public UUID getTransactionId() {
		return transactionId;
	}
	public void setTransactionId(UUID transactionId) {
		this.transactionId = transactionId;
	}
	public Long getAccountNumver() {
		return accountNumver;
	}
	public void setAccountNumver(Long accountNumver) {
		this.accountNumver = accountNumver;
	}
	public String getTransactionType() {
		return transactionType;
	}
	public void setTransactionType(String transactionType) {
		this.transactionType = transactionType;
	}
	public Instant getDateTime() {
		return dateTime;
	}
	public void setDateTime(Instant dateTime) {
		this.dateTime = dateTime;
	}
	public Double getAmount() {
		return amount;
	}
	public void setAmount(Double amount) {
		this.amount = amount;
	}
	
	
}
