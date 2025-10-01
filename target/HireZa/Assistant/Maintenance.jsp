<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <link rel="icon" href="${pageContext.request.contextPath}/images/index/favicon.png" sizes="16x16" type="image/png">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Data Maintenance</title>

    <!-- Bootstrap -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <!-- Custom CSS -->
    <link rel="stylesheet" href="../css/assistant.css">

    <style>
        /* nav bar border remove */
        .top-navbar,
        .sidebar,
        .content-area,
        .table {
            border: none !important;
            box-shadow: none !important;
        }
        /* Remove the horizontal line below the logo */
        .sidebar-brand {
            border-bottom: none !important;
        }

        /* Additional styles for the maintenance page */
        .badge {
            font-size: 0.75rem;
            padding: 0.35em 0.65em;
        }

        .table td {
            vertical-align: middle;
        }

        .status-badge {
            padding: 0.35em 0.65em;
            border-radius: 0.25rem;
            font-size: 0.75rem;
            font-weight: 600;
        }

        .status-badge.active {
            background-color: #d1fae5;
            color: #065f46;
        }

        .status-badge.pending {
            background-color: #fef3c7;
            color: #92400e;
        }

        .status-badge.rejected {
            background-color: #fee2e2;
            color: #991b1b;
        }

        .status-badge.expired {
            background-color: #e5e7eb;
            color: #374151;
        }

        .stats-icon {
            width: 60px;
            height: 60px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
        }

        .stats-number {
            font-size: 2.5rem;
            font-weight: bold;
            margin: 10px 0;
        }
    </style>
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
            <a href="Reminder-history.jsp" class="nav-link">
                <i class="fas fa-history"></i>
                <span class="nav-text">Reminder History</span>
            </a>
        </li>

        <li class="nav-header">Data Management</li>
        <li class="nav-item">
            <a href="Maintenance.jsp" class="nav-link active">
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
            <h1 class="page-title" id="pageTitle">Data Maintenance</h1>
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
                        <a href="assistant-settings.jsp" class="dropdown-item-custom">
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

    <!-- Data Maintenance Content -->
    <div class="content-area">
        <!-- Welcome Section -->
        <div class="welcome-section">
            <h2><i class="fas fa-database me-2"></i>Data Maintenance Center</h2>
            <p>Manage system data, perform cleanup operations, backup/restore data, and maintain database integrity.</p>
        </div>

        <!-- Statistics Cards -->
        <div class="row mb-4">
            <div class="col-md-3">
                <div class="card text-center">
                    <div class="card-body">
                        <div class="stats-icon mx-auto mb-3" style="background: var(--accent-success-100); color: var(--accent-success-600);">
                            <i class="fas fa-database"></i>
                        </div>
                        <h3 class="stats-number" id="totalRecords">0</h3>
                        <p class="text-muted mb-0">Total Records</p>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card text-center">
                    <div class="card-body">
                        <div class="stats-icon mx-auto mb-3" style="background: var(--brand-primary-100); color: var(--brand-primary-600);">
                            <i class="fas fa-briefcase"></i>
                        </div>
                        <h3 class="stats-number" id="jobPostsCount">0</h3>
                        <p class="text-muted mb-0">Job Posts</p>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card text-center">
                    <div class="card-body">
                        <div class="stats-icon mx-auto mb-3" style="background: #f0fdf4; color: #16a34a;">
                            <i class="fas fa-users"></i>
                        </div>
                        <h3 class="stats-number" id="usersCount">0</h3>
                        <p class="text-muted mb-0">Users</p>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card text-center">
                    <div class="card-body">
                        <div class="stats-icon mx-auto mb-3" style="background: #fef7cd; color: #d97706;">
                            <i class="fas fa-file-alt"></i>
                        </div>
                        <h3 class="stats-number" id="applicationsCount">0</h3>
                        <p class="text-muted mb-0">Applications</p>
                    </div>
                </div>
            </div>
        </div>

        <!-- Job Posts Table -->
        <div class="card">
            <div class="card-header d-flex justify-content-between align-items-center">
                <h5 class="mb-0"><i class="fas fa-list me-2"></i>All Job Posts</h5>
                <div class="d-flex gap-2">
                    <button class="btn btn-sm btn-outline-secondary" onclick="refreshStats()">
                        <i class="fas fa-sync-alt"></i> Refresh
                    </button>
                </div>
            </div>
            <div class="card-body p-0">
                <div class="table-container">
                    <table class="table mb-0">
                        <thead>
                        <tr>
                            <th>Job Title</th>
                            <th>Company</th>
                            <th>Industry</th>
                            <th>Posted Date</th>
                            <th>Status</th>
                            <th>Actions</th>
                        </tr>
                        </thead>
                        <tbody id="allJobsTable">
                        <!-- Data will be populated by JavaScript -->
                        <tr>
                            <td colspan="6" class="text-center py-4">
                                <i class="fas fa-spinner fa-spin fa-2x text-primary mb-2"></i>
                                <p class="text-muted">Loading job posts...</p>
                            </td>
                        </tr>
                        </tbody>
                    </table>
                </div>
            </div>
            <div class="card-footer d-flex justify-content-between align-items-center">
                <div class="text-muted">
                    Showing <span id="showingCount">0</span> of <span id="totalCount">0</span> job posts
                </div>
                <div>
                    <button class="btn btn-sm btn-outline-primary" id="prevPageBtn" disabled>
                        <i class="fas fa-chevron-left"></i> Previous
                    </button>
                    <span class="mx-2">Page <span id="currentPage">1</span></span>
                    <button class="btn btn-sm btn-outline-primary" id="nextPageBtn" disabled>
                        Next <i class="fas fa-chevron-right"></i>
                    </button>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Modals -->
