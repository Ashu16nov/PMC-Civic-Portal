<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Patna Municipal Corporation - Citizen Resolution Portal</title>
    
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Custom Premium Stylesheet -->
    <link rel="stylesheet" href="/css/style.css">
</head>
<body>

    <!-- Header Navigation bar -->
    <nav class="navbar-premium">
        <div class="logo-container">
            <div class="logo-text">PMC CIVIC PORTAL</div>
            <span class="logo-badge">Patna</span>
        </div>
        <ul class="nav-links">
            <li><a href="/" class="active">Home</a></li>
            <c:if test="${not currentUserIsAdmin}">
                <li><a href="#about">About Portal</a></li>
                <li><a href="/feedback">Submit Feedback</a></li>
            </c:if>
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

    <!-- Hero Showcase Section -->
    <section class="hero-wrapper">
        <h1 class="hero-title">Report Grievances. Track Resolutions.</h1>
        <p class="hero-subtitle">
            Providing direct transparency and prompt civic improvements across Patna. File garbage collections, lighting complaints, drain repairs, and water leakages instantly.
        </p>
        <div>
            <c:choose>
                <c:when test="${not empty currentUserUsername}">
                    <a href="/user/dashboard" class="btn-premium">View Dashboard</a>
                </c:when>
                <c:otherwise>
                    <a href="/login" class="btn-premium">Submit Grievance Now</a>
                </c:otherwise>
            </c:choose>
        </div>
    </section>

    <!-- Expanded About & Announcement Portal Section -->
    <section class="section-wrapper" id="about">
        <div class="row g-5">
            <!-- About Details -->
            <div class="col-lg-8">
                <div class="pe-lg-4">
                    <h2 class="fw-bold text-dark mb-4 position-relative d-inline-block" style="font-size: 2.2rem;">
                        About Citizen Resolution Portal
                        <span style="position: absolute; width: 60px; height: 4px; background: var(--accent-orange); left: 0; bottom: -8px; border-radius: 2px;"></span>
                    </h2>
                    <p class="text-secondary leading-relaxed mt-4" style="font-size: 1.05rem;">
                        The <strong>Patna Municipal Corporation (PMC) Citizen Resolution Portal</strong> is a state-of-the-art governance initiative aimed at fostering transparency, efficiency, and direct accountability between citizens and municipal administrators. In our mission to create a clean, safe, and sustainable Patna, this digital platform bypasses traditional bureaucratic delays, routing civic complaints directly to localized ward executives.
                    </p>
                    <p class="text-secondary leading-relaxed" style="font-size: 1.05rem;">
                        By utilizing modern technology, we empower citizens to log grievances with exact coordinates, description logs, and photo uploads. Every grievance generates a unique tracking ID, allowing citizens to monitor live progress from initial assignment up to final verification and resolution.
                    </p>
                    <div class="row g-4 mt-3">
                        <div class="col-md-6 d-flex align-items-start gap-3">
                            <span style="font-size: 1.8rem;">⚡</span>
                            <div>
                                <h5 class="fw-bold text-dark mb-1">Direct Assignment</h5>
                                <p class="text-muted small mb-0">Automated ticketing matches complaints to ward-specific maintenance crews instantly.</p>
                            </div>
                        </div>
                        <div class="col-md-6 d-flex align-items-start gap-3">
                            <span style="font-size: 1.8rem;">🔒</span>
                            <div>
                                <h5 class="fw-bold text-dark mb-1">Encrypted Records</h5>
                                <p class="text-muted small mb-0">Citizen details are secured, keeping private logs confidential and tamper-proof.</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            <!-- Notice Board -->
            <div class="col-lg-4">
                <div class="card border-0 shadow-sm p-4 h-100" style="background-color: #ffffff; border-radius: 20px; border: 1px solid #e2e8f0 !important;">
                    <h4 class="fw-bold text-dark border-bottom pb-3 mb-3 d-flex align-items-center gap-2">
                        <span>📢</span> Notice Board
                    </h4>
                    <div class="d-flex flex-column gap-3">
                        <div class="p-3 bg-light rounded-3">
                            <span class="badge bg-danger mb-2">Urgent</span>
                            <h6 class="fw-bold mb-1" style="font-size: 0.9rem;">Ward 5 Drainage Upgrades</h6>
                            <p class="text-muted small mb-0">Drainage expansion work starting near Gandhi Maidan from July 15. Service delays expected.</p>
                        </div>
                        <div class="p-3 bg-light rounded-3">
                            <span class="badge bg-warning text-dark mb-2">Alert</span>
                            <h6 class="fw-bold mb-1" style="font-size: 0.9rem;">Monsoon Preparedness</h6>
                            <p class="text-muted small mb-0 font-weight-500">Call center operations scaled to 24/7. Water logging complaints prioritized.</p>
                        </div>
                        <div class="p-3 bg-light rounded-3">
                            <span class="badge bg-success mb-2">Update</span>
                            <h6 class="fw-bold mb-1" style="font-size: 0.9rem;">PDF Receipt Validation</h6>
                            <p class="text-muted small mb-0">Resolution receipts now feature digitally signed verification hashes for transparency.</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- How It Works Section -->
    <section class="border-top py-5" style="background-color: #f8fafc;">
        <div class="container py-4">
            <div class="text-center mb-5">
                <h2 class="fw-bold text-dark" style="font-size: 2.2rem;">Portal Workflow Process</h2>
                <p class="text-muted mt-2">Resolve civic grievances across Patna in 4 simple steps</p>
            </div>
            
            <div class="row g-4">
                <!-- Step 1 -->
                <div class="col-md-3">
                    <div class="card border-0 text-center p-4 h-100 shadow-sm" style="border-radius: 20px;">
                        <div class="d-flex align-items-center justify-content-center mx-auto mb-3" style="width: 60px; height: 60px; background-color: rgba(13, 71, 161, 0.1); border-radius: 50%; color: var(--primary-deep); font-weight: 800; font-size: 1.5rem;">
                            1
                        </div>
                        <h5 class="fw-bold text-dark mb-2">Register profile</h5>
                        <p class="text-muted small mb-0">Securely sign up on the portal using your phone number and email.</p>
                    </div>
                </div>
                <!-- Step 2 -->
                <div class="col-md-3">
                    <div class="card border-0 text-center p-4 h-100 shadow-sm" style="border-radius: 20px;">
                        <div class="d-flex align-items-center justify-content-center mx-auto mb-3" style="width: 60px; height: 60px; background-color: rgba(13, 71, 161, 0.1); border-radius: 50%; color: var(--primary-deep); font-weight: 800; font-size: 1.5rem;">
                            2
                        </div>
                        <h5 class="fw-bold text-dark mb-2">Submit Grievance</h5>
                        <p class="text-muted small mb-0">Provide ward details, location, description, and upload a photo snapshot.</p>
                    </div>
                </div>
                <!-- Step 3 -->
                <div class="col-md-3">
                    <div class="card border-0 text-center p-4 h-100 shadow-sm" style="border-radius: 20px;">
                        <div class="d-flex align-items-center justify-content-center mx-auto mb-3" style="width: 60px; height: 60px; background-color: rgba(13, 71, 161, 0.1); border-radius: 50%; color: var(--primary-deep); font-weight: 800; font-size: 1.5rem;">
                            3
                        </div>
                        <h5 class="fw-bold text-dark mb-2">Track Progress</h5>
                        <p class="text-muted small mb-0">Monitor live status changes (Pending, In Progress, Resolved) on your dashboard.</p>
                    </div>
                </div>
                <!-- Step 4 -->
                <div class="col-md-3">
                    <div class="card border-0 text-center p-4 h-100 shadow-sm" style="border-radius: 20px;">
                        <div class="d-flex align-items-center justify-content-center mx-auto mb-3" style="width: 60px; height: 60px; background-color: rgba(13, 71, 161, 0.1); border-radius: 50%; color: var(--primary-deep); font-weight: 800; font-size: 1.5rem;">
                            4
                        </div>
                        <h5 class="fw-bold text-dark mb-2">Resolution Audit</h5>
                        <p class="text-muted small mb-0">Review actions taken, download the PDF receipt, and submit feedback reviews.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Feature Categories Section -->
    <section class="section-wrapper">
        <div class="section-header">
            <h2>Grievance Categories</h2>
            <p class="text-muted mt-2">Submit and monitor resolution status for various municipal service areas</p>
        </div>
        
        <div class="row g-4">
            <!-- Card 1 -->
            <div class="col-md-3">
                <div class="feature-card h-100">
                    <span class="feature-icon">🗑️</span>
                    <h4 class="fw-bold mb-3">Garbage Collection</h4>
                    <p class="text-secondary small mb-0">Report uncollected garbage mounds, missed routes, and waste dumps on public roads.</p>
                </div>
            </div>
            <!-- Card 2 -->
            <div class="col-md-3">
                <div class="feature-card h-100">
                    <span class="feature-icon">💧</span>
                    <h4 class="fw-bold mb-3">Drain Cleaning</h4>
                    <p class="text-secondary small mb-0">Report clogged drain pipes, sewage overflow, and open manholes across city wards.</p>
                </div>
            </div>
            <!-- Card 3 -->
            <div class="col-md-3">
                <div class="feature-card h-100">
                    <span class="feature-icon">💡</span>
                    <h4 class="fw-bold mb-3">Street Light Repair</h4>
                    <p class="text-secondary small mb-0">Report dead lamps, power issues, or broken streetlight pillars in residential lanes.</p>
                </div>
            </div>
            <!-- Card 4 -->
            <div class="col-md-3">
                <div class="feature-card h-100">
                    <span class="feature-icon">🚰</span>
                    <h4 class="fw-bold mb-3">Water Supply</h4>
                    <p class="text-secondary small mb-0">Report pipe leakages, contaminated water lines, or supply blockages instantly.</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Portal Real-time Statistics Section -->
    <section class="border-top py-5" style="background-color: #0f172a; color: white;">
        <div class="container py-4 text-center">
            <h2 class="fw-bold text-white mb-2" style="font-size: 2.2rem;">Portal Performance Analytics</h2>
            <p class="text-secondary mb-5">Consolidated, live platform performance metrics for Patna municipal wards</p>
            
            <div class="row g-4">
                <div class="col-md-3 col-6">
                    <h1 class="fw-extrabold text-warning display-4 mb-2">14,820+</h1>
                    <p class="text-secondary small uppercase tracking-wider mb-0">Resolved Grievances</p>
                </div>
                <div class="col-md-3 col-6">
                    <h1 class="fw-extrabold text-warning display-4 mb-2">22,400+</h1>
                    <p class="text-secondary small uppercase tracking-wider mb-0">Registered Citizens</p>
                </div>
                <div class="col-md-3 col-6">
                    <h1 class="fw-extrabold text-warning display-4 mb-2">96.4%</h1>
                    <p class="text-secondary small uppercase tracking-wider mb-0">Citizen Satisfaction Rate</p>
                </div>
                <div class="col-md-3 col-6">
                    <h1 class="fw-extrabold text-warning display-4 mb-2">&lt; 48 Hrs</h1>
                    <p class="text-secondary small uppercase tracking-wider mb-0">Average Turnaround Time</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer class="footer">
        <p class="mb-2">© 2026 Patna Municipal Corporation, Government of Bihar. All Rights Reserved.</p>
        <p class="small text-muted">Portal designed with Java Spring Boot, JPA/Hibernate, Maven & MySQL.</p>
    </footer>

    <!-- Bootstrap & Custom Script -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="/js/main.js"></script>
</body>
</html>
