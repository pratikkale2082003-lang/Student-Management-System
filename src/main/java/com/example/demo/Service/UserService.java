package com.example.demo.Service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.demo.Model.User;
import com.example.demo.Repository.UserRepository;

@Service
public class UserService {
	
	 @Autowired
	    private UserRepository userRepo;

	// Save User
	    public User saveUser(User user) {
	        return userRepo.save(user);
	    }

	  // Get All User
	    public List<User> getAllUsers() {
	        return userRepo.findAll();
	    }

//	 Get User By Id
	    public User getUserById(Long id) {
	        return userRepo.findById(id).orElse(null);
	    }

	   
 /// find by username 
	    public User findByUsername(String username) {
	        return userRepo.findByUsername(username)
	                             .orElse(null);
	    }

	    
//	     delete user
	    public void deleteUser(Long id) {
	        userRepo.deleteById(id);
	    }
	    

	    // Update User
	    public User updateUser(User user) {
	        return userRepo.save(user);
	    }
	    
	 // Find By Email
	    public User findByEmail(String email) {
	        return userRepo.findByEmail(email).orElse(null);
	    }
	    
	 // Username Exists
	    public boolean existsByUsername(String username) {
	        return userRepo.existsByUsername(username);
	    }

	    // Email Exists
	    public boolean existsByEmail(String email) {
	        return userRepo.existsByEmail(email);
	    }

//	     forgot password
	    	 public boolean updatePassword(String username, String newPassword) {

	    		    return userRepo.findByUsername(username)
	    		            .map(user -> {
	    		                user.setPassword(newPassword);
	    		                userRepo.save(user);
	    		                return true;
	    		            })
	    		            .orElse(false);
	    		}
	    	 

	   public User login(String username, String password) {

	    	        User user = userRepo.findByUsername(username).orElse(null);

	    	        if (user != null && user.getPassword().equals(password)) {
	    	            return user;
	    	        }

	    	        return null;
	    	    }


	}