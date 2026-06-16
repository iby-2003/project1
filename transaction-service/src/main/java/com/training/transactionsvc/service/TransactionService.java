package com.training.transactionsvc.service;

import java.util.List;
import java.util.UUID;

import com.training.transactionsvc.entity.Transaction;

public interface TransactionService {
	
	 Transaction addTransaction(Transaction transaction);
	 
	 String withdraw(Long accountNumber, double amount);

	 String deposit(Long accountNumber, double amount);

	 String transfer(Long fromAccount, Long toAccount, double amount);

	 List<Transaction> getTransactionHistory(Long accountNumber);
	    
	 Transaction getTransactionById(UUID transactionId);

	 List<Transaction> getMiniStatement(Long accountNumber);

	 List<Transaction> getRecentTransactions(Long accountNumber);
	 

	 

}
