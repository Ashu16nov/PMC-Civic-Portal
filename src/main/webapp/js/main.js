/**
 * Online Complaint Management System - Premium JS Interactions
 * Form switches, custom client-side validation, AJAX modules, Chart.js integrations
 */

document.addEventListener("DOMContentLoaded", () => {
    // ----------------------------------------------------
    // 1. Auth Page Panel Transitions
    // ----------------------------------------------------
    const loginWrapper = document.getElementById("loginWrapper");
    if (loginWrapper) {
        window.routeToPanel = (panelId, headingText, descText) => {
            // Hide all panels
            document.querySelectorAll(".auth-panel").forEach(p => p.classList.remove("active"));
            
            // Show requested panel
            const targetPanel = document.getElementById(panelId);
            if (targetPanel) {
                targetPanel.classList.add("active");
            }

            // Update banner text
            const bannerHeading = document.getElementById("bannerHeading");
            const bannerDesc = document.getElementById("bannerDesc");
            if (bannerHeading && bannerDesc) {
                bannerHeading.innerText = headingText;
                bannerDesc.innerText = descText;
            }
        };

        // Switch to Admin Login Mode
        let isAdminMode = false;
        const toggleAdminLink = document.getElementById("toggleAdminMode");
        const loginHeader = document.getElementById("loginHeader");
        const loginUserField = document.getElementById("loginUser");
        if (toggleAdminLink && loginHeader && loginUserField) {
            toggleAdminLink.addEventListener("click", (e) => {
                e.preventDefault();
                isAdminMode = !isAdminMode;
                if (isAdminMode) {
                    loginHeader.innerText = "Admin Security Login";
                    loginHeader.style.color = "#ef4444";
                    loginUserField.placeholder = "e.g. admin";
                    toggleAdminLink.innerText = "Switch to Citizen Access";
                } else {
                    loginHeader.innerText = "Citizen Portal Login";
                    loginHeader.style.color = "#0d47a1";
                    loginUserField.placeholder = "e.g. Ashu";
                    toggleAdminLink.innerText = "Switch to Admin Command";
                }
            });
        }
    }

    // ----------------------------------------------------
    // 2. Client Side Validations & OTP Password Recoveries
    // ----------------------------------------------------
    // Signup Client Side Verification
    const signupForm = document.getElementById("signupFormSubmit");
    if (signupForm) {
        signupForm.addEventListener("submit", (e) => {
            let isValid = true;
            const name = document.getElementById("signupName").value.trim();
            const username = document.getElementById("signupUsername").value.trim();
            const email = document.getElementById("signupEmail").value.trim();
            const phone = document.getElementById("signupPhone").value.trim();
            const password = document.getElementById("signupPass").value;
            const confirm = document.getElementById("signupConfirm").value;

            // Clear previous errors
            document.querySelectorAll(".error-msg").forEach(el => el.innerText = "");

            if (!name.match(/^[a-zA-Z\s]+$/)) {
                document.getElementById("errName").innerText = "Only letters and spaces allowed";
                isValid = false;
            }
            if (!username.match(/^[a-zA-Z0-9._]+$/)) {
                document.getElementById("errUser").innerText = "Letters, digits, dots and underscores only";
                isValid = false;
            }
            if (!email.match(/^[^\s@]+@[^\s@]+\.[^\s@]+$/)) {
                document.getElementById("errEmail").innerText = "Enter a valid email address";
                isValid = false;
            }
            if (!phone.match(/^\d{10}$/)) {
                document.getElementById("errPhone").innerText = "Enter exactly 10 digits";
                isValid = false;
            }
            if (password.length < 6) {
                document.getElementById("errPass").innerText = "Password must be at least 6 characters";
                isValid = false;
            }
            if (password !== confirm) {
                document.getElementById("errConfirm").innerText = "Passwords do not match";
                isValid = false;
            }

            if (!isValid) {
                e.preventDefault();
            }
        });
    }

    // Password Recovery AJAX Workflow
    let recoveryEmail = "";
    window.handleSendOtp = () => {
        const email = document.getElementById("forgotEmail").value.trim();
        const errForgot = document.getElementById("errForgotEmail");
        if (errForgot) errForgot.innerText = "";

        if (!email.match(/^[^\s@]+@[^\s@]+\.[^\s@]+$/)) {
            if (errForgot) errForgot.innerText = "Enter a valid email address";
            return;
        }

        recoveryEmail = email;
        const btn = document.getElementById("btnForgotOtp");
        if (btn) btn.innerText = "Sending OTP...";

        fetch("/auth/forgot-pass", {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify({ email: email })
        })
        .then(res => res.json())
        .then(data => {
            if (btn) btn.innerText = "Send OTP";
            if (data.success) {
                routeToPanel("otpPanel", "Two-Step Verification", "Enter the 6-digit verification code sent to your email.");
            } else {
                if (errForgot) errForgot.innerText = data.error || "Failed to process request.";
            }
        })
        .catch(err => {
            if (btn) btn.innerText = "Send OTP";
            if (errForgot) errForgot.innerText = "System error occurred. Please try again.";
        });
    };

    window.handleVerifyOtp = () => {
        const otp = document.getElementById("otpCode").value.trim();
        const errOtp = document.getElementById("errOtpCode");
        if (errOtp) errOtp.innerText = "";

        if (!otp.match(/^\d{6}$/)) {
            if (errOtp) errOtp.innerText = "Must be exactly 6 digits";
            return;
        }

        const btn = document.getElementById("btnVerifyOtp");
        if (btn) btn.innerText = "Verifying...";

        fetch("/auth/verify-otp", {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify({ email: recoveryEmail, otp: otp })
        })
        .then(res => res.json())
        .then(data => {
            if (btn) btn.innerText = "Verify OTP";
            if (data.success) {
                routeToPanel("resetPanel", "Establish Security", "Set a strong password to complete account recovery.");
            } else {
                if (errOtp) errOtp.innerText = data.error || "Incorrect OTP code.";
            }
        })
        .catch(() => {
            if (btn) btn.innerText = "Verify OTP";
            if (errOtp) errOtp.innerText = "Network failure. Retry.";
        });
    };

    window.handleResetPass = () => {
        const newPass = document.getElementById("resetNew").value;
        const confirmPass = document.getElementById("resetConfirm").value;
        const errNew = document.getElementById("errResetNew");
        const errConf = document.getElementById("errResetConfirm");

        if (errNew) errNew.innerText = "";
        if (errConf) errConf.innerText = "";

        let isValid = true;
        let passRegex = /^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&.])[A-Za-z\d@$!%*?&.]{8,}$/;
        if (!newPass.match(passRegex)) {
            if (errNew) errNew.innerText = "Min 8 chars, 1 uppercase, 1 lowercase, 1 number, 1 special char";
            isValid = false;
        }
        if (newPass !== confirmPass) {
            if (errConf) errConf.innerText = "Passwords do not match";
            isValid = false;
        }

        if (!isValid) return;

        const btn = document.getElementById("btnResetPass");
        if (btn) btn.innerText = "Updating...";

        fetch("/auth/reset-pass", {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify({ email: recoveryEmail, newPassword: newPass })
        })
        .then(res => res.json())
        .then(data => {
            if (btn) btn.innerText = "Update Password";
            if (data.success) {
                alert("Credentials updated successfully!");
                routeToPanel("loginPanel", "Secure Access Portal", "Manage your reports and track civic resolutions in real-time.");
            } else {
                if (errNew) errNew.innerText = data.error || "Failed to reset password.";
            }
        })
        .catch(() => {
            if (btn) btn.innerText = "Update Password";
            if (errNew) errNew.innerText = "Error executing update.";
        });
    };

    // ----------------------------------------------------
    // 3. Citizen & Admin Dashboard Modals & AJax Actions
    // ----------------------------------------------------
    // View Complaint Details in Modal
    window.viewComplaintDetails = (complaintId) => {
        fetch(`/complaints/details/${complaintId}`)
        .then(res => {
            if (!res.ok) throw new Error("Grievance not found");
            return res.json();
        })
        .then(data => {
            // Fill details modal fields
            document.getElementById("modalTicketId").innerText = data.complaintId;
            document.getElementById("modalCitizen").innerText = data.userName;
            document.getElementById("modalTitle").innerText = data.title;
            document.getElementById("modalCategory").innerText = data.category;
            document.getElementById("modalStatus").innerText = data.status;
            document.getElementById("modalArea").innerText = `${data.district} | Ward ${data.ward}`;
            document.getElementById("modalLoc").innerText = data.location;
            document.getElementById("modalDesc").innerText = data.description;
            document.getElementById("modalDate").innerText = data.createdAt.replace('T', ' ').substring(0, 19);
            
            // Image Attachment
            const imgContainer = document.getElementById("modalImageContainer");
            if (imgContainer) {
                if (data.imagePath) {
                    imgContainer.innerHTML = `<img src="/uploads/${data.imagePath}" alt="Attachment" style="max-width:100%; border-radius:12px; max-height: 250px; object-fit: contain;" />`;
                } else {
                    imgContainer.innerHTML = `<span style="font-size:13px; color:#94a3b8;">No document or photo attached</span>`;
                }
            }

            // Status pills styling in modal
            const stBadge = document.getElementById("modalStatus");
            if (stBadge) {
                stBadge.className = "badge-status " + data.status.toLowerCase().replace(" ", "");
            }

            // Admin Remark text field/display
            const remarkDisplay = document.getElementById("modalRemarksText");
            if (remarkDisplay) {
                remarkDisplay.innerText = data.adminNote || "Pending review";
            }

            // Admin note textarea (only present in admin view)
            const noteInput = document.getElementById("adminNoteTextarea");
            if (noteInput) {
                noteInput.value = data.adminNote || "";
            }

            // Display the modal
            const modal = document.getElementById("detailsModalOverlay");
            if (modal) {
                modal.classList.add("active");
            }
        })
        .catch(err => {
            alert("Error loading ticket: " + err.message);
        });
    };

    window.closeDetailsModal = () => {
        const modal = document.getElementById("detailsModalOverlay");
        if (modal) {
            modal.classList.remove("active");
        }
    };

    // Admin: Save Admin Note Remark
    window.saveAdminNoteRemark = () => {
        const ticketId = document.getElementById("modalTicketId").innerText;
        const textarea = document.getElementById("adminNoteTextarea");
        if (!textarea) return;
        const note = textarea.value.trim();

        fetch(`/complaints/update/${ticketId}`, {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify({ adminNote: note })
        })
        .then(res => res.json())
        .then(data => {
            if (data.success) {
                alert("Administrative remark saved successfully!");
                location.reload();
            } else {
                alert("Failed to save remark: " + data.error);
            }
        })
        .catch(() => alert("Error updating database."));
    };

    // Admin: Update Status Trigger (Resolving, Rejecting, In Progress)
    window.adminUpdateStatus = (ticketId, status) => {
        let note = "";
        if (status === "Rejected") {
            note = prompt("REJECTION CONSOLE: Enter reason for rejecting this grievance:");
            if (note === null) return; // cancelled
            if (note.trim() === "") {
                alert("Rejection reason is mandatory!");
                return;
            }
        }

        fetch(`/complaints/update/${ticketId}`, {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify({ status: status, adminNote: note })
        })
        .then(res => res.json())
        .then(data => {
            if (data.success) {
                alert(`Ticket status updated to ${status}`);
                location.reload();
            } else {
                alert("Failed to update status: " + data.error);
            }
        })
        .catch(() => alert("Network error. Could not execute."));
    };

    // Admin: Edit Complaint Title Override
    window.adminEditTitle = (ticketId) => {
        const newTitle = prompt("Enter new title for this grievance:");
        if (!newTitle) return;

        fetch(`/complaints/update/${ticketId}`, {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify({ title: newTitle })
        })
        .then(res => res.json())
        .then(data => {
            if (data.success) {
                alert("Ticket modified successfully.");
                location.reload();
            } else {
                alert("Error: " + data.error);
            }
        })
        .catch(() => alert("Action failed."));
    };

    // Delete Complaint
    window.deleteComplaintRecord = (ticketId) => {
        if (!confirm("Are you sure you want to permanently delete this grievance record?")) return;

        fetch(`/complaints/delete/${ticketId}`, {
            method: "POST"
        })
        .then(res => res.json())
        .then(data => {
            if (data.success) {
                alert("Ticket successfully removed.");
                location.reload();
            } else {
                alert("Deletion error: " + data.error);
            }
        })
        .catch(() => alert("Network error during deletion."));
    };

    // Purge Database (Admin)
    window.purgeAllGrievances = () => {
        if (!confirm("⚠️ CAUTION: Permanently erase ALL grievance records from the database? This cannot be undone.")) return;

        fetch("/complaints/purge", { method: "POST" })
        .then(res => res.json())
        .then(data => {
            if (data.success) {
                alert("Grievances database wiped clean!");
                location.reload();
            } else {
                alert("Error: " + data.error);
            }
        });
    };

    // ----------------------------------------------------
    // 4. Admin Management: Citizen Block & Reset Creds
    // ----------------------------------------------------
    window.toggleBlockCitizen = (userId) => {
        fetch(`/users/block/${userId}`, { method: "POST" })
        .then(res => res.json())
        .then(data => {
            if (data.success) {
                alert(data.message);
                location.reload();
            } else {
                alert("Operation failed: " + data.error);
            }
        })
        .catch(() => alert("Error communicating with authentication server."));
    };

    window.resetCitizenPassword = (userId) => {
        const newPass = prompt("Enter new password for this citizen (min 6 characters):");
        if (!newPass) return;
        if (newPass.length < 6) {
            alert("Password must be at least 6 characters!");
            return;
        }

        fetch(`/users/reset-pass/${userId}`, {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify({ newPassword: newPass })
        })
        .then(res => res.json())
        .then(data => {
            if (data.success) {
                alert(data.message);
            } else {
                alert("Failed: " + data.error);
            }
        })
        .catch(() => alert("Server error."));
    };

    // ----------------------------------------------------
    // 5. Citizen Feedback Submission Panel
    // ----------------------------------------------------
    window.submitFeedback = () => {
        const rating = document.getElementById("feedRating")?.value || 5;
        const comment = document.getElementById("feedText")?.value.trim();
        const component = document.getElementById("feedComponent")?.value || "General Portal";
        const author = document.getElementById("feedAuthor")?.value.trim() || "Anonymous Citizen";

        if (!comment) {
            alert("Please type a message before submitting.");
            return;
        }

        const btn = document.getElementById("btnFeedSubmit");
        if (btn) btn.innerText = "Submitting...";

        fetch("/feedback/create", {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify({
                name: author,
                rating: parseInt(rating),
                feedback: comment,
                component: component
            })
        })
        .then(res => res.json())
        .then(data => {
            if (btn) btn.innerText = "Submit Review";
            if (data.success) {
                alert("Thank you for your valuable feedback!");
                if (document.getElementById("feedText")) {
                    document.getElementById("feedText").value = "";
                }
            } else {
                alert("Error: " + data.error);
            }
        })
        .catch(() => {
            if (btn) btn.innerText = "Submit Review";
            alert("Failed to submit feedback.");
        });
    };

    // Feedback Management (Admin)
    window.adminToggleFeedbackRead = (feedId, isRead) => {
        fetch(`/feedback/update/${feedId}`, {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify({ isRead: isRead })
        })
        .then(res => res.json())
        .then(data => {
            if (data.success) {
                location.reload();
            }
        });
    };

    window.adminDeleteFeedback = (feedId) => {
        if (!confirm("Delete this review log?")) return;
        fetch(`/feedback/delete/${feedId}`, { method: "POST" })
        .then(res => res.json())
        .then(data => {
            if (data.success) {
                location.reload();
            }
        });
    };

    window.adminPurgeFeedbacks = () => {
        if (!confirm("Erase all feedback history logs?")) return;
        fetch("/feedback/purge", { method: "POST" })
        .then(res => res.json())
        .then(data => {
            if (data.success) {
                location.reload();
            }
        });
    };

    // ----------------------------------------------------
    // 6. Analytics Charts (Chart.js Integration)
    // ----------------------------------------------------
    const pieCanvas = document.getElementById("analyticsPieChart");
    const barCanvas = document.getElementById("analyticsBarChart");
    if (pieCanvas || barCanvas) {
        fetch("/stats")
        .then(res => res.json())
        .then(data => {
            // Draw Pie Chart
            if (pieCanvas) {
                new Chart(pieCanvas, {
                    type: "pie",
                    data: {
                        labels: ["Pending", "In Progress", "Resolved", "Closed", "Rejected"],
                        datasets: [{
                            data: [data.pending, data.progress, data.resolved, data.closed, data.rejected],
                            backgroundColor: ["#f59e0b", "#3b82f6", "#10b981", "#64748b", "#ef4444"],
                            borderWidth: 2,
                            borderColor: "#ffffff"
                        }]
                    },
                    options: {
                        responsive: true,
                        plugins: {
                            legend: { position: "bottom" }
                        }
                    }
                });
            }

            // Draw Bar Chart
            if (barCanvas) {
                new Chart(barCanvas, {
                    type: "bar",
                    data: {
                        labels: ["Pending", "In Progress", "Resolved", "Closed", "Rejected"],
                        datasets: [{
                            label: "Total Grievances By Status",
                            data: [data.pending, data.progress, data.resolved, data.closed, data.rejected],
                            backgroundColor: ["rgba(245, 158, 11, 0.75)", "rgba(59, 130, 246, 0.75)", "rgba(16, 185, 129, 0.75)", "rgba(100, 116, 139, 0.75)", "rgba(239, 68, 68, 0.75)"],
                            borderColor: ["#d97706", "#2563eb", "#059669", "#475569", "#dc2626"],
                            borderWidth: 1.5
                        }]
                    },
                    options: {
                        responsive: true,
                        scales: {
                            y: { beginAtZero: true, ticks: { stepSize: 1 } }
                        }
                    }
                });
            }
        })
        .catch(err => console.error("Could not render analytics charts: ", err));
    }
});
