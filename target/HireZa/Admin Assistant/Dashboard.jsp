<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>HireZa Admin Assistant Dashboard</title>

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
            <a href="Dashboard.jsp" class="nav-link active">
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
            <h1 class="page-title" id="pageTitle">Admin Assistant Dashboard</h1>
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

    <!-- Dashboard Content -->
    <div class="content-area">
        <!-- Welcome Section -->
        <div class="welcome-section">
            <h2><i class="fas fa-briefcase me-2"></i>Job Post Management Dashboard</h2>
            <p>Manage job posts, approve/reject submissions, send reminders, and maintain data efficiently.</p>
        </div>

        <!-- Statistics Cards -->
        <div class="stats-grid">
            <a href="Pending-job-posts.jsp" class="stats-card pending text-decoration-none">
                <div class="stats-icon">
                    <i class="fas fa-clock"></i>
                </div>
                <div class="stats-number" id="pendingCount">0</div>
                <div class="stats-label">Pending Posts</div>
                <div class="view-details">
                    View Details <i class="fas fa-arrow-right"></i>
                </div>
            </a>

            <a href="Approved-job-posts.jsp" class="stats-card approved text-decoration-none">
                <div class="stats-icon">
                    <i class="fas fa-check-circle"></i>
                </div>
                <div class="stats-number" id="approvedCount">0</div>
                <div class="stats-label">Approved Posts</div>
                <div class="view-details">
                    View Details <i class="fas fa-arrow-right"></i>
                </div>
            </a>

            <a href="Rejected-job-posts.jsp" class="stats-card rejected text-decoration-none">
                <div class="stats-icon">
                    <i class="fas fa-times-circle"></i>
                </div>
                <div class="stats-number" id="rejectedCount">0</div>
                <div class="stats-label">Rejected Posts</div>
                <div class="view-details">
                    View Details <i class="fas fa-arrow-right"></i>
                </div>
            </a>

            <a href="send-reminders.jsp" class="stats-card reminders text-decoration-none">
                <div class="stats-icon">
                    <i class="fas fa-paper-plane"></i>
                </div>
                <div class="stats-number" id="remindersSent">0</div>
                <div class="stats-label">Reminders Sent</div>
                <div class="view-details">
                    Send New <i class="fas fa-arrow-right"></i>
                </div>
            </a>
        </div>

        <!-- Quick Actions -->
        <div class="row">
            <div class="col-lg-8">
                <div class="card">
                    <div class="card-header">
                        <h5><i class="fas fa-tasks me-2"></i>Recent Job Posts</h5>
                    </div>
                    <div class="card-body">
                        <div class="table-container">
                            <table class="table">
                                <thead>
                                <tr>
                                    <th>Job Title</th>
                                    <th>Company</th>
                                    <th>Posted Date</th>
                                    <th>Status</th>
                                    <th>Actions</th>
                                </tr>
                                </thead>
                                <tbody id="recentJobsTable">
                                <tr>
                                    <td>Senior Java Developer</td>
                                    <td>TechCorp Ltd</td>
                                    <td>2025-08-23</td>
                                    <td><span class="status-badge pending">Pending</span></td>
                                    <td>
                                        <button class="btn btn-sm btn-outline-secondary" onclick="viewJobPost(1)">
                                            <i class="fas fa-eye"></i> View
                                        </button>
                                    </td>
                                </tr>
                                <tr>
                                    <td>Marketing Manager</td>
                                    <td>Creative Solutions</td>
                                    <td>2025-08-22</td>
                                    <td><span class="status-badge pending">Pending</span></td>
                                    <td>
                                        <button class="btn btn-sm btn-outline-secondary" onclick="viewJobPost(2)">
                                            <i class="fas fa-eye"></i> View
                                        </button>
                                    </td>
                                </tr>
                                <tr>
                                    <td>Frontend Developer</td>
                                    <td>Digital Agency</td>
                                    <td>2025-08-21</td>
                                    <td><span class="status-badge active">Approved</span></td>
                                    <td>
                                        <button class="btn btn-sm btn-outline-secondary" onclick="viewJobPost(3)">
                                            <i class="fas fa-eye"></i> View
                                        </button>
                                    </td>
                                </tr>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-lg-4">
                <div class="card">
                    <div class="card-header">
                        <h5><i class="fas fa-bell me-2"></i>Quick Actions</h5>
                    </div>
                    <div class="card-body">
                        <div class="d-grid gap-3">
                            <a href="Pending-job-posts.jsp" class="btn btn-primary">
                                <i class="fas fa-clock me-2"></i>Review Pending Posts
                            </a>
                            <a href="send-reminders.jsp" class="btn btn-outline-secondary">
                                <i class="fas fa-paper-plane me-2"></i>Send Reminder
                            </a>
                            <a href="Maintenance.jsp" class="btn btn-outline-secondary">
                                <i class="fas fa-database me-2"></i>Data Maintenance
                            </a>
                        </div>
                    </div>
                </div>

                <div class="recent-activity mt-4">
                    <h5><i class="fas fa-history me-2"></i>Recent Activity</h5>
                    <div class="activity-item">
                        <h6>Job Post Approved</h6>
                        <p class="text-muted mb-1">Frontend Developer position at Digital Agency</p>
                        <small class="activity-time">2 hours ago</small>
                    </div>
                    <div class="activity-item">
                        <h6>Reminder Sent</h6>
                        <p class="text-muted mb-1">Follow-up reminder to TechCorp Ltd</p>
                        <small class="activity-time">4 hours ago</small>
                    </div>
                    <div class="activity-item">
                        <h6>Job Post Rejected</h6>
                        <p class="text-muted mb-1">Incomplete job description from ABC Company</p>
                        <small class="activity-time">1 day ago</small>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- JavaScript -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/js/bootstrap.bundle.min.js"></script>