<!-- Progress Modal -->
<div class="modal fade" id="progressModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">Processing...</h5>
            </div>
            <div class="modal-body">
                <p id="progressLabel">Starting operation...</p>
                <div class="progress mb-3">
                    <div class="progress-bar" id="progressBar" role="progressbar" style="width: 0%"></div>
                </div>
                <p class="text-center mb-0" id="progressPercent">0%</p>
                <p class="text-muted small mt-2" id="progressDetails"></p>
            </div>
        </div>
    </div>
</div>

<!-- Confirmation Modal -->
<div class="modal fade" id="confirmModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">Confirm Action</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <p id="confirmMessage">Are you sure you want to proceed?</p>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                <button type="button" class="btn btn-primary" id="confirmBtn">Confirm</button>
            </div>
        </div>
    </div>
</div>

<!-- Success Modal -->
<div class="modal fade" id="successModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title text-success"><i class="fas fa-check-circle me-2"></i>Success</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <p id="successMessage">Operation completed successfully!</p>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-success" data-bs-dismiss="modal">OK</button>
            </div>
        </div>
    </div>
</div>

<!-- JavaScript -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/js/bootstrap.bundle.min.js"></script>
<script>
    // Sample job data for demonstration
    const sampleJobData = [
        {
            id: 1,
            jobTitle: "Senior Software Engineer",
            company: "Tech Solutions Inc.",
            industry: "Technology",
            postedDate: "2023-10-15",
            status: "approved",
            employmentType: "Full-time",
            workMode: "Remote"
        },
        {
            id: 2,
            jobTitle: "Marketing Manager",
            company: "Creative Agency Co.",
            industry: "Marketing",
            postedDate: "2023-10-14",
            status: "pending",
            employmentType: "Full-time",
            workMode: "Hybrid"
        },
        {
            id: 3,
            jobTitle: "Financial Analyst",
            company: "Global Finance Corp.",
            industry: "Finance",
            postedDate: "2023-10-10",
            status: "approved",
            employmentType: "Full-time",
            workMode: "On-site"
        },
        {
            id: 4,
            jobTitle: "HR Specialist",
            company: "People First Ltd.",
            industry: "Human Resources",
            postedDate: "2023-10-05",
            status: "rejected",
            employmentType: "Part-time",
            workMode: "Remote"
        },
        {
            id: 5,
            jobTitle: "Data Scientist",
            company: "Data Insights LLC",
            industry: "Technology",
            postedDate: "2023-10-01",
            status: "approved",
            employmentType: "Full-time",
            workMode: "Remote"
        },
        {
            id: 6,
            jobTitle: "Sales Representative",
            company: "Sales Pro Inc.",
            industry: "Sales",
            postedDate: "2023-09-28",
            status: "expired",
            employmentType: "Full-time",
            workMode: "On-site"
        }
    ];

    // Pagination variables
    let currentPage = 1;
    const itemsPerPage = 5;
    let filteredJobs = [];

    document.addEventListener('DOMContentLoaded', () => {
        initializeDataMaintenance();
        setupSidebar();
        setupProfileDropdown();
        setupForms();
        loadStatistics();
        loadJobPosts();
        setupPagination();
    });

    function initializeDataMaintenance() {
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

    function setupForms() {
        // CSV Import Form
        const csvImportForm = document.getElementById('csvImportForm');
        if (csvImportForm) {
            csvImportForm.addEventListener('submit', (e) => {
                e.preventDefault();
                importCSVData();
            });
        }

        // Database Restore Form
        const restoreForm = document.getElementById('restoreForm');
        if (restoreForm) {
            restoreForm.addEventListener('submit', (e) => {
                e.preventDefault();
                restoreDatabase();
            });
        }

        // Enable/disable restore button based on confirmation checkbox
        const confirmRestore = document.getElementById('confirmRestore');
        if (confirmRestore) {
            confirmRestore.addEventListener('change', (e) => {
                const restoreBtn = document.getElementById('restoreBtn');
                if (restoreBtn) {
                    restoreBtn.disabled = !e.target.checked;
                }
            });
        }
    }

    function loadStatistics() {
        // Simulate loading database statistics
        setTimeout(() => {
            document.getElementById('totalRecords').textContent = '15,487';
            document.getElementById('jobPostsCount').textContent = '2,345';
            document.getElementById('usersCount').textContent = '8,934';
            document.getElementById('applicationsCount').textContent = '4,208';
            document.getElementById('lastUpdated').textContent = new Date().toLocaleString();
        }, 1000);
    }

    function loadJobPosts() {
        // In a real application, this would fetch data from the server
        filteredJobs = [...sampleJobData];
        renderJobPosts();
        updatePaginationInfo();
    }

    function renderJobPosts() {
        const tableBody = document.getElementById('allJobsTable');
        if (!tableBody) return;

        // Calculate start and end indices for current page
        const startIndex = (currentPage - 1) * itemsPerPage;
        const endIndex = Math.min(startIndex + itemsPerPage, filteredJobs.length);
        const jobsToShow = filteredJobs.slice(startIndex, endIndex);

        if (jobsToShow.length === 0) {
            tableBody.innerHTML = `
                <tr>
                    <td colspan="6" class="text-center py-4">
                        <i class="fas fa-info-circle fa-2x text-muted mb-2"></i>
                        <p class="text-muted">No job posts found.</p>
                    </td>
                </tr>
            `;
            return;
        }

        let tableHTML = '';
        jobsToShow.forEach(job => {
            const badgeClass = getIndustryBadgeClass(job.industry);
            const statusClass = getStatusBadgeClass(job.status);
            const statusText = getStatusText(job.status);

            tableHTML += `
                <tr>
                    <td>
                        <strong>${job.jobTitle}</strong><br>
                        <small class="text-muted">
                            ${job.employmentType} • ${job.workMode}
                        </small>
                    </td>
                    <td>${job.company}</td>
                    <td><span class="badge ${badgeClass}">${job.industry}</span></td>
                    <td>${job.postedDate}</td>
                    <td><span class="status-badge ${statusClass}">${statusText}</span></td>
                    <td>
                        <div class="btn-group btn-group-sm">
                            <button class="btn btn-outline-primary" title="View Details">
                                <i class="fas fa-eye"></i>
                            </button>
                            <button class="btn btn-outline-secondary" title="Edit">
                                <i class="fas fa-edit"></i>
                            </button>
                            <button class="btn btn-outline-danger" title="Delete">
                                <i class="fas fa-trash"></i>
                            </button>
                        </div>
                    </td>
                </tr>
            `;
        });

        tableBody.innerHTML = tableHTML;
    }

    function setupPagination() {
        const prevPageBtn = document.getElementById('prevPageBtn');
        const nextPageBtn = document.getElementById('nextPageBtn');
        const currentPageSpan = document.getElementById('currentPage');

        if (prevPageBtn) {
            prevPageBtn.addEventListener('click', () => {
                if (currentPage > 1) {
                    currentPage--;
                    renderJobPosts();
                    updatePaginationInfo();
                }
            });
        }

        if (nextPageBtn) {
            nextPageBtn.addEventListener('click', () => {
                const totalPages = Math.ceil(filteredJobs.length / itemsPerPage);
                if (currentPage < totalPages) {
                    currentPage++;
                    renderJobPosts();
                    updatePaginationInfo();
                }
            });
        }
    }

    function updatePaginationInfo() {
        const totalPages = Math.ceil(filteredJobs.length / itemsPerPage);
        const startIndex = (currentPage - 1) * itemsPerPage + 1;
        const endIndex = Math.min(startIndex + itemsPerPage - 1, filteredJobs.length);

        document.getElementById('showingCount').textContent = `${startIndex}-${endIndex}`;
        document.getElementById('totalCount').textContent = filteredJobs.length;
        document.getElementById('currentPage').textContent = currentPage;

        const prevPageBtn = document.getElementById('prevPageBtn');
        const nextPageBtn = document.getElementById('nextPageBtn');

        if (prevPageBtn) {
            prevPageBtn.disabled = currentPage === 1;
        }

        if (nextPageBtn) {
            nextPageBtn.disabled = currentPage === totalPages;
        }
    }

    function getIndustryBadgeClass(industry) {
        if (!industry || industry === "Not Specified") return "bg-secondary";

        const industryLower = industry.toLowerCase();

        if (industryLower.includes("technology") || industryLower.includes("tech") ||
            industryLower.includes("software") || industryLower.includes("it") ||
            industryLower.includes("computer") || industryLower.includes("information")) {
            return "bg-primary";
        } else if (industryLower.includes("marketing") || industryLower.includes("advertising") ||
            industryLower.includes("sales") || industryLower.includes("brand") ||
            industryLower.includes("digital")) {
            return "bg-success";
        } else if (industryLower.includes("finance") || industryLower.includes("banking") ||
            industryLower.includes("accounting") || industryLower.includes("investment") ||
            industryLower.includes("financial")) {
            return "bg-warning text-dark";
        } else if (industryLower.includes("health") || industryLower.includes("medical") ||
            industryLower.includes("care") || industryLower.includes("hospital") ||
            industryLower.includes("pharmaceutical")) {
            return "bg-danger";
        } else if (industryLower.includes("education") || industryLower.includes("school") ||
            industryLower.includes("university") || industryLower.includes("training") ||
            industryLower.includes("academic")) {
            return "bg-info";
        } else if (industryLower.includes("manufacturing") || industryLower.includes("production") ||
            industryLower.includes("construction") || industryLower.includes("engineering") ||
            industryLower.includes("industrial")) {
            return "bg-dark";
        } else if (industryLower.includes("retail") || industryLower.includes("e-commerce") ||
            industryLower.includes("commerce") || industryLower.includes("shop") ||
            industryLower.includes("consumer")) {
            return "bg-secondary";
        } else if (industryLower.includes("consulting") || industryLower.includes("professional") ||
            industryLower.includes("services")) {
            return "bg-primary";
        } else if (industryLower.includes("media") || industryLower.includes("entertainment") ||
            industryLower.includes("creative") || industryLower.includes("design")) {
            return "bg-info";
        } else if (industryLower.includes("food") || industryLower.includes("beverage") ||
            industryLower.includes("restaurant") || industryLower.includes("hospitality")) {
            return "bg-warning text-dark";
        } else if (industryLower.includes("transport") || industryLower.includes("logistics") ||
            industryLower.includes("shipping") || industryLower.includes("delivery")) {
            return "bg-dark";
        } else {
            return "bg-secondary";
        }
    }

    function getStatusBadgeClass(status) {
        switch (status) {
            case "approved":
                return "active";
            case "pending":
                return "pending";
            case "rejected":
                return "rejected";
            case "expired":
                return "expired";
            default:
                return "pending";
        }
    }

    function getStatusText(status) {
        switch (status) {
            case "approved":
                return "Approved";
            case "pending":
                return "Pending";
            case "rejected":
                return "Rejected";
            case "expired":
                return "Expired";
            default:
                return status;
        }
    }

    function setActiveNavigation() {
        // Set the current page as active in the navigation
        const currentPath = window.location.pathname;
        const navLinks = document.querySelectorAll('.sidebar-nav a');

        navLinks.forEach(link => {
            if (link.getAttribute('href') === 'Maintenance.jsp' ||
                link.getAttribute('href').includes('Maintenance.jsp')) {
                link.classList.add('active');
            } else {
                link.classList.remove('active');
            }
        });
    }

    function updatePageTitle() {
        document.title = "Data Maintenance - HireZa Admin";
    }

    function refreshStats() {
        // Simulate refreshing statistics
        const statsNumbers = document.querySelectorAll('.stats-number');
        statsNumbers.forEach(stat => {
            stat.textContent = '0';
            setTimeout(() => {
                stat.textContent = Math.floor(Math.random() * 10000).toLocaleString();
            }, 500);
        });

        // Show loading indicator for job posts
        const tableBody = document.getElementById('allJobsTable');
        if (tableBody) {
            tableBody.innerHTML = `
                <tr>
                    <td colspan="6" class="text-center py-4">
                        <i class="fas fa-spinner fa-spin fa-2x text-primary mb-2"></i>
                        <p class="text-muted">Refreshing job posts...</p>
                    </td>
                </tr>
            `;
        }

        // Reload job posts after a short delay
        setTimeout(() => {
            loadJobPosts();
            showSuccessMessage('Data refreshed successfully');
        }, 1500);
    }

    function showBackupModal() {
        // In a real application, this would show a modal with backup options
        showProgressModal('Creating backup...', () => {
            // Simulate backup process
            simulateProgress(100, () => {
                showSuccessMessage('Backup created successfully');
            });
        });
    }

    function showCleanupModal() {
        // In a real application, this would show a modal with cleanup options
        const confirmModal = new bootstrap.Modal(document.getElementById('confirmModal'));
        document.getElementById('confirmMessage').textContent =
            'Are you sure you want to perform data cleanup? This action cannot be undone.';

        document.getElementById('confirmBtn').onclick = () => {
            confirmModal.hide();
            showProgressModal('Performing data cleanup...', () => {
                simulateProgress(100, () => {
                    showSuccessMessage('Data cleanup completed successfully');
                });
            });
        };

        confirmModal.show();
    }

    function exportData() {
        showProgressModal('Exporting data...', () => {
            simulateProgress(100, () => {
                showSuccessMessage('Data exported successfully');
            });
        });
    }

    function optimizeDatabase() {
        showProgressModal('Optimizing database...', () => {
            simulateProgress(100, () => {
                showSuccessMessage('Database optimization completed');
            });
        });
    }

    function importCSVData() {
        const fileInput = document.getElementById('csvFile');
        if (!fileInput.files.length) {
            alert('Please select a CSV file to import');
            return;
        }

        showProgressModal('Importing CSV data...', () => {
            simulateProgress(100, () => {
                showSuccessMessage('CSV data imported successfully');
            });
        });
    }

    function restoreDatabase() {
        const fileInput = document.getElementById('backupFile');
        if (!fileInput.files.length) {
            alert('Please select a backup file to restore');
            return;
        }

        const confirmModal = new bootstrap.Modal(document.getElementById('confirmModal'));
        document.getElementById('confirmMessage').textContent =
            'Are you sure you want to restore the database? This will overwrite all current data.';

        document.getElementById('confirmBtn').onclick = () => {
            confirmModal.hide();
            showProgressModal('Restoring database...', () => {
                simulateProgress(100, () => {
                    showSuccessMessage('Database restored successfully');
                });
            });
        };

        confirmModal.show();
    }

    function previewCleanup() {
        showProgressModal('Analyzing data for cleanup...', () => {
            simulateProgress(100, () => {
                // Show results in a modal or alert
                alert('Cleanup analysis complete:\n- 15 expired job posts found\n- 8 inactive users found\n- 23 old applications found');
            });
        });
    }

    function startCleanup() {
        const confirmModal = new bootstrap.Modal(document.getElementById('confirmModal'));
        document.getElementById('confirmMessage').textContent =
            'Are you sure you want to proceed with data cleanup? This action cannot be undone.';

        document.getElementById('confirmBtn').onclick = () => {
            confirmModal.hide();
            showProgressModal('Performing data cleanup...', () => {
                simulateProgress(100, () => {
                    showSuccessMessage('Data cleanup completed successfully');
                });
            });
        };

        confirmModal.show();
    }

    function refreshLogs() {
        showProgressModal('Refreshing system logs...', () => {
            simulateProgress(100, () => {
                showSuccessMessage('Logs refreshed successfully');
            });
        });
    }

    function exportLogs() {
        showProgressModal('Exporting system logs...', () => {
            simulateProgress(100, () => {
                showSuccessMessage('Logs exported successfully');
            });
        });
    }

    function clearLogs() {
        const confirmModal = new bootstrap.Modal(document.getElementById('confirmModal'));
        document.getElementById('confirmMessage').textContent =
            'Are you sure you want to clear old system logs? This action cannot be undone.';

        document.getElementById('confirmBtn').onclick = () => {
            confirmModal.hide();
            showProgressModal('Clearing old logs...', () => {
                simulateProgress(100, () => {
                    showSuccessMessage('Old logs cleared successfully');
                });
            });
        };

        confirmModal.show();
    }

    function showProgressModal(title, operation) {
        const progressModal = new bootstrap.Modal(document.getElementById('progressModal'));
        document.getElementById('progressLabel').textContent = title;
        document.getElementById('progressBar').style.width = '0%';
        document.getElementById('progressPercent').textContent = '0%';
        document.getElementById('progressDetails').textContent = '';

        progressModal.show();

        // Start the operation after the modal is shown
        setTimeout(() => {
            if (operation) operation();
        }, 500);
    }

    function simulateProgress(duration, callback) {
        let progress = 0;
        const progressBar = document.getElementById('progressBar');
        const progressPercent = document.getElementById('progressPercent');
        const progressDetails = document.getElementById('progressDetails');

        const interval = setInterval(() => {
            progress += 1;
            const percent = Math.min(progress, 100);

            if (progressBar) progressBar.style.width = percent + '%';
            if (progressPercent) progressPercent.textContent = percent + '%';

            // Update details based on progress
            if (percent < 30) {
                progressDetails.textContent = 'Initializing...';
            } else if (percent < 60) {
                progressDetails.textContent = 'Processing data...';
            } else if (percent < 90) {
                progressDetails.textContent = 'Finalizing...';
            } else {
                progressDetails.textContent = 'Completing operation...';
            }

            if (progress >= 100) {
                clearInterval(interval);
                setTimeout(() => {
                    const progressModal = bootstrap.Modal.getInstance(document.getElementById('progressModal'));
                    if (progressModal) progressModal.hide();
                    if (callback) callback();
                }, 500);
            }
        }, duration / 100);
    }

    function showSuccessMessage(message) {
        const successModal = new bootstrap.Modal(document.getElementById('successModal'));
        document.getElementById('successMessage').textContent = message;
        successModal.show();
    }

    function handleLogout() {
        // In a real application, this would log the user out
        const confirmModal = new bootstrap.Modal(document.getElementById('confirmModal'));
        document.getElementById('confirmMessage').textContent =
            'Are you sure you want to log out?';

        document.getElementById('confirmBtn').onclick = () => {
            confirmModal.hide();
            // Redirect to login page
            window.location.href = '../login.jsp';
        };

        confirmModal.show();
    }
</script>
</body>
</html>