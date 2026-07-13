package com.ocms.service;

import com.ocms.entity.Complaint;
import java.io.ByteArrayInputStream;
import java.util.List;
import java.util.Optional;

public interface ComplaintService {

    Complaint createComplaint(Complaint complaint, String username);

    Optional<Complaint> getComplaintByComplaintId(String complaintId);

    List<Complaint> getComplaintsByUser(String userId);

    List<Complaint> getAllComplaints();

    Complaint updateComplaintStatus(String complaintId, String status, String adminNote);

    Complaint updateComplaintContent(String complaintId, String title);

    void deleteComplaint(String complaintId);

    void purgeAllComplaints();

    ByteArrayInputStream generateComplaintReceipt(String complaintId);
}
