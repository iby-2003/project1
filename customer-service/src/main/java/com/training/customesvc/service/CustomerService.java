package com.training.customesvc.service;

import java.util.List;
import java.util.UUID;

import com.training.customesvc.dto.LoginRequest;
import com.training.customesvc.dto.LoginResponse;
import com.training.customesvc.dto.RegisterRequest;
import com.training.customesvc.dto.RegisterResponse;
import com.training.customesvc.entity.Customer;


public interface CustomerService {
	Void addCustomer(Customer customer, String acccountType, double blanace);
	List<Customer> getAllCustomers() ;
	String getCustomerById(UUID customerId);
	String deleteCustomerById(UUID customerId);
	Customer updateCustomer(Customer customer, UUID customeId);
	RegisterResponse registerCustomer(RegisterRequest request);
	LoginResponse loginCheck(LoginRequest request);
	String getCustomerByName(String customerName);
	
}
