<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>PMC Security Command Center - Admin Panel</title>
    
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Chart.js -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <!-- Custom Style -->
    <link rel="stylesheet" href="/css/style.css">
    
    <style>
        .admin-theme {
            --primary-deep: #1e293b;
            --primary-light: #475569;
        }
        
        .sidebar-admin {
            background: linear-gradient(180deg, #0f172a 0%, #1e293b 100%);
        }
        
        .nav-admin {
            background: linear-gradient(135deg, #1e293b 0%, #0f172a 100%);
            border-bottom: 2px solid var(--accent-orange);
        }

        .admin-section-pane {
            display: none;
        }

        .admin-section-pane.active {
            display: block;
        }

        .pulse-light {
            display: inline-block;
            width: 10px;
            height: 10px;
            border-radius: 50%;
            background-color: var(--accent-orange);
            box-shadow: 0 0 0 4px rgba(245, 158, 11, 0.2);
            animation: pulse 2s infinite;
        }

        @keyframes pulse {
            0% { transform: scale(0.95); box-shadow: 0 0 0 0 rgba(245, 158, 11, 0.7); }
            70% { transform: scale(1); box-shadow: 0 0 0 6px rgba(245, 158, 11, 0); }
            100% { transform: scale(0.95); box-shadow: 0 0 0 0 rgba(245, 158, 11, 0); }
        }
    </style>
</head>
<body class="admin-theme">

    <!-- Header Navigation -->
    <nav class="navbar-premium nav-admin">
        <div class="logo-container">
            <div class="logo-text">PMC CIVIC COMMAND</div>
            <span class="logo-badge" style="background-color:var(--accent-orange); color:white;">Admin</span>
        </div>
        <ul class="nav-links">
            <li><a href="/">Home</a></li>
            <li><a href="/admin/dashboard" class="active">Command Panel</a></li>
            <li>
                <form action="/logout" method="POST" class="m-0">
                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                    <button type="submit" class="btn btn-outline-warning btn-sm px-3 fw-bold" style="border-radius:8px;">Sign Out</button>
                </form>
            </li>
        </ul>
    </nav>

    <!-- App Main Container -->
    <div class="app-container">
        
        <!-- Sidebar Menu -->
        <aside class="sidebar sidebar-admin">
            <div class="sidebar-header">
                <h4>System Control</h4>
                <p>Operator Console</p>
            </div>
            
            <ul class="sidebar-menu">
                <li>
                    <a href="#" onclick="switchAdminPane('paneOverview', this)" class="active">
                        <span>📊</span> Status & Analytics
                    </a>
                </li>
                <li>
                    <a href="#" onclick="switchAdminPane('paneComplaints', this)">
                        <span>📁</span> Grievance Ledger
                    </a>
                </li>
                <li>
                    <a href="#" onclick="switchAdminPane('paneCitizens', this)">
                        <span>👥</span> Manage Citizens
                    </a>
                </li>
                <li>
                    <a href="#" onclick="switchAdminPane('paneFeedback', this)">
                        <span>⭐</span> Review Logs
                    </a>
                </li>
            </ul>
        </aside>

        <!-- Main Workspace -->
        <main class="main-content">
            
            <!-- ==========================================
                 PANE 1: OVERVIEW & ANALYTICS
                 ========================================== -->
            <div class="admin-section-pane active" id="paneOverview">
                <div class="mb-4">
                    <h2 class="fw-bold text-dark mb-1">Operational Command Cockpit</h2>
                    <p class="text-secondary small">Real-time status monitoring, metrics, and city-wide grievance analytics charts.</p>
                </div>

                <!-- Stats Counters -->
                <div class="stats-grid">
                    <div class="stat-widget pending">
                        <span class="stat-label">Pending Review</span>
                        <span class="stat-val">${pendingCount}</span>
                    </div>
                    <div class="stat-widget in-progress">
                        <span class="stat-label">In Progress</span>
                        <span class="stat-val">${progressCount}</span>
                    </div>
                    <div class="stat-widget resolved">
                        <span class="stat-label">Resolved Tickets</span>
                        <span class="stat-val">${resolvedCount}</span>
                    </div>
                    <div class="stat-widget total">
                        <span class="stat-label">Total Grievances</span>
                        <span class="stat-val">${totalCount}</span>
                    </div>
                </div>

                <!-- Live Incoming Panel (Pending) -->
                <h5 class="fw-bold text-dark mb-3 mt-4 d-flex align-items-center gap-2">
                    <span class="pulse-light"></span> Incoming Grievances (Awaiting Initial Action)
                </h5>
                
                <div class="row g-3">
                    <c:forEach var="c" items="${complaints}">
                        <c:if test="${c.status eq 'Pending'}">
                            <div class="col-md-6 col-12">
                                <div class="card border-0 shadow-sm p-4 bg-white" style="border-radius:16px;">
                                    <div class="d-flex justify-content-between mb-3 align-items-center">
                                        <span class="badge-status pending">#${c.complaintId}</span>
                                        <span class="text-secondary small">
                                            <fmt:parseDate value="${c.createdAt}" pattern="yyyy-MM-dd'T'HH:mm" var="pDate"/>
                                            <fmt:formatDate value="${pDate}" pattern="yyyy-MM-dd HH:mm"/>
                                        </span>
                                    </div>
                                    <h5 class="fw-bold text-dark mb-1">${c.title}</h5>
                                    <p class="text-secondary small mb-3">${c.category} | Filed by <strong>${c.userName}</strong></p>
                                    
                                    <div class="d-flex gap-2">
                                        <button onclick="adminUpdateStatus('${c.complaintId}', 'In Progress')" class="btn btn-sm btn-primary flex-fill fw-bold" style="border-radius:8px;">IN PROGRESS</button>
                                        <button onclick="adminUpdateStatus('${c.complaintId}', 'Resolved')" class="btn btn-sm btn-success flex-fill fw-bold" style="border-radius:8px;">RESOLVED</button>
                                        <button onclick="adminUpdateStatus('${c.complaintId}', 'Rejected')" class="btn btn-sm btn-danger flex-fill fw-bold" style="border-radius:8px;">REJECT</button>
                                        <button onclick="viewComplaintDetails('${c.complaintId}')" class="btn btn-sm btn-light border px-3" style="border-radius:8px;">👁️</button>
                                    </div>
                                </div>
                            </div>
                        </c:if>
                    </c:forEach>
                </div>

                <!-- Analytics Graphs -->
                <h5 class="fw-bold text-dark mb-3 mt-5">📊 City-Wide Grievance Distributions</h5>
                <div class="row g-4">
                    <div class="col-md-6 col-12">
                        <div class="card border-0 shadow-sm p-4 bg-white" style="border-radius:20px;">
                            <h6 class="fw-bold text-secondary mb-3 text-center">Status Volume Proportion (Pie Chart)</h6>
                            <div style="max-height: 280px; display:flex; justify-content:center;">
                                <canvas id="analyticsPieChart"></canvas>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-6 col-12">
                        <div class="card border-0 shadow-sm p-4 bg-white" style="border-radius:20px;">
                            <h6 class="fw-bold text-secondary mb-3 text-center">Grievance Status Breakdown (Bar Chart)</h6>
                            <div style="max-height: 280px;">
                                <canvas id="analyticsBarChart"></canvas>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- ==========================================
                 PANE 2: MASTER COMPLAINTS LEDGER
                 ========================================== -->
            <div class="admin-section-pane" id="paneComplaints">
                <div class="mb-4">
                    <h2 class="fw-bold text-dark mb-1">Database Grievance Ledger</h2>
                    <p class="text-secondary small">Administrative override controls for direct grievance ticket modifications and deletions.</p>
                </div>

                <div class="table-container">
                    <div class="table-header-panel">
                        <div class="table-title">
                            <h3>Active Grievance Ledger</h3>
                            <p>Direct override capabilities are active.</p>
                        </div>
                        
                        <div class="d-flex gap-3">
                            <input type="text" id="adminComplaintSearch" class="form-control" placeholder="Search ticket or citizen..." style="width:230px; border-radius:10px;" onkeyup="filterAdminGrievances()">
                            <select id="adminStatusFilter" class="form-select" style="width:160px; border-radius:10px;" onchange="filterAdminGrievances()">
                                <option value="all">All Statuses</option>
                                <option value="Pending">Pending</option>
                                <option value="In Progress">In Progress</option>
                                <option value="Resolved">Resolved</option>
                                <option value="Closed">Closed</option>
                                <option value="Rejected">Rejected</option>
                            </select>
                            <button onclick="purgeAllGrievances()" class="btn btn-outline-danger px-3 fw-bold" style="border-radius:10px;">Purge DB</button>
                        </div>
                    </div>

                    <table class="ocms-table">
                        <thead>
                            <tr>
                                <th>Ticket ID</th>
                                <th>Citizen & Category</th>
                                <th>Summary Title</th>
                                <th>Status</th>
                                <th class="text-end">Administrative Override</th>
                            </tr>
                        </thead>
                        <tbody id="adminGrievanceTableBody">
                            <c:forEach var="c" items="${complaints}">
                                <tr class="admin-complaint-row" data-status="${c.status}" data-search="${c.complaintId} ${c.userName} ${c.title}">
                                    <td class="fw-bold font-monospace text-primary">#${c.complaintId}</td>
                                    <td>
                                        <div class="fw-bold text-dark">${c.userName}</div>
                                        <div class="text-secondary small">${c.category}</div>
                                    </td>
                                    <td class="text-dark" style="max-width:280px; overflow:hidden; text-overflow:ellipsis; white-space:nowrap;">${c.title}</td>
                                    <td><span class="badge-status ${c.status.toLowerCase().replace(' ', '')}">${c.status}</span></td>
                                    <td class="text-end">
                                        <div class="d-inline-flex gap-2">
                                            <button onclick="viewComplaintDetails('${c.complaintId}')" class="btn btn-sm btn-light border" style="border-radius:6px;">👁️ Details & Remarks</button>
                                            <button onclick="adminEditTitle('${c.complaintId}')" class="btn btn-sm btn-light border" style="border-radius:6px;">✍️ Title</button>
                                            <button onclick="deleteComplaintRecord('${c.complaintId}')" class="btn btn-sm btn-outline-danger" style="border-radius:6px;">🗑️ Delete</button>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>

            <!-- ==========================================
                 PANE 3: CITIZENS ACCOUNT MANAGEMENT
                 ========================================== -->
            <div class="admin-section-pane" id="paneCitizens">
                <div class="mb-4">
                    <h2 class="fw-bold text-dark mb-1">Manage Citizen Accounts</h2>
                    <p class="text-secondary small">Oversee user accounts, block offending users, or issue credentials override passwords.</p>
                </div>

                <div class="table-container">
                    <div class="table-header-panel">
                        <div class="table-title">
                            <h3>Citizen Accounts Directory</h3>
                            <p>Manage system access restrictions.</p>
                        </div>
                        <input type="text" id="adminUserSearch" class="form-control" placeholder="Search name or username..." style="width:230px; border-radius:10px;" onkeyup="filterAdminUsers()">
                    </div>

                    <table class="ocms-table">
                        <thead>
                            <tr>
                                <th>Ref ID</th>
                                <th>Name & Username</th>
                                <th>Contact Information</th>
                                <th>Status</th>
                                <th class="text-end">Account Operations</th>
                            </tr>
                        </thead>
                        <tbody id="adminUserTableBody">
                            <c:forEach var="u" items="${users}">
                                <tr class="admin-user-row" data-search="${u.name} ${u.username}">
                                    <td class="font-monospace small">${u.userId}</td>
                                    <td>
                                        <div class="fw-bold text-dark">${u.name}</div>
                                        <div class="text-secondary small font-monospace">${u.username} | Role: ${u.role}</div>
                                    </td>
                                    <td>
                                        <div class="text-dark small">${u.email}</div>
                                        <div class="text-secondary small">${u.phone}</div>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${u.blocked}">
                                                <span class="badge bg-danger">Blocked</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge bg-success">Active</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="text-end">
                                        <c:choose>
                                            <c:when test="${u.role eq 'ROLE_ADMIN'}">
                                                <span class="text-muted small fw-bold">Admin Override Locked</span>
                                            </c:when>
                                            <c:otherwise>
                                                <div class="d-inline-flex gap-2">
                                                    <button onclick="toggleBlockCitizen('${u.userId}')" class="btn btn-sm ${u.blocked ? 'btn-outline-success' : 'btn-outline-danger'}" style="border-radius:6px;">
                                                        ${u.blocked ? '🔓 Unblock' : '🔒 Block'}
                                                    </button>
                                                    <button onclick="resetCitizenPassword('${u.userId}')" class="btn btn-sm btn-light border" style="border-radius:6px;">🔑 Reset Pass</button>
                                                </div>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>

            <!-- ==========================================
                 PANE 4: FEEDBACK LOGS VIEWER
                 ========================================== -->
            <div class="admin-section-pane" id="paneFeedback">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <div>
                        <h2 class="fw-bold text-dark mb-1">Portal Reviews & Feedbacks</h2>
                        <p class="text-secondary small">Review portal feedback submissions sent by citizens.</p>
                    </div>
                    <button onclick="adminPurgeFeedbacks()" class="btn btn-danger fw-bold" style="border-radius:10px;">Purge Logs</button>
                </div>

                <div class="table-container">
                    <table class="ocms-table" id="feedbackLogsTable">
                        <thead>
                            <tr>
                                <th>Citizen Name</th>
                                <th>Checked Section</th>
                                <th>Rating Stars</th>
                                <th>Message</th>
                                <th class="text-end">State Ops</th>
                            </tr>
                        </thead>
                        <tbody id="feedbackLogsBody">
                            <!-- Populated dynamically via fetch in main.js onload -->
                        </tbody>
                    </table>
                </div>
            </div>

        </main>
    </div>

    <!-- ==========================================================================
       Bootstrap Details Modal Dialog Overlay (Admin Remarks Interface)
       ========================================================================== */ -->
    <div class="modal-overlay" id="detailsModalOverlay">
        <div class="modal-card">
            <div class="modal-header">
                <h3 class="fw-bold m-0">Grievance: <span id="modalTicketId" class="text-primary font-monospace">CMPxxxxx</span></h3>
                <button class="modal-close" onclick="closeDetailsModal()">×</button>
            </div>
            <div class="modal-body">
                <div class="row g-4">
                    <div class="col-md-6">
                        <label class="small text-muted uppercase fw-bold" style="letter-spacing:0.5px;">Filed By</label>
                        <div class="fw-bold text-dark mt-1" id="modalCitizen">N/A</div>
                    </div>
                    <div class="col-md-6">
                        <label class="small text-muted uppercase fw-bold" style="letter-spacing:0.5px;">Filing Date</label>
                        <div class="fw-bold text-dark mt-1" id="modalDate">N/A</div>
                    </div>
                    <div class="col-md-6">
                        <label class="small text-muted uppercase fw-bold" style="letter-spacing:0.5px;">Grievance Category</label>
                        <div class="fw-bold text-primary mt-1" id="modalCategory">N/A</div>
                    </div>
                    <div class="col-md-6">
                        <label class="small text-muted uppercase fw-bold" style="letter-spacing:0.5px;">Current Status</label>
                        <div class="mt-1"><span id="modalStatus" class="badge-status">N/A</span></div>
                    </div>
                    
                    <div class="col-12 border-top pt-3">
                        <label class="small text-muted uppercase fw-bold" style="letter-spacing:0.5px;">Area & Location Details</label>
                        <div class="fw-bold text-dark mt-1" id="modalArea">N/A</div>
                        <div class="text-secondary small mt-1" id="modalLoc">N/A</div>
                    </div>
                    
                    <div class="col-12 border-top pt-3">
                        <label class="small text-muted uppercase fw-bold" style="letter-spacing:0.5px;">Grievance Description</label>
                        <div class="text-secondary mt-1" id="modalDesc" style="font-size:14px; white-space:pre-line;">N/A</div>
                    </div>

                    <div class="col-12 border-top pt-3">
                        <label class="small text-muted uppercase fw-bold mb-2" style="letter-spacing:0.5px;">Supporting Document / Photo</label>
                        <div id="modalImageContainer" class="p-2 border bg-light text-center" style="border-radius:12px;">
                            <!-- Dynamic image content -->
                        </div>
                    </div>

                    <!-- Admin Remarks Form -->
                    <div class="col-12 border-top pt-3" style="background:#f8fafc; padding: 15px; border-radius: 12px;">
                        <label for="adminNoteTextarea" class="small text-dark fw-bold mb-2">Administrative Remarks / Action Remarks</label>
                        <textarea id="adminNoteTextarea" class="form-control" rows="3" placeholder="Enter administrative remarks here..." style="font-size:13px; resize:none;"></textarea>
                        <button onclick="saveAdminNoteRemark()" class="btn btn-success btn-sm fw-bold px-3 py-2 mt-2" style="border-radius:6px; float:right;">Save Remarks</button>
                    </div>
                </div>
            </div>
            <div class="modal-footer">
                <button onclick="closeDetailsModal()" class="btn btn-secondary px-4 fw-bold" style="border-radius:8px;">Close Window</button>
            </div>
        </div>
    </div>

    <!-- Sidebar Switching & Table Filtering JS -->
    <script>
        function switchAdminPane(paneId, menuLink) {
            // Hide all panes
            document.querySelectorAll(".admin-section-pane").forEach(pane => pane.classList.remove("active"));
            
            // Show target
            document.getElementById(paneId).classList.add("active");

            // Update sidebar active link
            document.querySelectorAll(".sidebar-menu li a").forEach(link => link.classList.remove("active"));
            menuLink.classList.add("active");

            // If switching to feedback pane, load it dynamically
            if (paneId === 'paneFeedback') {
                loadFeedbackLogs();
            }
        }

        function loadFeedbackLogs() {
            const body = document.getElementById("feedbackLogsBody");
            body.innerHTML = `<tr><td colspan="5" class="text-center text-muted py-4">Fetching reviews...</td></tr>`;

            fetch("/feedback/list")
            .then(res => res.json())
            .then(data => {
                body.innerHTML = "";
                if (data.length === 0) {
                    body.innerHTML = `<tr><td colspan="5" class="text-center text-muted py-5">No feedback log entries found.</td></tr>`;
                    return;
                }
                data.forEach(f => {
                    const stars = "⭐".repeat(f.rating);
                    const readClass = f.read ? "text-muted text-decoration-line-through" : "fw-bold text-dark";
                    
                    const tr = document.createElement("tr");
                    tr.style.background = f.read ? "#f8fafc" : "#fff";
                    
                    tr.innerHTML = `
                        <td class="${readClass}">${f.name}</td>
                        <td class="small text-secondary">${f.component || 'General'}</td>
                        <td>${stars} <span class="small font-monospace">(${f.rating}/5)</span></td>
                        <td class="text-secondary small" style="max-width: 320px;">${f.feedback}</td>
                        <td class="text-end">
                            <div class="d-inline-flex gap-2">
                                <button onclick="adminToggleFeedbackRead(${f.id}, ${!f.read})" class="btn btn-sm btn-light border" style="border-radius:6px;">
                                    ${f.read ? 'Mark Unread' : 'Mark Read'}
                                </button>
                                <button onclick="adminDeleteFeedback(${f.id})" class="btn btn-sm btn-outline-danger" style="border-radius:6px;">🗑️</button>
                            </div>
                        </td>
                    `;
                    body.appendChild(tr);
                });
            })
            .catch(() => {
                body.innerHTML = `<tr><td colspan="5" class="text-center text-danger py-4">Error loading review list.</td></tr>`;
            });
        }

        // Search Complaints
        function filterAdminGrievances() {
            const query = document.getElementById("adminComplaintSearch").value.toLowerCase();
            const statusFilter = document.getElementById("adminStatusFilter").value;
            const rows = document.querySelectorAll(".admin-complaint-row");

            rows.forEach(row => {
                const status = row.getAttribute("data-status");
                const searchData = row.getAttribute("data-search").toLowerCase();
                
                const matchesStatus = (statusFilter === 'all' || status === statusFilter);
                const matchesQuery = searchData.includes(query);

                if (matchesStatus && matchesQuery) {
                    row.style.display = "";
                } else {
                    row.style.display = "none";
                }
            });
        }

        // Search Users
        function filterAdminUsers() {
            const query = document.getElementById("adminUserSearch").value.toLowerCase();
            const rows = document.querySelectorAll(".admin-user-row");

            rows.forEach(row => {
                const searchData = row.getAttribute("data-search").toLowerCase();
                if (searchData.includes(query)) {
                    row.style.display = "";
                } else {
                    row.style.display = "none";
                }
            });
        }
    </script>

    <!-- Bootstrap & Custom Script -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="/js/main.js"></script>
</body>
</html>
