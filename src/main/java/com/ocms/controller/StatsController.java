package com.ocms.controller;

import com.ocms.repository.ComplaintRepository;
import com.ocms.repository.FeedbackRepository;
import com.ocms.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import java.util.HashMap;
import java.util.Map;

@RestController
public class StatsController {

    private final ComplaintRepository complaintRepository;
    private final UserRepository userRepository;
    private final FeedbackRepository feedbackRepository;

    @Autowired
    public StatsController(ComplaintRepository complaintRepository, 
                           UserRepository userRepository, 
                           FeedbackRepository feedbackRepository) {
        this.complaintRepository = complaintRepository;
        this.userRepository = userRepository;
        this.feedbackRepository = feedbackRepository;
    }

    @GetMapping("/stats")
    public ResponseEntity<?> getStats() {
        Map<String, Object> stats = new HashMap<>();
        
        long total = complaintRepository.count();
        long pending = complaintRepository.countByStatus("Pending");
        long progress = complaintRepository.countByStatus("In Progress");
        long resolved = complaintRepository.countByStatus("Resolved");
        long closed = complaintRepository.countByStatus("Closed");
        long rejected = complaintRepository.countByStatus("Rejected");
        long users = userRepository.count();
        long feedbacks = feedbackRepository.count();
        
        stats.put("total", total);
        stats.put("pending", pending);
        stats.put("progress", progress);
        stats.put("resolved", resolved);
        stats.put("closed", closed);
        stats.put("rejected", rejected);
        stats.put("users", users);
        stats.put("feedbacks", feedbacks);
        
        return ResponseEntity.ok(stats);
    }
}
