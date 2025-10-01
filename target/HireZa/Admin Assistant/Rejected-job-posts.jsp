<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Rejected Job Posts - HireZa Admin Assistant</title>

    <!-- Bootstrap -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <!-- Custom CSS -->
    <link rel="stylesheet" href="../css/admin.css">
</head>
<body>
<!-- Sidebar -->
<div class="sidebar" id="sidebar">
    <a href="#" class="sidebar-brand">
        <img src="../images/logo.jpg" alt="HireZa Logo">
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
            <a href="Rejected-job-posts.jsp" class="nav-link active">
                <i class="fas fa-times-circle"></i>
                <span class="nav-text">Rejected Posts</span>
            </a>
        </li>

        <li class="nav-header">Communication</li>
        <li class="nav-item">
            <a href="Reminder-history.jsp" class="nav-link">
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
            <h1 class="page-title" id="pageTitle">Rejected Job Posts</h1>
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
            <h2><i class="fas fa-times-circle me-2"></i>Rejected Job Posts</h2>
            <p>Review rejected job posts, send feedback to employers, and manage data cleanup processes.</p>
        </div>

        <!-- Filter and Search Section -->
        <div class="card mb-4">
            <div class="card-body">
                <div class="row g-3">
                    <div class="col-md-4">
                        <label class="form-label">Search Jobs</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="fas fa-search"></i></span>
                            <input type="text" class="form-control" id="searchInput" placeholder="Search by job title, company...">
                        </div>
                    </div>
                    <div class="col-md-3">
                        <label class="form-label">Filter by Date</label>
                        <select class="form-select" id="dateFilter">
                            <option value="">All Time</option>
                            <option value="today">Today</option>
                            <option value="week">This Week</option>
                            <option value="month">This Month</option>
                            <option value="quarter">Last 3 Months</option>
                        </select>
                    </div>
                    <div class="col-md-3">
                        <label class="form-label">Rejection Reason</label>
                        <select class="form-select" id="reasonFilter">
                            <option value="">All Reasons</option>
                            <option value="incomplete_info">Incomplete Information</option>
                            <option value="inappropriate_content">Inappropriate Content</option>
                            <option value="duplicate_posting">Duplicate Posting</option>
                            <option value="invalid_company">Invalid Company</option>
                            <option value="policy_violation">Policy Violation</option>
                            <option value="other">Other</option>
                        </select>
                    </div>
                    <div class="col-md-2">
                        <label class="form-label">&nbsp;</label>
                        <div class="d-grid">
                            <button class="btn btn-primary" onclick="applyFilters()">
                                <i class="fas fa-filter"></i> Filter
                            </button>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Statistics Cards -->
        <div class="row mb-4">
            <div class="col-md-3">
                <div class="card text-center">
                    <div class="card-body">
                        <div class="stats-icon mx-auto mb-3" style="background: var(--accent-danger-100); color: var(--accent-danger-600);">
                            <i class="fas fa-times-circle"></i>
                        </div>
                        <h3 class="stats-number" id="totalRejected">28</h3>
                        <p class="text-muted mb-0">Total Rejected</p>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card text-center">
                    <div class="card-body">
                        <div class="stats-icon mx-auto mb-3" style="background: var(--accent-warning-100); color: var(--accent-warning-600);">
                            <i class="fas fa-calendar-day"></i>
                        </div>
                        <h3 class="stats-number" id="todayRejected">3</h3>
                        <p class="text-muted mb-0">Rejected Today</p>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card text-center">
                    <div class="card-body">
                        <div class="stats-icon mx-auto mb-3" style="background: var(--brand-primary-100); color: var(--brand-primary-600);">
                            <i class="fas fa-paper-plane"></i>
                        </div>
                        <h3 class="stats-number" id="feedbackSent">15</h3>
                        <p class="text-muted mb-0">Feedback Sent</p>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card text-center">
                    <div class="card-body">
                        <div class="stats-icon mx-auto mb-3" style="background: var(--neutral-200); color: var(--neutral-600);">
                            <i class="fas fa-trash"></i>
                        </div>
                        <h3 class="stats-number" id="pendingCleanup">12</h3>
                        <p class="text-muted mb-0">Pending Cleanup</p>
                    </div>
                </div>
            </div>
        </div>

        <!-- Rejected Job Posts Table -->
        <div class="card">
            <div class="card-header d-flex justify-content-between align-items-center">
                <h5 class="mb-0"><i class="fas fa-list me-2"></i>Rejected Job Posts</h5>
                <div class="d-flex gap-2">
                    <button class="btn btn-outline-secondary btn-sm" onclick="exportData()">
                        <i class="fas fa-download"></i> Export
                    </button>
                    <button class="btn btn-warning btn-sm" onclick="sendBulkFeedback()">
                        <i class="fas fa-comments"></i> Send Feedback
                    </button>
                    <button class="btn btn-danger btn-sm" onclick="bulkCleanup()">
                        <i class="fas fa-trash"></i> Cleanup
                    </button>
                </div>
            </div>
            <div class="card-body p-0">
                <div class="table-container">
                    <table class="table mb-0">
                        <thead>
                        <tr>
                            <th>
                                <input type="checkbox" class="form-check-input" id="selectAll" onchange="toggleSelectAll()">
                            </th>
                            <th>Job Title</th>
                            <th>Company</th>
                            <th>Posted Date</th>
                            <th>Rejected Date</th>
                            <th>Rejection Reason</th>
                            <th>Feedback Status</th>
                            <th>Actions</th>
                        </tr>
                        </thead>
                        <tbody id="rejectedJobsTable">
                        <tr>
                            <td><input type="checkbox" class="form-check-input job-checkbox" value="1"></td>
                            <td>
                                <strong>Junior Developer Position</strong><br>
                                <small class="text-muted">Part-time • Remote</small>
                            </td>
                            <td>Unknown Startup</td>
                            <td>2025-08-22</td>
                            <td>2025-08-23</td>
                            <td>
                                <span class="badge bg-danger">Incomplete Information</span>
                                <br><small class="text-muted">Missing job requirements</small>
                            </td>
                            <td>
                                <span class="status-badge pending">Pending</span>
                            </td>
                            <td>
                                <div class="btn-group btn-group-sm">
                                    <button class="btn btn-outline-secondary" onclick="viewJobPost(1)" title="View Details">
                                        <i class="fas fa-eye"></i>
                                    </button>
                                    <button class="btn btn-outline-warning" onclick="sendFeedback(1)" title="Send Feedback">
                                        <i class="fas fa-comments"></i>
                                    </button>
                                    <button class="btn btn-outline-success" onclick="reconsiderPost(1)" title="Reconsider">
                                        <i class="fas fa-redo"></i>
                                    </button>
                                    <button class="btn btn-outline-danger" onclick="deletePost(1)" title="Delete">
                                        <i class="fas fa-trash"></i>
                                    </button>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td><input type="checkbox" class="form-check-input job-checkbox" value="2"></td>
                            <td>
                                <strong>Sales Executive</strong><br>
                                <small class="text-muted">Full-time • On-site</small>
                            </td>
                            <td>ABC Corp</td>
                            <td>2025-08-21</td>
                            <td>2025-08-22</td>
                            <td>
                                <span class="badge bg-warning">Duplicate Posting</span>
                                <br><small class="text-muted">Similar post already exists</small>
                            </td>
                            <td>
                                <span class="status-badge active">Sent</span>
                            </td>
                            <td>
                                <div class="btn-group btn-group-sm">
                                    <button class="btn btn-outline-secondary" onclick="viewJobPost(2)" title="View Details">
                                        <i class="fas fa-eye"></i>
                                    </button>
                                    <button class="btn btn-outline-info" onclick="viewFeedback(2)" title="View Feedback">
                                        <i class="fas fa-envelope-open"></i>
                                    </button>
                                    <button class="btn btn-outline-success" onclick="reconsiderPost(2)" title="Reconsider">
                                        <i class="fas fa-redo"></i>
                                    </button>
                                    <button class="btn btn-outline-danger" onclick="deletePost(2)" title="Delete">
                                        <i class="fas fa-trash"></i>
                                    </button>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td><input type="checkbox" class="form-check-input job-checkbox" value="3"></td>
                            <td>
                                <strong>Work From Home Job</strong><br>
                                <small class="text-muted">Full-time • Remote</small>
                            </td>
                            <td>Suspicious Company</td>
                            <td>2025-08-20</td>
                            <td>2025-08-21</td>
                            <td>
                                <span class="badge bg-dark">Policy Violation</span>
                                <br><small class="text-muted">Suspicious job description</small>
                            </td>
                            <td>
                                <span class="status-badge active">Sent</span>
                            </td>
                            <td>
                                <div class="btn-group btn-group-sm">
                                    <button class="btn btn-outline-secondary" onclick="viewJobPost(3)" title="View Details">
                                        <i class="fas fa-eye"></i>
                                    </button>
                                    <button class="btn btn-outline-info" onclick="viewFeedback(3)" title="View Feedback">
                                        <i class="fas fa-envelope-open"></i>
                                    </button>
                                    <button class="btn btn-outline-danger" onclick="deletePost(3)" title="Delete">
                                        <i class="fas fa-trash"></i>
                                    </button>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td><input type="checkbox" class="form-check-input job-checkbox" value="4"></td>
                            <td>
                                <strong>Marketing Specialist</strong><br>
                                <small class="text-muted">Contract • Hybrid</small>
                            </td>
                            <td>Creative Agency Ltd</td>
                            <td>2025-08-19</td>
                            <td>2025-08-20</td>
                            <td>
                                <span class="badge bg-secondary">Invalid Company</span>
                                <br><small class="text-muted">Company verification failed</small>
                            </td>
                            <td>
                                <span class="status-badge pending">Pending</span>
                            </td>
                            <td>
                                <div class="btn-group btn-group-sm">
                                    <button class="btn btn-outline-secondary" onclick="viewJobPost(4)" title="View Details">
                                        <i class="fas fa-eye"></i>
                                    </button>
                                    <button class="btn btn-outline-warning" onclick="sendFeedback(4)" title="Send Feedback">
                                        <i class="fas fa-comments"></i>
                                    </button>
                                    <button class="btn btn-outline-success" onclick="reconsiderPost(4)" title="Reconsider">
                                        <i class="fas fa-redo"></i>
                                    </button>
                                    <button class="btn btn-outline-danger" onclick="deletePost(4)" title="Delete">
                                        <i class="fas fa-trash"></i>
                                    </button>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td><input type="checkbox" class="form-check-input job-checkbox" value="5"></td>
                            <td>
                                <strong>Data Entry Clerk</strong><br>
                                <small class="text-muted">Full-time • On-site</small>
                            </td>
                            <td>Office Solutions Inc</td>
                            <td>2025-08-18</td>
                            <td>2025-08-19</td>
                            <td>
                                <span class="badge bg-info">Inappropriate Content</span>
                                <br><small class="text-muted">Unprofessional language used</small>
                            </td>
                            <td>
                                <span class="status-badge active">Sent</span>
                            </td>
                            <td>
                                <div class="btn-group btn-group-sm">
                                    <button class="btn btn-outline-secondary" onclick="viewJobPost(5)" title="View Details">
                                        <i class="fas fa-eye"></i>
                                    </button>
                                    <button class="btn btn-outline-info" onclick="viewFeedback(5)" title="View Feedback">
                                        <i class="fas fa-envelope-open"></i>
                                    </button>
                                    <button class="btn btn-outline-success" onclick="reconsiderPost(5)" title="Reconsider">
                                        <i class="fas fa-redo"></i>
                                    </button>
                                    <button class="btn btn-outline-danger" onclick="deletePost(5)" title="Delete">
                                        <i class="fas fa-trash"></i>
                                    </button>
                                </div>
                            </td>
                        </tr>
                        </tbody>
                    </table>
                </div>
            </div>
            <div class="card-footer d-flex justify-content-between align-items-center">
                <div class="text-muted">
                    Showing 1-5 of 28 rejected job posts
                </div>
                <nav>
                    <ul class="pagination mb-0">
                        <li class="page-item disabled">
                            <span class="page-link">Previous</span>
                        </li>
                        <li class="page-item active">
                            <span class="page-link">1</span>
                        </li>
                        <li class="page-item">
                            <a class="page-link" href="#">2</a>
                        </li>
                        <li class="page-item">
                            <a class="page-link" href="#">3</a>
                        </li>
                        <li class="page-item">
                            <a class="page-link" href="#">Next</a>
                        </li>
                    </ul>
                </nav>
            </div>
        </div>
    </div>
