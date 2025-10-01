<style>
    /* nav bar border remove */
    .top-navbar,
    .sidebar,
    .content-area,
    .card,
    .table {
        border: none !important;
        box-shadow: none !important;
    }
    /* Remove the horizontal line below the logo */
    .sidebar-brand {
        border-bottom: none !important;
    }
</style>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <link rel="icon" href="${pageContext.request.contextPath}/images/index/favicon.png" sizes="16x16" type="image/png">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Reminder History</title>

    <!-- Bootstrap -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <!-- Custom CSS -->
    <link rel="stylesheet" href="../css/assistant.css">
</head>
<body>
<!-- Sidebar -->
<div class="sidebar" id="sidebar">
    <a href="#" class="sidebar-brand">
        <img src="../images/index/favicon.jpg" alt="HireZa Logo">
        <span class="brand-text">HireZa</span>
    </a>

    <ul class="sidebar-nav">
        <li class="nav-header">Dashboard</li>
        <li class="nav-item">
            <a href="Dashboard.jsp" class="nav-link">
                <i class="fas fa-tachometer-alt"></i>
                <span class="nav-text">Overview</span>
            </a>
        </li>

        <li class="nav-header">Job Post Management</li>
        <li class="nav-item">
            <a href="Pending-job-posts.jsp" class="nav-link">
                <i class="fas fa-clock"></i>
                <span class="nav-text">Pending Posts</span>
            </a>
        </li>
        <li class="nav-item">
            <a href="Approved-job-posts.jsp" class="nav-link">
                <i class="fas fa-check-circle"></i>
                <span class="nav-text">Approved Posts</span>
            </a>
        </li>
        <li class="nav-item">
            <a href="Rejected-job-posts.jsp" class="nav-link">
                <i class="fas fa-times-circle"></i>
                <span class="nav-text">Rejected Posts</span>
            </a>
        </li>

        <li class="nav-header">Communication</li>
        <li class="nav-item">
            <a href="Reminder-history.jsp" class="nav-link active">
                <i class="fas fa-history"></i>
                <span class="nav-text">Reminder History</span>
            </a>
        </li>

        <li class="nav-header">Data Management</li>
        <li class="nav-item">
            <a href="Maintenance.jsp" class="nav-link">
                <i class="fas fa-database"></i>
                <span class="nav-text">Data Maintenance</span>
            </a>
        </li>

        <li class="nav-header">Settings</li>
        <li class="nav-item">
            <a href="Settings.jsp" class="nav-link">
                <i class="fas fa-cog"></i>
                <span class="nav-text">Settings</span>
            </a>
        </li>
    </ul>
</div>

