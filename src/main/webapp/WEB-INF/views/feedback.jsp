<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Submit Feedback - Patna Municipal Corporation</title>
    
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <!-- Custom Premium Stylesheet -->
    <link rel="stylesheet" href="/css/style.css">
    
    <style>
        body {
            font-family: 'Outfit', sans-serif;
            background: linear-gradient(135deg, #f8fafc 0%, #e2e8f0 100%);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        
        .feedback-container {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 80px 20px;
        }

        .feedback-card {
            background: rgba(255, 255, 255, 0.85);
            backdrop-filter: blur(20px);
            -webkit-backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.4);
            border-radius: 24px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.05);
            padding: 45px;
            max-width: 700px;
            width: 100%;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .feedback-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 30px 60px rgba(0, 0, 0, 0.08);
        }

        .feedback-header h2 {
            font-weight: 800;
            color: var(--primary-deep);
            letter-spacing: -0.5px;
        }

        .star-rating-wrapper {
            display: flex;
            flex-direction: row-reverse;
            justify-content: flex-end;
            gap: 8px;
        }

        .star-rating-wrapper input {
            display: none;
        }

        .star-rating-wrapper label {
            font-size: 2rem;
            color: #cbd5e1;
            cursor: pointer;
            transition: color 0.2s ease, transform 0.1s ease;
        }

        .star-rating-wrapper label:active {
            transform: scale(0.9);
        }

        .star-rating-wrapper input:checked ~ label,
        .star-rating-wrapper label:hover,
        .star-rating-wrapper label:hover ~ label {
            color: #fbbf24;
        }

        .form-control-premium {
            border: 2px solid #e2e8f0;
            border-radius: 12px;
            padding: 12px 16px;
            font-size: 0.95rem;
            transition: all 0.2s ease;
            background-color: rgba(255, 255, 255, 0.9);
        }

        .form-control-premium:focus {
            border-color: var(--primary-deep);
            box-shadow: 0 0 0 4px rgba(30, 41, 59, 0.1);
            background-color: #fff;
        }

        .form-label-premium {
            font-weight: 600;
            color: #334155;
            font-size: 0.85rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 8px;
        }

        .btn-submit-feedback {
            background-color: var(--primary-deep);
            color: #fff;
            font-weight: 700;
            border: none;
            border-radius: 12px;
            padding: 14px 28px;
            transition: all 0.3s ease;
            box-shadow: 0 4px 12px rgba(30, 41, 59, 0.15);
        }

        .btn-submit-feedback:hover {
            background-color: #0f172a;
            color: #fff;
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(30, 41, 59, 0.25);
        }
    </style>
</head>
<body>

    <!-- Header Navigation -->
    <nav class="navbar-premium">
        <div class="logo-container">
            <div class="logo-text">PMC CIVIC PORTAL</div>
            <span class="logo-badge">Patna</span>
        </div>
        <ul class="nav-links">
            <li><a href="/">Home</a></li>
            <li><a href="/#about">About Portal</a></li>
            <li><a href="/feedback" class="active">Submit Feedback</a></li>
            
            <c:choose>
                <c:when test="${not empty currentUserUsername}">
                    <c:choose>
                        <c:when test="${currentUserIsAdmin}">
                            <li><a href="/admin/dashboard" class="btn btn-warning btn-sm text-dark px-3 py-2 fw-bold" style="border-radius: 8px;">Admin Console</a></li>
                        </c:when>
                        <c:otherwise>
                            <li><a href="/user/dashboard" class="btn btn-warning btn-sm text-dark px-3 py-2 fw-bold" style="border-radius: 8px;">My Dashboard</a></li>
                        </c:otherwise>
                    </c:choose>
                </c:when>
                <c:otherwise>
                    <li><a href="/login" class="btn btn-warning btn-sm text-dark px-4 py-2 fw-bold" style="border-radius: 8px;">Citizen Login</a></li>
                </c:otherwise>
            </c:choose>
        </ul>
    </nav>

    <!-- Feedback Submission Area -->
    <div class="feedback-container">
        <div class="feedback-card">
            <div class="feedback-header text-center mb-5">
                <h2>Citizen Feedback Console</h2>
                <p class="text-secondary mt-2">Help us enhance our municipal service portal. Your inputs directly influence upgrade rollouts.</p>
            </div>
            
            <div class="row g-4">
                <div class="col-md-6">
                    <label for="feedAuthor" class="form-label-premium">Full Name</label>
                    <input type="text" id="feedAuthor" class="form-control form-control-premium" placeholder="e.g. Ashu Kumar" value="${not empty currentUserUsername ? currentUserUsername : ''}">
                </div>
                
                <div class="col-md-6">
                    <label for="feedComponent" class="form-label-premium">Portal Service Area</label>
                    <select id="feedComponent" class="form-select form-control-premium">
                        <option value="General Portal">General Portal Usability</option>
                        <option value="Register Complaint">Grievance Submission Form</option>
                        <option value="Dashboard Tracker">Dashboard Tracking Panel</option>
                        <option value="Resolution Speed">Resolution Speed</option>
                    </select>
                </div>

                <div class="col-12">
                    <label class="form-label-premium d-block">Overall Portal Rating</label>
                    <div class="star-rating-wrapper">
                        <input type="radio" name="stars" id="star-5" value="5" checked>
                        <label for="star-5" title="5 Stars">★</label>
                        <input type="radio" name="stars" id="star-4" value="4">
                        <label for="star-4" title="4 Stars">★</label>
                        <input type="radio" name="stars" id="star-3" value="3">
                        <label for="star-3" title="3 Stars">★</label>
                        <input type="radio" name="stars" id="star-2" value="2">
                        <label for="star-2" title="2 Stars">★</label>
                        <input type="radio" name="stars" id="star-1" value="1">
                        <label for="star-1" title="1 Star">★</label>
                    </div>
                    <!-- Hidden input to bind rating value for the main.js file -->
                    <input type="hidden" id="feedRating" value="5">
                </div>

                <div class="col-12">
                    <label for="feedText" class="form-label-premium">Detailed Review & Remarks</label>
                    <textarea id="feedText" class="form-control form-control-premium" rows="5" placeholder="Share your experience here... What went well? What can be improved?" style="resize: none;"></textarea>
                </div>

                <div class="col-12 text-end mt-4">
                    <button onclick="submitFeedback()" id="btnFeedSubmit" class="btn btn-submit-feedback px-5">Submit Review</button>
                </div>
            </div>
        </div>
    </div>

    <!-- Footer -->
    <footer class="footer mt-auto">
        <p class="mb-2">© 2026 Patna Municipal Corporation, Government of Bihar. All Rights Reserved.</p>
        <p class="small text-muted">Portal designed with Java Spring Boot, JPA/Hibernate, Maven & MySQL.</p>
    </footer>

    <!-- Bootstrap & Custom Script -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="/js/main.js"></script>
    
    <script>
        // Update the hidden rating input whenever stars are clicked
        document.querySelectorAll('.star-rating-wrapper input').forEach(radio => {
            radio.addEventListener('change', (e) => {
                document.getElementById('feedRating').value = e.target.value;
            });
        });
    </script>
</body>
</html>