<script>
    document.addEventListener('DOMContentLoaded', () => {
        // Initialize dashboard
        initializeDashboard();
        setupSidebar();
        setupProfileDropdown();
        loadDashboardData();
        animateCounters();
    });

    function initializeDashboard() {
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

    function loadDashboardData() {
        // Simulate loading data - Replace with actual AJAX calls
        setTimeout(() => {
            document.getElementById('pendingCount').textContent = '15';
            document.getElementById('approvedCount').textContent = '142';
            document.getElementById('rejectedCount').textContent = '8';
            document.getElementById('remindersSent').textContent = '23';
        }, 1000);
    }

    function animateCounters() {
        const counters = document.querySelectorAll('.stats-number');
        counters.forEach(counter => {
            counter.style.opacity = '0.7';
            setTimeout(() => {
                counter.style.opacity = '1';
            }, Math.random() * 2000 + 500);
        });
    }

    function setActiveNavigation() {
        const currentPage = window.location.pathname.split('/').pop();
        const navLinks = document.querySelectorAll('.nav-link');

        navLinks.forEach(link => {
            link.classList.remove('active');
            if (link.getAttribute('href') === currentPage ||
                (currentPage === '' && link.getAttribute('href') === 'dashboard.jsp')) {
                link.classList.add('active');
            }
        });
    }

    function updatePageTitle() {
        const pageTitle = document.getElementById('pageTitle');
        if (pageTitle) {
            pageTitle.textContent = 'Admin Assistant Dashboard';
        }
    }

    function viewJobPost(jobId) {
        window.location.href = `job-post-details.jsp?id=${jobId}`;
    }

    function handleLogout() {
        if (confirm('Are you sure you want to logout?')) {
            window.location.href = '../Index.jsp';
        }
    }

    // Add styles for new card types
    const additionalCSS = `
.stats-card.pending::before { background: var(--accent-warning-500); }
.stats-card.approved::before { background: var(--accent-success-500); }
.stats-card.rejected::before { background: var(--accent-danger-500); }
.stats-card.reminders::before { background: var(--brand-primary-500); }

.stats-card.pending:hover { border-color: var(--accent-warning-200); background: var(--accent-warning-50); }
.stats-card.approved:hover { border-color: var(--accent-success-200); background: var(--accent-success-50); }
.stats-card.rejected:hover { border-color: var(--accent-danger-200); background: var(--accent-danger-50); }
.stats-card.reminders:hover { border-color: var(--brand-primary-200); background: var(--brand-primary-50); }

.stats-card.pending .stats-icon { background: var(--accent-warning-100); color: var(--accent-warning-600); }
.stats-card.approved .stats-icon { background: var(--accent-success-100); color: var(--accent-success-600); }
.stats-card.rejected .stats-icon { background: var(--accent-danger-100); color: var(--accent-danger-600); }
.stats-card.reminders .stats-icon { background: var(--brand-primary-100); color: var(--brand-primary-600); }
`;

    // Inject additional CSS
    const style = document.createElement('style');
    style.textContent = additionalCSS;
    document.head.appendChild(style);
</script>

</body>
</html>