<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <link rel="icon" href="${pageContext.request.contextPath}/images/index/favicon.png" sizes="16x16" type="image/png">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>HireZa</title>

    <!-- Bootstrap -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <!-- Custom CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin.css">

</head>
<body>
<!-- Loading Overlay -->
<div id="loadingOverlay" class="loading-overlay">
    <div class="spinner-border text-primary" role="status">
        <span class="visually-hidden">Loading...</span>
    </div>
</div>

<!-- Sidebar -->
<div class="sidebar" id="sidebar">
    <a href="#" class="sidebar-brand">
        <img src="${pageContext.request.contextPath}/images/index/favicon.png" alt="HireZa Logo">
        <span class="brand-text">HireZa</span>
    </a>

    <ul class="sidebar-nav">
        <li class="nav-header">Main</li>
        <li class="nav-item">
            <a href="${pageContext.request.contextPath}/admin/dashboard.jsp" class="nav-link active">
                <i class="fas fa-tachometer-alt"></i>
                <span class="nav-text">Dashboard</span>
            </a>
        </li>

        <li class="nav-header">User Management</li>
        <li class="nav-item">
            <a href="${pageContext.request.contextPath}/admin/UMjobseeker.jsp" class="nav-link">
                <i class="fas fa-users"></i>
                <span class="nav-text">Job Seekers</span>
            </a>
        </li>
        <li class="nav-item">
            <a href="${pageContext.request.contextPath}/admin/UMemployers.jsp" class="nav-link">
                <i class="fas fa-building"></i>
                <span class="nav-text">Employers</span>
            </a>
        </li>
        <li class="nav-item">
            <a href="${pageContext.request.contextPath}/admin/UMrecruiters.jsp" class="nav-link">
                <i class="fas fa-user-tie"></i>
                <span class="nav-text">Recruiters</span>
            </a>
        </li>
        <li class="nav-item">
            <a href="${pageContext.request.contextPath}/admin/UMcounselors.jsp" class="nav-link">
                <i class="fas fa-user-graduate"></i>
                <span class="nav-text">Job Counselors</span>
            </a>
        </li>

        <li class="nav-header">Administration</li>
        <li class="nav-item">
            <a href="${pageContext.request.contextPath}/admin/Aadminassistants.jsp" class="nav-link">
                <i class="fas fa-user-shield"></i>
                <span class="nav-text">Admin Assistants</span>
            </a>
        </li>
        <li class="nav-item">
            <a href="${pageContext.request.contextPath}/admin/systemlogs.jsp" class="nav-link">
                <i class="fas fa-clipboard-list"></i>
                <span class="nav-text">System Logs</span>
            </a>
        </li>
        <li class="nav-item">
            <a href="${pageContext.request.contextPath}/admin/adminsettings.jsp" class="nav-link">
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
            <h1 class="page-title" id="pageTitle">Dashboard</h1>
        </div>
        <div class="navbar-right">
            <div class="admin-profile dropdown">
                <div class="d-flex align-items-center" data-bs-toggle="dropdown" aria-expanded="false" style="cursor: pointer;">
                    <div class="profile-avatar" id="profileAvatar">A</div>
                    <div class="profile-info">
                        <h6 id="adminFullName">Loading...</h6>
                        <small>Administrator</small>
                    </div>
                    <i class="fas fa-chevron-down ms-2"></i>
                </div>

                <!-- Dropdown Menu -->
                <ul class="dropdown-menu dropdown-menu-end">
                    <li><a class="dropdown-item" href="${pageContext.request.contextPath}/admin/adminsettings.jsp"><i class="fas fa-cog me-2"></i>Settings</a></li>
                    <li><hr class="dropdown-divider"></li>
                    <li><a class="dropdown-item" href="${pageContext.request.contextPath}/LogoutServlet"><i class="fas fa-sign-out-alt me-2"></i>Logout</a></li>
                </ul>
            </div>
        </div>
    </div>

    <!-- Dashboard Content -->
    <div class="dashboard-content">
        <!-- Welcome Section -->
        <div class="welcome-section">
            <h2><i class="fas fa-home me-2"></i>Welcome to HireZa Admin Dashboard</h2>
            <p class="mb-0">Monitor and manage your recruitment platform efficiently. Get insights into user activity and system performance.</p>
        </div>

        <!-- Stats Cards - All in Single Row -->
        <div class="row g-4 mb-4">
            <div class="col-xl-2-4 col-lg-3 col-md-6 col-sm-12">
                <a href="${pageContext.request.contextPath}/admin/UMjobseeker.jsp" class="stats-card jobseekers card h-100 text-decoration-none">
                    <div class="card-body text-center">
                        <div class="stats-icon">
                            <i class="fas fa-users"></i>
                        </div>
                        <h2 class="stats-number" id="jobseekersCount">0</h2>
                        <p class="stats-label">Job Seekers</p>
                        <small class="d-block mt-2">
                            <i class="fas fa-arrow-right me-1"></i>View Details
                        </small>
                    </div>
                </a>
            </div>

            <div class="col-xl-2-4 col-lg-3 col-md-6 col-sm-12">
                <a href="${pageContext.request.contextPath}/admin/UMemployers.jsp" class="stats-card employers card h-100 text-decoration-none">
                    <div class="card-body text-center">
                        <div class="stats-icon">
                            <i class="fas fa-building"></i>
                        </div>
                        <h2 class="stats-number" id="employersCount">0</h2>
                        <p class="stats-label">Employers</p>
                        <small class="d-block mt-2">
                            <i class="fas fa-arrow-right me-1"></i>View Details
                        </small>
                    </div>
                </a>
            </div>

            <div class="col-xl-2-4 col-lg-3 col-md-6 col-sm-12">
                <a href="${pageContext.request.contextPath}/admin/UMrecruiters.jsp" class="stats-card recruiters card h-100 text-decoration-none">
                    <div class="card-body text-center">
                        <div class="stats-icon">
                            <i class="fas fa-user-tie"></i>
                        </div>
                        <h2 class="stats-number" id="recruitersCount">0</h2>
                        <p class="stats-label">Recruiters</p>
                        <small class="d-block mt-2">
                            <i class="fas fa-arrow-right me-1"></i>View Details
                        </small>
                    </div>
                </a>
            </div>

            <div class="col-xl-2-4 col-lg-3 col-md-6 col-sm-12">
                <a href="${pageContext.request.contextPath}/admin/UMcounselors.jsp" class="stats-card counselors card h-100 text-decoration-none">
                    <div class="card-body text-center">
                        <div class="stats-icon">
                            <i class="fas fa-user-graduate"></i>
                        </div>
                        <h2 class="stats-number" id="counselorsCount">0</h2>
                        <p class="stats-label">Job Counselors</p>
                        <small class="d-block mt-2">
                            <i class="fas fa-arrow-right me-1"></i>View Details
                        </small>
                    </div>
                </a>
            </div>

            <div class="col-xl-2-4 col-lg-3 col-md-6 col-sm-12">
                <a href="${pageContext.request.contextPath}/admin/Aadminassistants.jsp" class="stats-card admin-assistants card h-100 text-decoration-none">
                    <div class="card-body text-center">
                        <div class="stats-icon">
                            <i class="fas fa-user-shield"></i>
                        </div>
                        <h2 class="stats-number" id="adminAssistantsCount">0</h2>
                        <p class="stats-label">Admin Assistants</p>
                        <small class="d-block mt-2">
                            <i class="fas fa-arrow-right me-1"></i>View Details
                        </small>
                    </div>
                </a>
            </div>
        </div>

        <!-- Job Market Analytics & Recent Activity Section -->
        <div class="row g-4 mb-4">
            <!-- Job Market Analytics -->
            <div class="col-12">
                <div class="card h-100">
                    <div class="card-header bg-primary text-white">
                        <h5 class="card-title mb-0">
                            <i class="fas fa-chart-line me-2"></i>Job Market Analytics
                        </h5>
                    </div>
                    <div class="card-body">
                        <!-- Analytics Grid -->
                        <div class="row g-3 mb-4">
                            <div class="col-md-6 col-sm-12">
                                <div class="analytics-item">
                                    <div class="d-flex align-items-center">
                                        <div class="analytics-icon bg-success">
                                            <i class="fas fa-briefcase"></i>
                                        </div>
                                        <div class="ms-3">
                                            <h4 class="mb-1" id="activeJobsCount">0</h4>
                                            <p class="mb-0 text-muted">Active Job Postings</p>
                                            <small class="text-success">
                                                <i class="fas fa-arrow-up me-1"></i>
                                                <span id="activeJobsChange">+12%</span> from last month
                                            </small>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-6 col-sm-12">
                                <div class="analytics-item">
                                    <div class="d-flex align-items-center">
                                        <div class="analytics-icon bg-info">
                                            <i class="fas fa-percentage"></i>
                                        </div>
                                        <div class="ms-3">
                                            <h4 class="mb-1"><span id="successRate">78</span>%</h4>
                                            <p class="mb-0 text-muted">Application Success Rate</p>
                                            <small class="text-info">
                                                <i class="fas fa-arrow-up me-1"></i>
                                                <span id="successRateChange">+5%</span> from last month
                                            </small>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-6 col-sm-12">
                                <div class="analytics-item">
                                    <div class="d-flex align-items-center">
                                        <div class="analytics-icon bg-warning">
                                            <i class="fas fa-clock"></i>
                                        </div>
                                        <div class="ms-3">
                                            <h4 class="mb-1"><span id="avgTimeToFill">18</span> days</h4>
                                            <p class="mb-0 text-muted">Average Time to Fill</p>
                                            <small class="text-warning">
                                                <i class="fas fa-arrow-down me-1"></i>
                                                <span id="timeToFillChange">-3 days</span> from last month
                                            </small>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-6 col-sm-12">
                                <div class="analytics-item">
                                    <div class="d-flex align-items-center">
                                        <div class="analytics-icon bg-purple">
                                            <i class="fas fa-tags"></i>
                                        </div>
                                        <div class="ms-3">
                                            <h4 class="mb-1" id="topCategory">Technology</h4>
                                            <p class="mb-0 text-muted">Most Popular Category</p>
                                            <small class="text-muted">
                                                <span id="topCategoryPercent">42%</span> of all postings
                                            </small>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Geographic Distribution -->
                        <div class="geographic-distribution mb-3">
                            <h6 class="mb-3">
                                <i class="fas fa-map-marker-alt me-2"></i>Geographic Distribution
                            </h6>
                            <div class="row">
                                <div class="col-md-4 col-sm-6">
                                    <div class="location-item d-flex justify-content-between align-items-center mb-2">
                                        <span>Colombo</span>
                                        <div class="d-flex align-items-center">
                                            <div class="progress me-2" style="width: 80px; height: 6px;">
                                                <div class="progress-bar bg-primary" role="progressbar" style="width: 85%"></div>
                                            </div>
                                            <small class="text-muted">45%</small>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-4 col-sm-6">
                                    <div class="location-item d-flex justify-content-between align-items-center mb-2">
                                        <span>Kandy</span>
                                        <div class="d-flex align-items-center">
                                            <div class="progress me-2" style="width: 80px; height: 6px;">
                                                <div class="progress-bar bg-success" role="progressbar" style="width: 25%"></div>
                                            </div>
                                            <small class="text-muted">15%</small>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-4 col-sm-6">
                                    <div class="location-item d-flex justify-content-between align-items-center mb-2">
                                        <span>Galle</span>
                                        <div class="d-flex align-items-center">
                                            <div class="progress me-2" style="width: 80px; height: 6px;">
                                                <div class="progress-bar bg-info" role="progressbar" style="width: 18%"></div>
                                            </div>
                                            <small class="text-muted">12%</small>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-4 col-sm-6">
                                    <div class="location-item d-flex justify-content-between align-items-center mb-2">
                                        <span>Negombo</span>
                                        <div class="d-flex align-items-center">
                                            <div class="progress me-2" style="width: 80px; height: 6px;">
                                                <div class="progress-bar bg-warning" role="progressbar" style="width: 15%"></div>
                                            </div>
                                            <small class="text-muted">10%</small>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-4 col-sm-6">
                                    <div class="location-item d-flex justify-content-between align-items-center mb-2">
                                        <span>Jaffna</span>
                                        <div class="d-flex align-items-center">
                                            <div class="progress me-2" style="width: 80px; height: 6px;">
                                                <div class="progress-bar bg-danger" role="progressbar" style="width: 12%"></div>
                                            </div>
                                            <small class="text-muted">8%</small>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-4 col-sm-6">
                                    <div class="location-item d-flex justify-content-between align-items-center mb-2">
                                        <span>Others</span>
                                        <div class="d-flex align-items-center">
                                            <div class="progress me-2" style="width: 80px; height: 6px;">
                                                <div class="progress-bar bg-secondary" role="progressbar" style="width: 10%"></div>
                                            </div>
                                            <small class="text-muted">10%</small>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Top Job Categories -->
                        <div class="job-categories">
                            <h6 class="mb-3">
                                <i class="fas fa-chart-pie me-2"></i>Top Job Categories
                            </h6>
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="category-item d-flex justify-content-between align-items-center mb-2">
                                        <span><i class="fas fa-laptop-code me-2 text-primary"></i>Technology</span>
                                        <span class="badge bg-primary">42%</span>
                                    </div>
                                    <div class="category-item d-flex justify-content-between align-items-center mb-2">
                                        <span><i class="fas fa-chart-bar me-2 text-success"></i>Finance</span>
                                        <span class="badge bg-success">18%</span>
                                    </div>
                                    <div class="category-item d-flex justify-content-between align-items-center mb-2">
                                        <span><i class="fas fa-heartbeat me-2 text-danger"></i>Healthcare</span>
                                        <span class="badge bg-danger">15%</span>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="category-item d-flex justify-content-between align-items-center mb-2">
                                        <span><i class="fas fa-graduation-cap me-2 text-info"></i>Education</span>
                                        <span class="badge bg-info">12%</span>
                                    </div>
                                    <div class="category-item d-flex justify-content-between align-items-center mb-2">
                                        <span><i class="fas fa-bullhorn me-2 text-warning"></i>Marketing</span>
                                        <span class="badge bg-warning">8%</span>
                                    </div>
                                    <div class="category-item d-flex justify-content-between align-items-center mb-2">
                                        <span><i class="fas fa-ellipsis-h me-2 text-secondary"></i>Others</span>
                                        <span class="badge bg-secondary">5%</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Custom CSS for 5-column layout -->
