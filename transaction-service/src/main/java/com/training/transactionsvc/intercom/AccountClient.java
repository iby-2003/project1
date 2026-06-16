package com.training.transactionsvc.intercom;

import org.springframework.cloud.openfeign.FeignClient;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;

import com.training.transactionsvc.dto.Account;

@FeignClient(name = "account-service", url = "http://localhost:8083")
public interface AccountClient {

    @GetMapping("/account/accountDetails/{accountNumber}")
    Account getAccountByNumber(
            @PathVariable("accountNumber") Long accountNumber);
    
    @PutMapping("/account")
    Account updateAccount(
            @RequestBody Account account);
}