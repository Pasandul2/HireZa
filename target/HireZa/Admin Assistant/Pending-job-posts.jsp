<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Pending Job Posts - HireZa Admin Assistant</title>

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
            <a href="Pending-job-posts.jsp" class="nav-link active">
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
            <h1 class="page-title" id="pageTitle">Pending Job Posts</h1>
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
            <h2><i class="fas fa-clock me-2"></i>Pending Job Posts</h2>
            <p>Review and approve or reject job posts submitted by employers. Ensure all posts meet quality standards.</p>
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
                        <label class="form-label">Priority</label>
                        <select class="form-select" id="priorityFilter">
                            <option value="">All Priorities</option>
                            <option value="urgent">Urgent</option>
                            <option value="high">High</option>
                            <option value="normal">Normal</option>
                            <option value="low">Low</option>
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
                        <div class="stats-icon mx-auto mb-3" style="background: var(--accent-warning-100); color: var(--accent-warning-600);">
                            <i class="fas fa-clock"></i>
                        </div>
                        <h3 class="stats-number" id="totalPending">24</h3>
                        <p class="text-muted mb-0">Total Pending</p>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card text-center">
                    <div class="card-body">
                        <div class="stats-icon mx-auto mb-3" style="background: var(--brand-primary-100); color: var(--brand-primary-600);">
                            <i class="fas fa-calendar-day"></i>
                        </div>
                        <h3 class="stats-number" id="todaySubmitted">7</h3>
                        <p class="text-muted mb-0">Today Submitted</p>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card text-center">
                    <div class="card-body">
                        <div class="stats-icon mx-auto mb-3" style="background: var(--accent-danger-100); color: var(--accent-danger-600);">
                            <i class="fas fa-exclamation-triangle"></i>
                        </div>
                        <h3 class="stats-number" id="urgentReview">3</h3>
                        <p class="text-muted mb-0">Urgent Review</p>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card text-center">
                    <div class="card-body">
                        <div class="stats-icon mx-auto mb-3" style="background: var(--neutral-200); color: var(--neutral-600);">
                            <i class="fas fa-clock"></i>
                        </div>
                        <h3 class="stats-number" id="avgReviewTime">2.5</h3>
                        <p class="text-muted mb-0">Avg Review (days)</p>
                    </div>
                </div>
            </div>
        </div>

        <!-- Pending Job Posts Table -->
        <div class="card">
            <div class="card-header d-flex justify-content-between align-items-center">
                <h5 class="mb-0"><i class="fas fa-list me-2"></i>Pending Job Posts</h5>
                <div class="d-flex gap-2">
                    <button class="btn btn-outline-secondary btn-sm" onclick="exportData()">
                        <i class="fas fa-download"></i> Export
                    </button>
                    <button class="btn btn-success btn-sm" onclick="bulkApprove()">
                        <i class="fas fa-check"></i> Bulk Approve
                    </button>
                    <button class="btn btn-danger btn-sm" onclick="bulkReject()">
                        <i class="fas fa-times"></i> Bulk Reject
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
                            <th>Location</th>
                            <th>Submitted Date</th>
                            <th>Days Pending</th>
                            <th>Priority</th>
                            <th>Actions</th>
                        </tr>
                        </thead>
                        <tbody id="pendingJobsTable">
                        <tr>
                            <td><input type="checkbox" class="form-check-input job-checkbox" value="1"></td>
                            <td>
                                <strong>Senior Software Engineer</strong><br>
                                <small class="text-muted">Full-time • $90,000 - $130,000</small>
                            </td>
                            <td>TechInnovate Solutions</td>
                            <td>San Francisco, CA</td>
                            <td>2025-08-20</td>
                            <td>
                                <span class="badge bg-success">3 days</span>
                            </td>
                            <td>
                                <span class="status-badge warning">High</span>
                            </td>
                            <td>
                                <div class="btn-group btn-group-sm">
                                    <button class="btn btn-outline-secondary" onclick="viewJobPost(1)" title="View Details">
                                        <i class="fas fa-eye"></i>
                                    </button>
                                    <button class="btn btn-outline-success" onclick="approveJobPost(1)" title="Approve">
                                        <i class="fas fa-check"></i>
                                    </button>
                                    <button class="btn btn-outline-danger" onclick="rejectJobPost(1)" title="Reject">
                                        <i class="fas fa-times"></i>
                                    </button>
                                    <button class="btn btn-outline-warning" onclick="requestChanges(1)" title="Request Changes">
                                        <i class="fas fa-edit"></i>
                                    </button>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td><input type="checkbox" class="form-check-input job-checkbox" value="2"></td>
                            <td>
                                <strong>Marketing Manager</strong><br>
                                <small class="text-muted">Full-time • $70,000 - $95,000</small>
                            </td>
                            <td>Digital Growth Co.</td>
                            <td>New York, NY</td>
                            <td>2025-08-21</td>
                            <td>
                                <span class="badge bg-warning">2 days</span>
                            </td>
                            <td>
                                <span class="status-badge pending">Normal</span>
                            </td>
                            <td>
                                <div class="btn-group btn-group-sm">
                                    <button class="btn btn-outline-secondary" onclick="viewJobPost(2)" title="View Details">
                                        <i class="fas fa-eye"></i>
                                    </button>
                                    <button class="btn btn-outline-success" onclick="approveJobPost(2)" title="Approve">
                                        <i class="fas fa-check"></i>
                                    </button>
                                    <button class="btn btn-outline-danger" onclick="rejectJobPost(2)" title="Reject">
                                        <i class="fas fa-times"></i>
                                    </button>
                                    <button class="btn btn-outline-warning" onclick="requestChanges(2)" title="Request Changes">
                                        <i class="fas fa-edit"></i>
                                    </button>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td><input type="checkbox" class="form-check-input job-checkbox" value="3"></td>
                            <td>
                                <strong>Data Analyst</strong><br>
                                <small class="text-muted">Contract • $60,000 - $80,000</small>
                            </td>
                            <td>Analytics Pro Inc.</td>
                            <td>Remote</td>
                            <td>2025-08-19</td>
                            <td>
                                <span class="badge bg-danger">4 days</span>
                            </td>
                            <td>
                                <span class="status-badge active">Urgent</span>
                            </td>
                            <td>
                                <div class="btn-group btn-group-sm">
                                    <button class="btn btn-outline-secondary" onclick="viewJobPost(3)" title="View Details">
                                        <i class="fas fa-eye"></i>
                                    </button>
                                    <button class="btn btn-outline-success" onclick="approveJobPost(3)" title="Approve">
                                        <i class="fas fa-check"></i>
                                    </button>
                                    <button class="btn btn-outline-danger" onclick="rejectJobPost(3)" title="Reject">
                                        <i class="fas fa-times"></i>
                                    </button>
                                    <button class="btn btn-outline-warning" onclick="requestChanges(3)" title="Request Changes">
                                        <i class="fas fa-edit"></i>
                                    </button>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td><input type="checkbox" class="form-check-input job-checkbox" value="4"></td>
                            <td>
                                <strong>UI/UX Designer</strong><br>
                                <small class="text-muted">Part-time • $45,000 - $65,000</small>
                            </td>
                            <td>Creative Studios</td>
                            <td>Los Angeles, CA</td>
                            <td>2025-08-22</td>
                            <td>
                                <span class="badge bg-primary">1 day</span>
                            </td>
                            <td>
                                <span class="status-badge pending">Normal</span>
                            </td>
                            <td>
                                <div class="btn-group btn-group-sm">
                                    <button class="btn btn-outline-secondary" onclick="viewJobPost(4)" title="View Details">
                                        <i class="fas fa-eye"></i>
                                    </button>
                                    <button class="btn btn-outline-success" onclick="approveJobPost(4)" title="Approve">
                                        <i class="fas fa-check"></i>
                                    </button>
                                    <button class="btn btn-outline-danger" onclick="rejectJobPost(4)" title="Reject">
                                        <i class="fas fa-times"></i>
                                    </button>
                                    <button class="btn btn-outline-warning" onclick="requestChanges(4)" title="Request Changes">
                                        <i class="fas fa-edit"></i>
                                    </button>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td><input type="checkbox" class="form-check-input job-checkbox" value="5"></td>
                            <td>
                                <strong>Sales Representative</strong><br>
                                <small class="text-muted">Full-time • $50,000 - $80,000 + Commission</small>
                            </td>
                            <td>SalesForce Pro</td>
                            <td>Chicago, IL</td>
                            <td>2025-08-18</td>
                            <td>
                                <span class="badge bg-danger">5 days</span>
                            </td>
                            <td>
                                <span class="status-badge warning">High</span>
                            </td>
                            <td>
                                <div class="btn-group btn-group-sm">
                                    <button class="btn btn-outline-secondary" onclick="viewJobPost(5)" title="View Details">
                                        <i class="fas fa-eye"></i>
                                    </button>
                                    <button class="btn btn-outline-success" onclick="approveJobPost(5)" title="Approve">
                                        <i class="fas fa-check"></i>
                                    </button>
                                    <button class="btn btn-outline-danger" onclick="rejectJobPost(5)" title="Reject">
                                        <i class="fas fa-times"></i>
                                    </button>
                                    <button class="btn btn-outline-warning" onclick="requestChanges(5)" title="Request Changes">
                                        <i class="fas fa-edit"></i>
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
                    Showing 1-5 of 24 pending job posts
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
    <div class="modal-dialog modal-xl">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title"><i class="fas fa-briefcase me-2"></i>Job Post Details</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body" id="jobDetailsContent">
                <!-- Job details will be loaded here -->
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                <button type="button" class="btn btn-success" onclick="approveFromModal()">
                    <i class="fas fa-check me-1"></i>Approve
                </button>
                <button type="button" class="btn btn-danger" onclick="rejectFromModal()">
                    <i class="fas fa-times me-1"></i>Reject
                </button>
                <button type="button" class="btn btn-warning" onclick="requestChangesFromModal()">
                    <i class="fas fa-edit me-1"></i>Request Changes
                </button>
            </div>
        </div>
    </div>
