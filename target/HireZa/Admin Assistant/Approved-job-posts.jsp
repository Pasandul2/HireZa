<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Approved Job Posts - HireZa Admin Assistant</title>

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
            <a href="Approved-job-posts.jsp" class="nav-link active">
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
            <h1 class="page-title" id="pageTitle">Approved Job Posts</h1>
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
            <h2><i class="fas fa-check-circle me-2"></i>Approved Job Posts</h2>
            <p>Manage and monitor all approved job posts. Send confirmation notifications and track post performance.</p>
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
                        <label class="form-label">Filter by Category</label>
                        <select class="form-select" id="categoryFilter">
                            <option value="">All Categories</option>
                            <option value="technology">Technology</option>
                            <option value="marketing">Marketing</option>
                            <option value="finance">Finance</option>
                            <option value="healthcare">Healthcare</option>
                            <option value="education">Education</option>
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
                        <div class="stats-icon mx-auto mb-3" style="background: var(--accent-success-100); color: var(--accent-success-600);">
                            <i class="fas fa-check-circle"></i>
                        </div>
                        <h3 class="stats-number" id="totalApproved">142</h3>
                        <p class="text-muted mb-0">Total Approved</p>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card text-center">
                    <div class="card-body">
                        <div class="stats-icon mx-auto mb-3" style="background: var(--brand-primary-100); color: var(--brand-primary-600);">
                            <i class="fas fa-calendar-day"></i>
                        </div>
                        <h3 class="stats-number" id="todayApproved">8</h3>
                        <p class="text-muted mb-0">Approved Today</p>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card text-center">
                    <div class="card-body">
                        <div class="stats-icon mx-auto mb-3" style="background: var(--accent-warning-100); color: var(--accent-warning-600);">
                            <i class="fas fa-eye"></i>
                        </div>
                        <h3 class="stats-number" id="totalViews">2,847</h3>
                        <p class="text-muted mb-0">Total Views</p>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card text-center">
                    <div class="card-body">
                        <div class="stats-icon mx-auto mb-3" style="background: var(--neutral-200); color: var(--neutral-600);">
                            <i class="fas fa-users"></i>
                        </div>
                        <h3 class="stats-number" id="totalApplications">456</h3>
                        <p class="text-muted mb-0">Applications</p>
                    </div>
                </div>
            </div>
        </div>

        <!-- Approved Job Posts Table -->
        <div class="card">
            <div class="card-header d-flex justify-content-between align-items-center">
                <h5 class="mb-0"><i class="fas fa-list me-2"></i>Approved Job Posts</h5>
                <div class="d-flex gap-2">
                    <button class="btn btn-outline-secondary btn-sm" onclick="exportData()">
                        <i class="fas fa-download"></i> Export
                    </button>
                    <button class="btn btn-primary btn-sm" onclick="sendBulkReminders()">
                        <i class="fas fa-paper-plane"></i> Send Reminders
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
                            <th>Category</th>
                            <th>Posted Date</th>
                            <th>Approved Date</th>
                            <th>Views</th>
                            <th>Applications</th>
                            <th>Status</th>
                            <th>Actions</th>
                        </tr>
                        </thead>
                        <tbody id="approvedJobsTable">
                        <tr>
                            <td><input type="checkbox" class="form-check-input job-checkbox" value="1"></td>
                            <td>
                                <strong>Senior Java Developer</strong><br>
                                <small class="text-muted">Full-time • Remote</small>
                            </td>
                            <td>TechCorp Ltd</td>
                            <td><span class="badge bg-primary">Technology</span></td>
                            <td>2025-08-20</td>
                            <td>2025-08-21</td>
                            <td>145</td>
                            <td>23</td>
                            <td><span class="status-badge active">Active</span></td>
                            <td>
                                <div class="btn-group btn-group-sm">
                                    <button class="btn btn-outline-secondary" onclick="viewJobPost(1)" title="View Details">
                                        <i class="fas fa-eye"></i>
                                    </button>
                                    <button class="btn btn-outline-primary" onclick="sendReminder(1)" title="Send Reminder">
                                        <i class="fas fa-paper-plane"></i>
                                    </button>
                                    <button class="btn btn-outline-warning" onclick="editJobPost(1)" title="Edit">
                                        <i class="fas fa-edit"></i>
                                    </button>
                                    <button class="btn btn-outline-danger" onclick="deactivateJobPost(1)" title="Deactivate">
                                        <i class="fas fa-ban"></i>
                                    </button>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td><input type="checkbox" class="form-check-input job-checkbox" value="2"></td>
                            <td>
                                <strong>Frontend Developer</strong><br>
                                <small class="text-muted">Full-time • On-site</small>
                            </td>
                            <td>Digital Agency</td>
                            <td><span class="badge bg-primary">Technology</span></td>
                            <td>2025-08-19</td>
                            <td>2025-08-21</td>
                            <td>89</td>
                            <td>12</td>
                            <td><span class="status-badge active">Active</span></td>
                            <td>
                                <div class="btn-group btn-group-sm">
                                    <button class="btn btn-outline-secondary" onclick="viewJobPost(2)" title="View Details">
                                        <i class="fas fa-eye"></i>
                                    </button>
                                    <button class="btn btn-outline-primary" onclick="sendReminder(2)" title="Send Reminder">
                                        <i class="fas fa-paper-plane"></i>
                                    </button>
                                    <button class="btn btn-outline-warning" onclick="editJobPost(2)" title="Edit">
                                        <i class="fas fa-edit"></i>
                                    </button>
                                    <button class="btn btn-outline-danger" onclick="deactivateJobPost(2)" title="Deactivate">
                                        <i class="fas fa-ban"></i>
                                    </button>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td><input type="checkbox" class="form-check-input job-checkbox" value="3"></td>
                            <td>
                                <strong>Marketing Manager</strong><br>
                                <small class="text-muted">Full-time • Hybrid</small>
                            </td>
                            <td>Creative Solutions</td>
                            <td><span class="badge bg-success">Marketing</span></td>
                            <td>2025-08-18</td>
                            <td>2025-08-20</td>
                            <td>234</td>
                            <td>45</td>
                            <td><span class="status-badge active">Active</span></td>
                            <td>
                                <div class="btn-group btn-group-sm">
                                    <button class="btn btn-outline-secondary" onclick="viewJobPost(3)" title="View Details">
                                        <i class="fas fa-eye"></i>
                                    </button>
                                    <button class="btn btn-outline-primary" onclick="sendReminder(3)" title="Send Reminder">
                                        <i class="fas fa-paper-plane"></i>
                                    </button>
                                    <button class="btn btn-outline-warning" onclick="editJobPost(3)" title="Edit">
                                        <i class="fas fa-edit"></i>
                                    </button>
                                    <button class="btn btn-outline-danger" onclick="deactivateJobPost(3)" title="Deactivate">
                                        <i class="fas fa-ban"></i>
                                    </button>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td><input type="checkbox" class="form-check-input job-checkbox" value="4"></td>
                            <td>
                                <strong>Financial Analyst</strong><br>
                                <small class="text-muted">Full-time • On-site</small>
                            </td>
                            <td>Finance Pro Inc</td>
                            <td><span class="badge bg-warning">Finance</span></td>
                            <td>2025-08-17</td>
                            <td>2025-08-19</td>
                            <td>156</td>
                            <td>31</td>
                            <td><span class="status-badge active">Active</span></td>
                            <td>
                                <div class="btn-group btn-group-sm">
                                    <button class="btn btn-outline-secondary" onclick="viewJobPost(4)" title="View Details">
                                        <i class="fas fa-eye"></i>
                                    </button>
                                    <button class="btn btn-outline-primary" onclick="sendReminder(4)" title="Send Reminder">
                                        <i class="fas fa-paper-plane"></i>
                                    </button>
                                    <button class="btn btn-outline-warning" onclick="editJobPost(4)" title="Edit">
                                        <i class="fas fa-edit"></i>
                                    </button>
                                    <button class="btn btn-outline-danger" onclick="deactivateJobPost(4)" title="Deactivate">
                                        <i class="fas fa-ban"></i>
                                    </button>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td><input type="checkbox" class="form-check-input job-checkbox" value="5"></td>
                            <td>
                                <strong>Registered Nurse</strong><br>
                                <small class="text-muted">Full-time • On-site</small>
                            </td>
                            <td>City Hospital</td>
                            <td><span class="badge bg-danger">Healthcare</span></td>
                            <td>2025-08-16</td>
                            <td>2025-08-18</td>
                            <td>178</td>
                            <td>67</td>
                            <td><span class="status-badge active">Active</span></td>
                            <td>
                                <div class="btn-group btn-group-sm">
                                    <button class="btn btn-outline-secondary" onclick="viewJobPost(5)" title="View Details">
                                        <i class="fas fa-eye"></i>
                                    </button>
                                    <button class="btn btn-outline-primary" onclick="sendReminder(5)" title="Send Reminder">
                                        <i class="fas fa-paper-plane"></i>
                                    </button>
                                    <button class="btn btn-outline-warning" onclick="editJobPost(5)" title="Edit">
                                        <i class="fas fa-edit"></i>
                                    </button>
                                    <button class="btn btn-outline-danger" onclick="deactivateJobPost(5)" title="Deactivate">
                                        <i class="fas fa-ban"></i>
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
                    Showing 1-5 of 142 approved job posts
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
                <h5 class="modal-title"><i class="fas fa-briefcase me-2"></i>Job Post Details</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body" id="jobDetailsContent">
                <!-- Job details will be loaded here -->
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                <button type="button" class="btn btn-primary" onclick="sendReminderFromModal()">
                    <i class="fas fa-paper-plane me-1"></i>Send Reminder
                </button>
            </div>
        </div>
    </div>