<style>
    /* Custom 5-column layout for XL screens and above */
    @media (min-width: 1200px) {
        .col-xl-2-4 {
            flex: 0 0 20%;
            max-width: 20%;
        }
    }

    /* Ensure proper spacing and responsiveness */
    @media (max-width: 1199px) {
        .col-xl-2-4 {
            flex: 0 0 33.333333%;
            max-width: 33.333333%;
        }
    }

    @media (max-width: 991px) {
        .col-xl-2-4 {
            flex: 0 0 50%;
            max-width: 50%;
        }
    }

    @media (max-width: 575px) {
        .col-xl-2-4 {
            flex: 0 0 100%;
            max-width: 100%;
        }
    }

    /* Adjust stats cards for smaller screens */
    @media (max-width: 1400px) {
        .stats-card {
            min-height: 160px;
            padding: 20px 15px;
        }

        .stats-number {
            font-size: 2.2rem;
        }

        .stats-icon {
            font-size: 2rem;
            width: 60px;
            height: 60px;
        }

        .stats-label {
            font-size: 0.9rem;
        }
    }

    @media (max-width: 1200px) {
        .stats-card {
            min-height: 140px;
            padding: 18px 12px;
        }

        .stats-number {
            font-size: 2rem;
        }

        .stats-icon {
            font-size: 1.8rem;
            width: 50px;
            height: 50px;
        }

        .stats-label {
            font-size: 0.85rem;
        }
    }

    /* Analytics Styles */
    .analytics-item {
        padding: 15px;
        border: 1px solid #e9ecef;
        border-radius: 8px;
        margin-bottom: 15px;
        transition: all 0.3s ease;
        background-color: #ffffff;
    }

    .analytics-item:hover {
        transform: translateY(-2px);
        box-shadow: 0 4px 15px rgba(0,0,0,0.1);
    }

    .analytics-icon {
        width: 50px;
        height: 50px;
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        color: white;
        font-size: 1.2rem;
        flex-shrink: 0;
    }

    /* Enhanced color contrast for analytics icons */
    .analytics-icon.bg-success {
        background-color: #198754 !important;
    }

    .analytics-icon.bg-info {
        background-color: #0dcaf0 !important;
        color: #000 !important;
    }

    .analytics-icon.bg-warning {
        background-color: #ffc107 !important;
        color: #000 !important;
    }

    .analytics-icon.bg-purple {
        background-color: #6f42c1 !important;
    }

    .bg-purple {
        background-color: #6f42c1 !important;
    }

    .text-purple {
        color: #6f42c1 !important;
    }

    /* Enhanced text colors for better readability */
    .analytics-item h4 {
        color: #212529;
        font-weight: 600;
    }

    .analytics-item .text-muted {
        color: #6c757d !important;
        font-weight: 500;
    }

    .analytics-item small {
        font-weight: 500;
    }

    .text-success {
        color: #198754 !important;
    }

    .text-info {
        color: #0891b2 !important;
    }

    .text-warning {
        color: #d97706 !important;
    }

    .location-item, .category-item {
        padding: 8px 0;
        border-bottom: 1px solid #f8f9fa;
    }

    .location-item:last-child, .category-item:last-child {
        border-bottom: none;
    }

    .activity-item {
        padding: 15px 0;
        border-bottom: 1px solid #f8f9fa;
    }

    .activity-item:last-child {
        border-bottom: none;
    }

    .card-header h5 {
        font-weight: 600;
    }

    .geographic-distribution .progress {
        background-color: #f8f9fa;
    }

    /* Responsive adjustments for analytics */
    @media (max-width: 768px) {
        .analytics-item {
            padding: 12px;
        }

        .analytics-icon {
            width: 40px;
            height: 40px;
            font-size: 1rem;
        }
    }
