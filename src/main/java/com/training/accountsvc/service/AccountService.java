package com.training.accountsvc.service;

import java.util.List;
import java.util.UUID;

import com.training.accountsvc.entity.Account;

public interface AccountService {
	Account addAccount(Account account);

	String getAccountByNumber(long accountNumber);

	String getBalanceByAccountNumber(long accountNumber);

	List<Account> getAccountsByCustomerId(UUID customerID);

	String closeAccountByNumber(long accountNumber);

	String getAccountStatus(long accountNumber);

	Account getAccountDetaisByNumber(long accountNumber);

	Account updateAccount(Account account);
	
	
}