</div>

<!-- Send Reminder Modal -->
<div class="modal fade" id="sendReminderModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title"><i class="fas fa-paper-plane me-2"></i>Send Reminder</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <form id="reminderForm">
                    <div class="mb-3">
                        <label class="form-label">Reminder Type</label>
                        <select class="form-select" id="reminderType" required>
                            <option value="">Select reminder type...</option>
                            <option value="performance_update">Performance Update</option>
                            <option value="renewal_notice">Renewal Notice</option>
                            <option value="application_summary">Application Summary</option>
                            <option value="custom">Custom Message</option>
                        </select>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Subject</label>
                        <input type="text" class="form-control" id="reminderSubject" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Message</label>
                        <textarea class="form-control" id="reminderMessage" rows="4" required></textarea>
                    </div>
                </form>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                <button type="button" class="btn btn-primary" onclick="confirmSendReminder()">
                    <i class="fas fa-paper-plane me-1"></i>Send Reminder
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
        loadApprovedJobs();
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
            if (link.getAttribute('href') === 'Approved-job-posts.jsp') {
                link.classList.add('active');
            }
        });
    }

    function updatePageTitle() {
        const pageTitle = document.getElementById('pageTitle');
        if (pageTitle) {
            pageTitle.textContent = 'Approved Job Posts';
        }
    }

    function loadApprovedJobs() {
        // Simulate loading data - Replace with actual AJAX call
        console.log('Loading approved job posts...');
        // In real implementation, you would fetch data from backend
    }

    function applyFilters() {
        const searchTerm = document.getElementById('searchInput').value;
        const dateFilter = document.getElementById('dateFilter').value;
        const categoryFilter = document.getElementById('categoryFilter').value;

        console.log('Applying filters:', { searchTerm, dateFilter, categoryFilter });
        filterJobs();
    }

    function filterJobs() {
        // Implementation for filtering jobs based on search and filter criteria
        console.log('Filtering jobs...');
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
                title: 'Senior Java Developer',
                company: 'TechCorp Ltd',
                location: 'Remote',
                salary: '$80,000 - $120,000',
                description: 'We are looking for an experienced Java developer to join our team...',
                requirements: ['5+ years Java experience', 'Spring Framework', 'Microservices'],
                postedDate: '2025-08-20',
                approvedDate: '2025-08-21'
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
                    <p><strong>Salary:</strong> ${job.salary || 'N/A'}</p>
                </div>
                <div class="col-md-6">
                    <h6>Status Information</h6>
                    <p><strong>Posted Date:</strong> ${job.postedDate || 'N/A'}</p>
                    <p><strong>Approved Date:</strong> ${job.approvedDate || 'N/A'}</p>
                    <p><strong>Status:</strong> <span class="status-badge active">Active</span></p>
                </div>
            </div>
            <div class="mt-3">
                <h6>Job Description</h6>
                <p>${job.description || 'No description available.'}</p>
            </div>
        `;

        const modal = new bootstrap.Modal(document.getElementById('jobDetailsModal'));
        modal.show();
    }

    function sendReminder(jobId) {
        currentJobId = jobId;
        const modal = new bootstrap.Modal(document.getElementById('sendReminderModal'));
        modal.show();

        // Pre-fill form based on reminder type
        setupReminderForm();
    }

    function sendReminderFromModal() {
        if (currentJobId) {
            sendReminder(currentJobId);
        }
        bootstrap.Modal.getInstance(document.getElementById('jobDetailsModal')).hide();
    }

    function setupReminderForm() {
        const reminderType = document.getElementById('reminderType');
        const reminderSubject = document.getElementById('reminderSubject');
        const reminderMessage = document.getElementById('reminderMessage');

        reminderType.addEventListener('change', (e) => {
            const templates = {
                'performance_update': {
                    subject: 'Job Post Performance Update - ' + (currentJobId ? `Job ID: ${currentJobId}` : ''),
                    message: 'Dear Employer,\n\nWe wanted to update you on the performance of your approved job posting. Your job post is currently active and receiving applications.\n\nBest regards,\nHireZa Admin Team'
                },
                'renewal_notice': {
                    subject: 'Job Post Renewal Notice',
                    message: 'Dear Employer,\n\nThis is a reminder that your job posting will expire soon. Please let us know if you would like to renew or extend the posting period.\n\nBest regards,\nHireZa Admin Team'
                },
                'application_summary': {
                    subject: 'Application Summary Report',
                    message: 'Dear Employer,\n\nPlease find below a summary of applications received for your job posting. We encourage you to review and respond to qualified candidates.\n\nBest regards,\nHireZa Admin Team'
                },
                'custom': {
                    subject: '',
                    message: ''
                }
            };

            const template = templates[e.target.value];
            if (template) {
                reminderSubject.value = template.subject;
                reminderMessage.value = template.message;
            }
        });
    }

    function confirmSendReminder() {
        const form = document.getElementById('reminderForm');
        const reminderType = document.getElementById('reminderType').value;
        const subject = document.getElementById('reminderSubject').value;
        const message = document.getElementById('reminderMessage').value;

        if (!reminderType || !subject || !message) {
            alert('Please fill in all required fields.');
            return;
        }

        if (confirm('Are you sure you want to send this reminder?')) {
            // Simulate sending reminder - Replace with actual AJAX call
            console.log('Sending reminder:', {
                jobId: currentJobId,
                type: reminderType,
                subject: subject,
                message: message
            });

            // Show success message
            alert('Reminder sent successfully!');

            // Close modal
            bootstrap.Modal.getInstance(document.getElementById('sendReminderModal')).hide();

            // Reset form
            form.reset();
        }
    }

    function sendBulkReminders() {
        const checkboxes = document.querySelectorAll('.job-checkbox:checked');
        if (checkboxes.length === 0) {
            alert('Please select at least one job post to send reminders.');
            return;
        }

        const selectedJobIds = Array.from(checkboxes).map(cb => cb.value);

        if (confirm(`Are you sure you want to send reminders for ${selectedJobIds.length} job posts?`)) {
            // Simulate bulk reminder sending - Replace with actual AJAX call
            console.log('Sending bulk reminders for jobs:', selectedJobIds);
            alert('Bulk reminders sent successfully!');

            // Uncheck all checkboxes
            document.getElementById('selectAll').checked = false;
            checkboxes.forEach(cb => cb.checked = false);
        }
    }

    function editJobPost(jobId) {
        // Redirect to edit page or open edit modal
        window.location.href = `edit-job-post.jsp?id=${jobId}`;
    }

    function deactivateJobPost(jobId) {
        if (confirm('Are you sure you want to deactivate this job post? This will make it unavailable to job seekers.')) {
            // Simulate deactivation - Replace with actual AJAX call
            console.log('Deactivating job post:', jobId);
            alert('Job post has been deactivated successfully!');

            // Refresh the table or update the row
            loadApprovedJobs();
        }
    }

    function exportData() {
        const format = prompt('Export format:\n1. CSV\n2. Excel\n3. PDF\n\nEnter choice (1-3):', '1');

        if (format && ['1', '2', '3'].includes(format)) {
            const formats = { '1': 'CSV', '2': 'Excel', '3': 'PDF' };
            console.log('Exporting approved jobs data as:', formats[format]);
            alert(`Exporting data as ${formats[format]}...`);

            // Simulate export - Replace with actual export functionality
            // window.location.href = `export-approved-jobs.jsp?format=${formats[format].toLowerCase()}`;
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
    /* Additional custom styles for approved job posts page */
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
    }

    @media (max-width: 576px) {
        .card-header .d-flex {
            flex-direction: column;
            gap: 10px;
        }

        .stats-grid {
            grid-template-columns: 1fr;
        }
    }
</style>

</body>
</html>