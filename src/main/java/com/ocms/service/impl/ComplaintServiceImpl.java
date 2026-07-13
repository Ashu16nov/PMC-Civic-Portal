package com.ocms.service.impl;

import com.lowagie.text.*;
import com.lowagie.text.pdf.PdfPCell;
import com.lowagie.text.pdf.PdfPTable;
import com.lowagie.text.pdf.PdfWriter;
import com.ocms.entity.Complaint;
import com.ocms.entity.User;
import com.ocms.repository.ComplaintRepository;
import com.ocms.repository.UserRepository;
import com.ocms.service.ComplaintService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.awt.Color;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.Optional;
import java.util.Random;

@Service
@Transactional
public class ComplaintServiceImpl implements ComplaintService {

    private final ComplaintRepository complaintRepository;
    private final UserRepository userRepository;

    @Autowired
    public ComplaintServiceImpl(ComplaintRepository complaintRepository, UserRepository userRepository) {
        this.complaintRepository = complaintRepository;
        this.userRepository = userRepository;
    }

    private String generateComplaintId() {
        long timestamp = System.currentTimeMillis() % 10000;
        int random = 1000 + new Random().nextInt(9000);
        return "CMP" + timestamp + random;
    }

    @Override
    public Complaint createComplaint(Complaint complaint, String username) {
        User user = userRepository.findByUsername(username)
                .orElseThrow(() -> new IllegalArgumentException("User not found: " + username));
        
        complaint.setUser(user);
        complaint.setUserName(user.getName());
        complaint.setComplaintId(generateComplaintId());
        complaint.setStatus("Pending");
        
        return complaintRepository.save(complaint);
    }

    @Override
    @Transactional(readOnly = true)
    public Optional<Complaint> getComplaintByComplaintId(String complaintId) {
        return complaintRepository.findByComplaintId(complaintId);
    }

    @Override
    @Transactional(readOnly = true)
    public List<Complaint> getComplaintsByUser(String userId) {
        return complaintRepository.findByUser_UserIdOrderByCreatedAtDesc(userId);
    }

    @Override
    @Transactional(readOnly = true)
    public List<Complaint> getAllComplaints() {
        return complaintRepository.findAllByOrderByCreatedAtDesc();
    }

    @Override
    public Complaint updateComplaintStatus(String complaintId, String status, String adminNote) {
        Complaint complaint = complaintRepository.findByComplaintId(complaintId)
                .orElseThrow(() -> new IllegalArgumentException("Complaint not found: " + complaintId));
        
        complaint.setStatus(status);
        if (adminNote != null) {
            complaint.setAdminNote(adminNote);
        }
        
        return complaintRepository.save(complaint);
    }

    @Override
    public Complaint updateComplaintContent(String complaintId, String title) {
        Complaint complaint = complaintRepository.findByComplaintId(complaintId)
                .orElseThrow(() -> new IllegalArgumentException("Complaint not found: " + complaintId));
        
        complaint.setTitle(title);
        return complaintRepository.save(complaint);
    }

    @Override
    public void deleteComplaint(String complaintId) {
        Complaint complaint = complaintRepository.findByComplaintId(complaintId)
                .orElseThrow(() -> new IllegalArgumentException("Complaint not found: " + complaintId));
        complaintRepository.delete(complaint);
    }

    @Override
    public void purgeAllComplaints() {
        complaintRepository.deleteAll();
    }

