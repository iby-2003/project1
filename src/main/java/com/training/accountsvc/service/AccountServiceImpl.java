package com.training.accountsvc.service;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.training.accountsvc.entity.Account;
import com.training.accountsvc.repository.AccountRepository;

@Service
public class AccountServiceImpl implements AccountService{

	@Autowired
	private AccountRepository accountRepository;
	
	
	@Override
	public Account addAccount(Account account) {
		long accountNumber = generateAccountNumber();
		account.setAccountNumber(accountNumber);
		accountRepository.save(account);
		return account;
	}


	private long generateAccountNumber() {
		long min=1000000000L;
		long max=9999999999L;
		return (long) (Math.random() * (max-min +1)+min);
	}


	@Override
	public String getAccountByNumber(long accountNumber) {
	    Optional<Account> obj = accountRepository.findByAccountNumber(accountNumber);
	    
	    if (obj.isEmpty()) {
	        return "Account not found with number: " + accountNumber;
	    } else {
	        return obj.get().toString(); 
	    }
	}


	@Override
	public String getBalanceByAccountNumber(long accountNumber) {
		    Optional<Account> obj = accountRepository.findByAccountNumber(accountNumber);
		    
		    if (obj.isEmpty()) {
		        return "Account not found with number: " + accountNumber;
		    } else {
		    	
		        return "Balance: " + obj.get().getBalance(); 
		    }
	}
	
	
	@Override
	public List<Account> getAccountsByCustomerId(java.util.UUID customerId) {
	    return accountRepository.findByCustomerId(customerId);
	}


	@Override
	public String closeAccountByNumber(long accountNumber) {
		
		    Optional<Account> obj = accountRepository.findByAccountNumber(accountNumber);  
		    if (obj.isEmpty()) {
		        return "Cannot close account. Account not found with number: " + accountNumber;
		    } else {
		        Account account = obj.get();
		        account.setStatus("Closed");
		        accountRepository.save(account);
		        return "Account with number " + accountNumber + " has been successfully closed.";
		}

		
	}

	@Override
	public String getAccountStatus(long accountNumber) {
		 Optional<Account> obj = accountRepository.findByAccountNumber(accountNumber);
		    
		    if (obj.isEmpty()) {
		        return "Account not found with number: " + accountNumber;
		    } else {
		    	
		        return obj.get().getStatus(); 
		    }
	}


	@Override
	public Account getAccountDetaisByNumber(long accountNumber) {
    Optional<Account> obj = accountRepository.findByAccountNumber(accountNumber);
    		return obj.get();
	}
	
	@Override
	public Account updateAccount(Account account) {
	    return accountRepository.save(account);
	}
	
	

	
	
}
