package com.training.customesvc.intercomm;

import org.springframework.cloud.openfeign.FeignClient;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;

import com.training.customesvc.dto.Account;


	@FeignClient(name="account-service", url="http://localhost:8083")
	public interface AccountClient {
	
	@PostMapping("/account")
	Account addAccount(@RequestBody Account account);

	//Account getAccountByNumber(Long accountNumber);

	

}
