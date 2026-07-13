package com.ocms.service;

import com.ocms.entity.Feedback;
import java.util.List;

public interface FeedbackService {

    Feedback createFeedback(Feedback feedback);

    List<Feedback> getAllFeedbacks();

    Feedback updateFeedbackReadStatus(Long id, boolean isRead);

    void deleteFeedback(Long id);

    void purgeAllFeedbacks();
}
