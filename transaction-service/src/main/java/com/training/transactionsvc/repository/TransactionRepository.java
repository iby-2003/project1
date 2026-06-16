package com.training.transactionsvc.repository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import com.training.transactionsvc.entity.Transaction;

public interface TransactionRepository
        extends JpaRepository<Transaction, UUID> {

    List<Transaction> findByAccountNumber(Long accountNumber);

    Optional<Transaction> findByTransactionId(UUID transactionId);

    @Query(value = """
    	    SELECT *
    	    FROM (
    	        SELECT *
    	        FROM transaction
    	        WHERE account_number = :accountNumber
    	        ORDER BY transaction_date DESC
    	    )
    	    WHERE ROWNUM <= 10
    	    """, nativeQuery = true)
    	List<Transaction> findTop10ByAccountNumberOrderByTransactionDateDesc(
    	        @Param("accountNumber") Long accountNumber);

    @Query(value = "SELECT * FROM transaction WHERE account_number = :accountNumber AND ROWNUM <= 5 ORDER BY account_number DESC",
    	       nativeQuery = true)
    List<Transaction>
    findTop5ByAccountNumberOrderByAsc(
    		@Param("accountNumber") long accountNumber);
}