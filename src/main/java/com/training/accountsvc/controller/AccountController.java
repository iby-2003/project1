package com.training.accountsvc.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.training.accountsvc.entity.Account;
import com.training.accountsvc.service.AccountService;

@RestController
@RequestMapping("/account") // Base path changed to match typical REST standards
@CrossOrigin("*")
public class AccountController {
	
	@Autowired
	private AccountService accountService;

	@GetMapping("/greet") 
	public String greet() {
		System.out.println("Inside CustomerController greet()");
		return "Hello from customer Service";
	}
	
	@PostMapping("/create")
	public Account addAccount(@RequestBody Account account) {
		return accountService.addAccount(account);
	}
	
	@PutMapping
	public Account updateAccount(@RequestBody Account account) {
	    return accountService.updateAccount(account);
	}
	
	@GetMapping("/{accountNumber}")
	public ResponseEntity<String> findById(@PathVariable("accountNumber") long accountNumber) {
		String accountData = accountService.getAccountByNumber(accountNumber);
		return new ResponseEntity<>(accountData, HttpStatus.FOUND);
	}
	
	@GetMapping("/accountDetails/{accountNumber}")
	public Account findByAccountNumber(@PathVariable("accountNumber") long accountNumber) {
		Account accountData = accountService.getAccountDetaisByNumber(accountNumber);
		return accountData;
	}
	
	@GetMapping("/balance/{accountNumber}")
	public ResponseEntity<String> getBalance(@PathVariable("accountNumber") long accountNumber) {
	    String balanceData = accountService.getBalanceByAccountNumber(accountNumber);
	    return new ResponseEntity<>(balanceData, HttpStatus.OK);
	}
	
	@GetMapping("/customer/{customerID}")
	public ResponseEntity<List<Account>> retrieveCustomerAccounts(@PathVariable("customerID") java.util.UUID customerID) {
	    List<Account> accounts = accountService.getAccountsByCustomerId(customerID);
	    
	    if (accounts.isEmpty()) {
	        return new ResponseEntity<>(HttpStatus.NOT_FOUND); 
	    }
	    return new ResponseEntity<>(accounts, HttpStatus.OK); 
	}

	@PutMapping("/close/{accountNumber}")
	public ResponseEntity<String> closeAccount(@PathVariable("accountNumber") long accountNumber) {
	    accountService.closeAccountByNumber(accountNumber);
	    return new ResponseEntity<>("Account with number " + accountNumber + " has been successfully closed.", HttpStatus.OK);
	}

	@GetMapping("/status/{accountNumber}")
	public ResponseEntity<String> getAccountStatus(@PathVariable("accountNumber") long accountNumber) {
		String status = accountService.getAccountStatus(accountNumber);
		return new ResponseEntity<>("Account with number " + accountNumber + " status: "+ status, HttpStatus.OK);
	}
	

}
