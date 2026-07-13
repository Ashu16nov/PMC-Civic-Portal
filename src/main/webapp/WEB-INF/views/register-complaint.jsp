<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>File Grievance - Patna Municipal Corporation</title>
    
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
                <p>Submit Request</p>
            </div>
            <ul class="sidebar-menu">
                <li>
                    <a href="/user/dashboard">
                        <span>📊</span> Overview Workspace
                    </a>
                </li>
                <li>
                    <a href="/user/register-complaint" class="active">
                        <span>✍️</span> Register Grievance
                    </a>
                </li>
                <li>
                    <a href="/profile">
                        <span>⚙️</span> Edit Account Profile
                    </a>
                </li>
            </ul>
        </aside>

        <!-- Main Workspace -->
        <main class="main-content">
            
            <div class="mb-4">
                <h2 class="fw-bold text-dark mb-1">Submit Civic Grievance</h2>
                <p class="text-secondary small">Your voice helps maintain our municipal environment. Fill the details accurately.</p>
            </div>

            <!-- JSTL Alerts -->
            <c:if test="${not empty errorMessage}">
                <div class="alert alert-danger alert-dismissible fade show small mb-4" role="alert" style="border-radius:12px;">
                    <strong>Error!</strong> ${errorMessage}
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                </div>
            </c:if>

            <!-- Register Form Card -->
            <div class="form-card">
                <form action="/user/register-complaint" method="POST" enctype="multipart/form-data">
                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>

                    <!-- 1. Area & Location Details -->
                    <h5 class="fw-bold mb-3 text-secondary pb-2 border-bottom">📍 Area & Location Details</h5>
                    
                    <div class="row">
                        <div class="col-md-6 col-12">
                            <div class="form-group-premium">
                                <label for="district">Select District <span class="text-danger">*</span></label>
                                <select name="district" id="district" class="form-control-premium" required>
                                    <option value="" disabled selected>Select District</option>
                                    <option value="Patna">Patna</option>
                                    <option value="Gaya">Gaya</option>
                                    <option value="Muzaffarpur">Muzaffarpur</option>
                                </select>
                            </div>
                        </div>
                        <div class="col-md-6 col-12">
                            <div class="form-group-premium">
                                <label for="ward">Select Ward Number <span class="text-danger">*</span></label>
                                <select name="ward" id="ward" class="form-control-premium" required>
                                    <option value="" disabled selected>Select Ward</option>
                                    <c:forEach var="i" begin="1" end="10">
                                        <option value="Ward ${i}">Ward ${i}</option>
                                    </c:forEach>
                                </select>
                            </div>
                        </div>
                    </div>

                    <div class="form-group-premium">
                        <label for="location">Detailed Location Address <span class="text-danger">*</span></label>
                        <input type="text" name="location" id="location" class="form-control-premium" placeholder="e.g. Near Gandhi Maidan, Bailey Road Lane B" required>
                    </div>

                    <!-- 2. Grievance Specifics -->
                    <h5 class="fw-bold mt-4 mb-3 text-secondary pb-2 border-bottom">⚠️ Grievance Specifics</h5>

                    <div class="form-group-premium">
                        <label for="category">Complaint Service Category <span class="text-danger">*</span></label>
                        <select name="category" id="category" class="form-control-premium" required>
                            <option value="" disabled selected>Select Category</option>
                            <option value="Garbage Collection">🗑️ Garbage Collection</option>
                            <option value="Drain Cleaning">💧 Drain Cleaning</option>
                            <option value="Road Cleaning">🛣️ Road Cleaning</option>
                            <option value="Water Supply">🚰 Water Supply</option>
                            <option value="Street Light">💡 Street Light</option>
                            <option value="Others">❓ Others</option>
                        </select>
                    </div>

                    <div class="form-group-premium">
                        <label for="title">Complaint Summary Title <span class="text-danger">*</span></label>
                        <input type="text" name="title" id="title" class="form-control-premium" placeholder="e.g. Garbage piled up causing hazard" required>
                    </div>

                    <div class="form-group-premium">
                        <label for="description">Detailed Grievance Description <span class="text-danger">*</span></label>
                        <textarea name="description" id="description" class="form-control-premium" rows="5" placeholder="Describe the issue in detail..." style="resize:none;" required></textarea>
                    </div>

                    <!-- 3. Attachments -->
                    <h5 class="fw-bold mt-4 mb-3 text-secondary pb-2 border-bottom">📸 Supporting Photo / Document</h5>

                    <div class="form-group-premium">
                        <label>Upload Document (PDF, PNG, JPG, JPEG, DOCX - Max 5MB)</label>
                        <div class="upload-dropzone" onclick="document.getElementById('attachment').click();">
                            <span style="font-size:32px; display:block; margin-bottom:5px;">📁</span>
                            <span class="fw-bold text-primary small">Click to Choose Attachment</span>
                            <div class="upload-chosen-text" id="fileInfo">No file selected.</div>
                        </div>
                        <input type="file" name="attachment" id="attachment" style="display:none;" onchange="handleFileSelected(this)">
                    </div>

                    <button type="submit" class="btn btn-primary w-100 py-3 fw-bold border-0 shadow-sm mt-3" style="border-radius:12px; background-color:var(--primary-deep);">Submit Complaint Request</button>
                </form>
            </div>

        </main>
    </div>

    <!-- Script to display selected filename -->
    <script>
        function handleFileSelected(input) {
            const fileInfo = document.getElementById("fileInfo");
            if (input.files && input.files.length > 0) {
                const file = input.files[0];
                const sizeMb = (file.size / (1024 * 1024)).toFixed(2);
                fileInfo.innerText = `${file.name} (${sizeMb} MB)`;
                fileInfo.style.color = "var(--success-green)";
                fileInfo.style.fontWeight = "bold";
            } else {
                fileInfo.innerText = "No file selected.";
                fileInfo.style.color = "var(--gray-medium)";
                fileInfo.style.fontWeight = "normal";
            }
        }
    </script>

    <!-- Bootstrap & Custom Script -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="/js/main.js"></script>
</body>
</html>
