package com.ocms.controller;

import com.ocms.entity.Feedback;
import com.ocms.service.FeedbackService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Controller
@RequestMapping("/feedback")
public class FeedbackController {

    private final FeedbackService feedbackService;

    @Autowired
    public FeedbackController(FeedbackService feedbackService) {
        this.feedbackService = feedbackService;
    }

    @GetMapping
    public String feedbackPage() {
        return "feedback";
    }

    @PostMapping("/create")
    @ResponseBody
    public ResponseEntity<?> createFeedback(@RequestBody Feedback feedback) {
        Map<String, Object> response = new HashMap<>();
        try {
            if (feedback.getName() == null || feedback.getName().isBlank()) {
                feedback.setName("Anonymous Citizen");
            }
            Feedback created = feedbackService.createFeedback(feedback);
            response.put("success", true);
            response.put("feedback", created);
            return ResponseEntity.status(HttpStatus.CREATED).body(response);
        } catch (Exception e) {
            response.put("success", false);
            response.put("error", e.getMessage());
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
        }
    }

    @GetMapping("/list")
    @ResponseBody
    public ResponseEntity<?> listFeedbacks() {
        try {
            List<Feedback> list = feedbackService.getAllFeedbacks();
            return ResponseEntity.ok(list);
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(e.getMessage());
        }
    }

    @PostMapping("/update/{id}")
    @ResponseBody
    public ResponseEntity<?> updateReadStatus(@PathVariable Long id, @RequestBody Map<String, Boolean> payload) {
        Map<String, Object> response = new HashMap<>();
        try {
            boolean isRead = payload.getOrDefault("isRead", true);
            Feedback updated = feedbackService.updateFeedbackReadStatus(id, isRead);
            response.put("success", true);
            response.put("feedback", updated);
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            response.put("success", false);
            response.put("error", e.getMessage());
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
        }
    }

    @PostMapping("/delete/{id}")
    @ResponseBody
    public ResponseEntity<?> deleteFeedback(@PathVariable Long id) {
        Map<String, Object> response = new HashMap<>();
        try {
            feedbackService.deleteFeedback(id);
            response.put("success", true);
            response.put("message", "Feedback entry deleted successfully.");
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            response.put("success", false);
            response.put("error", e.getMessage());
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
        }
    }

    @PostMapping("/purge")
    @ResponseBody
    public ResponseEntity<?> purgeFeedbacks() {
        Map<String, Object> response = new HashMap<>();
        try {
            feedbackService.purgeAllFeedbacks();
            response.put("success", true);
            response.put("message", "All feedback database logs wiped successfully.");
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            response.put("success", false);
            response.put("error", e.getMessage());
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
        }
    }
}