<!-- Main Content -->
<div class="main-content" id="mainContent">
    <!-- Top Navbar -->
    <div class="top-navbar">
        <div class="navbar-left">
            <button class="sidebar-toggle" id="sidebarToggle">
                <i class="fas fa-bars"></i>
            </button>
            <h1 class="page-title" id="pageTitle">Reminder History</h1>
        </div>
        <div class="navbar-right">
            <div class="admin-profile" id="adminProfile">
                <div class="d-flex align-items-center">
                    <div class="profile-avatar">AA</div>
                    <div class="profile-info me-3">
                        <h6>Admin Assistant</h6>
                        <small>Job Post Manager</small>
                    </div>
                    <i class="fas fa-chevron-down profile-chevron" id="profileChevron"></i>
                </div>

                <!-- Dropdown Menu -->
                <div class="profile-dropdown" id="profileDropdown">
                    <div class="dropdown-header">
                        <h6>Admin Assistant</h6>
                        <small>assistant@hireza.com</small>
                    </div>
                    <div class="dropdown-menu-custom">
                        <a href="Settings.jsp" class="dropdown-item-custom">
                            <i class="fas fa-cog"></i>
                            Settings
                        </a>
                        <div class="dropdown-divider-custom"></div>
                        <button class="dropdown-item-custom logout-item" onclick="handleLogout()">
                            <i class="fas fa-sign-out-alt"></i>
                            Logout
                        </button>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Content Area -->
    <div class="content-area">
        <!-- Header Section -->
        <div class="welcome-section">
            <h2><i class="fas fa-history me-2"></i>Reminder History</h2>
            <p>View all sent reminders and their delivery status. Track communication history with employers and recruiters.</p>
        </div>

        <!-- Statistics Cards -->
        <div class="row mb-4">
            <div class="col-md-3">
                <div class="card">
                    <div class="card-body text-center">
                        <div class="stats-icon mb-3">
                            <i class="fas fa-paper-plane text-primary"></i>
                        </div>
                        <h3 class="text-primary mb-1" id="totalReminders">0</h3>
                        <p class="text-muted mb-0">Total Reminders</p>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card">
                    <div class="card-body text-center">
                        <div class="stats-icon mb-3">
                            <i class="fas fa-check-circle text-success"></i>
                        </div>
                        <h3 class="text-success mb-1" id="deliveredReminders">0</h3>
                        <p class="text-muted mb-0">Delivered</p>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card">
                    <div class="card-body text-center">
                        <div class="stats-icon mb-3">
                            <i class="fas fa-clock text-warning"></i>
                        </div>
                        <h3 class="text-warning mb-1" id="pendingReminders">0</h3>
                        <p class="text-muted mb-0">Pending</p>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card">
                    <div class="card-body text-center">
                        <div class="stats-icon mb-3">
                            <i class="fas fa-times-circle text-danger"></i>
                        </div>
                        <h3 class="text-danger mb-1" id="failedReminders">0</h3>
                        <p class="text-muted mb-0">Failed</p>
                    </div>
                </div>
            </div>
        </div>

        <!-- Filters and Search -->
        <div class="card mb-4">
            <div class="card-body">
                <div class="row">
                    <div class="col-md-3">
                        <label for="statusFilter" class="form-label">Status</label>
                        <select class="form-select" id="statusFilter" onchange="filterReminders()">
                            <option value="">All Status</option>
                            <option value="delivered">Delivered</option>
                            <option value="pending">Pending</option>
                            <option value="failed">Failed</option>
                        </select>
                    </div>
                    <div class="col-md-3">
                        <label for="typeFilter" class="form-label">Reminder Type</label>
                        <select class="form-select" id="typeFilter" onchange="filterReminders()">
                            <option value="">All Types</option>
                            <option value="follow-up">Follow-up</option>
                            <option value="deadline">Deadline</option>
                            <option value="completion">Completion</option>
                            <option value="verification">Verification</option>
                        </select>
                    </div>
                    <div class="col-md-3">
                        <label for="dateFilter" class="form-label">Date Range</label>
                        <select class="form-select" id="dateFilter" onchange="filterReminders()">
                            <option value="">All Time</option>
                            <option value="today">Today</option>
                            <option value="week">This Week</option>
                            <option value="month">This Month</option>
                            <option value="quarter">Last 3 Months</option>
                        </select>
                    </div>
                    <div class="col-md-3">
                        <label for="searchInput" class="form-label">Search</label>
                        <div class="input-group">
                            <input type="text" class="form-control" id="searchInput" placeholder="Search recipients..." onkeyup="searchReminders()">
                            <button class="btn btn-outline-secondary" type="button" onclick="clearSearch()">
                                <i class="fas fa-times"></i>
                            </button>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Reminder History Table -->
        <div class="card">
            <div class="card-header d-flex justify-content-between align-items-center">
                <h5 class="mb-0"><i class="fas fa-list me-2"></i>Reminder History</h5>
                <div class="d-flex gap-2">
                    <button class="btn btn-outline-secondary btn-sm" onclick="exportHistory()">
                        <i class="fas fa-download me-1"></i>Export
                    </button>
                    <button class="btn btn-primary btn-sm" onclick="refreshHistory()">
                        <i class="fas fa-refresh me-1"></i>Refresh
                    </button>
                </div>
            </div>
            <div class="card-body p-0">
                <div class="table-container">
                    <table class="table mb-0" id="reminderHistoryTable">
                        <thead>
                        <tr>
                            <th>Date & Time</th>
                            <th>Recipient</th>
                            <th>Type</th>
                            <th>Subject</th>
                            <th>Status</th>
                            <th>Response</th>
                            <th>Actions</th>
                        </tr>
                        </thead>
                        <tbody id="reminderHistoryBody">
                        <!-- Sample Data -->
                        <tr>
                            <td>
                                <div class="fw-bold">2025-08-24</div>
                                <small class="text-muted">10:30 AM</small>
                            </td>
                            <td>
                                <div class="fw-bold">TechCorp Ltd</div>
                                <small class="text-muted">hr@techcorp.com</small>
                            </td>
                            <td><span class="badge bg-info">Follow-up</span></td>
                            <td>
                                <div class="fw-bold">Job Post Completion Required</div>
                                <small class="text-muted">Senior Java Developer Position</small>
                            </td>
                            <td><span class="status-badge active">Delivered</span></td>
                            <td>
                                <span class="badge bg-success">
                                    <i class="fas fa-reply me-1"></i>Responded
                                </span>
                            </td>
                            <td>
                                <button class="btn btn-sm btn-outline-secondary me-1" onclick="viewReminderDetails(1)" title="View Details">
                                    <i class="fas fa-eye"></i>
                                </button>
                                <button class="btn btn-sm btn-outline-primary" onclick="resendReminder(1)" title="Resend">
                                    <i class="fas fa-redo"></i>
                                </button>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <div class="fw-bold">2025-08-23</div>
                                <small class="text-muted">02:15 PM</small>
                            </td>
                            <td>
                                <div class="fw-bold">Creative Solutions</div>
                                <small class="text-muted">contact@creativesolutions.com</small>
                            </td>
                            <td><span class="badge bg-warning">Deadline</span></td>
                            <td>
                                <div class="fw-bold">Job Post Deadline Approaching</div>
                                <small class="text-muted">Marketing Manager Position</small>
                            </td>
                            <td><span class="status-badge pending">Pending</span></td>
                            <td>
                                <span class="badge bg-secondary">
                                    <i class="fas fa-clock me-1"></i>No Response
                                </span>
                            </td>
                            <td>
                                <button class="btn btn-sm btn-outline-secondary me-1" onclick="viewReminderDetails(2)" title="View Details">
                                    <i class="fas fa-eye"></i>
                                </button>
                                <button class="btn btn-sm btn-outline-primary" onclick="resendReminder(2)" title="Resend">
                                    <i class="fas fa-redo"></i>
                                </button>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <div class="fw-bold">2025-08-23</div>
                                <small class="text-muted">09:45 AM</small>
                            </td>
                            <td>
                                <div class="fw-bold">Digital Agency</div>
                                <small class="text-muted">jobs@digitalagency.com</small>
                            </td>
                            <td><span class="badge bg-success">Completion</span></td>
                            <td>
                                <div class="fw-bold">Job Post Successfully Approved</div>
                                <small class="text-muted">Frontend Developer Position</small>
                            </td>
                            <td><span class="status-badge active">Delivered</span></td>
                            <td>
                                <span class="badge bg-primary">
                                    <i class="fas fa-thumbs-up me-1"></i>Acknowledged
                                </span>
                            </td>
                            <td>
                                <button class="btn btn-sm btn-outline-secondary me-1" onclick="viewReminderDetails(3)" title="View Details">
                                    <i class="fas fa-eye"></i>
                                </button>
                                <button class="btn btn-sm btn-outline-primary" onclick="resendReminder(3)" title="Resend">
                                    <i class="fas fa-redo"></i>
                                </button>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <div class="fw-bold">2025-08-22</div>
                                <small class="text-muted">04:20 PM</small>
                            </td>
                            <td>
                                <div class="fw-bold">ABC Company</div>
                                <small class="text-muted">hiring@abccompany.com</small>
                            </td>
                            <td><span class="badge bg-danger">Verification</span></td>
                            <td>
                                <div class="fw-bold">Job Post Information Required</div>
                                <small class="text-muted">Data Analyst Position</small>
                            </td>
                            <td><span class="status-badge inactive">Failed</span></td>
                            <td>
                                <span class="badge bg-danger">
                                    <i class="fas fa-exclamation-triangle me-1"></i>Bounced
                                </span>
                            </td>
                            <td>
                                <button class="btn btn-sm btn-outline-secondary me-1" onclick="viewReminderDetails(4)" title="View Details">
                                    <i class="fas fa-eye"></i>
                                </button>
                                <button class="btn btn-sm btn-outline-primary" onclick="resendReminder(4)" title="Resend">
                                    <i class="fas fa-redo"></i>
                                </button>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <div class="fw-bold">2025-08-22</div>
                                <small class="text-muted">11:30 AM</small>
                            </td>
                            <td>
                                <div class="fw-bold">Innovation Hub</div>
                                <small class="text-muted">careers@innovationhub.com</small>
                            </td>
                            <td><span class="badge bg-info">Follow-up</span></td>
                            <td>
                                <div class="fw-bold">Profile Completion Reminder</div>
                                <small class="text-muted">UI/UX Designer Position</small>
                            </td>
                            <td><span class="status-badge active">Delivered</span></td>
                            <td>
                                <span class="badge bg-warning">
                                    <i class="fas fa-clock me-1"></i>Pending
                                </span>
                            </td>
                            <td>
                                <button class="btn btn-sm btn-outline-secondary me-1" onclick="viewReminderDetails(5)" title="View Details">
                                    <i class="fas fa-eye"></i>
                                </button>
                                <button class="btn btn-sm btn-outline-primary" onclick="resendReminder(5)" title="Resend">
                                    <i class="fas fa-redo"></i>
                                </button>
                            </td>
                        </tr>
                        </tbody>
                    </table>
                </div>
            </div>
            <div class="card-footer">
                <div class="d-flex justify-content-between align-items-center">
                    <span class="text-muted">Showing 1 to 5 of 47 entries</span>
                    <nav>
                        <ul class="pagination pagination-sm mb-0">
                            <li class="page-item disabled">
                                <a class="page-link" href="#" tabindex="-1">Previous</a>
                            </li>
                            <li class="page-item active"><a class="page-link" href="#">1</a></li>
                            <li class="page-item"><a class="page-link" href="#">2</a></li>
                            <li class="page-item"><a class="page-link" href="#">3</a></li>
                            <li class="page-item">
                                <a class="page-link" href="#">Next</a>
                            </li>
                        </ul>
                    </nav>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Reminder Details Modal -->