</div>

<!-- Approval Modal -->
<div class="modal fade" id="approvalModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title"><i class="fas fa-check me-2"></i>Approve Job Post</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <div class="alert alert-success">
                    <i class="fas fa-info-circle me-2"></i>
                    <strong>Approval Confirmation:</strong> This job post will be published and visible to job seekers.
                </div>
                <form id="approvalForm">
                    <div class="mb-3">
                        <label class="form-label">Approval Notes (Optional)</label>
                        <textarea class="form-control" id="approvalNotes" rows="3" placeholder="Add any notes about the approval..."></textarea>
                    </div>
                    <div class="form-check">
                        <input class="form-check-input" type="checkbox" id="sendNotification" checked>
                        <label class="form-check-label" for="sendNotification">
                            Send approval notification to employer
                        </label>
                    </div>
                </form>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                <button type="button" class="btn btn-success" onclick="confirmApproval()">
                    <i class="fas fa-check me-1"></i>Approve Job Post
                </button>
            </div>
        </div>
    </div>
</div>

<!-- Rejection Modal -->
<div class="modal fade" id="rejectionModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title"><i class="fas fa-times me-2"></i>Reject Job Post</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <form id="rejectionForm">
                    <div class="mb-3">
                        <label class="form-label">Rejection Reason *</label>
                        <select class="form-select" id="rejectionReason" required>
                            <option value="">Select reason...</option>
                            <option value="incomplete_info">Incomplete Information</option>
                            <option value="inappropriate_content">Inappropriate Content</option>
                            <option value="duplicate_posting">Duplicate Posting</option>
                            <option value="invalid_company">Invalid Company</option>
                            <option value="policy_violation">Policy Violation</option>
                            <option value="salary_issues">Salary Information Issues</option>
                            <option value="other">Other</option>
                        </select>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Detailed Explanation *</label>
                        <textarea class="form-control" id="rejectionDetails" rows="4" required placeholder="Provide detailed explanation for the rejection..."></textarea>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Improvement Suggestions</label>
                        <textarea class="form-control" id="improvementSuggestions" rows="3" placeholder="Suggest how the employer can improve the job post..."></textarea>
                    </div>
                    <div class="form-check">
                        <input class="form-check-input" type="checkbox" id="allowResubmission" checked>
                        <label class="form-check-label" for="allowResubmission">
                            Allow employer to resubmit after corrections
                        </label>
                    </div>
                </form>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                <button type="button" class="btn btn-danger" onclick="confirmRejection()">
                    <i class="fas fa-times me-1"></i>Reject Job Post
                </button>
            </div>
        </div>
    </div>
