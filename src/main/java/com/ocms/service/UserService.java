package com.ocms.service;

import com.ocms.entity.User;
import java.util.List;
import java.util.Optional;

public interface UserService {
    
    User registerUser(User user);
    
    Optional<User> getUserByUsername(String username);
    
    Optional<User> getUserByEmail(String email);
    
    Optional<User> getUserByUserId(String userId);
    
    List<User> getAllUsers();
    
    User updateUserProfile(String userId, String name, String email, String phone, String password);
    
    boolean toggleBlockUser(String userId);
    
    boolean resetUserPassword(String userId, String newPassword);

    String generateOtp(String email);

    boolean verifyOtp(String email, String otp);

    boolean completePasswordReset(String email, String newPassword);
}
