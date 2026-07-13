<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Secure Access Portal - Patna Municipal Corporation</title>
    
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Custom CSS -->
    <link rel="stylesheet" href="/css/style.css">
    
    <style>
        .error-msg {
            color: #ef4444;
            font-size: 12px;
            font-weight: 500;
            display: block;
            margin-top: 4px;
        }
        .error-bound {
            border-color: #ef4444 !important;
        }
    </style>
</head>
<body>

    <!-- Header Navigation -->
    <nav class="navbar-premium">
        <div class="logo-container">
            <div class="logo-text">PMC CIVIC PORTAL</div>
            <span class="logo-badge">Secure</span>
        </div>
        <ul class="nav-links">
            <li><a href="/">Home</a></li>
            <li><a href="/login" class="active">Access Portal</a></li>
        </ul>
    </nav>

    <!-- Main Content Container -->
    <div class="auth-page-container" id="loginWrapper">
        <div class="auth-card-wrapper">
            
            <!-- Left Branding Banner -->
            <div class="auth-left-banner">
                <h2 id="bannerHeading">Secure Access Portal</h2>
                <p id="bannerDesc">Manage your municipal reports and track civic resolutions with complete transparency and real-time automated updates.</p>
            </div>

            <!-- Right Forms Wrapper -->
            <div class="auth-right-panels">
                
                <!-- System Success/Error Banners -->
                <c:if test="${not empty successMessage}">
                    <div class="alert alert-success alert-dismissible fade show small" role="alert">
                        <strong>Success!</strong> ${successMessage}
                        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                </c:if>
                <c:if test="${not empty errorMessage}">
                    <div class="alert alert-danger alert-dismissible fade show small" role="alert">
                        <strong>Error!</strong> ${errorMessage}
                        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                </c:if>
                <c:if test="${not empty loginError}">
                    <div class="alert alert-danger alert-dismissible fade show small" role="alert">
                        <strong>Auth Failure:</strong> ${loginError}
                        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                </c:if>
                <c:if test="${not empty logoutMessage}">
                    <div class="alert alert-info alert-dismissible fade show small" role="alert">
                        ${logoutMessage}
                        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                </c:if>

                <!-- 1. LOGIN PANEL -->
                <div class="auth-panel active" id="loginPanel">
                    <h2 id="loginHeader">Citizen Portal Login</h2>
                    <form action="/login" method="POST">
                        <!-- CSRF Token (Spring Security Requirement) -->
                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>

                        <div class="form-group-premium">
                            <label for="loginUser">Username or Email</label>
                            <input type="text" name="username" id="loginUser" class="form-control-premium" placeholder="e.g. Ashu" required>
                        </div>
                        
                        <div class="form-group-premium">
                            <label for="loginPass">Password</label>
                            <input type="password" name="password" id="loginPass" class="form-control-premium" placeholder="••••••••" required>
                        </div>

                        <!-- Remember Me & Forgot Password -->
                        <div class="d-flex justify-content-between align-items-center mb-4">
                            <div class="form-check">
                                <input class="form-check-input" type="checkbox" name="remember-me" id="rememberMe">
                                <label class="form-check-label small" for="rememberMe" style="font-weight:500;">
                                    Remember Me
                                </label>
                            </div>
                            <a href="#" class="small text-decoration-none fw-bold" onclick="routeToPanel('forgotPanel', 'Password Recovery', 'Provide your registered email address to verify your identity.');" style="color:var(--primary-light);">Forgot Password?</a>
                        </div>

                        <button type="submit" class="btn btn-primary w-100 py-3 fw-bold border-0 shadow-sm" style="border-radius:12px; background-color:var(--primary-deep);">Login to Portal</button>
                    </form>

                    <div class="auth-bottom-links">
                        Don't have an account? <a href="#" onclick="routeToPanel('signupPanel', 'Join Our Community', 'Create a citizen account to file grievances, trace tickets and submit reviews.');">Create now</a>
                    </div>
                    <div class="text-center mt-3">
                        <a href="#" id="toggleAdminMode" class="small fw-bold text-muted text-decoration-none">Switch to Admin Command</a>
                    </div>
                </div>

                <!-- 2. SIGNUP PANEL -->
                <div class="auth-panel" id="signupPanel">
                    <h2>Citizen Registration</h2>
                    <form action="/register" method="POST" id="signupFormSubmit">
                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>

                        <div class="form-group-premium">
                            <label for="signupName">Full Name</label>
                            <input type="text" name="name" id="signupName" class="form-control-premium" placeholder="e.g. Ashu Kumar" value="${formData.name}">
                            <span class="error-msg" id="errName"></span>
                        </div>

                        <div class="row">
                            <div class="col-md-6 col-12">
                                <div class="form-group-premium">
                                    <label for="signupUsername">Username</label>
                                    <input type="text" name="username" id="signupUsername" class="form-control-premium" placeholder="e.g. ashu" value="${formData.username}">
                                    <span class="error-msg" id="errUser"></span>
                                </div>
                            </div>
                            <div class="col-md-6 col-12">
                                <div class="form-group-premium">
                                    <label for="signupPhone">Phone Number</label>
                                    <input type="tel" name="phone" id="signupPhone" class="form-control-premium" placeholder="e.g. 9876543210" value="${formData.phone}">
                                    <span class="error-msg" id="errPhone"></span>
                                </div>
                            </div>
                        </div>

                        <div class="form-group-premium">
                            <label for="signupEmail">Email Address</label>
                            <input type="email" name="email" id="signupEmail" class="form-control-premium" placeholder="e.g. ashu@gmail.com" value="${formData.email}">
                            <span class="error-msg" id="errEmail"></span>
                        </div>

                        <div class="row">
                            <div class="col-md-6 col-12">
                                <div class="form-group-premium">
                                    <label for="signupPass">Set Password</label>
                                    <input type="password" name="password" id="signupPass" class="form-control-premium" placeholder="••••••••">
                                    <span class="error-msg" id="errPass"></span>
                                </div>
                            </div>
                            <div class="col-md-6 col-12">
                                <div class="form-group-premium">
                                    <label for="signupConfirm">Confirm Password</label>
                                    <input type="password" id="signupConfirm" class="form-control-premium" placeholder="••••••••">
                                    <span class="error-msg" id="errConfirm"></span>
                                </div>
                            </div>
                        </div>

                        <button type="submit" class="btn btn-primary w-100 py-3 fw-bold border-0 shadow-sm mt-3" style="border-radius:12px; background-color:var(--primary-deep);">Create Account</button>
                    </form>

                    <div class="auth-bottom-links">
                        Already have an account? <a href="#" onclick="routeToPanel('loginPanel', 'Secure Access Portal', 'Manage your reports and track civic resolutions with complete transparency.');">Login here</a>
                    </div>
                </div>

                <!-- 3. FORGOT PASSWORD EMAIL PANEL -->
                <div class="auth-panel" id="forgotPanel">
                    <h2>Forgot Password</h2>
                    <p class="text-muted small mb-4">Provide your registered email address below. We will transmit a 6-digit OTP code to verify your identity.</p>
                    
                    <div class="form-group-premium">
                        <label for="forgotEmail">Email Address</label>
                        <input type="email" id="forgotEmail" class="form-control-premium" placeholder="e.g. ashu@gmail.com" required>
                        <span class="error-msg" id="errForgotEmail"></span>
                    </div>

                    <button onclick="handleSendOtp()" id="btnForgotOtp" class="btn btn-primary w-100 py-3 fw-bold border-0 shadow-sm mt-3" style="border-radius:12px; background-color:var(--primary-deep);">Send OTP</button>

                    <div class="auth-bottom-links">
                        Remembered your password? <a href="#" onclick="routeToPanel('loginPanel', 'Secure Access Portal', 'Manage your reports and track civic resolutions in real-time.');">Login here</a>
                    </div>
                </div>

                <!-- 4. OTP VERIFICATION PANEL -->
                <div class="auth-panel" id="otpPanel">
                    <h2>Verify OTP</h2>
                    <p class="text-muted small mb-4">We sent a 6-digit validation OTP code. Enter it below to authorize credentials configuration reset.</p>
                    
                    <div class="form-group-premium">
                        <label for="otpCode">OTP Verification Code</label>
                        <input type="text" id="otpCode" class="form-control-premium" placeholder="123456" maxLength="6" required>
                        <span class="error-msg" id="errOtpCode"></span>
                    </div>

                    <button onclick="handleVerifyOtp()" id="btnVerifyOtp" class="btn btn-primary w-100 py-3 fw-bold border-0 shadow-sm mt-3" style="border-radius:12px; background-color:var(--primary-deep);">Verify OTP</button>

                    <div class="auth-bottom-links">
                        Didn't receive a code? <a href="#" onclick="routeToPanel('forgotPanel', 'Password Recovery', 'Provide your registered email address to verify your identity.');">Request another</a>
                    </div>
                </div>

                <!-- 5. NEW PASSWORD SET PANEL -->
                <div class="auth-panel" id="resetPanel">
                    <h2>Secure Password Reset</h2>
                    <p class="text-muted small mb-4">Establish a brand new, strong password to finalize recovery.</p>
                    
                    <div class="form-group-premium">
                        <label for="resetNew">New Password</label>
                        <input type="password" id="resetNew" class="form-control-premium" placeholder="••••••••" required>
                        <span class="error-msg" id="errResetNew"></span>
                    </div>

                    <div class="form-group-premium">
                        <label for="resetConfirm">Confirm New Password</label>
                        <input type="password" id="resetConfirm" class="form-control-premium" placeholder="••••••••" required>
                        <span class="error-msg" id="errResetConfirm"></span>
                    </div>

                    <button onclick="handleResetPass()" id="btnResetPass" class="btn btn-primary w-100 py-3 fw-bold border-0 shadow-sm mt-3" style="border-radius:12px; background-color:var(--primary-deep);">Update Password</button>

                    <div class="auth-bottom-links">
                        Cancel and <a href="#" onclick="routeToPanel('loginPanel', 'Secure Access Portal', 'Manage your reports and track civic resolutions with complete transparency.');">Return to Login</a>
                    </div>
                </div>

            </div>
        </div>
    </div>

    <!-- Footer -->
    <footer class="footer">
        <p>© 2026 Patna Municipal Corporation, Government of Bihar. All Rights Reserved.</p>
    </footer>

    <!-- Bootstrap & Custom JS Bundle -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="/js/main.js"></script>

    <!-- Handle Redirect loops for errors -->
    <c:if test="${param.signupError eq 'true'}">
        <script>
            routeToPanel('signupPanel', 'Join Our Community', 'Create a citizen account to file grievances, trace tickets and submit reviews.');
        </script>
    </c:if>
</body>
</html>
