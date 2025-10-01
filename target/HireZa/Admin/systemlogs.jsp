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
    <!-- Chart.js -->
    <link rel="stylesheet" href="../css/admin.css">
    <script src="https://cdnjs.cloudflare.com/ajax/libs/Chart.js/3.9.1/chart.min.js"></script>

    <style>
        :root {
            --sidebar-width: 280px;
            --primary-color: #2563eb;
            --secondary-color: #64748b;
            --success-color: #10b981;
            --warning-color: #f59e0b;
            --danger-color: #ef4444;
            --bg-light: #f8fafc;
            --border-color: #e2e8f0;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
            background-color: var(--bg-light);
            color: #1e293b;
        }

        /* Loading Overlay */
        .loading-overlay {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(255, 255, 255, 0.9);
            display: none;
            justify-content: center;
            align-items: center;
            z-index: 9999;
        }

        /* Stats Cards */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 1.5rem;
            margin-bottom: 2rem;
        }

        .stat-card {
            background: white;
            padding: 2rem;
            border-radius: 12px;
            box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }

        .stat-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
        }

        .stat-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 1rem;
        }

        .stat-icon {
            width: 48px;
            height: 48px;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.25rem;
        }

        .stat-icon.jobs { background: #dbeafe; color: #2563eb; }
        .stat-icon.applications { background: #dcfce7; color: #16a34a; }
        .stat-icon.hired { background: #fef3c7; color: #d97706; }
        .stat-icon.company { background: #f3e8ff; color: #9333ea; }

        .stat-value {
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 0.25rem;
        }

        .stat-label {
            color: var(--secondary-color);
            font-size: 0.875rem;
            font-weight: 500;
        }

        .stat-change {
            font-size: 0.75rem;
            padding: 0.25rem 0.5rem;
            border-radius: 20px;
            font-weight: 500;
        }

        .stat-change.positive {
            background: #dcfce7;
            color: #16a34a;
        }

        .stat-change.negative {
            background: #fecaca;
            color: #dc2626;
        }

        /* Monthly Report Section */
        .report-section {
            background: white;
            border-radius: 12px;
            box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
            margin-bottom: 2rem;
        }

        .report-header {
            padding: 1.5rem 2rem;
            border-bottom: 1px solid var(--border-color);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .report-title {
            font-size: 1.25rem;
            font-weight: 600;
            margin: 0;
            color: #1e293b;
        }

        .month-selector {
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .month-selector select {
            padding: 0.5rem 1rem;
            border: 1px solid var(--border-color);
            border-radius: 6px;
            font-size: 0.875rem;
        }

        .export-btn {
            background: var(--primary-color);
            color: white;
            border: none;
            padding: 0.5rem 1rem;
            border-radius: 6px;
            font-size: 0.875rem;
            cursor: pointer;
            display: flex;
            align-items: center;
            gap: 0.5rem;
            transition: background 0.2s ease;
        }

        .export-btn:hover {
            background: #1d4ed8;
        }

        .report-content {
            padding: 2rem;
        }

        /* Chart Container */
        .chart-container {
            margin-bottom: 2rem;
        }

        .chart-wrapper {
            position: relative;
            height: 300px;
            margin-bottom: 1rem;
        }

        /* Company Ranking */
        .company-ranking {
            background: #f8fafc;
            border-radius: 8px;
            padding: 1.5rem;
        }

        .ranking-title {
            font-size: 1.125rem;
            font-weight: 600;
            margin-bottom: 1rem;
            color: #1e293b;
        }

        .company-item {
            display: flex;
            align-items: center;
            justify-content: between;
            padding: 0.75rem;
            background: white;
            border-radius: 6px;
            margin-bottom: 0.5rem;
            box-shadow: 0 1px 2px rgba(0, 0, 0, 0.05);
        }

        .company-rank {
            width: 24px;
            height: 24px;
            border-radius: 50%;
            background: var(--primary-color);
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 0.75rem;
            font-weight: 600;
            margin-right: 0.75rem;
        }

        .company-info {
            flex: 1;
        }

        .company-name {
            font-weight: 600;
            color: #1e293b;
        }

        .company-category {
            font-size: 0.75rem;
            color: var(--secondary-color);
        }

        .application-count {
            background: #dbeafe;
            color: #2563eb;
            padding: 0.25rem 0.5rem;
            border-radius: 4px;
            font-size: 0.75rem;
            font-weight: 600;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .main-content {
                margin-left: 0;
            }
            .dashboard-content {
                padding: 1rem;
            }
            .stats-grid {
                grid-template-columns: 1fr;
            }
            .month-selector {
                flex-direction: column;
                align-items: stretch;
            }
            .report-header {
                flex-direction: column;
                gap: 1rem;
                align-items: stretch;
            }
        }
    </style>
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
        <img src="../images/index/favicon.png" alt="HireZa Logo">
        <span class="brand-text">HireZa</span>
    </a>

    <ul class="sidebar-nav">
        <li class="nav-header">Main</li>
        <li class="nav-item">
            <a href="dashboard.jsp" class="nav-link">
                <i class="fas fa-tachometer-alt"></i>
                <span class="nav-text">Dashboard</span>
            </a>
        </li>

        <li class="nav-header">User Management</li>
        <li class="nav-item">
            <a href="UMjobseeker.jsp" class="nav-link">
                <i class="fas fa-users"></i>
                <span class="nav-text">Job Seekers</span>
            </a>
        </li>
        <li class="nav-item">
            <a href="UMemployers.jsp" class="nav-link">
                <i class="fas fa-building"></i>
                <span class="nav-text">Employers</span>
            </a>
        </li>
        <li class="nav-item">
            <a href="UMrecruiters.jsp" class="nav-link">
                <i class="fas fa-user-tie"></i>
                <span class="nav-text">Recruiters</span>
            </a>
        </li>
        <li class="nav-item">
            <a href="UMcounselors.jsp" class="nav-link">
                <i class="fas fa-user-graduate"></i>
                <span class="nav-text">Job Counselors</span>
            </a>
        </li>

        <li class="nav-header">Administration</li>
        <li class="nav-item">
            <a href="Aadminassistants.jsp" class="nav-link">
                <i class="fas fa-user-shield"></i>
                <span class="nav-text">Admin Assistants</span>
            </a>
        </li>
        <li class="nav-item">
            <a href="systemlogs.jsp" class="nav-link active">
                <i class="fas fa-clipboard-list"></i>
                <span class="nav-text">System Logs</span>
            </a>
        </li>
        <li class="nav-item">
            <a href="adminsettings.jsp" class="nav-link">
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
            <h1 class="page-title" id="pageTitle">System Logs</h1>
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
        <div class="welcome-section">
            <h2><i class="fas fa-clipboard-list me-2"></i>System Logs & Monthly Reports</h2>
            <p class="mb-0">Monitor system activities and track important events across the platform with detailed monthly analytics.</p>
        </div>

        <!-- Quick Stats -->
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-header">
                    <div>
                        <div class="stat-value" id="currentJobsPosted">245</div>
                        <div class="stat-label">Jobs Posted This Month</div>
                    </div>
                    <div class="stat-icon jobs">
                        <i class="fas fa-briefcase"></i>
                    </div>
                </div>
                <div class="stat-change positive">
                    <i class="fas fa-arrow-up me-1"></i>+15.3% from last month
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-header">
                    <div>
                        <div class="stat-value" id="currentApplications">1,847</div>
                        <div class="stat-label">Applications Received</div>
                    </div>
                    <div class="stat-icon applications">
                        <i class="fas fa-file-alt"></i>
                    </div>
                </div>
                <div class="stat-change positive">
                    <i class="fas fa-arrow-up me-1"></i>+23.7% from last month
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-header">
                    <div>
                        <div class="stat-value" id="currentHired">189</div>
                        <div class="stat-label">People Hired</div>
                    </div>
                    <div class="stat-icon hired">
                        <i class="fas fa-user-check"></i>
                    </div>
                </div>
                <div class="stat-change positive">
                    <i class="fas fa-arrow-up me-1"></i>+8.2% from last month
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-header">
                    <div>
                        <div class="stat-value" id="topCompanyApplications">324</div>
                        <div class="stat-label">Top Company Applications</div>
                    </div>
                    <div class="stat-icon company">
                        <i class="fas fa-crown"></i>
                    </div>
                </div>
                <div style="font-size: 0.75rem; color: var(--secondary-color); margin-top: 0.5rem;">
                    <strong id="topCompanyName">TechCorp Solutions</strong>
                </div>
            </div>
        </div>

        <!-- Monthly Report Section -->
        <div class="report-section">
            <div class="report-header">
                <h3 class="report-title">Monthly Summary Report</h3>
                <div class="month-selector">
                    <select id="monthSelect" class="form-select">
                        <option value="2024-12">December 2024</option>
                        <option value="2024-11">November 2024</option>
                        <option value="2024-10">October 2024</option>
                        <option value="2024-09">September 2024</option>
                        <option value="2024-08">August 2024</option>
                        <option value="2024-07">July 2024</option>
                    </select>
                    <button class="export-btn" onclick="exportReport()">
                        <i class="fas fa-download"></i>
                        Export PDF
                    </button>
                </div>
            </div>

            <div class="report-content">
                <!-- Chart Section -->
                <div class="chart-container">
                    <h4 style="margin-bottom: 1rem;">Monthly Trends</h4>
                    <div class="chart-wrapper">
                        <canvas id="monthlyChart"></canvas>
                    </div>
                </div>

                <!-- Top Companies Section -->
                <div class="company-ranking">
                    <h4 class="ranking-title">Most Applied Companies This Month</h4>
                    <div id="companyRanking">
                        <div class="company-item">
                            <div class="company-rank">1</div>
                            <div class="company-info">
                                <div class="company-name">TechCorp Solutions</div>
                                <div class="company-category">Technology</div>
                            </div>
                            <div class="application-count">324 applications</div>
                        </div>
                        <div class="company-item">
                            <div class="company-rank">2</div>
                            <div class="company-info">
                                <div class="company-name">Global Finance Ltd</div>
                                <div class="company-category">Finance</div>
                            </div>
                            <div class="application-count">298 applications</div>
                        </div>
                        <div class="company-item">
                            <div class="company-rank">3</div>
                            <div class="company-info">
                                <div class="company-name">HealthCare Plus</div>
                                <div class="company-category">Healthcare</div>
                            </div>
                            <div class="application-count">267 applications</div>
                        </div>
                        <div class="company-item">
                            <div class="company-rank">4</div>
                            <div class="company-info">
                                <div class="company-name">EduTech Systems</div>
                                <div class="company-category">Education</div>
                            </div>
                            <div class="application-count">198 applications</div>
                        </div>
                        <div class="company-item">
                            <div class="company-rank">5</div>
                            <div class="company-info">
                                <div class="company-name">Manufacturing Co</div>
                                <div class="company-category">Manufacturing</div>
                            </div>
                            <div class="application-count">156 applications</div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Scripts -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/js/bootstrap.bundle.min.js"></script>
<script>
    // Dashboard JavaScript with AJAX Data Loading
    let dashboardData = null;
    let monthlyChart = null;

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

            // Initialize chart
            initializeChart();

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
                updateAdminProfile(data);
                updateStats(data);
            } else {
                throw new Error('Invalid response from server');
            }

        } catch (error) {
            console.error('Error fetching dashboard data:', error);
            // Use sample data for demo purposes
            dashboardData = {
                success: true,
                admin: { fullName: 'Admin User' },
                stats: {
                    jobsPosted: 245,
                    applications: 1847,
                    hired: 189,
                    topCompany: { name: 'TechCorp Solutions', applications: 324 }
                }
            };
            updateAdminProfile(dashboardData);
            updateStats(dashboardData);
        }
    }

    function updateAdminProfile(data) {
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
    }

    function updateStats(data) {
        if (data.stats) {
            const elements = {
                currentJobsPosted: document.getElementById('currentJobsPosted'),
                currentApplications: document.getElementById('currentApplications'),
                currentHired: document.getElementById('currentHired'),
                topCompanyApplications: document.getElementById('topCompanyApplications'),
                topCompanyName: document.getElementById('topCompanyName')
            };

            if (elements.currentJobsPosted) elements.currentJobsPosted.textContent = data.stats.jobsPosted || 245;
            if (elements.currentApplications) elements.currentApplications.textContent = data.stats.applications || 1847;
            if (elements.currentHired) elements.currentHired.textContent = data.stats.hired || 189;
            if (elements.topCompanyApplications) elements.topCompanyApplications.textContent = data.stats.topCompany?.applications || 324;
            if (elements.topCompanyName) elements.topCompanyName.textContent = data.stats.topCompany?.name || 'TechCorp Solutions';
        }
    }

    function initializeChart() {
        const ctx = document.getElementById('monthlyChart');
        if (!ctx) return;

        // Sample data - replace with actual data from your backend
        const chartData = {
            labels: ['Week 1', 'Week 2', 'Week 3', 'Week 4'],
            datasets: [
                {
                    label: 'Jobs Posted',
                    data: [58, 62, 71, 54],
                    borderColor: '#2563eb',
                    backgroundColor: 'rgba(37, 99, 235, 0.1)',
                    tension: 0.4
                },
                {
                    label: 'Applications',
                    data: [430, 485, 520, 412],
                    borderColor: '#16a34a',
                    backgroundColor: 'rgba(22, 163, 74, 0.1)',
                    tension: 0.4
                },
                {
                    label: 'Hired',
                    data: [45, 52, 48, 44],
                    borderColor: '#d97706',
                    backgroundColor: 'rgba(217, 119, 6, 0.1)',
                    tension: 0.4
                }
            ]
        };

        monthlyChart = new Chart(ctx, {
            type: 'line',
            data: chartData,
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: {
                    legend: {
                        position: 'top',
                    },
                    title: {
                        display: false
                    }
                },
                scales: {
                    y: {
                        beginAtZero: true,
                        grid: {
                            color: '#f1f5f9'
                        }
                    },
                    x: {
                        grid: {
                            color: '#f1f5f9'
                        }
                    }
                }
            }
        });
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
        const monthSelect = document.getElementById('monthSelect');

        // Enhanced Sidebar Toggle Functionality
        if (sidebarToggle) {
            sidebarToggle.addEventListener('click', () => {
                if (window.innerWidth <= 768) {
                    // Mobile behavior - show/hide sidebar
                    sidebar.classList.toggle('show');
                } else {
                    // Desktop behavior - collapse/expand sidebar (logo-only when collapsed)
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

        // Month selector and other existing functionality
        if (monthSelect) {
            monthSelect.addEventListener('change', (e) => {
                loadMonthlyData(e.target.value);
            });
        }

        setActiveNavigation();
        updatePageTitle();
        handleResize();
    }

    // Load monthly data based on selected month
    async function loadMonthlyData(month) {
        try {
            showLoading(true);

            // Simulate API call - replace with actual endpoint
            const response = await fetch(`${pageContext.request.contextPath}/api/monthly-report?month=${month}`, {
                method: 'GET',
                credentials: 'same-origin',
                headers: {
                    'Content-Type': 'application/json'
                }
            });

            // For demo purposes, use sample data
            const sampleData = generateSampleData(month);
            updateChartData(sampleData);
            updateCompanyRanking(sampleData.companies);
            updateMonthlyStats(sampleData.stats);

            showLoading(false);
        } catch (error) {
            console.error('Error loading monthly data:', error);
            showError('Failed to load monthly data');
            showLoading(false);
        }
    }

    function generateSampleData(month) {
        // Generate sample data based on month - replace with actual API data
        const baseData = {
            '2024-12': {
                stats: { jobsPosted: 245, applications: 1847, hired: 189 },
                chartData: [58, 62, 71, 54, 430, 485, 520, 412, 45, 52, 48, 44],
                companies: [
                    { name: 'TechCorp Solutions', category: 'Technology', applications: 324 },
                    { name: 'Global Finance Ltd', category: 'Finance', applications: 298 },
                    { name: 'HealthCare Plus', category: 'Healthcare', applications: 267 },
                    { name: 'EduTech Systems', category: 'Education', applications: 198 },
                    { name: 'Manufacturing Co', category: 'Manufacturing', applications: 156 }
                ]
            },
            '2024-11': {
                stats: { jobsPosted: 213, applications: 1654, hired: 167 },
                chartData: [52, 58, 65, 48, 398, 442, 478, 378, 41, 47, 43, 39],
                companies: [
                    { name: 'Global Finance Ltd', category: 'Finance', applications: 289 },
                    { name: 'TechCorp Solutions', category: 'Technology', applications: 276 },
                    { name: 'HealthCare Plus', category: 'Healthcare', applications: 234 },
                    { name: 'RetailMax Inc', category: 'Retail', applications: 187 },
                    { name: 'EduTech Systems', category: 'Education', applications: 165 }
                ]
            }
        };

        return baseData[month] || baseData['2024-12'];
    }

    function updateChartData(data) {
        if (monthlyChart && data.chartData) {
            monthlyChart.data.datasets[0].data = data.chartData.slice(0, 4);
            monthlyChart.data.datasets[1].data = data.chartData.slice(4, 8);
            monthlyChart.data.datasets[2].data = data.chartData.slice(8, 12);
            monthlyChart.update();
        }
    }

    function updateCompanyRanking(companies) {
        const rankingContainer = document.getElementById('companyRanking');
        if (!rankingContainer || !companies) return;

        rankingContainer.innerHTML = companies.map((company, index) => `
            <div class="company-item">
                <div class="company-rank">${index + 1}</div>
                <div class="company-info">
                    <div class="company-name">${company.name}</div>
                    <div class="company-category">${company.category}</div>
                </div>
                <div class="application-count">${company.applications} applications</div>
            </div>
        `).join('');
    }

    function updateMonthlyStats(stats) {
        if (stats) {
            updateStats({ stats: stats });
        }
    }

    // Export functionality
    function exportReport() {
        const selectedMonth = document.getElementById('monthSelect').value;
        const monthName = document.getElementById('monthSelect').selectedOptions[0].text;

        // Create a simple text report - you can enhance this with proper PDF generation
        let reportContent = `HireZa Monthly Report - ${monthName}\n`;
        reportContent += `=====================================\n\n`;
        reportContent += `Jobs Posted: ${document.getElementById('currentJobsPosted').textContent}\n`;
        reportContent += `Applications Received: ${document.getElementById('currentApplications').textContent}\n`;
        reportContent += `People Hired: ${document.getElementById('currentHired').textContent}\n`;
        reportContent += `Top Company: ${document.getElementById('topCompanyName').textContent}\n`;
        reportContent += `Top Company Applications: ${document.getElementById('topCompanyApplications').textContent}\n\n`;

        reportContent += `Top 5 Companies by Applications:\n`;
        reportContent += `=================================\n`;
        const companies = document.querySelectorAll('.company-item');
        companies.forEach((company, index) => {
            const name = company.querySelector('.company-name').textContent;
            const applications = company.querySelector('.application-count').textContent;
            reportContent += `${index + 1}. ${name} - ${applications}\n`;
        });

        // Download as text file (you can implement PDF generation here)
        const blob = new Blob([reportContent], { type: 'text/plain' });
        const url = window.URL.createObjectURL(blob);
        const a = document.createElement('a');
        a.href = url;
        a.download = `HireZa_Monthly_Report_${selectedMonth}.txt`;
        document.body.appendChild(a);
        a.click();
        window.URL.revokeObjectURL(url);
        document.body.removeChild(a);

        // Show success message
        showSuccess('Report exported successfully!');
    }

    function showSuccess(message) {
        const alertDiv = document.createElement('div');
        alertDiv.className = 'alert alert-success alert-dismissible fade show position-fixed';
        alertDiv.style.top = '20px';
        alertDiv.style.right = '20px';
        alertDiv.style.zIndex = '9999';
        alertDiv.innerHTML = `
            <i class="fas fa-check-circle me-2"></i>
            ${message}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        `;
        document.body.appendChild(alertDiv);

        setTimeout(() => {
            if (alertDiv.parentNode) {
                alertDiv.parentNode.removeChild(alertDiv);
            }
        }, 3000);
    }

    // Set Active Navigation Based on Current Page
    function setActiveNavigation() {
        const currentPage = window.location.pathname.split('/').pop();
        const navLinks = document.querySelectorAll('.nav-link');

        navLinks.forEach(link => {
            link.classList.remove('active');
            const linkHref = link.getAttribute('href');

            if (currentPage === 'systemlogs.jsp' && linkHref.includes('systemlogs.jsp')) {
                link.classList.add('active');
            }
        });
    }

    // Update page title
    function updatePageTitle() {
        const currentPage = window.location.pathname.split('/').pop();
        const pageTitle = document.getElementById('pageTitle');

        // Map of page files to their display titles
        const pageTitles = {
            'dashboard.jsp': 'Dashboard',
            'UMjobseeker.jsp': 'Job Seekers',
            'UMemployers.jsp': 'Employers',
            'UMrecruiters.jsp': 'Recruiters',
            'UMcounselors.jsp': 'Job Counselors',
            'Aadminassistants.jsp': 'Admin Assistants',
            'systemlogs.jsp': 'System Logs',
            'adminsettings.jsp': 'Settings'
        };

        // Update the page title
        if (pageTitle && pageTitles[currentPage]) {
            pageTitle.textContent = pageTitles[currentPage];
        }
    }

    // Responsive Sidebar Handling
    function handleResize() {
        const sidebar = document.getElementById('sidebar');
        const mainContent = document.getElementById('mainContent');

        if (window.innerWidth <= 768) {
            sidebar.classList.remove('show');
        }
    }

    // Window resize event listener
    window.addEventListener('resize', handleResize);

    // Close sidebar when clicking outside on mobile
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

    // Refresh dashboard data
    function refreshDashboard() {
        initializeDashboard();
    }

    // Auto-refresh data every 5 minutes
    setInterval(() => {
        refreshDashboard();
    }, 300000); // 5 minutes

    // Restore sidebar state on page load
</script>

</body>
</html>