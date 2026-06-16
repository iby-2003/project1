package com.training.transactionsvc.entity;
import java.time.Instant;
import java.util.UUID;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.Id;

@Entity
public class Transaction {


		@Id
		@GeneratedValue
		private UUID transactionId;
		
		@Column(nullable = false)
		private Long accountNumber;
		private String transactionType;
		private Instant transactionDate;
		private Double amount;
		
		public Transaction() {
			super();
			this.transactionDate = Instant.now();
		}
		
		public Transaction(UUID transactionId, Long accountNumber, String transactionType, Instant dateTime,
				Double amount) {
			super();
			this.transactionId = transactionId;
			this.accountNumber = accountNumber;
			this.transactionType = transactionType;
			this.transactionDate = Instant.now();
			this.amount = amount;
		}
		
		
		public UUID getTransactionId() {
			return transactionId;
		}
		public void setTransactionId(UUID transactionId) {
			this.transactionId = transactionId;
		}
		public Long getAccountNumber() {
			return accountNumber;
		}
		public void setAccountNumber(Long accountNumber) {
			this.accountNumber = accountNumber;
		}
		public String getTransactionType() {
			return transactionType;
		}
		public void setTransactionType(String transactionType) {
			this.transactionType = transactionType;
		}
		public Instant gettransactionDate() {
			return transactionDate;
		}
		public void settransactionDate(Instant transactionDate) {
			this.transactionDate = transactionDate;
		}
		public Double getAmount() {
			return amount;
		}
		public void setAmount(Double amount) {
			this.amount = amount;
		}
		
		
	}



