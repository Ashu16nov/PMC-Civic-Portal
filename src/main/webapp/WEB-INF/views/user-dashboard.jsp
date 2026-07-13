<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Citizen Workspace - Patna Municipal Corporation</title>
    
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Custom Style -->
    <link rel="stylesheet" href="/css/style.css">
    
    <style>
        .filter-btn-group button {
            border: none;
            padding: 8px 24px;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 700;
            background: transparent;
            color: var(--primary-light);
            transition: all 0.25s ease;
        }
        .filter-btn-group button.active {
            background-color: #e0f2fe;
            color: var(--primary-deep);
        }
    </style>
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
            <li><a href="/user/dashboard" class="active">Dashboard</a></li>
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
                <h4>${user.name}</h4>
                <p>Citizen Account</p>
            </div>
            
            <ul class="sidebar-menu">
                <li>
                    <a href="/user/dashboard" class="active">
                        <span>📊</span> Overview Workspace
                    </a>
                </li>
                <li>
                    <a href="/user/register-complaint">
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
            
            <!-- Welcome Header -->
            <div class="d-flex justify-content-between align-items-center mb-4">
                <div>
                    <h2 class="fw-bold text-dark mb-1">My Grievance Workspace</h2>
                    <p class="text-secondary small">Monitor resolutions, download receipts, and manage filed tickets.</p>
                </div>
                <a href="/user/register-complaint" class="btn btn-primary px-4 fw-bold shadow-sm" style="border-radius:10px; background-color:var(--primary-deep); border:none;">Register Complaint</a>
            </div>

            <!-- Stats Counters -->
            <div class="stats-grid">
                <div class="stat-widget total">
                    <span class="stat-label">Total Filed</span>
                    <span class="stat-val">${totalCount}</span>
                </div>
                <div class="stat-widget pending">
                    <span class="stat-label">Pending Review</span>
                    <span class="stat-val">${pendingCount}</span>
                </div>
                <div class="stat-widget resolved">
                    <span class="stat-label">Resolved Tickets</span>
                    <span class="stat-val">${resolvedCount}</span>
                </div>
                <div class="stat-widget rejected">
                    <span class="stat-label">Refused/Rejected</span>
                    <span class="stat-val">${rejectedCount}</span>
                </div>
            </div>

            <!-- JSTL Alerts -->
            <c:if test="${not empty successMessage}">
                <div class="alert alert-success alert-dismissible fade show small mb-4" role="alert" style="border-radius: 12px;">
                    <strong>Success!</strong> ${successMessage}
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                </div>
            </c:if>

            <!-- Master Table Section -->
            <div class="table-container">
                <div class="table-header-panel">
                    <div class="table-title">
                        <h3>Registered Grievance History Ledger</h3>
                        <p>Showing your complaints (newest first)</p>
                    </div>

                    <!-- Search & Filters -->
                    <div class="d-flex gap-3 align-items-center">
                        <input type="text" id="citizenSearch" class="form-control" placeholder="Search ticket ID or category..." style="width:230px; border-radius:10px;" onkeyup="filterCitizenGrievances()">
                        
                        <div class="filter-btn-group" style="background:#f1f5f9; padding:5px; border-radius:10px;">
                            <button id="btnFilterAll" onclick="setCitizenFilter('all')" class="active">All</button>
                            <button id="btnFilterPending" onclick="setCitizenFilter('pending')">Pending</button>
                            <button id="btnFilterResolved" onclick="setCitizenFilter('resolved')">Resolved</button>
                            <button id="btnFilterRejected" onclick="setCitizenFilter('rejected')">Rejected</button>
                        </div>
                    </div>
                </div>

                <!-- Complaints Data Table -->
                <table class="ocms-table">
                    <thead>
                        <tr>
                            <th>Ticket ID</th>
                            <th>Grievance Summary</th>
                            <th>Filing Date</th>
                            <th>Status State</th>
                            <th class="text-end">Actions</th>
                        </tr>
                    </thead>
                    <tbody id="citizenTableBody">
                        <c:choose>
                            <c:when test="${not empty complaints}">
                                <c:forEach var="c" items="${complaints}">
                                    <tr class="complaint-row" data-status="${c.status}" data-id="${c.complaintId}">
                                        <td class="fw-bold" style="color:var(--primary-deep);">#${c.complaintId}</td>
                                        <td>
                                            <div class="fw-bold text-dark">${c.title}</div>
                                            <div class="text-secondary small font-monospace">${c.category}</div>
                                        </td>
                                        <td class="text-secondary small">
                                            <fmt:parseDate value="${c.createdAt}" pattern="yyyy-MM-dd'T'HH:mm" var="parsedDate" type="both"/>
                                            <fmt:formatDate value="${parsedDate}" pattern="yyyy-MM-dd HH:mm"/>
                                        </td>
                                        <td>
                                            <span class="badge-status ${c.status.toLowerCase().replace(' ', '')}">${c.status}</span>
                                        </td>
                                        <td class="text-end">
                                            <div class="d-inline-flex gap-2">
                                                <button onclick="viewComplaintDetails('${c.complaintId}')" class="btn btn-sm btn-light border" style="border-radius:6px;" title="View Details">👁️ Details</button>
                                                <a href="/complaints/receipt/${c.complaintId}" class="btn btn-sm btn-light border" style="border-radius:6px;" title="Download Receipt">📄 Receipt</a>
                                                <c:if test="${c.status eq 'Pending'}">
                                                    <button onclick="deleteComplaintRecord('${c.complaintId}')" class="btn btn-sm btn-outline-danger" style="border-radius:6px;" title="Delete Ticket">🗑️ Delete</button>
                                                </c:if>
                                            </div>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <tr id="emptyRow">
                                    <td colspan="5" class="text-center py-5 text-secondary">
                                        <span style="font-size: 40px; display:block; opacity:0.3;">📭</span>
                                        <h5 class="fw-bold mt-2">No Grievances Lodged Yet</h5>
                                        <p class="small text-muted">Use the submit complaint form to file your first grievance request.</p>
                                    </td>
                                </tr>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>

        </main>
    </div>

    <!-- ==========================================================================
       Bootstrap Details Modal Dialog Overlay
       ========================================================================== */ -->
    <div class="modal-overlay" id="detailsModalOverlay">
        <div class="modal-card">
            <div class="modal-header">
                <h3 class="fw-bold m-0">Grievance Ticket: <span id="modalTicketId" class="text-primary font-monospace">CMPxxxxx</span></h3>
                <button class="modal-close" onclick="closeDetailsModal()">×</button>
            </div>
            <div class="modal-body">
                <div class="row g-4">
                    <div class="col-md-6">
                        <label class="small text-muted uppercase fw-bold" style="letter-spacing:0.5px;">Filed By</label>
                        <div class="fw-bold text-dark mt-1" id="modalCitizen">Anonymous</div>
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
                        <label class="small text-muted uppercase fw-bold" style="letter-spacing:0.5px;">Area & Location Location Details</label>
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

                    <div class="col-12 border-top pt-3" style="background:#f8fafc; padding: 15px; border-radius: 12px;">
                        <label class="small text-muted uppercase fw-bold" style="letter-spacing:0.5px;">PMC Administrative Remarks</label>
                        <div class="fw-bold text-success mt-1" id="modalRemarksText" style="font-size:13.5px;">Pending official review.</div>
                    </div>
                </div>
            </div>
            <div class="modal-footer">
                <button onclick="closeDetailsModal()" class="btn btn-secondary px-4 fw-bold" style="border-radius:8px;">Close Window</button>
            </div>
        </div>
    </div>

    <!-- Interactive Search and Filters JS Modules -->
    <script>
        let currentFilter = 'all';

        function setCitizenFilter(status) {
            currentFilter = status;
            
            // Toggle Active Button Styles
            document.querySelectorAll(".filter-btn-group button").forEach(btn => btn.classList.remove("active"));
            if (status === 'all') document.getElementById("btnFilterAll").classList.add("active");
            if (status === 'pending') document.getElementById("btnFilterPending").classList.add("active");
            if (status === 'resolved') document.getElementById("btnFilterResolved").classList.add("active");
            if (status === 'rejected') document.getElementById("btnFilterRejected").classList.add("active");

            filterCitizenGrievances();
        }

        function filterCitizenGrievances() {
            const searchQuery = document.getElementById("citizenSearch").value.trim().toLowerCase();
            const rows = document.querySelectorAll(".complaint-row");
            let visibleCount = 0;

            rows.forEach(row => {
                const status = row.getAttribute("data-status");
                const ticketId = row.getAttribute("data-id").toLowerCase();
                const textContent = row.innerText.toLowerCase();

                let matchesFilter = false;
                if (currentFilter === 'all') {
                    matchesFilter = true;
                } else if (currentFilter === 'pending') {
                    matchesFilter = (status === 'Pending' || status === 'In Progress');
                } else if (currentFilter === 'resolved') {
                    matchesFilter = (status === 'Resolved' || status === 'Closed');
                } else if (currentFilter === 'rejected') {
                    matchesFilter = (status === 'Rejected');
                }

                const matchesSearch = ticketId.includes(searchQuery) || textContent.includes(searchQuery);

                if (matchesFilter && matchesSearch) {
                    row.style.display = "";
                    visibleCount++;
                } else {
                    row.style.display = "none";
                }
            });

            // Handle empty rows dynamically
            const tableBody = document.getElementById("citizenTableBody");
            const existingEmptyRow = document.getElementById("dynamicEmptyRow");
            if (visibleCount === 0) {
                if (!existingEmptyRow) {
                    const tr = document.createElement("tr");
                    tr.id = "dynamicEmptyRow";
                    tr.innerHTML = `<td colspan="5" class="text-center py-5 text-secondary">
                        <span style="font-size: 30px; display:block; opacity:0.3;">🔍</span>
                        <h6 class="fw-bold mt-2">No matching complaints found</h6>
                    </td>`;
                    tableBody.appendChild(tr);
                }
            } else {
                if (existingEmptyRow) {
                    existingEmptyRow.remove();
                }
            }
        }
    </script>

    <!-- Bootstrap & Main Script -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="/js/main.js"></script>
</body>
</html>