</div>

<!-- Job Post Details Modal -->
<div class="modal fade" id="jobDetailsModal" tabindex="-1">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title"><i class="fas fa-briefcase me-2"></i>Rejected Job Post Details</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body" id="jobDetailsContent">
                <!-- Job details will be loaded here -->
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                <button type="button" class="btn btn-warning" onclick="sendFeedbackFromModal()">
                    <i class="fas fa-comments me-1"></i>Send Feedback
                </button>
                <button type="button" class="btn btn-success" onclick="reconsiderFromModal()">
                    <i class="fas fa-redo me-1"></i>Reconsider
                </button>
            </div>
        </div>
    </div>
</div>

<!-- Send Feedback Modal -->
<div class="modal fade" id="sendFeedbackModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title"><i class="fas fa-comments me-2"></i>Send Rejection Feedback</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <form id="feedbackForm">
                    <div class="mb-3">
                        <label class="form-label">Rejection Reason</label>
                        <select class="form-select" id="rejectionReason" required onchange="updateFeedbackTemplate()">
                            <option value="">Select reason...</option>
                            <option value="incomplete_info">Incomplete Information</option>
                            <option value="inappropriate_content">Inappropriate Content</option>
                            <option value="duplicate_posting">Duplicate Posting</option>
                            <option value="invalid_company">Invalid Company</option>
                            <option value="policy_violation">Policy Violation</option>
                            <option value="other">Other</option>
                        </select>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Subject</label>
                        <input type="text" class="form-control" id="feedbackSubject" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Feedback Message</label>
                        <textarea class="form-control" id="feedbackMessage" rows="5" required placeholder="Provide detailed feedback to help the employer understand why their job post was rejected..."></textarea>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Improvement Suggestions</label>
                        <textarea class="form-control" id="improvementSuggestions" rows="3" placeholder="Suggest specific improvements the employer can make..."></textarea>
                    </div>
                    <div class="form-check">
                        <input class="form-check-input" type="checkbox" id="allowResubmission">
                        <label class="form-check-label" for="allowResubmission">
                            Allow employer to resubmit after corrections
                        </label>
                    </div>
                </form>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                <button type="button" class="btn btn-warning" onclick="confirmSendFeedback()">
                    <i class="fas fa-comments me-1"></i>Send Feedback
                </button>
            </div>
        </div>
    </div>
