package com.ocms.repository;

import com.ocms.entity.Complaint;
import com.ocms.entity.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.List;
import java.util.Optional;

@Repository
public interface ComplaintRepository extends JpaRepository<Complaint, Long> {
    
    Optional<Complaint> findByComplaintId(String complaintId);
    
    List<Complaint> findByUserOrderByCreatedAtDesc(User user);
    
    List<Complaint> findByUser_UserIdOrderByCreatedAtDesc(String userId);
    
    List<Complaint> findAllByOrderByCreatedAtDesc();
    
    long countByStatus(String status);
}
