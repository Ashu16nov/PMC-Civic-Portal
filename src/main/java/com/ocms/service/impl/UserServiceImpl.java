package com.ocms.service.impl;

import com.ocms.entity.User;
import com.ocms.repository.UserRepository;
import com.ocms.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Random;
import java.util.concurrent.ConcurrentHashMap;

@Service
@Transactional
public class UserServiceImpl implements UserService {

    private final UserRepository userRepository;
    private final PasswordEncoder passwordEncoder;
    
    // In-memory OTP storage for password recovery: Email -> OTP Code
    private final Map<String, String> otpStorage = new ConcurrentHashMap<>();

    @Autowired
    public UserServiceImpl(UserRepository userRepository, PasswordEncoder passwordEncoder) {
        this.userRepository = userRepository;
        this.passwordEncoder = passwordEncoder;
    }

    @Override
    public User registerUser(User user) {
        // Enforce uniqueness constraints
        if (userRepository.findByUsername(user.getUsername()).isPresent()) {
            throw new IllegalArgumentException("Username already exists.");
        }
        if (userRepository.findByEmail(user.getEmail()).isPresent() && !user.getEmail().isBlank()) {
            throw new IllegalArgumentException("Email already exists.");
        }
        
        // Generate a clean User ID
        user.setUserId("user-" + System.currentTimeMillis());
        // BCrypt hash password
        user.setPassword(passwordEncoder.encode(user.getPassword()));
        
        // Default role is User, unless explicitly admin
        if (user.getRole() == null || user.getRole().isBlank()) {
            user.setRole("ROLE_USER");
        } else if (!user.getRole().startsWith("ROLE_")) {
            user.setRole("ROLE_" + user.getRole().toUpperCase());
        }
        
        user.setBlocked(false);
        return userRepository.save(user);
    }

    @Override
    @Transactional(readOnly = true)
    public Optional<User> getUserByUsername(String username) {
        return userRepository.findByUsername(username);
    }

    @Override
    @Transactional(readOnly = true)
    public Optional<User> getUserByEmail(String email) {
        return userRepository.findByEmail(email);
    }

    @Override
    @Transactional(readOnly = true)
    public Optional<User> getUserByUserId(String userId) {
        return userRepository.findByUserId(userId);
    }

    @Override
    @Transactional(readOnly = true)
    public List<User> getAllUsers() {
        return userRepository.findAll();
    }

    @Override
    public User updateUserProfile(String userId, String name, String email, String phone, String password) {
        User user = userRepository.findByUserId(userId)
                .orElseThrow(() -> new IllegalArgumentException("User not found with ID: " + userId));

        user.setName(name);
        user.setEmail(email);
        user.setPhone(phone);
        
        // If password is changed, hash it
        if (password != null && !password.isBlank()) {
            user.setPassword(passwordEncoder.encode(password));
        }

        return userRepository.save(user);
    }

    @Override
    public boolean toggleBlockUser(String userId) {
        User user = userRepository.findByUserId(userId)
                .orElseThrow(() -> new IllegalArgumentException("User not found with ID: " + userId));
        
        // Admins cannot be blocked to prevent self-lockout
        if ("ROLE_ADMIN".equals(user.getRole())) {
            throw new IllegalStateException("Administrator accounts cannot be blocked.");
        }
        
        user.setBlocked(!user.isBlocked());
        userRepository.save(user);
        return user.isBlocked();
    }

    @Override
    public boolean resetUserPassword(String userId, String newPassword) {
        User user = userRepository.findByUserId(userId)
                .orElseThrow(() -> new IllegalArgumentException("User not found with ID: " + userId));
        
        user.setPassword(passwordEncoder.encode(newPassword));
        userRepository.save(user);
        return true;
    }

    @Override
    public String generateOtp(String email) {
        Optional<User> userOptional = userRepository.findByEmail(email);
        if (userOptional.isEmpty()) {
            throw new IllegalArgumentException("No registered account found with email: " + email);
        }

        // Generate 6-digit OTP code
        Random random = new Random();
        int otpValue = 100000 + random.nextInt(900000);
        String otpStr = String.valueOf(otpValue);
        
        // Save OTP
        otpStorage.put(email, otpStr);
        System.out.println("📬 OTP SENT TO " + email + ": " + otpStr); // Logging in console
        
        return otpStr;
    }

    @Override
    public boolean verifyOtp(String email, String otp) {
        String storedOtp = otpStorage.get(email);
        return storedOtp != null && storedOtp.equals(otp);
    }

    @Override
    public boolean completePasswordReset(String email, String newPassword) {
        User user = userRepository.findByEmail(email)
                .orElseThrow(() -> new IllegalArgumentException("User not found with email: " + email));
        
        user.setPassword(passwordEncoder.encode(newPassword));
        userRepository.save(user);
        otpStorage.remove(email); // Clear OTP code after successful consumption
        return true;
    }
}