<div class="modal fade" id="reminderDetailsModal" tabindex="-1">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title"><i class="fas fa-info-circle me-2"></i>Reminder Details</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body" id="reminderDetailsContent">
                <!-- Content will be loaded dynamically -->
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                <button type="button" class="btn btn-primary" onclick="resendFromModal()">
                    <i class="fas fa-redo me-1"></i>Resend Reminder
                </button>
            </div>
        </div>
    </div>
</div>

<!-- JavaScript -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/js/bootstrap.bundle.min.js"></script>
<script>
    document.addEventListener('DOMContentLoaded', () => {
        initializePage();
        setupSidebar();
        setupProfileDropdown();
        loadReminderStatistics();
        loadReminderHistory();
    });

    function initializePage() {
        setActiveNavigation();
        updatePageTitle();
    }

    function setupSidebar() {
        const sidebarToggle = document.getElementById('sidebarToggle');
        const sidebar = document.getElementById('sidebar');
        const mainContent = document.getElementById('mainContent');

        if (sidebarToggle) {
            sidebarToggle.addEventListener('click', () => {
                sidebar.classList.toggle('collapsed');
                mainContent.classList.toggle('expanded');
            });
        }
    }

    function setupProfileDropdown() {
        const adminProfile = document.getElementById('adminProfile');
        const profileDropdown = document.getElementById('profileDropdown');
        const profileChevron = document.getElementById('profileChevron');

        if (adminProfile && profileDropdown) {
            adminProfile.addEventListener('click', (e) => {
                e.stopPropagation();
                profileDropdown.classList.toggle('show');
                profileChevron.classList.toggle('rotated');
            });

            document.addEventListener('click', (e) => {
                if (!adminProfile.contains(e.target)) {
                    profileDropdown.classList.remove('show');
                    profileChevron.classList.remove('rotated');
                }
            });
        }
    }

    function loadReminderStatistics() {
        // Simulate loading statistics - Replace with actual AJAX call
        setTimeout(() => {
            document.getElementById('totalReminders').textContent = '47';
            document.getElementById('deliveredReminders').textContent = '35';
            document.getElementById('pendingReminders').textContent = '8';
            document.getElementById('failedReminders').textContent = '4';
        }, 1000);
    }

    function loadReminderHistory() {
        // This function would normally load data from the server
        console.log('Loading reminder history...');
    }

    function setActiveNavigation() {
        const currentPage = window.location.pathname.split('/').pop();
        const navLinks = document.querySelectorAll('.nav-link');

        navLinks.forEach(link => {
            link.classList.remove('active');
            if (link.getAttribute('href') === currentPage ||
                (currentPage === 'Reminder-history.jsp' && link.getAttribute('href') === 'Reminder-history.jsp')) {
                link.classList.add('active');
            }
        });
    }

    function updatePageTitle() {
        const pageTitle = document.getElementById('pageTitle');
        if (pageTitle) {
            pageTitle.textContent = 'Reminder History';
        }
    }

    function filterReminders() {
        const statusFilter = document.getElementById('statusFilter').value;
        const typeFilter = document.getElementById('typeFilter').value;
        const dateFilter = document.getElementById('dateFilter').value;

        // Implementation for filtering reminders
        console.log('Filtering reminders:', { statusFilter, typeFilter, dateFilter });

        // Here you would typically make an AJAX call to filter the data
        // and update the table accordingly
    }

    function searchReminders() {
        const searchTerm = document.getElementById('searchInput').value.toLowerCase();
        const tableRows = document.querySelectorAll('#reminderHistoryBody tr');

        tableRows.forEach(row => {
            const text = row.textContent.toLowerCase();
            row.style.display = text.includes(searchTerm) ? '' : 'none';
        });
    }

    function clearSearch() {
        document.getElementById('searchInput').value = '';
        searchReminders();
    }

    function viewReminderDetails(reminderId) {
        // Load reminder details and show modal
        const modalContent = `
            <div class="row">
                <div class="col-md-6">
                    <h6>Reminder Information</h6>
                    <table class="table table-sm">
                        <tr><td><strong>ID:</strong></td><td>${reminderId}</td></tr>
                        <tr><td><strong>Type:</strong></td><td>Follow-up</td></tr>
                        <tr><td><strong>Sent Date:</strong></td><td>2025-08-24 10:30 AM</td></tr>
                        <tr><td><strong>Status:</strong></td><td><span class="status-badge active">Delivered</span></td></tr>
                    </table>
                </div>
                <div class="col-md-6">
                    <h6>Recipient Information</h6>
                    <table class="table table-sm">
                        <tr><td><strong>Company:</strong></td><td>TechCorp Ltd</td></tr>
                        <tr><td><strong>Email:</strong></td><td>hr@techcorp.com</td></tr>
                        <tr><td><strong>Contact Person:</strong></td><td>John Smith</td></tr>
                        <tr><td><strong>Phone:</strong></td><td>+1 234 567 8900</td></tr>
                    </table>
                </div>
            </div>
            <div class="row mt-3">
                <div class="col-12">
                    <h6>Message Content</h6>
                    <div class="border rounded p-3 bg-light">
                        <p><strong>Subject:</strong> Job Post Completion Required</p>
                        <p>Dear Team,</p>
                        <p>We noticed that your job post for "Senior Java Developer" position is still pending completion. Please provide the missing information to proceed with the approval process.</p>
                        <p>Best regards,<br>HireZa Admin Team</p>
                    </div>
                </div>
            </div>
        `;

        document.getElementById('reminderDetailsContent').innerHTML = modalContent;
        const modal = new bootstrap.Modal(document.getElementById('reminderDetailsModal'));
        modal.show();
    }

    function resendReminder(reminderId) {
        if (confirm('Are you sure you want to resend this reminder?')) {
            // Implementation for resending reminder
            console.log('Resending reminder:', reminderId);

            // Show success message
            showAlert('Reminder resent successfully!', 'success');
        }
    }

    function resendFromModal() {
        const modal = bootstrap.Modal.getInstance(document.getElementById('reminderDetailsModal'));
        modal.hide();

        if (confirm('Are you sure you want to resend this reminder?')) {
            showAlert('Reminder resent successfully!', 'success');
        }
    }

    function exportHistory() {
        // Implementation for exporting history
        console.log('Exporting reminder history...');
        showAlert('Export started. You will receive a download link shortly.', 'info');
    }

    function refreshHistory() {
        // Refresh the table data
        console.log('Refreshing reminder history...');
        showAlert('Data refreshed successfully!', 'success');
        loadReminderHistory();
    }

    function showAlert(message, type = 'info') {
        const alertDiv = document.createElement('div');
        alertDiv.className = `alert alert-${type} alert-dismissible fade show`;
        alertDiv.innerHTML = `
            ${message}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        `;

        const contentArea = document.querySelector('.content-area');
        contentArea.insertBefore(alertDiv, contentArea.firstChild);

        // Auto-dismiss after 3 seconds
        setTimeout(() => {
            alertDiv.remove();
        }, 3000);
    }

    function handleLogout() {
        if (confirm('Are you sure you want to logout?')) {
            window.location.href = '../Index.jsp';
        }
    }
