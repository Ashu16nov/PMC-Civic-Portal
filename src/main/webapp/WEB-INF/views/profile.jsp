<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Profile - Patna Municipal Corporation</title>
    
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Custom Style -->
    <link rel="stylesheet" href="/css/style.css">
</head>
<body>

    <!-- Header Navigation -->
    <nav class="navbar-premium">
        <div class="logo-container">
            <div class="logo-text">PMC CIVIC PORTAL</div>
            <span class="logo-badge">Citizen</span>
        </div>
        <ul class="nav-links">
            <li><a href="/">Home</a></li>
            <li><a href="/user/dashboard">Dashboard</a></li>
            <li>
                <form action="/logout" method="POST" class="m-0">
                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                    <button type="submit" class="btn btn-outline-light btn-sm px-3 fw-bold" style="border-radius:8px;">Sign Out</button>
                </form>
            </li>
        </ul>
    </nav>

    <!-- App Main Container -->
    <div class="app-container">
        
        <!-- Sidebar Menu -->
        <aside class="sidebar">
            <div class="sidebar-header">
                <h4>Citizen Panel</h4>
                <p>Manage Credentials</p>
            </div>
            <ul class="sidebar-menu">
                <li>
                    <a href="/user/dashboard">
                        <span>📊</span> Overview Workspace
                    </a>
                </li>
                <li>
                    <a href="/user/register-complaint">
                        <span>✍️</span> Register Grievance
                    </a>
                </li>
                <li>
                    <a href="/profile" class="active">
                        <span>⚙️</span> Edit Account Profile
                    </a>
                </li>
            </ul>
        </aside>

        <!-- Main Workspace -->
        <main class="main-content">
            
            <div class="mb-4">
                <h2 class="fw-bold text-dark mb-1">Edit Account Profile</h2>
                <p class="text-secondary small">Maintain your personal parameters and configure password safety credentials.</p>
            </div>

            <!-- JSTL Alerts -->
            <c:if test="${not empty successMessage}">
                <div class="alert alert-success alert-dismissible fade show small mb-4" role="alert" style="border-radius: 12px;">
                    <strong>Success!</strong> ${successMessage}
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                </div>
            </c:if>
            <c:if test="${not empty errorMessage}">
                <div class="alert alert-danger alert-dismissible fade show small mb-4" role="alert" style="border-radius:12px;">
                    <strong>Error!</strong> ${errorMessage}
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                </div>
            </c:if>

            <!-- Profile Form Card -->
            <div class="form-card">
                <form action="/profile" method="POST" id="profileUpdateForm">
                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>

                    <!-- Account Core Info (Read Only) -->
                    <div class="row bg-light p-3 mb-4 rounded border" style="margin:0;">
                        <div class="col-md-6 col-12">
                            <span class="small text-muted fw-bold">Login Account Username</span>
                            <div class="fw-bold text-primary font-monospace mt-1">${user.username}</div>
                        </div>
                        <div class="col-md-6 col-12">
                            <span class="small text-muted fw-bold">Profile Registration Date</span>
                            <div class="fw-bold text-dark mt-1">
                                <fmt:parseDate value="${user.createdAt}" pattern="yyyy-MM-dd'T'HH:mm" var="parsedDate" type="both"/>
                                <fmt:formatDate value="${parsedDate}" pattern="yyyy-MM-dd HH:mm"/>
                            </div>
                        </div>
                    </div>

                    <!-- Personal Parameters -->
                    <h5 class="fw-bold mb-3 text-secondary pb-2 border-bottom">📝 Personal Parameters</h5>
                    
                    <div class="form-group-premium">
                        <label for="name">Full Name <span class="text-danger">*</span></label>
                        <input type="text" name="name" id="name" class="form-control-premium" value="${user.name}" required>
                        <span class="error-msg text-danger small" id="errName"></span>
                    </div>

                    <div class="row">
                        <div class="col-md-6 col-12">
                            <div class="form-group-premium">
                                <label for="email">Email Address <span class="text-danger">*</span></label>
                                <input type="email" name="email" id="email" class="form-control-premium" value="${user.email}" required>
                                <span class="error-msg text-danger small" id="errEmail"></span>
                            </div>
                        </div>
                        <div class="col-md-6 col-12">
                            <div class="form-group-premium">
                                <label for="phone">Phone Number <span class="text-danger">*</span></label>
                                <input type="tel" name="phone" id="phone" class="form-control-premium" value="${user.phone}" required>
                                <span class="error-msg text-danger small" id="errPhone"></span>
                            </div>
                        </div>
                    </div>

                    <!-- Password Configuration Override -->
                    <h5 class="fw-bold mt-4 mb-3 text-secondary pb-2 border-bottom">🔑 Password Safety Configurations (Leave blank to keep current)</h5>

                    <div class="row">
                        <div class="col-md-6 col-12">
                            <div class="form-group-premium">
                                <label for="newPassword">New Password</label>
                                <input type="password" name="newPassword" id="newPassword" class="form-control-premium" placeholder="Set a new strong password">
                                <span class="error-msg text-danger small" id="errPass"></span>
                            </div>
                        </div>
                        <div class="col-md-6 col-12">
                            <div class="form-group-premium">
                                <label for="confirmPassword">Confirm Password</label>
                                <input type="password" id="confirmPassword" class="form-control-premium" placeholder="Confirm your new password">
                                <span class="error-msg text-danger small" id="errConfirm"></span>
                            </div>
                        </div>
                    </div>

                    <button type="submit" class="btn btn-primary w-100 py-3 fw-bold border-0 shadow-sm mt-3" style="border-radius:12px; background-color:var(--primary-deep);">Save Profile Settings</button>
                </form>
            </div>

        </main>
    </div>

    <!-- Client-side Profile Validation -->
    <script>
        document.getElementById("profileUpdateForm").addEventListener("submit", function(e) {
            let isValid = true;
            const name = document.getElementById("name").value.trim();
            const email = document.getElementById("email").value.trim();
            const phone = document.getElementById("phone").value.trim();
            const newPass = document.getElementById("newPassword").value;
            const confirmPass = document.getElementById("confirmPassword").value;

            // Clear errors
            document.getElementById("errName").innerText = "";
            document.getElementById("errEmail").innerText = "";
            document.getElementById("errPhone").innerText = "";
            document.getElementById("errPass").innerText = "";
            document.getElementById("errConfirm").innerText = "";

            if (!name.match(/^[a-zA-Z\s]+$/)) {
                document.getElementById("errName").innerText = "Only letters and spaces are allowed.";
                isValid = false;
            }
            if (!email.match(/^[^\s@]+@[^\s@]+\.[^\s@]+$/)) {
                document.getElementById("errEmail").innerText = "Please enter a valid email address.";
                isValid = false;
            }
            if (!phone.match(/^\d{10}$/)) {
                document.getElementById("errPhone").innerText = "Please enter a valid 10-digit phone number.";
                isValid = false;
            }
            
            if (newPass.length > 0) {
                if (newPass.length < 6) {
                    document.getElementById("errPass").innerText = "Password must be at least 6 characters.";
                    isValid = false;
                }
                if (newPass !== confirmPass) {
                    document.getElementById("errConfirm").innerText = "Confirm password does not match.";
                    isValid = false;
                }
            }

            if (!isValid) {
                e.preventDefault();
            }
        });
    </script>

    <!-- Bootstrap & Custom Script -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="/js/main.js"></script>
</body>
</html>
