<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>HireZa Admin Dashboard</title>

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
        <li class="nav-header">Main</li>
        <li class="nav-item">
            <a href="Dashboard.jsp" class="nav-link">
                <i class="fas fa-tachometer-alt"></i>
                <span class="nav-text">Dashboard</span>
            </a>
        </li>

        <li class="nav-header">User Management</li>
        <li class="nav-item">
            <a href="Jobseekers.jsp" class="nav-link">
                <i class="fas fa-users"></i>
                <span class="nav-text">Job Seekers</span>
            </a>
        </li>
        <li class="nav-item">
            <a href="Employers.jsp" class="nav-link">
                <i class="fas fa-building"></i>
                <span class="nav-text">Employers</span>
            </a>
        </li>
        <li class="nav-item">
            <a href="Recruiters.jsp" class="nav-link active">
                <i class="fas fa-user-tie"></i>
                <span class="nav-text">Recruiters</span>
            </a>
        </li>
        <li class="nav-item">
            <a href="Counselors.jsp" class="nav-link">
                <i class="fas fa-user-graduate"></i>
                <span class="nav-text">Job Counselors</span>
            </a>
        </li>

        <li class="nav-header">Administration</li>
        <li class="nav-item">
            <a href="Admin-Assistants.jsp" class="nav-link">
                <i class="fas fa-user-shield"></i>
                <span class="nav-text">Admin Assistants</span>
            </a>
        </li>
        <li class="nav-item">
            <a href="System-Logs.jsp" class="nav-link">
                <i class="fas fa-clipboard-list"></i>
                <span class="nav-text">System Logs</span>
            </a>
        </li>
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
            <h1 class="page-title" id="pageTitle">Dashboard</h1>
        </div>
        <div class="navbar-right">
            <div class="admin-profile" id="adminProfile">
                <div class="d-flex align-items-center">
                    <div class="profile-avatar">A</div>
                    <div class="profile-info me-3">
                        <h6>Admin User</h6>
                        <small>Super Administrator</small>
                    </div>
                    <i class="fas fa-chevron-down profile-chevron" id="profileChevron"></i>
                </div>

                <!-- Dropdown Menu -->
                <div class="profile-dropdown" id="profileDropdown">
                    <div class="dropdown-header">
                        <h6>Admin User</h6>
                        <small>admin@hireza.com</small>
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

        <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/js/bootstrap.bundle.min.js"></script>
        <script>
            // Clean Dashboard JavaScript - No Navigation Interference

            document.addEventListener('DOMContentLoaded', () => {
                // DOM Elements
                const sidebarToggle = document.getElementById('sidebarToggle');
                const sidebar = document.getElementById('sidebar');
                const mainContent = document.getElementById('mainContent');
                const adminProfile = document.getElementById('adminProfile');
                const profileDropdown = document.getElementById('profileDropdown');
                const profileChevron = document.getElementById('profileChevron');

                // Sidebar Toggle Functionality ONLY
                if (sidebarToggle) {
                    sidebarToggle.addEventListener('click', () => {
                        sidebar.classList.toggle('collapsed');
                        mainContent.classList.toggle('expanded');
                    });
                }

                // Profile Dropdown Functionality
                if (adminProfile && profileDropdown) {
                    adminProfile.addEventListener('click', (e) => {
                        e.stopPropagation();
                        profileDropdown.classList.toggle('show');
                        profileChevron.classList.toggle('rotated');
                    });

                    // Close dropdown when clicking outside
                    document.addEventListener('click', (e) => {
                        if (!adminProfile.contains(e.target)) {
                            profileDropdown.classList.remove('show');
                            profileChevron.classList.remove('rotated');
                        }
                    });

                    // Prevent dropdown from closing when clicking inside
                    profileDropdown.addEventListener('click', (e) => {
                        e.stopPropagation();
                    });
                }

                // Set active navigation based on current page
                setActiveNavigation();

                // Initialize other dashboard features
                initializeStatsCards();
                animateCounters();
                initializeActivityItems();
                handleResize();
            });

            // Logout Handler Function
            function handleLogout() {
                // Show confirmation dialog
                if (confirm('Are you sure you want to logout?')) {
                    // Add loading state
                    const logoutBtn = document.querySelector('.logout-item');
                    const originalText = logoutBtn.innerHTML;
                    logoutBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Logging out...';
                    logoutBtn.style.pointerEvents = 'none';

                    // Simulate logout process (replace with actual logout logic)
                    setTimeout(() => {
                        // Replace this with your actual logout logic
                        window.location.href = '../Index.jsp'; // Change to your login page

                        // Alternative options:
                        // window.location.href = 'LogoutServlet';
                    }, 1000);
                }
            }

            // Set Active Navigation Based on Current Page
            function setActiveNavigation() {
                const currentPage = window.location.pathname.split('/').pop();
                const navLinks = document.querySelectorAll('.nav-link');

                navLinks.forEach(link => {
                    link.classList.remove('active');
                    const linkHref = link.getAttribute('href');

                    if (linkHref === currentPage ||
                        (currentPage === '' && linkHref === 'dashboard.jsp') ||
                        linkHref.includes(currentPage)) {
                        link.classList.add('active');
                    }
                });
            }

            // Responsive Sidebar Handling
            function handleResize() {
                const sidebar = document.getElementById('sidebar');
                const mainContent = document.getElementById('mainContent');

                if (window.innerWidth <= 768) {
                    sidebar.classList.add('collapsed');
                    mainContent.classList.add('expanded');
                }
            }

            // Add this function to your existing JavaScript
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

            // Then call this function in your DOMContentLoaded event listener
            document.addEventListener('DOMContentLoaded', () => {
                // ... your existing code ...

                // Set active navigation based on current page
                setActiveNavigation();

                // Add this line to update the page title
                updatePageTitle();

                // ... rest of your existing code ...
            });
        </script>
</body>
</html>