</script>

<style>
    /* Additional styles for reminder history */
    .stats-icon {
        font-size: 2rem;
        width: 60px;
        height: 60px;
        display: flex;
        align-items: center;
        justify-content: center;
        border-radius: 50%;
        background-color: var(--color-background-secondary);
        margin: 0 auto;
    }

    .badge {
        font-size: 0.75rem;
        padding: 0.35em 0.65em;
    }

    .table th {
        font-size: 0.875rem;
        font-weight: 600;
        color: var(--color-text-secondary);
        text-transform: uppercase;
        letter-spacing: 0.5px;
        border-bottom: 2px solid var(--color-border-primary);
    }

    .table td {
        vertical-align: middle;
        border-bottom: 1px solid var(--color-border-primary);
    }

    .modal-header {
        background-color: var(--color-background-secondary);
        border-bottom: 1px solid var(--color-border-primary);
    }

    .modal-content {
        border: 1px solid var(--color-border-primary);
    }

    .pagination .page-link {
        color: var(--color-text-primary);
        border-color: var(--color-border-primary);
    }

    .pagination .page-item.active .page-link {
        background-color: var(--color-primary);
        border-color: var(--color-primary);
    }

    .pagination .page-link:hover {
        color: var(--color-primary);
        border-color: var(--color-border-hover);
    }

    @media (max-width: 768px) {
        .stats-icon {
            width: 50px;
            height: 50px;
            font-size: 1.5rem;
        }

        .table-responsive {
            font-size: 0.875rem;
        }

        .btn-sm {
            padding: 0.25rem 0.5rem;
            font-size: 0.75rem;
        }
    }
</style>

</body>
</html>