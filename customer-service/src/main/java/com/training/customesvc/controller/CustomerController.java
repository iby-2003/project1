package com.training.customesvc.controller;
import java.util.List;
import java.util.UUID;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.training.customesvc.dto.Account;
import com.training.customesvc.dto.LoginRequest;
import com.training.customesvc.dto.LoginResponse;
import com.training.customesvc.dto.RegisterRequest;
import com.training.customesvc.dto.RegisterResponse;
import com.training.customesvc.entity.Customer;
import com.training.customesvc.intercomm.AccountClient;
import com.training.customesvc.service.CustomerService;

@RestController
@RequestMapping("/customer") // Base path changed to match typical REST standards
@CrossOrigin("*")
public class CustomerController {

	@Autowired
	CustomerService customerService;
	
	@Autowired
	AccountClient accountClient;

	@GetMapping("/greet") 
	public String greet() {
		System.out.println("Inside CustomerController greet()");
		return "Hello from customer Service";
	}
	
	@GetMapping("/all")
	public ResponseEntity<List<Customer>> getAllCustomers() {
		List<Customer> customers = customerService.getAllCustomers();
		return new ResponseEntity<>(customers, HttpStatus.OK);
	}
	
	
	@PostMapping("/register")
	public ResponseEntity<RegisterResponse> registerCustomer(@RequestBody RegisterRequest request) {
		RegisterResponse response = customerService.registerCustomer(request);
		return new ResponseEntity<>(response, HttpStatus.CREATED);
	}
	
	  @PostMapping("/login")
	    public ResponseEntity<LoginResponse> loginCustomer(@RequestBody LoginRequest request) {
	        LoginResponse response = customerService.loginCheck(request);
	        return new ResponseEntity<>(response, HttpStatus.OK);
	    }

	
	
	@PostMapping
	public ResponseEntity<String> addCustomer(@RequestBody Customer customer, @RequestParam String accountType, @RequestParam double balance) {
		customerService.addCustomer(customer, accountType, balance);
		System.out.println("Customer ID: "+customer.getCustomerId());
		Account account = new Account();
		account.setCustomerId(customer.getCustomerId());
		account.setBalance(balance);
		account.setAccountType(accountType);
		accountClient.addAccount(account);
		// Fixed: Changed status to 201 Created to match standard POST specifications
		return new ResponseEntity<>("Customer created successfully", HttpStatus.CREATED);
	}
	
	@GetMapping("/{id}")
	public ResponseEntity<String> findById(@PathVariable("id") UUID customerId) {
		String customerData = customerService.getCustomerById(customerId);
		return new ResponseEntity<>(customerData, HttpStatus.FOUND);
	}
	
	@GetMapping("/search")
	public ResponseEntity<String> searchCustomer(@RequestParam String customerName) {
		String customerData = customerService.getCustomerByName(customerName);
		return new ResponseEntity<>(customerData, HttpStatus.FOUND);
	}
	
	
	@DeleteMapping("/{id}")
	public ResponseEntity<String> deleteById(@PathVariable("id") UUID customerId) {
		return new ResponseEntity<>(customerService.deleteCustomerById(customerId), HttpStatus.OK);
	}
	
	@PutMapping("/{id}")
	public ResponseEntity<Customer> updateCustomer(@RequestBody Customer customer, @PathVariable("id") UUID customerId) {
	    return new ResponseEntity<>(customerService.updateCustomer(customer, customerId), HttpStatus.OK);
	}


}