</div>

<!-- Reconsider Post Modal -->
<div class="modal fade" id="reconsiderModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title"><i class="fas fa-redo me-2"></i>Reconsider Job Post</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <div class="alert alert-info">
                    <i class="fas fa-info-circle me-2"></i>
                    <strong>Note:</strong> Reconsidering this post will move it back to the pending queue for review.
                </div>
                <form id="reconsiderForm">
                    <div class="mb-3">
                        <label class="form-label">Reason for Reconsideration</label>
                        <textarea class="form-control" id="reconsiderReason" rows="3" placeholder="Explain why this post should be reconsidered..." required></textarea>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Priority Level</label>
                        <select class="form-select" id="reconsiderPriority">
                            <option value="normal">Normal</option>
                            <option value="high">High</option>
                            <option value="urgent">Urgent</option>
                        </select>
                    </div>
                </form>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                <button type="button" class="btn btn-success" onclick="confirmReconsider()">
                    <i class="fas fa-redo me-1"></i>Move to Pending
                </button>
            </div>
        </div>
    </div>
</div>

<!-- JavaScript -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/js/bootstrap.bundle.min.js"></script>
<script>
    let currentJobId = null;
    let selectedJobs = [];

    document.addEventListener('DOMContentLoaded', () => {
        initializePage();
        setupSidebar();
        setupProfileDropdown();
        setupSearchAndFilter();
        loadRejectedJobs();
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

    function setupSearchAndFilter() {
        const searchInput = document.getElementById('searchInput');
        let searchTimeout;

        if (searchInput) {
            searchInput.addEventListener('input', (e) => {
                clearTimeout(searchTimeout);
                searchTimeout = setTimeout(() => {
                    filterJobs();
                }, 300);
            });
        }
    }

    function setActiveNavigation() {
        const navLinks = document.querySelectorAll('.nav-link');
        navLinks.forEach(link => {
            link.classList.remove('active');
            if (link.getAttribute('href') === 'Rejected-job-posts.jsp') {
                link.classList.add('active');
            }
        });
    }

    function updatePageTitle() {
        const pageTitle = document.getElementById('pageTitle');
        if (pageTitle) {
            pageTitle.textContent = 'Rejected Job Posts';
        }
    }

    function loadRejectedJobs() {
        // Simulate loading data - Replace with actual AJAX call
        console.log('Loading rejected job posts...');
        // In real implementation, you would fetch data from backend
    }

    function applyFilters() {
        const searchTerm = document.getElementById('searchInput').value;
        const dateFilter = document.getElementById('dateFilter').value;
        const reasonFilter = document.getElementById('reasonFilter').value;

        console.log('Applying filters:', { searchTerm, dateFilter, reasonFilter });
        filterJobs();
    }

    function filterJobs() {
        // Implementation for filtering jobs based on search and filter criteria
        console.log('Filtering rejected jobs...');
    }

    function toggleSelectAll() {
        const selectAll = document.getElementById('selectAll');
        const checkboxes = document.querySelectorAll('.job-checkbox');

        checkboxes.forEach(checkbox => {
            checkbox.checked = selectAll.checked;
        });

        updateSelectedJobs();
    }

    function updateSelectedJobs() {
        const checkboxes = document.querySelectorAll('.job-checkbox:checked');
        selectedJobs = Array.from(checkboxes).map(cb => cb.value);
        console.log('Selected jobs:', selectedJobs);
    }

    function viewJobPost(jobId) {
        currentJobId = jobId;

        // Simulate loading job details - Replace with actual AJAX call
        const jobDetails = {
            1: {
                title: 'Junior Developer Position',
                company: 'Unknown Startup',
                location: 'Remote',
                postedDate: '2025-08-22',
                rejectedDate: '2025-08-23',
                rejectionReason: 'Incomplete Information',
                description: 'Looking for a junior developer...',
                issues: ['Missing job requirements', 'No salary information', 'Unclear job responsibilities']
            }
            // Add more job details as needed
        };

        const job = jobDetails[jobId] || {};

        document.getElementById('jobDetailsContent').innerHTML = `
            <div class="row">
                <div class="col-md-6">
                    <h6>Job Information</h6>
                    <p><strong>Title:</strong> ${job.title || 'N/A'}</p>
                    <p><strong>Company:</strong> ${job.company || 'N/A'}</p>
                    <p><strong>Location:</strong> ${job.location || 'N/A'}</p>
                </div>
                <div class="col-md-6">
                    <h6>Rejection Details</h6>
                    <p><strong>Posted Date:</strong> ${job.postedDate || 'N/A'}</p>
                    <p><strong>Rejected Date:</strong> ${job.rejectedDate || 'N/A'}</p>
                    <p><strong>Reason:</strong> <span class="badge bg-danger">${job.rejectionReason || 'N/A'}</span></p>
                </div>
            </div>
            <div class="mt-3">
                <h6>Job Description</h6>
                <p>${job.description || 'No description available.'}</p>
            </div>
            <div class="mt-3">
                <h6>Issues Identified</h6>
                <ul class="list-group">
                    ${(job.issues || []).map(issue => `<li class="list-group-item">${issue}</li>`).join('')}
                </ul>
            </div>
        `;

        const modal = new bootstrap.Modal(document.getElementById('jobDetailsModal'));
        modal.show();
    }

    function sendFeedback(jobId) {
        currentJobId = jobId;
        const modal = new bootstrap.Modal(document.getElementById('sendFeedbackModal'));
        modal.show();

        // Reset form
        document.getElementById('feedbackForm').reset();
    }

    function sendFeedbackFromModal() {
        if (currentJobId) {
            sendFeedback(currentJobId);
        }
        bootstrap.Modal.getInstance(document.getElementById('jobDetailsModal')).hide();
    }

    function updateFeedbackTemplate() {
        const reason = document.getElementById('rejectionReason').value;
        const subject = document.getElementById('feedbackSubject');
        const message = document.getElementById('feedbackMessage');
        const suggestions = document.getElementById('improvementSuggestions');

        const templates = {
            'incomplete_info': {
                subject: 'Job Post Rejected - Missing Required Information',
                message: 'Dear Employer,\n\nWe regret to inform you that your job posting has been rejected due to incomplete information. To ensure quality job listings for our users, we require all essential details to be provided.',
                suggestions: 'Please include:\n• Detailed job requirements and qualifications\n• Clear salary range or compensation details\n• Specific job responsibilities and duties\n• Company information and background'
            },
            'inappropriate_content': {
                subject: 'Job Post Rejected - Content Policy Violation',
                message: 'Dear Employer,\n\nYour job posting has been rejected due to inappropriate content that violates our platform policies. We maintain professional standards for all job listings.',
                suggestions: 'Please ensure your job post:\n• Uses professional language throughout\n• Avoids discriminatory statements\n• Contains appropriate and relevant content\n• Follows our community guidelines'
            },
            'duplicate_posting': {
                subject: 'Job Post Rejected - Duplicate Listing',
                message: 'Dear Employer,\n\nWe found that a similar or identical job posting already exists on our platform. To avoid confusion and maintain quality, we do not allow duplicate listings.',
                suggestions: 'Please:\n• Check existing job posts before submitting\n• Edit your current active listing if updates are needed\n• Contact support if you believe this was flagged incorrectly\n• Wait for current posting to expire before reposting'
            },
            'invalid_company': {
                subject: 'Job Post Rejected - Company Verification Required',
                message: 'Dear Employer,\n\nYour job posting has been rejected as we could not verify your company information. This is required to protect job seekers from fraudulent postings.',
                suggestions: 'Please provide:\n• Valid company registration documents\n• Official company website or contact information\n• Proof of business address\n• Complete your company profile verification'
            },
            'policy_violation': {
                subject: 'Job Post Rejected - Policy Violation',
                message: 'Dear Employer,\n\nYour job posting violates one or more of our platform policies. We maintain strict guidelines to ensure a safe and professional environment.',
                suggestions: 'Please review our posting guidelines and ensure:\n• Job description is legitimate and detailed\n• No misleading information is provided\n• Compensation structure is clear and legal\n• All requirements comply with employment laws'
            }
        };

        const template = templates[reason];
        if (template) {
            subject.value = template.subject;
            message.value = template.message;
            suggestions.value = template.suggestions;
        }
    }

    function confirmSendFeedback() {
        const form = document.getElementById('feedbackForm');
        const reason = document.getElementById('rejectionReason').value;
        const subject = document.getElementById('feedbackSubject').value;
        const message = document.getElementById('feedbackMessage').value;
        const suggestions = document.getElementById('improvementSuggestions').value;
        const allowResubmission = document.getElementById('allowResubmission').checked;

        if (!reason || !subject || !message) {
            alert('Please fill in all required fields.');
            return;
        }

        if (confirm('Are you sure you want to send this feedback to the employer?')) {
            // Simulate sending feedback - Replace with actual AJAX call
            console.log('Sending feedback:', {
                jobId: currentJobId,
                reason: reason,
                subject: subject,
                message: message,
                suggestions: suggestions,
                allowResubmission: allowResubmission
            });

            // Show success message
            alert('Feedback sent successfully!');

            // Close modal
            bootstrap.Modal.getInstance(document.getElementById('sendFeedbackModal')).hide();

            // Reset form
            form.reset();

            // Refresh table to update status
            loadRejectedJobs();
        }
    }

    function reconsiderPost(jobId) {
        currentJobId = jobId;
        const modal = new bootstrap.Modal(document.getElementById('reconsiderModal'));
        modal.show();

        // Reset form
        document.getElementById('reconsiderForm').reset();
    }

    function reconsiderFromModal() {
        if (currentJobId) {
            reconsiderPost(currentJobId);
        }
        bootstrap.Modal.getInstance(document.getElementById('jobDetailsModal')).hide();
    }

    function confirmReconsider() {
        const reason = document.getElementById('reconsiderReason').value;
        const priority = document.getElementById('reconsiderPriority').value;

        if (!reason.trim()) {
            alert('Please provide a reason for reconsideration.');
            return;
        }

        if (confirm('Are you sure you want to move this job post back to pending for reconsideration?')) {
            // Simulate reconsideration - Replace with actual AJAX call
            console.log('Reconsidering job post:', {
                jobId: currentJobId,
                reason: reason,
                priority: priority
            });

            // Show success message
            alert('Job post has been moved to pending queue for reconsideration!');

            // Close modal
            bootstrap.Modal.getInstance(document.getElementById('reconsiderModal')).hide();

            // Refresh table
            loadRejectedJobs();
        }
    }

    function viewFeedback(jobId) {
        // Simulate viewing feedback history - Replace with actual AJAX call
        alert(`Viewing feedback history for job ID: ${jobId}\n\nThis would show the sent feedback details, timestamps, and employer responses.`);
    }

    function deletePost(jobId) {
        if (confirm('Are you sure you want to permanently delete this job post? This action cannot be undone.')) {
            // Simulate deletion - Replace with actual AJAX call
            console.log('Deleting job post:', jobId);
            alert('Job post has been permanently deleted!');

            // Refresh table
            loadRejectedJobs();
        }
    }

    function sendBulkFeedback() {
        const checkboxes = document.querySelectorAll('.job-checkbox:checked');
        if (checkboxes.length === 0) {
            alert('Please select at least one job post to send feedback.');
            return;
        }

        const selectedJobIds = Array.from(checkboxes).map(cb => cb.value);

        if (confirm(`Are you sure you want to send feedback for ${selectedJobIds.length} job posts?`)) {
            // Simulate bulk feedback sending - Replace with actual AJAX call
            console.log('Sending bulk feedback for jobs:', selectedJobIds);
            alert('Bulk feedback sent successfully!');

            // Uncheck all checkboxes
            document.getElementById('selectAll').checked = false;
            checkboxes.forEach(cb => cb.checked = false);

            // Refresh table
            loadRejectedJobs();
        }
    }

    function bulkCleanup() {
        const checkboxes = document.querySelectorAll('.job-checkbox:checked');
        if (checkboxes.length === 0) {
            alert('Please select at least one job post for cleanup.');
            return;
        }

        const selectedJobIds = Array.from(checkboxes).map(cb => cb.value);

        if (confirm(`Are you sure you want to permanently delete ${selectedJobIds.length} job posts? This action cannot be undone.`)) {
            // Simulate bulk cleanup - Replace with actual AJAX call
            console.log('Bulk cleanup for jobs:', selectedJobIds);
            alert('Selected job posts have been permanently deleted!');

            // Uncheck all checkboxes
            document.getElementById('selectAll').checked = false;
            checkboxes.forEach(cb => cb.checked = false);

            // Refresh table
            loadRejectedJobs();
        }
    }

    function exportData() {
        const format = prompt('Export format:\n1. CSV\n2. Excel\n3. PDF\n\nEnter choice (1-3):', '1');

        if (format && ['1', '2', '3'].includes(format)) {
            const formats = { '1': 'CSV', '2': 'Excel', '3': 'PDF' };
            console.log('Exporting rejected jobs data as:', formats[format]);
            alert(`Exporting data as ${formats[format]}...`);

            // Simulate export - Replace with actual export functionality
            // window.location.href = `export-rejected-jobs.jsp?format=${formats[format].toLowerCase()}`;
        }
    }

    function handleLogout() {
        if (confirm('Are you sure you want to logout?')) {
            window.location.href = '../Index.jsp';
        }
    }

    // Event listeners for checkbox changes
    document.addEventListener('change', (e) => {
        if (e.target.classList.contains('job-checkbox')) {
            updateSelectedJobs();
        }
    });
</script>

<style>
    /* Additional custom styles for rejected job posts page */
    .stats-icon {
        width: 60px;
        height: 60px;
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 1.5rem;
    }

    .badge {
        font-size: 0.75rem;
        padding: 0.35em 0.65em;
    }

    .btn-group-sm .btn {
        padding: 0.25rem 0.5rem;
        font-size: 0.875rem;
    }

    .table td {
        vertical-align: middle;
    }

    .job-checkbox {
        cursor: pointer;
    }

    .pagination .page-link {
        color: var(--color-primary);
        border-color: var(--color-border-primary);
    }

    .pagination .page-item.active .page-link {
        background-color: var(--color-primary);
        border-color: var(--color-primary);
    }

    .pagination .page-link:hover {
        color: var(--color-primary-hover);
        background-color: var(--color-hover-light);
        border-color: var(--color-border-hover);
    }

    .modal-header {
        background-color: var(--color-background-secondary);
        border-bottom: 1px solid var(--color-border-primary);
    }

    .modal-footer {
        background-color: var(--color-background-secondary);
        border-top: 1px solid var(--color-border-primary);
    }

    .list-group-item {
        background-color: var(--color-surface-elevated);
        border-color: var(--color-border-primary);
        color: var(--color-text-primary);
    }

    .alert-info {
        background-color: var(--brand-primary-50);
        border-color: var(--brand-primary-200);
        color: var(--brand-primary-800);
    }

    /* Custom badge colors for rejection reasons */
    .badge.bg-danger { background-color: var(--accent-danger-500) !important; }
    .badge.bg-warning { background-color: var(--accent-warning-500) !important; }
    .badge.bg-dark { background-color: var(--neutral-800) !important; }
    .badge.bg-secondary { background-color: var(--neutral-500) !important; }
    .badge.bg-info { background-color: var(--brand-primary-400) !important; }

    /* Responsive improvements */
    @media (max-width: 768px) {
        .btn-group-sm {
            display: flex;
            flex-direction: column;
            gap: 2px;
        }

        .btn-group-sm .btn {
            border-radius: 4px !important;
        }

        .table-responsive {
            font-size: 0.875rem;
        }

        .stats-grid {
            grid-template-columns: repeat(2, 1fr);
        }

        .card-header .d-flex {
            flex-direction: column;
            gap: 10px;
        }
    }

    @media (max-width: 576px) {
        .stats-grid {
            grid-template-columns: 1fr;
        }

        .modal-dialog {
            margin: 0.5rem;
        }
    }

    /* Status badge specific styling */
    .status-badge.pending {
        background: var(--accent-warning-surface);
        color: var(--accent-warning);
    }

    .status-badge.active {
        background: var(--accent-success-surface);
        color: var(--accent-success);
    }
</style>

</body>
</html>