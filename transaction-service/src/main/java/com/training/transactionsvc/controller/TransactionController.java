package com.training.transactionsvc.controller;

import java.util.List;
import java.util.UUID;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.training.transactionsvc.entity.Transaction;
import com.training.transactionsvc.service.TransactionService;

@RestController
@RequestMapping("/transaction")
@CrossOrigin("*")
public class TransactionController {

    @Autowired
    private TransactionService transactionService;

    
    @PostMapping("/deposit")
    public ResponseEntity<String> deposit(@RequestParam Long accountNumber, @RequestParam double amount) {
        String response = transactionService.deposit(accountNumber, amount);
        return ResponseEntity.ok(response);
    }

    
    @PostMapping("/withdraw")
    public ResponseEntity<String> withdraw(@RequestParam Long accountNumber, @RequestParam double amount) {
        String response = transactionService.withdraw(accountNumber, amount);
        return ResponseEntity.ok(response);
    }
    

    @PostMapping("/transfer")
    public ResponseEntity<String> transfer(@RequestParam Long fromAccount, @RequestParam Long toAccount, @RequestParam double amount) {
        String response = transactionService.transfer(fromAccount,toAccount,amount);
        return ResponseEntity.ok(response);
    }
    

    @GetMapping("/history/{accountNumber}")
    public ResponseEntity<List<Transaction>> getTransactionHistory(@PathVariable Long accountNumber) {
        return new ResponseEntity<>( transactionService.getTransactionHistory(accountNumber), HttpStatus.OK);
    }
    
    
    @GetMapping("/{transactionId}")
    public ResponseEntity<Transaction> getTransactionById( @PathVariable UUID transactionId) {
        return ResponseEntity.ok(transactionService.getTransactionById(transactionId));
    }
    

    @GetMapping("/statement/{accountNumber}")
    public ResponseEntity<List<Transaction>> getMiniStatement(@PathVariable Long accountNumber) {
        return ResponseEntity.ok(transactionService.getMiniStatement(accountNumber));
    }

    
    @GetMapping("/recent/{accountNumber}")
    public ResponseEntity<List<Transaction>> getRecentTransactions( @PathVariable Long accountNumber) {
        return ResponseEntity.ok( transactionService.getRecentTransactions(accountNumber));
    }
    
}