package com.ocms.dto;

import java.time.LocalDateTime;

public class FeedbackDTO {
    private Long id;
    private String name;
    private Integer rating;
    private String feedback;
    private String component;
    private boolean isRead;
    private LocalDateTime createdAt;

    public FeedbackDTO() {
    }

    public FeedbackDTO(Long id, String name, Integer rating, String feedback, String component, boolean isRead, LocalDateTime createdAt) {
        this.id = id;
        this.name = name;
        this.rating = rating;
        this.feedback = feedback;
        this.component = component;
        this.isRead = isRead;
        this.createdAt = createdAt;
    }

    // Getters and Setters
    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public Integer getRating() {
        return rating;
    }

    public void setRating(Integer rating) {
        this.rating = rating;
    }

    public String getFeedback() {
        return feedback;
    }

    public void setFeedback(String feedback) {
        this.feedback = feedback;
    }

    public String getComponent() {
        return component;
    }

    public void setComponent(String component) {
        this.component = component;
    }

    public boolean isRead() {
        return isRead;
    }

    public void setRead(boolean read) {
        isRead = read;
    }

    public LocalDateTime getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(LocalDateTime createdAt) {
        this.createdAt = createdAt;
    }
}
