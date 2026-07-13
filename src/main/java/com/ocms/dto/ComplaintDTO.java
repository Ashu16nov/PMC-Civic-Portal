package com.ocms.dto;

import java.time.LocalDateTime;

public class ComplaintDTO {
    private String complaintId;
    private String userName;
    private String title;
    private String description;
    private String category;
    private String status;
    private String district;
    private String ward;
    private String location;
    private String imagePath;
    private String adminNote;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;

    public ComplaintDTO() {
    }

    public ComplaintDTO(String complaintId, String userName, String title, String description, 
                        String category, String status, String district, String ward, 
                        String location, String imagePath, String adminNote, 
                        LocalDateTime createdAt, LocalDateTime updatedAt) {
        this.complaintId = complaintId;
        this.userName = userName;
        this.title = title;
        this.description = description;
        this.category = category;
        this.status = status;
        this.district = district;
        this.ward = ward;
        this.location = location;
        this.imagePath = imagePath;
        this.adminNote = adminNote;
        this.createdAt = createdAt;
        this.updatedAt = updatedAt;
    }

    // Getters and Setters
    public String getComplaintId() {
        return complaintId;
    }

    public void setComplaintId(String complaintId) {
        this.complaintId = complaintId;
    }

    public String getUserName() {
        return userName;
    }

    public void setUserName(String userName) {
        this.userName = userName;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getDistrict() {
        return district;
    }

    public void setDistrict(String district) {
        this.district = district;
    }

    public String getWard() {
        return ward;
    }

    public void setWard(String ward) {
        this.ward = ward;
    }

    public String getLocation() {
        return location;
    }

    public void setLocation(String location) {
        this.location = location;
    }

    public String getImagePath() {
        return imagePath;
    }

    public void setImagePath(String imagePath) {
        this.imagePath = imagePath;
    }

    public String getAdminNote() {
        return adminNote;
    }

    public void setAdminNote(String adminNote) {
        this.adminNote = adminNote;
    }

    public LocalDateTime getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(LocalDateTime createdAt) {
        this.createdAt = createdAt;
    }

    public LocalDateTime getUpdatedAt() {
        return updatedAt;
    }

    public void setUpdatedAt(LocalDateTime updatedAt) {
        this.updatedAt = updatedAt;
    }
}
