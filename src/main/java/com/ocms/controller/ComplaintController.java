package com.ocms.controller;

import com.ocms.entity.Complaint;
import com.ocms.entity.User;
import com.ocms.service.ComplaintService;
import com.ocms.service.UserService;
import com.ocms.utility.FileUtil;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.core.io.InputStreamResource;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import java.io.ByteArrayInputStream;
import java.io.File;
import java.io.IOException;
import java.security.Principal;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

@Controller
public class ComplaintController {

    private final ComplaintService complaintService;
    private final UserService userService;

    @Autowired
    public ComplaintController(ComplaintService complaintService, UserService userService) {
        this.complaintService = complaintService;
        this.userService = userService;
    }

    @GetMapping("/user/dashboard")
    public String userDashboard(Principal principal, Model model) {
        String username = principal.getName();
        Optional<User> userOpt = userService.getUserByUsername(username);
        if (userOpt.isPresent()) {
            User user = userOpt.get();
            List<Complaint> userComplaints = complaintService.getComplaintsByUser(user.getUserId());
            model.addAttribute("complaints", userComplaints);
            model.addAttribute("user", user);
            
            // Calculate stats
            long total = userComplaints.size();
            long pending = userComplaints.stream().filter(c -> "Pending".equalsIgnoreCase(c.getStatus()) || "In Progress".equalsIgnoreCase(c.getStatus())).count();
            long resolved = userComplaints.stream().filter(c -> "Resolved".equalsIgnoreCase(c.getStatus()) || "Closed".equalsIgnoreCase(c.getStatus())).count();
            long rejected = userComplaints.stream().filter(c -> "Rejected".equalsIgnoreCase(c.getStatus())).count();
            
            model.addAttribute("totalCount", total);
            model.addAttribute("pendingCount", pending);
            model.addAttribute("resolvedCount", resolved);
            model.addAttribute("rejectedCount", rejected);
        }
        return "user-dashboard";
    }

    @GetMapping("/admin/dashboard")
    public String adminDashboard(Model model) {
        List<Complaint> allComplaints = complaintService.getAllComplaints();
        List<User> allUsers = userService.getAllUsers();
        
        model.addAttribute("complaints", allComplaints);
        model.addAttribute("users", allUsers);
        
        // Stats calculations
        long total = allComplaints.size();
        long pending = allComplaints.stream().filter(c -> "Pending".equalsIgnoreCase(c.getStatus())).count();
        long progress = allComplaints.stream().filter(c -> "In Progress".equalsIgnoreCase(c.getStatus())).count();
        long resolved = allComplaints.stream().filter(c -> "Resolved".equalsIgnoreCase(c.getStatus())).count();
        long rejected = allComplaints.stream().filter(c -> "Rejected".equalsIgnoreCase(c.getStatus())).count();
        long closed = allComplaints.stream().filter(c -> "Closed".equalsIgnoreCase(c.getStatus())).count();
        
        model.addAttribute("totalCount", total);
        model.addAttribute("pendingCount", pending);
        model.addAttribute("progressCount", progress);
        model.addAttribute("resolvedCount", resolved);
        model.addAttribute("rejectedCount", rejected);
        model.addAttribute("closedCount", closed);
        
        return "admin-dashboard";
    }

    @GetMapping("/user/register-complaint")
    public String registerForm() {
        return "register-complaint";
    }

    @PostMapping("/user/register-complaint")
    public String submitComplaint(@ModelAttribute Complaint complaint,
                                  @RequestParam(value = "attachment", required = false) MultipartFile file,
                                  Principal principal,
                                  RedirectAttributes redirectAttributes) {
        try {
            if (file != null && !file.isEmpty()) {
                String uploadDir = "uploads";
                String savedFilename = FileUtil.saveFile(uploadDir, file);
                complaint.setImagePath(savedFilename);
            }
            complaintService.createComplaint(complaint, principal.getName());
            redirectAttributes.addFlashAttribute("successMessage", "Grievance registered successfully with ticket ID: " + complaint.getComplaintId());
            return "redirect:/user/dashboard";
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("errorMessage", "Failed to submit grievance: " + e.getMessage());
            return "redirect:/user/register-complaint";
        }
    }

    @GetMapping("/complaints/details/{complaintId}")
    @ResponseBody
    public ResponseEntity<?> getComplaintDetails(@PathVariable String complaintId) {
        Optional<Complaint> complaintOpt = complaintService.getComplaintByComplaintId(complaintId);
        if (complaintOpt.isPresent()) {
            Complaint c = complaintOpt.get();
            Map<String, Object> data = new HashMap<>();
            data.put("complaintId", c.getComplaintId());
            data.put("userName", c.getUserName());
            data.put("title", c.getTitle());
            data.put("description", c.getDescription());
            data.put("category", c.getCategory());
            data.put("status", c.getStatus());
            data.put("district", c.getDistrict());
            data.put("ward", c.getWard());
            data.put("location", c.getLocation());
            data.put("imagePath", c.getImagePath());
            data.put("adminNote", c.getAdminNote());
            data.put("createdAt", c.getCreatedAt().toString());
            return ResponseEntity.ok(data);
        } else {
            return ResponseEntity.status(HttpStatus.NOT_FOUND).body("Grievance record not found.");
        }
    }

    @GetMapping("/complaints/receipt/{complaintId}")
    public ResponseEntity<InputStreamResource> downloadReceipt(@PathVariable String complaintId) {
        ByteArrayInputStream bis = complaintService.generateComplaintReceipt(complaintId);
        HttpHeaders headers = new HttpHeaders();
        headers.add("Content-Disposition", "attachment; filename=receipt_" + complaintId + ".pdf");

        return ResponseEntity
                .ok()
                .headers(headers)
                .contentType(MediaType.APPLICATION_PDF)
                .body(new InputStreamResource(bis));
    }

    @PostMapping("/complaints/update/{complaintId}")
    @ResponseBody
    public ResponseEntity<?> updateComplaint(@PathVariable String complaintId,
                                             @RequestBody Map<String, String> payload) {
        Map<String, Object> response = new HashMap<>();
        try {
            Complaint updated;
            if (payload.containsKey("status")) {
                String status = payload.get("status");
                String adminNote = payload.getOrDefault("adminNote", "");
                updated = complaintService.updateComplaintStatus(complaintId, status, adminNote);
            } else if (payload.containsKey("title")) {
                String title = payload.get("title");
                updated = complaintService.updateComplaintContent(complaintId, title);
            } else {
                return ResponseEntity.status(HttpStatus.BAD_REQUEST).body("Invalid update parameters.");
            }
            
            response.put("success", true);
            response.put("message", "Grievance record updated successfully.");
            response.put("status", updated.getStatus());
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            response.put("success", false);
            response.put("error", e.getMessage());
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
        }
    }

    @PostMapping("/complaints/delete/{complaintId}")
    @ResponseBody
    public ResponseEntity<?> deleteComplaint(@PathVariable String complaintId) {
        Map<String, Object> response = new HashMap<>();
        try {
            complaintService.deleteComplaint(complaintId);
            response.put("success", true);
            response.put("message", "Complaint deleted successfully.");
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            response.put("success", false);
            response.put("error", e.getMessage());
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
        }
    }

    @PostMapping("/complaints/purge")
    @ResponseBody
    public ResponseEntity<?> purgeAllComplaints() {
        Map<String, Object> response = new HashMap<>();
        try {
            complaintService.purgeAllComplaints();
            response.put("success", true);
            response.put("message", "All complaints database records purged successfully.");
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            response.put("success", false);
            response.put("error", e.getMessage());
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
        }
    }
}
