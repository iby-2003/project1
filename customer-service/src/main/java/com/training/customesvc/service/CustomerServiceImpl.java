package com.training.customesvc.service;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import com.training.customesvc.dto.Account;
import com.training.customesvc.dto.LoginRequest;
import com.training.customesvc.dto.LoginResponse;
import com.training.customesvc.dto.RegisterRequest;
import com.training.customesvc.dto.RegisterResponse;
import com.training.customesvc.entity.Customer;
import com.training.customesvc.intercomm.AccountClient;
import com.training.customesvc.repository.CustomerRepository;

@Service
public class CustomerServiceImpl implements CustomerService {
	
	@Autowired
	private CustomerRepository customerRepository;
	
	@Autowired 
	private PasswordEncoder passwordEncoder;

	@Override
	public Void addCustomer(Customer customer, String acccountType, double blanace) {
		customerRepository.save(customer);
		return null;
	}

	@Override
	public List<Customer> getAllCustomers() {
		return customerRepository.findAll();
	}
	
	@Override
	public String getCustomerById(UUID customerId) {
	    Optional<Customer> obj = customerRepository.findById(customerId);
	    
	    if (obj.isEmpty()) {
	        return "Customer not found with id: " + customerId;
	    } else {
	        return obj.get().toString(); 
	    }
	}

	@Override
	public String deleteCustomerById(UUID customerId) {
		Optional<Customer> obj = customerRepository.findById(customerId);
		
		// Fixed: Changed obj == null to obj.isEmpty() to properly handle empty Optionals
		if (obj.isEmpty()) {
			return "Customer not found with id: " + customerId;
		} else {
			customerRepository.deleteById(customerId);
			return "Customer DELETED";
		}
	}

	@Override
	public Customer updateCustomer(Customer customer, UUID customerId) {
	    Optional<Customer> obj = customerRepository.findById(customerId);
	    
	    if (obj.isPresent()) {
	        Customer oldCustomer = obj.get();
	        
	        oldCustomer.setCustomerName(customer.getCustomerName());
	        oldCustomer.setCustomerEmail(customer.getCustomerEmail());
	        
	        return customerRepository.save(oldCustomer);
	    } else {
	        throw new RuntimeException("Customer not found with id: " + customerId);
	    }
	}

	@Autowired
	AccountClient accountClient;

	@Override
	public RegisterResponse registerCustomer(RegisterRequest request) {
				
		Customer newCustomer = customerRepository.save(
					new Customer(request.getCustomerName(), 
								 request.getCustomerEmail(),
								 passwordEncoder.encode(request.getPassword())));
		
		//passwordEncoder.matches(null, null)
		Account newAccount = new Account();
	    newAccount.setCustomerId(newCustomer.getCustomerId());
	    newAccount.setAccountType("Basic");
	    newAccount.setBalance(0);
	    
	    // 3. Save the account to its own repository
	    accountClient.addAccount(newAccount);
	    
		RegisterResponse response = new RegisterResponse(newCustomer.getCustomerId(), 
				                                        "Registration Successful!");
		return response;
	}

	@Override
	public LoginResponse loginCheck(LoginRequest request) {
	    // 1. Find the existing customer by email safely using Optional
	   Optional<Customer> customerOptional = customerRepository.findByCustomerEmail(request.getCustomerEmail());
	    
	    // Check if the customer does NOT exist
	    if (!customerOptional.isPresent()) {
	        throw new RuntimeException("Invalid email or password");
	    }
	    
	    // Extract the customer object so it can be used below
	    Customer customer = customerOptional.get();

	    // 2. Use passwordEncoder.matches to verify the password
	    boolean isPasswordCorrect = passwordEncoder.matches(request.getPassword(), customer.getPassword());
	    
	    if (!isPasswordCorrect) {
	        throw new RuntimeException("Invalid email or password");
	    }
	    
	    // 3. Return a successful login response
	    return new LoginResponse(customer.getCustomerId(), "Login Successful");
	}

	@Override
	public String getCustomerByName(String customerName) {
		  Optional<Customer> obj = customerRepository.findBycustomerName(customerName);
		    
		    if (obj.isEmpty()) {
		        return "Customer not found with id: " + customerName;
		    } else {
		        return obj.get().toString(); 
		    }
	}



}
