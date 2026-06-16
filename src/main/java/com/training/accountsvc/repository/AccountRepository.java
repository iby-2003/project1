package com.training.accountsvc.repository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.training.accountsvc.entity.Account;

@Repository
public interface AccountRepository  extends JpaRepository<Account, UUID>{

	Optional<Account> findByAccountNumber(long accountNumber);
	
	 List<Account> findByCustomerId(UUID customerId);

}
