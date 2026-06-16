package com.training.transactionsvc.service;

import java.util.List;
import java.util.UUID;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.training.transactionsvc.dto.Account;
import com.training.transactionsvc.entity.Transaction;
import com.training.transactionsvc.exception.AccountNotFoundException;
import com.training.transactionsvc.exception.InsufficientBalanceException;
import com.training.transactionsvc.exception.InvalidAmountException;
import com.training.transactionsvc.exception.TransactionNotFoundException;
import com.training.transactionsvc.intercom.AccountClient;
import com.training.transactionsvc.repository.TransactionRepository;

@Service
public class TransactionServiceImpl implements TransactionService {

    @Autowired
    private TransactionRepository transactionRepository;

    @Autowired
    private AccountClient accountClient;

    // =========================
    // ADD TRANSACTION (GENERIC)
    // =========================
    @Override
    public Transaction addTransaction(Transaction transaction) {
        return transactionRepository.save(transaction);
    }

    // =========================
    // DEPOSIT
    // =========================
    @Override
    public String deposit(Long accountNumber, double amount) {

        if (amount <= 0) {
            throw new InvalidAmountException("Deposit amount must be greater than zero");
        }

        Account account = accountClient.getAccountByNumber(accountNumber);

        if (account == null) {
            throw new AccountNotFoundException("Account not found: " + accountNumber);
        }

        double newBalance = account.getBalance() + amount;
        account.setBalance(newBalance);

        accountClient.updateAccount(account);

        Transaction transaction = new Transaction();
        transaction.setAccountNumber(accountNumber);
        transaction.setAmount(amount);
        transaction.setTransactionType("DEPOSIT");

        transactionRepository.save(transaction);

        return "Deposit successful. New balance: " + newBalance;
    }

    // =========================
    // WITHDRAW
    // =========================
    @Override
    public String withdraw(Long accountNumber, double amount) {

        if (amount <= 0) {
            throw new InvalidAmountException("Withdrawal amount must be greater than zero");
        }

        Account account = accountClient.getAccountByNumber(accountNumber);

        if (account == null) {
            throw new AccountNotFoundException("Account not found: " + accountNumber);
        }

        if (account.getBalance() < amount) {
            throw new InsufficientBalanceException(
                    "Insufficient balance in account: " + accountNumber);
        }

        double newBalance = account.getBalance() - amount;
        account.setBalance(newBalance);

        accountClient.updateAccount(account);

        Transaction transaction = new Transaction();
        transaction.setAccountNumber(accountNumber);
        transaction.setAmount(amount);
        transaction.setTransactionType("WITHDRAW");

        transactionRepository.save(transaction);

        return "Withdrawal successful. Remaining balance: " + newBalance;
    }

    // =========================
    // TRANSFER
    // =========================
    @Override
    public String transfer(Long fromAccount, Long toAccount, double amount) {

        if (amount <= 0) {
            throw new InvalidAmountException("Transfer amount must be greater than zero");
        }

        Account sender = accountClient.getAccountByNumber(fromAccount);
        Account receiver = accountClient.getAccountByNumber(toAccount);

        if (sender == null) {
            throw new AccountNotFoundException("Sender account not found: " + fromAccount);
        }

        if (receiver == null) {
            throw new AccountNotFoundException("Receiver account not found: " + toAccount);
        }

        if (sender.getBalance() < amount) {
            throw new InsufficientBalanceException(
                    "Insufficient balance in sender account: " + fromAccount);
        }

        sender.setBalance(sender.getBalance() - amount);
        receiver.setBalance(receiver.getBalance() + amount);

        accountClient.updateAccount(sender);
        accountClient.updateAccount(receiver);

        Transaction transaction = new Transaction();
        transaction.setAccountNumber(fromAccount);
        transaction.setAmount(amount);
        transaction.setTransactionType("TRANSFER");

        transactionRepository.save(transaction);

        return "Transfer successful. Amount " + amount +
                " transferred from " + fromAccount +
                " to " + toAccount;
    }

    // =========================
    // HISTORY
    // =========================
    @Override
    public List<Transaction> getTransactionHistory(Long accountNumber) {
        return transactionRepository.findByAccountNumber(accountNumber);
    }

    // =========================
    // FIND BY ID
    // =========================
    @Override
    public Transaction getTransactionById(UUID transactionId) {
        return transactionRepository.findByTransactionId(transactionId)
                .orElseThrow(() ->
                        new TransactionNotFoundException(
                                "Transaction not found: " + transactionId));
    }

    // =========================
    // MINI STATEMENT
    // =========================
    @Override
    public List<Transaction> getMiniStatement(Long accountNumber) {
        return transactionRepository
                .findTop10ByAccountNumberOrderByTransactionDateDesc(accountNumber);
    }

    // =========================
    // RECENT TRANSACTIONS
    // =========================
    @Override
    public List<Transaction> getRecentTransactions(Long accountNumber) {
        return transactionRepository
                .findTop5ByAccountNumberOrderByAsc(accountNumber);
    }
}