    @Override
    @Transactional(readOnly = true)
    public ByteArrayInputStream generateComplaintReceipt(String complaintId) {
        Complaint complaint = complaintRepository.findByComplaintId(complaintId)
                .orElseThrow(() -> new IllegalArgumentException("Complaint not found: " + complaintId));

        Document document = new Document();
        ByteArrayOutputStream out = new ByteArrayOutputStream();

        try {
            PdfWriter.getInstance(document, out);
            document.open();

            // Set Up Title Font & Header
            Font titleFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 22, Color.DARK_GRAY);
            Paragraph title = new Paragraph("MUNICIPAL RESOLUTION PORTAL", titleFont);
            title.setAlignment(Element.ALIGN_CENTER);
            title.setSpacingAfter(5);
            document.add(title);

            Font subTitleFont = FontFactory.getFont(FontFactory.HELVETICA, 12, Color.GRAY);
            Paragraph subTitle = new Paragraph("Patna Municipal Corporation, Bihar", subTitleFont);
            subTitle.setAlignment(Element.ALIGN_CENTER);
            subTitle.setSpacingAfter(25);
            document.add(subTitle);

            // Add metadata
            Font metaFont = FontFactory.getFont(FontFactory.HELVETICA_OBLIQUE, 10, Color.BLACK);
            Paragraph meta = new Paragraph("Grievance Receipt - Generated Automatically", metaFont);
            meta.setAlignment(Element.ALIGN_RIGHT);
            meta.setSpacingAfter(20);
            document.add(meta);

            // Create Master Table
            PdfPTable table = new PdfPTable(2);
            table.setWidthPercentage(100);
            table.setWidths(new int[]{3, 7});

            Font headerFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 12, Color.WHITE);
            Font cellFont = FontFactory.getFont(FontFactory.HELVETICA, 11, Color.BLACK);
            Font labelFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 11, Color.BLACK);

            Color headerColor = new Color(13, 71, 161); // Premium Deep Blue

            // Table Header Rows
            PdfPCell h1 = new PdfPCell(new Phrase("Grievance Property", headerFont));
            h1.setBackgroundColor(headerColor);
            h1.setPadding(10);
            h1.setHorizontalAlignment(Element.ALIGN_LEFT);
            table.addCell(h1);

            PdfPCell h2 = new PdfPCell(new Phrase("Official Record Value", headerFont));
            h2.setBackgroundColor(headerColor);
            h2.setPadding(10);
            h2.setHorizontalAlignment(Element.ALIGN_LEFT);
            table.addCell(h2);

            // Row details array
            String[][] rows = {
                {"Ticket Reference ID", complaint.getComplaintId()},
                {"Citizen Name", complaint.getUserName()},
                {"Complaint Title", complaint.getTitle()},
                {"Category", complaint.getCategory()},
                {"District Authority", complaint.getDistrict()},
                {"Ward Number", complaint.getWard()},
                {"Details of Location", complaint.getLocation()},
                {"Grievance Description", complaint.getDescription()},
                {"Filing Date", complaint.getCreatedAt().format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss"))},
                {"Current Status", complaint.getStatus().toUpperCase()},
                {"Official Remarks", (complaint.getAdminNote() == null || complaint.getAdminNote().isBlank()) ? "Pending review" : complaint.getAdminNote()}
            };

            for (String[] row : rows) {
                PdfPCell labelCell = new PdfPCell(new Phrase(row[0], labelFont));
                labelCell.setPadding(8);
                table.addCell(labelCell);

                PdfPCell valueCell = new PdfPCell(new Phrase(row[1], cellFont));
                valueCell.setPadding(8);
                
                // Color code status values
                if ("Current Status".equals(row[0])) {
                    if ("PENDING".equals(row[1])) {
                        valueCell.setBackgroundColor(new Color(254, 243, 199)); // Light Yellow
                    } else if ("RESOLVED".equals(row[1]) || "CLOSED".equals(row[1])) {
                        valueCell.setBackgroundColor(new Color(209, 250, 229)); // Light Green
                    } else if ("REJECTED".equals(row[1])) {
                        valueCell.setBackgroundColor(new Color(254, 226, 226)); // Light Red
                    }
                }
                
                table.addCell(valueCell);
            }

            document.add(table);

            // Footer note
            Font footerFont = FontFactory.getFont(FontFactory.HELVETICA_OBLIQUE, 9, Color.GRAY);
            Paragraph footer = new Paragraph("\n\nNote: This is a system-generated official grievance ticket receipt. "
                    + "You can track updates online using the ticket reference ID at any time.", footerFont);
            footer.setAlignment(Element.ALIGN_CENTER);
            document.add(footer);

            document.close();

        } catch (DocumentException ex) {
            ex.printStackTrace();
        }

        return new ByteArrayInputStream(out.toByteArray());
    }
}