</style>

<!-- Scripts -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/js/bootstrap.bundle.min.js"></script>
<script>
    // Dashboard JavaScript with AJAX Data Loading
    let dashboardData = null;

    document.addEventListener('DOMContentLoaded', () => {
        // Initialize dashboard
        initializeDashboard();
    });

    async function initializeDashboard() {
        try {
            // Show loading overlay
            showLoading(true);

            // Fetch dashboard data
            await fetchDashboardData();

            // Hide loading overlay
            showLoading(false);

            // Initialize UI components
            initializeUIComponents();

        } catch (error) {
            console.error('Dashboard initialization failed:', error);
            showLoading(false);
            showError('Failed to load dashboard data');
        }
    }

    async function fetchDashboardData() {
        try {
            const response = await fetch('${pageContext.request.contextPath}/api/dashboard', {
                method: 'GET',
                credentials: 'same-origin',
                headers: {
                    'Content-Type': 'application/json'
                }
            });

            const data = await response.json();

            if (!response.ok) {
                if (data.redirect) {
                    window.location.href = '${pageContext.request.contextPath}' + data.redirect;
                    return;
                }
                throw new Error(data.error || 'Failed to fetch dashboard data');
            }

            if (data.success) {
                dashboardData = data;
                updateDashboardUI(data);
            } else {
                throw new Error('Invalid response from server');
            }

        } catch (error) {
            console.error('Error fetching dashboard data:', error);
            throw error;
        }
    }

    function updateDashboardUI(data) {
        // Update admin profile information
        if (data.admin) {
            const adminFullName = document.getElementById('adminFullName');
            const profileAvatar = document.getElementById('profileAvatar');

            if (adminFullName && data.admin.fullName) {
                adminFullName.textContent = data.admin.fullName;
            }

            if (profileAvatar && data.admin.fullName) {
                const initial = data.admin.fullName.charAt(0).toUpperCase();
                profileAvatar.textContent = initial;
            }
        }

        // Update count displays
        if (data.counts) {
            updateCount('employersCount', data.counts.employers);
            updateCount('recruitersCount', data.counts.recruiters);
            updateCount('jobseekersCount', data.counts.jobseekers);
            updateCount('counselorsCount', data.counts.counselors);
            updateCount('adminAssistantsCount', data.counts.adminAssistants);
        }

        // Update job market analytics
        if (data.analytics) {
            updateAnalytics(data.analytics);
        }
    }

    function updateCount(elementId, count) {
        const element = document.getElementById(elementId);
        if (element) {
            element.textContent = count || 0;
        }
    }

    function updateAnalytics(analytics) {
        // Update active jobs count
        if (analytics.activeJobs !== undefined) {
            updateCount('activeJobsCount', analytics.activeJobs);
        }

        // Update success rate
        if (analytics.successRate !== undefined) {
            const successRateElement = document.getElementById('successRate');
            if (successRateElement) {
                successRateElement.textContent = analytics.successRate;
            }
        }

        // Update average time to fill
        if (analytics.avgTimeToFill !== undefined) {
            const avgTimeElement = document.getElementById('avgTimeToFill');
            if (avgTimeElement) {
                avgTimeElement.textContent = analytics.avgTimeToFill;
            }
        }

        // Update top category
        if (analytics.topCategory) {
            const topCategoryElement = document.getElementById('topCategory');
            if (topCategoryElement) {
                topCategoryElement.textContent = analytics.topCategory.name || 'Technology';
            }

            const topCategoryPercentElement = document.getElementById('topCategoryPercent');
            if (topCategoryPercentElement && analytics.topCategory.percentage) {
                topCategoryPercentElement.textContent = analytics.topCategory.percentage + '%';
            }
        }

        // Update change indicators
        if (analytics.changes) {
            updateChangeIndicator('activeJobsChange', analytics.changes.activeJobs);
            updateChangeIndicator('successRateChange', analytics.changes.successRate);
            updateChangeIndicator('timeToFillChange', analytics.changes.timeToFill);
        }
    }

    function updateChangeIndicator(elementId, change) {
        const element = document.getElementById(elementId);
        if (element && change !== undefined) {
            element.textContent = change;
        }
    }

    function showLoading(show) {
        const loadingOverlay = document.getElementById('loadingOverlay');
        if (loadingOverlay) {
            loadingOverlay.style.display = show ? 'flex' : 'none';
        }
    }

    function showError(message) {
        // Create and show error alert
        const alertDiv = document.createElement('div');
        alertDiv.className = 'alert alert-danger alert-dismissible fade show position-fixed';
        alertDiv.style.top = '20px';
        alertDiv.style.right = '20px';
        alertDiv.style.zIndex = '9999';
        alertDiv.innerHTML = `
            <i class="fas fa-exclamation-triangle me-2"></i>
            ${message}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        `;
        document.body.appendChild(alertDiv);

        // Auto remove after 5 seconds
        setTimeout(() => {
            if (alertDiv.parentNode) {
                alertDiv.parentNode.removeChild(alertDiv);
            }
        }, 5000);
    }


    function initializeUIComponents() {
        // DOM Elements
        const sidebarToggle = document.getElementById('sidebarToggle');
        const sidebar = document.getElementById('sidebar');
        const mainContent = document.getElementById('mainContent');

        // Enhanced Sidebar Toggle Functionality with Persistence
        if (sidebarToggle) {
            sidebarToggle.addEventListener('click', () => {
                if (window.innerWidth <= 768) {
                    // Mobile behavior - show/hide sidebar
                    sidebar.classList.toggle('show');
                } else {
                    // Desktop behavior - collapse/expand sidebar
                    sidebar.classList.toggle('collapsed');
                    mainContent.classList.toggle('expanded');

                    // Store state for persistence
                    localStorage.setItem('sidebarCollapsed', sidebar.classList.contains('collapsed'));
                }
            });
        }

        // Restore sidebar state on page load
        const isCollapsed = localStorage.getItem('sidebarCollapsed') === 'true';
        if (isCollapsed && window.innerWidth > 768) {
            sidebar.classList.add('collapsed');
            mainContent.classList.add('expanded');
        }

        // Initialize other dashboard features
        setActiveNavigation();
        initializeStatsCards();
        initializeAnalyticsCards();
        animateCounters();
        initializeActivityItems();
        handleResize();
    }

    // Initialize Analytics Cards Animation
    function initializeAnalyticsCards() {
        const analyticsItems = document.querySelectorAll('.analytics-item');

        analyticsItems.forEach(item => {
            item.addEventListener('mouseenter', function() {
                this.style.transform = 'translateY(-3px)';
                this.style.boxShadow = '0 6px 20px rgba(0,0,0,0.15)';
            });

            item.addEventListener('mouseleave', function() {
                this.style.transform = 'translateY(-2px)';
                this.style.boxShadow = '0 4px 15px rgba(0,0,0,0.1)';
            });
        });

        // Animate progress bars
        const progressBars = document.querySelectorAll('.progress-bar');
        const observer = new IntersectionObserver((entries) => {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    const progressBar = entry.target;
                    const width = progressBar.style.width;
                    progressBar.style.width = '0%';
                    progressBar.style.transition = 'width 1s ease-in-out';

                    setTimeout(() => {
                        progressBar.style.width = width;
                    }, 100);

                    observer.unobserve(progressBar);
                }
            });
        });

        progressBars.forEach(bar => observer.observe(bar));
    }

    // Set Active Navigation Based on Current Page
    function setActiveNavigation() {
        const currentPage = window.location.pathname.split('/').pop();
        const navLinks = document.querySelectorAll('.nav-link');

        navLinks.forEach(link => {
            link.classList.remove('active');
            const linkHref = link.getAttribute('href');

            if (currentPage === 'dashboard.jsp' && linkHref.includes('dashboard.jsp')) {
                link.classList.add('active');
            }
        });
    }

    // Responsive Sidebar Handling
    function handleResize() {
        const sidebar = document.getElementById('sidebar');
        const mainContent = document.getElementById('mainContent');

        window.addEventListener('resize', () => {
            if (window.innerWidth <= 768) {
                // On mobile, remove collapsed state and use show/hide instead
                sidebar.classList.remove('collapsed');
                mainContent.classList.remove('expanded');
                sidebar.classList.remove('show');
            } else {
                // On desktop, restore the saved state
                const isCollapsed = localStorage.getItem('sidebarCollapsed') === 'true';
                if (isCollapsed) {
                    sidebar.classList.add('collapsed');
                    mainContent.classList.add('expanded');
                }
            }
        });
    }

    // Stats Cards Animation
    function initializeStatsCards() {
        const statsCards = document.querySelectorAll('.stats-card');

        statsCards.forEach(card => {
            card.addEventListener('mouseenter', function() {
                this.style.transform = 'translateY(-5px) scale(1.02)';
            });

            card.addEventListener('mouseleave', function() {
                this.style.transform = '';
            });
        });
    }

    // Counter Animation for Stats Numbers
    function animateCounters() {
        const counters = document.querySelectorAll('.stats-number, .analytics-item h4');

        counters.forEach(counter => {
            const target = parseInt(counter.textContent);
            if (isNaN(target)) return;

            const increment = target / 50;
            let current = 0;

            const updateCounter = () => {
                if (current < target) {
                    current += increment;
                    counter.textContent = Math.ceil(current);
                    requestAnimationFrame(updateCounter);
                } else {
                    counter.textContent = target;
                }
            };

            const observer = new IntersectionObserver((entries) => {
                entries.forEach(entry => {
                    if (entry.isIntersecting) {
                        updateCounter();
                        observer.unobserve(entry.target);
                    }
                });
            });

            observer.observe(counter);
        });
    }

    // Activity Items Animation
    function initializeActivityItems() {
        const activityItems = document.querySelectorAll('.activity-item');

        activityItems.forEach((item, index) => {
            setTimeout(() => {
                item.style.opacity = '0';
                item.style.transform = 'translateX(-20px)';
                item.style.transition = 'all 0.3s ease';

                requestAnimationFrame(() => {
                    item.style.opacity = '1';
                    item.style.transform = 'translateX(0)';
                });
            }, index * 100);
        });
    }

    // Refresh dashboard data
    function refreshDashboard() {
        initializeDashboard();
    }

    // Auto-refresh dashboard every 5 minutes
    setInterval(() => {
        refreshDashboard();
    }, 300000); // 5 minutes

    // Window resize event listener
    window.addEventListener('resize', handleResize);

    // Initialize tooltips for better UX
    document.addEventListener('DOMContentLoaded', function() {
        var tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'));
        var tooltipList = tooltipTriggerList.map(function (tooltipTriggerEl) {
            return new bootstrap.Tooltip(tooltipTriggerEl);
        });
    });

    document.addEventListener('click', (e) => {
        const sidebar = document.getElementById('sidebar');
        const sidebarToggle = document.getElementById('sidebarToggle');

        if (window.innerWidth <= 768 &&
            sidebar.classList.contains('show') &&
            !sidebar.contains(e.target) &&
            !sidebarToggle.contains(e.target)) {
            sidebar.classList.remove('show');
        }
    });

</script>

</body>
</html>