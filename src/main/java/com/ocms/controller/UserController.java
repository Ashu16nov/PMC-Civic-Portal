package com.ocms.controller;

import com.ocms.entity.User;
import com.ocms.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import java.security.Principal;
import java.util.HashMap;
import java.util.Map;
import java.util.Optional;

@Controller
public class UserController {

    private final UserService userService;

    @Autowired
    public UserController(UserService userService) {
        this.userService = userService;
    }

    @GetMapping("/profile")
    public String showProfile(Principal principal, Model model) {
        Optional<User> userOpt = userService.getUserByUsername(principal.getName());
        userOpt.ifPresent(user -> model.addAttribute("user", user));
        return "profile";
    }

    @PostMapping("/profile")
    public String updateProfile(@RequestParam String name,
                                @RequestParam String email,
                                @RequestParam String phone,
                                @RequestParam(value = "newPassword", required = false) String newPassword,
                                Principal principal,
                                RedirectAttributes redirectAttributes) {
        try {
            Optional<User> userOpt = userService.getUserByUsername(principal.getName());
            if (userOpt.isPresent()) {
                User user = userOpt.get();
                userService.updateUserProfile(user.getUserId(), name, email, phone, newPassword);
                redirectAttributes.addFlashAttribute("successMessage", "Profile credentials updated successfully.");
            }
            return "redirect:/profile";
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("errorMessage", "Failed to update profile: " + e.getMessage());
            return "redirect:/profile";
        }
    }

    @PostMapping("/users/block/{userId}")
    @ResponseBody
    public ResponseEntity<?> toggleBlockUser(@PathVariable String userId) {
        Map<String, Object> response = new HashMap<>();
        try {
            boolean blocked = userService.toggleBlockUser(userId);
            response.put("success", true);
            response.put("blocked", blocked);
            response.put("message", blocked ? "User has been blocked successfully." : "User has been unblocked successfully.");
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            response.put("success", false);
            response.put("error", e.getMessage());
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
        }
    }

    @PostMapping("/users/reset-pass/{userId}")
    @ResponseBody
    public ResponseEntity<?> resetUserPassword(@PathVariable String userId,
                                               @RequestBody Map<String, String> payload) {
        Map<String, Object> response = new HashMap<>();
        String newPassword = payload.get("newPassword");
        if (newPassword == null || newPassword.isBlank()) {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST).body("Password cannot be blank.");
        }
        
        try {
            userService.resetUserPassword(userId, newPassword);
            response.put("success", true);
            response.put("message", "User password has been reset successfully by Administrator.");
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            response.put("success", false);
            response.put("error", e.getMessage());
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
        }
    }
}