</div>

<!-- Request Changes Modal -->
<div class="modal fade" id="requestChangesModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title"><i class="fas fa-edit me-2"></i>Request Changes</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <div class="alert alert-warning">
                    <i class="fas fa-exclamation-triangle me-2"></i>
                    <strong>Note:</strong> The job post will remain pending until the requested changes are made.
                </div>
                <form id="requestChangesForm">
                    <div class="mb-3">
                        <label class="form-label">Changes Required *</label>
                        <textarea class="form-control" id="changesRequired" rows="4" required placeholder="Specify what changes are needed..."></textarea>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Priority Level</label>
                        <select class="form-select" id="changesPriority">
                            <option value="low">Low</option>
                            <option value="normal" selected>Normal</option>
                            <option value="high">High</option>
                            <option value="urgent">Urgent</option>
                        </select>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Deadline for Changes</label>
                        <input type="date" class="form-control" id="changesDeadline">
                    </div>
                </form>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                <button type="button" class="btn btn-warning" onclick="confirmRequestChanges()">
                    <i class="fas fa-edit me-1"></i>Request Changes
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
        loadPendingJobs();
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
            if (link.getAttribute('href') === 'Pending-job-posts.jsp') {
                link.classList.add('active');
            }
        });
    }

    function updatePageTitle() {
        const pageTitle = document.getElementById('pageTitle');
        if (pageTitle) {
            pageTitle.textContent = 'Pending Job Posts';
        }
    }

    function loadPendingJobs() {
        // Simulate loading data - Replace with actual AJAX call
        console.log('Loading pending job posts...');
    }

    function applyFilters() {
        const searchTerm = document.getElementById('searchInput').value;
        const dateFilter = document.getElementById('dateFilter').value;
        const priorityFilter = document.getElementById('priorityFilter').value;

        console.log('Applying filters:', { searchTerm, dateFilter, priorityFilter });
        filterJobs();
    }

    function filterJobs() {
        // Implementation for filtering jobs
        console.log('Filtering pending jobs...');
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

        // Simulate loading job details
        const jobDetails = {
            1: {
                title: 'Senior Software Engineer',
                company: 'TechInnovate Solutions',
                location: 'San Francisco, CA',
                salary: '$90,000 - $130,000',
                type: 'Full-time',
                description: 'We are seeking a Senior Software Engineer to join our dynamic team...',
                requirements: ['5+ years experience', 'JavaScript, React, Node.js', 'Bachelor\'s degree'],
                benefits: ['Health Insurance', '401k', 'Remote Work Options'],
                submittedDate: '2025-08-20'
            }
        };

        const job = jobDetails[jobId] || {};

        document.getElementById('jobDetailsContent').innerHTML = `
            <div class="row">
                <div class="col-md-8">
                    <h6>Job Information</h6>
                    <p><strong>Title:</strong> ${job.title || 'N/A'}</p>
                    <p><strong>Company:</strong> ${job.company || 'N/A'}</p>
                    <p><strong>Location:</strong> ${job.location || 'N/A'}</p>
                    <p><strong>Salary:</strong> ${job.salary || 'N/A'}</p>
                    <p><strong>Type:</strong> ${job.type || 'N/A'}</p>
                    <p><strong>Submitted:</strong> ${job.submittedDate || 'N/A'}</p>
                </div>
                <div class="col-md-4">
                    <h6>Review Checklist</h6>
                    <div class="form-check">
                        <input class="form-check-input" type="checkbox" id="checkCompanyInfo">
                        <label class="form-check-label">Company Information Valid</label>
                    </div>
                    <div class="form-check">
                        <input class="form-check-input" type="checkbox" id="checkJobDetails">
                        <label class="form-check-label">Job Details Complete</label>
                    </div>
                    <div class="form-check">
                        <input class="form-check-input" type="checkbox" id="checkSalaryInfo">
                        <label class="form-check-label">Salary Information Clear</label>
                    </div>
                    <div class="form-check">
                        <input class="form-check-input" type="checkbox" id="checkCompliance">
                        <label class="form-check-label">Policy Compliance</label>
                    </div>
                </div>
            </div>
            <div class="mt-3">
                <h6>Job Description</h6>
                <p>${job.description || 'No description available.'}</p>
            </div>
            <div class="row mt-3">
                <div class="col-md-6">
                    <h6>Requirements</h6>
                    <ul>
                        ${(job.requirements || []).map(req => `<li>${req}</li>`).join('')}
                    </ul>
                </div>
                <div class="col-md-6">
                    <h6>Benefits</h6>
                    <ul>
                        ${(job.benefits || []).map(benefit => `<li>${benefit}</li>`).join('')}
                    </ul>
                </div>
            </div>
        `;

        const modal = new bootstrap.Modal(document.getElementById('jobDetailsModal'));
        modal.show();
    }

    function approveJobPost(jobId) {
        currentJobId = jobId;
        const modal = new bootstrap.Modal(document.getElementById('approvalModal'));
        modal.show();
        document.getElementById('approvalForm').reset();
    }

    function approveFromModal() {
        if (currentJobId) {
            approveJobPost(currentJobId);
        }
        bootstrap.Modal.getInstance(document.getElementById('jobDetailsModal')).hide();
    }

    function confirmApproval() {
        const notes = document.getElementById('approvalNotes').value;
        const sendNotification = document.getElementById('sendNotification').checked;

        if (confirm('Are you sure you want to approve this job post?')) {
            console.log('Approving job post:', {
                jobId: currentJobId,
                notes: notes,
                sendNotification: sendNotification
            });

            alert('Job post has been approved successfully!');
            bootstrap.Modal.getInstance(document.getElementById('approvalModal')).hide();
            loadPendingJobs();
        }
    }

    function rejectJobPost(jobId) {
        currentJobId = jobId;
        const modal = new bootstrap.Modal(document.getElementById('rejectionModal'));
        modal.show();
        document.getElementById('rejectionForm').reset();
    }

    function rejectFromModal() {
        if (currentJobId) {
            rejectJobPost(currentJobId);
        }
        bootstrap.Modal.getInstance(document.getElementById('jobDetailsModal')).hide();
    }

    function confirmRejection() {
        const reason = document.getElementById('rejectionReason').value;
        const details = document.getElementById('rejectionDetails').value;
        const suggestions = document.getElementById('improvementSuggestions').value;
        const allowResubmission = document.getElementById('allowResubmission').checked;

        if (!reason || !details) {
            alert('Please fill in all required fields.');
            return;
        }

        if (confirm('Are you sure you want to reject this job post?')) {
            console.log('Rejecting job post:', {
                jobId: currentJobId,
                reason: reason,
                details: details,
                suggestions: suggestions,
                allowResubmission: allowResubmission
            });

            alert('Job post has been rejected successfully!');
            bootstrap.Modal.getInstance(document.getElementById('rejectionModal')).hide();
            loadPendingJobs();
        }
    }

    function requestChanges(jobId) {
        currentJobId = jobId;
        const modal = new bootstrap.Modal(document.getElementById('requestChangesModal'));
        modal.show();
        document.getElementById('requestChangesForm').reset();

        // Set default deadline to 7 days from now
        const deadline = new Date();
        deadline.setDate(deadline.getDate() + 7);
        document.getElementById('changesDeadline').value = deadline.toISOString().split('T')[0];
    }

    function requestChangesFromModal() {
        if (currentJobId) {
            requestChanges(currentJobId);
        }
        bootstrap.Modal.getInstance(document.getElementById('jobDetailsModal')).hide();
    }

    function confirmRequestChanges() {
        const changes = document.getElementById('changesRequired').value;
        const priority = document.getElementById('changesPriority').value;
        const deadline = document.getElementById('changesDeadline').value;

        if (!changes.trim()) {
            alert('Please specify what changes are required.');
            return;
        }

        if (confirm('Are you sure you want to request changes for this job post?')) {
            console.log('Requesting changes for job post:', {
                jobId: currentJobId,
                changes: changes,
                priority: priority,
                deadline: deadline
            });

            alert('Change request has been sent to the employer!');
            bootstrap.Modal.getInstance(document.getElementById('requestChangesModal')).hide();
            loadPendingJobs();
        }
    }

    function bulkApprove() {
        const checkboxes = document.querySelectorAll('.job-checkbox:checked');
        if (checkboxes.length === 0) {
            alert('Please select at least one job post to approve.');
            return;
        }

        const selectedJobIds = Array.from(checkboxes).map(cb => cb.value);

        if (confirm(`Are you sure you want to approve ${selectedJobIds.length} job posts?`)) {
            console.log('Bulk approving jobs:', selectedJobIds);
            alert('Selected job posts have been approved!');

            document.getElementById('selectAll').checked = false;
            checkboxes.forEach(cb => cb.checked = false);
            loadPendingJobs();
        }
    }

    function bulkReject() {
        const checkboxes = document.querySelectorAll('.job-checkbox:checked');
        if (checkboxes.length === 0) {
            alert('Please select at least one job post to reject.');
            return;
        }

        const selectedJobIds = Array.from(checkboxes).map(cb => cb.value);

        if (confirm(`Are you sure you want to reject ${selectedJobIds.length} job posts? This will require individual rejection reasons.`)) {
            alert('Please process rejections individually to provide proper feedback to employers.');
        }
    }

    function exportData() {
        const format = prompt('Export format:\n1. CSV\n2. Excel\n3. PDF\n\nEnter choice (1-3):', '1');

        if (format && ['1', '2', '3'].includes(format)) {
            const formats = { '1': 'CSV', '2': 'Excel', '3': 'PDF' };
            console.log('Exporting pending jobs data as:', formats[format]);
            alert(`Exporting data as ${formats[format]}...`);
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

    @media (max-width: 768px) {
        .btn-group-sm {
            display: flex;
            flex-direction: column;
            gap: 2px;
        }

        .btn-group-sm .btn {
            border-radius: 4px !important;
        }
    }
</style>

</body>
</html>