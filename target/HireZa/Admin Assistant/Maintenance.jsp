<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Data Maintenance - HireZa Admin</title>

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

        <!-- Action Cards Row -->
        <div class="row mb-4">
            <!-- Database Statistics Card -->
            <div class="col-lg-3 col-md-6 mb-4">
                <div class="card h-100">
                    <div class="card-header bg-primary text-white">
                        <h6><i class="fas fa-chart-bar me-2"></i>Database Statistics</h6>
                    </div>
                    <div class="card-body">
                        <div class="stat-item">
                            <span class="stat-label">Total Records:</span>
                            <span class="stat-value" id="totalRecords">Loading...</span>
                        </div>
                        <div class="stat-item">
                            <span class="stat-label">Job Posts:</span>
                            <span class="stat-value" id="jobPostsCount">Loading...</span>
                        </div>
                        <div class="stat-item">
                            <span class="stat-label">Users:</span>
                            <span class="stat-value" id="usersCount">Loading...</span>
                        </div>
                        <div class="stat-item">
                            <span class="stat-label">Applications:</span>
                            <span class="stat-value" id="applicationsCount">Loading...</span>
                        </div>
                        <div class="stat-item">
                            <span class="stat-label">Last Updated:</span>
                            <span class="stat-value" id="lastUpdated">Loading...</span>
                        </div>
                        <button class="btn btn-outline-primary btn-sm w-100 mt-3" onclick="refreshStats()">
                            <i class="fas fa-sync-alt me-1"></i>Refresh
                        </button>
                    </div>
                </div>
            </div>

            <!-- Quick Actions Card -->
            <div class="col-lg-9 col-md-6 mb-4">
                <div class="card h-100">
                    <div class="card-header">
                        <h6><i class="fas fa-bolt me-2"></i>Quick Actions</h6>
                    </div>
                    <div class="card-body">
                        <div class="row">
                            <div class="col-md-4 mb-3">
                                <button class="btn btn-primary w-100" onclick="showBackupModal()">
                                    <i class="fas fa-download me-2"></i>Backup Data
                                </button>
                            </div>
                            <div class="col-md-4 mb-3">
                                <button class="btn btn-success w-100" onclick="showRestoreModal()">
                                    <i class="fas fa-upload me-2"></i>Restore Data
                                </button>
                            </div>
                            <div class="col-md-4 mb-3">
                                <button class="btn btn-warning w-100" onclick="showCleanupModal()">
                                    <i class="fas fa-broom me-2"></i>Cleanup Data
                                </button>
                            </div>
                            <div class="col-md-4 mb-3">
                                <button class="btn btn-info w-100" onclick="exportData()">
                                    <i class="fas fa-file-export me-2"></i>Export Data
                                </button>
                            </div>
                            <div class="col-md-4 mb-3">
                                <button class="btn btn-secondary w-100" onclick="optimizeDatabase()">
                                    <i class="fas fa-cogs me-2"></i>Optimize DB
                                </button>
                            </div>
                            <div class="col-md-4 mb-3">
                                <button class="btn btn-danger w-100" onclick="showMaintenanceModal()">
                                    <i class="fas fa-tools me-2"></i>Maintenance Mode
                                </button>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Data Management Tabs -->
        <div class="card">
            <div class="card-header">
                <ul class="nav nav-tabs card-header-tabs" id="maintenanceTabs">
                    <li class="nav-item">
                        <button class="nav-link active" data-bs-toggle="tab" data-bs-target="#cleanup-tab">
                            <i class="fas fa-trash-alt me-2"></i>Data Cleanup
                        </button>
                    </li>
                    <li class="nav-item">
                        <button class="nav-link" data-bs-toggle="tab" data-bs-target="#backup-tab">
                            <i class="fas fa-shield-alt me-2"></i>Backup Management
                        </button>
                    </li>
                    <li class="nav-item">
                        <button class="nav-link" data-bs-toggle="tab" data-bs-target="#logs-tab">
                            <i class="fas fa-file-alt me-2"></i>System Logs
                        </button>
                    </li>
                    <li class="nav-item">
                        <button class="nav-link" data-bs-toggle="tab" data-bs-target="#import-tab">
                            <i class="fas fa-file-import me-2"></i>Data Import
                        </button>
                    </li>
                </ul>
            </div>
            <div class="card-body">
                <div class="tab-content">
                    <!-- Data Cleanup Tab -->
                    <div class="tab-pane fade show active" id="cleanup-tab">
                        <h5>Data Cleanup Operations</h5>
                        <p class="text-muted">Remove outdated and unnecessary data to optimize system performance.</p>

                        <div class="row">
                            <div class="col-md-6">
                                <div class="cleanup-option">
                                    <div class="form-check">
                                        <input class="form-check-input" type="checkbox" id="expiredJobs">
                                        <label class="form-check-label" for="expiredJobs">
                                            <strong>Expired Job Posts</strong>
                                            <small class="text-muted d-block">Remove job posts older than 90 days</small>
                                        </label>
                                    </div>
                                    <span class="cleanup-count">~245 records</span>
                                </div>

                                <div class="cleanup-option">
                                    <div class="form-check">
                                        <input class="form-check-input" type="checkbox" id="inactiveUsers">
                                        <label class="form-check-label" for="inactiveUsers">
                                            <strong>Inactive Users</strong>
                                            <small class="text-muted d-block">Users inactive for 6+ months</small>
                                        </label>
                                    </div>
                                    <span class="cleanup-count">~67 records</span>
                                </div>

                                <div class="cleanup-option">
                                    <div class="form-check">
                                        <input class="form-check-input" type="checkbox" id="oldApplications">
                                        <label class="form-check-label" for="oldApplications">
                                            <strong>Old Applications</strong>
                                            <small class="text-muted d-block">Applications for expired jobs</small>
                                        </label>
                                    </div>
                                    <span class="cleanup-count">~1,234 records</span>
                                </div>
                            </div>

                            <div class="col-md-6">
                                <div class="cleanup-option">
                                    <div class="form-check">
                                        <input class="form-check-input" type="checkbox" id="tempFiles">
                                        <label class="form-check-label" for="tempFiles">
                                            <strong>Temporary Files</strong>
                                            <small class="text-muted d-block">Remove temporary upload files</small>
                                        </label>
                                    </div>
                                    <span class="cleanup-count">~156 MB</span>
                                </div>

                                <div class="cleanup-option">
                                    <div class="form-check">
                                        <input class="form-check-input" type="checkbox" id="oldLogs">
                                        <label class="form-check-label" for="oldLogs">
                                            <strong>System Logs</strong>
                                            <small class="text-muted d-block">Logs older than 30 days</small>
                                        </label>
                                    </div>
                                    <span class="cleanup-count">~89 MB</span>
                                </div>

                                <div class="cleanup-option">
                                    <div class="form-check">
                                        <input class="form-check-input" type="checkbox" id="duplicateData">
                                        <label class="form-check-label" for="duplicateData">
                                            <strong>Duplicate Entries</strong>
                                            <small class="text-muted d-block">Remove duplicate records</small>
                                        </label>
                                    </div>
                                    <span class="cleanup-count">~34 records</span>
                                </div>
                            </div>
                        </div>

                        <div class="mt-4">
                            <button class="btn btn-warning me-2" onclick="startCleanup()">
                                <i class="fas fa-broom me-2"></i>Start Cleanup
                            </button>
                            <button class="btn btn-outline-secondary" onclick="previewCleanup()">
                                <i class="fas fa-eye me-2"></i>Preview Changes
                            </button>
                        </div>
                    </div>

                    <!-- Backup Management Tab -->
                    <div class="tab-pane fade" id="backup-tab">
                        <div class="d-flex justify-content-between align-items-center mb-4">
                            <div>
                                <h5>Backup Management</h5>
                                <p class="text-muted">Create, schedule, and manage database backups.</p>
                            </div>
                            <button class="btn btn-primary" onclick="createBackup()">
                                <i class="fas fa-plus me-2"></i>Create Backup
                            </button>
                        </div>

                        <div class="table-container">
                            <table class="table">
                                <thead>
                                <tr>
                                    <th>Backup Name</th>
                                    <th>Date Created</th>
                                    <th>Size</th>
                                    <th>Type</th>
                                    <th>Status</th>
                                    <th>Actions</th>
                                </tr>
                                </thead>
                                <tbody id="backupTable">
                                <tr>
                                    <td>Auto_Backup_20250824</td>
                                    <td>2025-08-24 02:00</td>
                                    <td>245 MB</td>
                                    <td><span class="badge bg-success">Full</span></td>
                                    <td><span class="status-badge active">Complete</span></td>
                                    <td>
                                        <button class="btn btn-sm btn-outline-primary me-1" onclick="downloadBackup('Auto_Backup_20250824')">
                                            <i class="fas fa-download"></i>
                                        </button>
                                        <button class="btn btn-sm btn-outline-success me-1" onclick="restoreBackup('Auto_Backup_20250824')">
                                            <i class="fas fa-undo"></i>
                                        </button>
                                        <button class="btn btn-sm btn-outline-danger" onclick="deleteBackup('Auto_Backup_20250824')">
                                            <i class="fas fa-trash"></i>
                                        </button>
                                    </td>
                                </tr>
                                <tr>
                                    <td>Manual_Backup_20250823</td>
                                    <td>2025-08-23 14:30</td>
                                    <td>243 MB</td>
                                    <td><span class="badge bg-info">Manual</span></td>
                                    <td><span class="status-badge active">Complete</span></td>
                                    <td>
                                        <button class="btn btn-sm btn-outline-primary me-1" onclick="downloadBackup('Manual_Backup_20250823')">
                                            <i class="fas fa-download"></i>
                                        </button>
                                        <button class="btn btn-sm btn-outline-success me-1" onclick="restoreBackup('Manual_Backup_20250823')">
                                            <i class="fas fa-undo"></i>
                                        </button>
                                        <button class="btn btn-sm btn-outline-danger" onclick="deleteBackup('Manual_Backup_20250823')">
                                            <i class="fas fa-trash"></i>
                                        </button>
                                    </td>
                                </tr>
                                <tr>
                                    <td>Weekly_Backup_20250821</td>
                                    <td>2025-08-21 01:00</td>
                                    <td>241 MB</td>
                                    <td><span class="badge bg-warning">Scheduled</span></td>
                                    <td><span class="status-badge active">Complete</span></td>
                                    <td>
                                        <button class="btn btn-sm btn-outline-primary me-1" onclick="downloadBackup('Weekly_Backup_20250821')">
                                            <i class="fas fa-download"></i>
                                        </button>
                                        <button class="btn btn-sm btn-outline-success me-1" onclick="restoreBackup('Weekly_Backup_20250821')">
                                            <i class="fas fa-undo"></i>
                                        </button>
                                        <button class="btn btn-sm btn-outline-danger" onclick="deleteBackup('Weekly_Backup_20250821')">
                                            <i class="fas fa-trash"></i>
                                        </button>
                                    </td>
                                </tr>
                                </tbody>
                            </table>
                        </div>
                    </div>

                    <!-- System Logs Tab -->
                    <div class="tab-pane fade" id="logs-tab">
                        <div class="d-flex justify-content-between align-items-center mb-4">
                            <div>
                                <h5>System Logs</h5>
                                <p class="text-muted">View and manage system activity logs.</p>
                            </div>
                            <div>
                                <select class="form-select d-inline-block w-auto me-2" id="logLevel">
                                    <option value="all">All Levels</option>
                                    <option value="error">Errors</option>
                                    <option value="warning">Warnings</option>
                                    <option value="info">Info</option>
                                </select>
                                <button class="btn btn-outline-secondary" onclick="refreshLogs()">
                                    <i class="fas fa-sync-alt"></i>
                                </button>
                            </div>
                        </div>

                        <div class="log-container">
                            <div class="log-entry log-info">
                                <div class="log-time">2025-08-24 10:30:15</div>
                                <div class="log-level">INFO</div>
                                <div class="log-message">Job post #1234 approved by admin assistant</div>
                            </div>
                            <div class="log-entry log-warning">
                                <div class="log-time">2025-08-24 10:25:42</div>
                                <div class="log-level">WARN</div>
                                <div class="log-message">High memory usage detected (85%)</div>
                            </div>
                            <div class="log-entry log-info">
                                <div class="log-time">2025-08-24 10:20:33</div>
                                <div class="log-level">INFO</div>
                                <div class="log-message">Backup completed successfully</div>
                            </div>
                            <div class="log-entry log-error">
                                <div class="log-time">2025-08-24 10:15:28</div>
                                <div class="log-level">ERROR</div>
                                <div class="log-message">Failed to send email notification to user@example.com</div>
                            </div>
                            <div class="log-entry log-info">
                                <div class="log-time">2025-08-24 10:10:17</div>
                                <div class="log-level">INFO</div>
                                <div class="log-message">New user registration: employer@company.com</div>
                            </div>
                        </div>

                        <div class="mt-3">
                            <button class="btn btn-outline-primary me-2" onclick="exportLogs()">
                                <i class="fas fa-download me-2"></i>Export Logs
                            </button>
                            <button class="btn btn-outline-warning" onclick="clearLogs()">
                                <i class="fas fa-trash me-2"></i>Clear Old Logs
                            </button>
                        </div>
                    </div>

                    <!-- Data Import Tab -->
                    <div class="tab-pane fade" id="import-tab">
                        <h5>Data Import</h5>
                        <p class="text-muted">Import data from external sources or backup files.</p>

                        <div class="row">
                            <div class="col-md-6">
                                <div class="card">
                                    <div class="card-header">
                                        <h6><i class="fas fa-file-csv me-2"></i>CSV Import</h6>
                                    </div>
                                    <div class="card-body">
                                        <form id="csvImportForm">
                                            <div class="mb-3">
                                                <label class="form-label">Import Type</label>
                                                <select class="form-select" id="importType">
                                                    <option value="job_posts">Job Posts</option>
                                                    <option value="users">Users</option>
                                                    <option value="companies">Companies</option>
                                                </select>
                                            </div>
                                            <div class="mb-3">
                                                <label class="form-label">CSV File</label>
                                                <input type="file" class="form-control" accept=".csv" id="csvFile">
                                                <small class="text-muted">Max file size: 10MB</small>
                                            </div>
                                            <div class="form-check mb-3">
                                                <input class="form-check-input" type="checkbox" id="skipDuplicates" checked>
                                                <label class="form-check-label" for="skipDuplicates">
                                                    Skip duplicate entries
                                                </label>
                                            </div>
                                            <button type="submit" class="btn btn-success w-100">
                                                <i class="fas fa-upload me-2"></i>Import CSV
                                            </button>
                                        </form>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-6">
                                <div class="card">
                                    <div class="card-header">
                                        <h6><i class="fas fa-database me-2"></i>Database Restore</h6>
                                    </div>
                                    <div class="card-body">
                                        <form id="restoreForm">
                                            <div class="mb-3">
                                                <label class="form-label">Backup File</label>
                                                <input type="file" class="form-control" accept=".sql,.gz" id="backupFile">
                                                <small class="text-muted">Accepted formats: .sql, .gz</small>
                                            </div>
                                            <div class="form-check mb-3">
                                                <input class="form-check-input" type="checkbox" id="confirmRestore">
                                                <label class="form-check-label" for="confirmRestore">
                                                    I understand this will overwrite existing data
                                                </label>
                                            </div>
                                            <button type="submit" class="btn btn-warning w-100" disabled id="restoreBtn">
                                                <i class="fas fa-undo me-2"></i>Restore Database
                                            </button>
                                        </form>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="mt-4">
                            <h6>Import History</h6>
                            <div class="table-container">
                                <table class="table table-sm">
                                    <thead>
                                    <tr>
                                        <th>Date</th>
                                        <th>Type</th>
                                        <th>File Name</th>
                                        <th>Records</th>
                                        <th>Status</th>
                                    </tr>
                                    </thead>
                                    <tbody>
                                    <tr>
                                        <td>2025-08-23 15:30</td>
                                        <td>Job Posts</td>
                                        <td>jobs_import_aug23.csv</td>
                                        <td>145</td>
                                        <td><span class="status-badge active">Success</span></td>
                                    </tr>
                                    <tr>
                                        <td>2025-08-22 09:15</td>
                                        <td>Users</td>
                                        <td>users_backup.csv</td>
                                        <td>67</td>
                                        <td><span class="status-badge active">Success</span></td>
                                    </tr>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Progress Modal -->
<div class="modal fade" id="progressModal" tabindex="-1" data-bs-backdrop="static">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">
                    <i class="fas fa-cogs me-2"></i>Processing...
                </h5>
            </div>
            <div class="modal-body">
                <div class="mb-3">
                    <div class="d-flex justify-content-between">
                        <span id="progressLabel">Initializing...</span>
                        <span id="progressPercent">0%</span>
                    </div>
                    <div class="progress">
                        <div class="progress-bar progress-bar-striped progress-bar-animated"
                             id="progressBar" style="width: 0%"></div>
                    </div>
                </div>
                <div id="progressDetails" class="small text-muted"></div>
            </div>
        </div>
    </div>
</div>

<!-- Confirmation Modal -->
<div class="modal fade" id="confirmModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">
                    <i class="fas fa-exclamation-triangle me-2 text-warning"></i>Confirm Action
                </h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <p id="confirmMessage">Are you sure you want to proceed with this action?</p>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                <button type="button" class="btn btn-warning" id="confirmBtn">Proceed</button>
            </div>
        </div>
    </div>
</div>

<!-- Success Modal -->
<div class="modal fade" id="successModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header bg-success text-white">
                <h5 class="modal-title">
                    <i class="fas fa-check-circle me-2"></i>Success
                </h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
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
    document.addEventListener('DOMContentLoaded', () => {
        initializeDataMaintenance();
        setupSidebar();
        setupProfileDropdown();
        setupForms();
        loadStatistics();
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
        document.getElementById('csvImportForm').addEventListener('submit', (e) => {
            e.preventDefault();
            importCSVData();
        });

        // Database Restore Form
        document.getElementById('restoreForm').addEventListener('submit', (e) => {
            e.preventDefault();
            restoreDatabase();
        });

        // Enable/disable restore button based on confirmation checkbox
        document.getElementById('confirmRestore').addEventListener('change', (e) => {
            document.getElementById('restoreBtn').disabled = !e.target.checked;
        });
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

    function setActiveNavigation() {
        const navLinks = document.querySelectorAll('.nav-link');
        navLinks.forEach(link => {
            link.classList.remove('active');
            if (link.getAttribute('href') === 'Maintenance.jsp') {
                link.classList.add('active');
            }
        });
    }

    function updatePageTitle() {
        const pageTitle = document.getElementById('pageTitle');
        if (pageTitle) {
            pageTitle.textContent = 'Data Maintenance';
        }
    }

    // Quick Action Functions
    function showBackupModal() {
        showConfirmation('Create a new backup of the database?', createBackup);
    }

    function showRestoreModal() {
        document.querySelector('[data-bs-target="#import-tab"]').click();
    }

    function showCleanupModal() {
        document.querySelector('[data-bs-target="#cleanup-tab"]').click();
    }

    function showMaintenanceModal() {
        showConfirmation('Enable maintenance mode? This will temporarily disable public access to the system.', enableMaintenanceMode);
    }

    function exportData() {
        showProgress('Preparing data export...', exportDataProgress);
    }

    function optimizeDatabase() {
        showConfirmation('Optimize database? This may take several minutes and could temporarily slow down the system.', performOptimization);
    }

    function refreshStats() {
        const button = event.target;
        const icon = button.querySelector('i');
        icon.classList.add('fa-spin');

        setTimeout(() => {
            loadStatistics();
            icon.classList.remove('fa-spin');
            showSuccess('Statistics refreshed successfully!');
        }, 2000);
    }

    // Cleanup Functions
    function startCleanup() {
        const selectedOptions = [];
        if (document.getElementById('expiredJobs').checked) selectedOptions.push('Expired Job Posts');
        if (document.getElementById('inactiveUsers').checked) selectedOptions.push('Inactive Users');
        if (document.getElementById('oldApplications').checked) selectedOptions.push('Old Applications');
        if (document.getElementById('tempFiles').checked) selectedOptions.push('Temporary Files');
        if (document.getElementById('oldLogs').checked) selectedOptions.push('System Logs');
        if (document.getElementById('duplicateData').checked) selectedOptions.push('Duplicate Entries');

        if (selectedOptions.length === 0) {
            alert('Please select at least one cleanup option.');
            return;
        }

        const message = `Clean up the following items?\n\n${selectedOptions.join('\n')}\n\nThis action cannot be undone.`;
        showConfirmation(message, () => performCleanup(selectedOptions));
    }

    function previewCleanup() {
        showProgress('Analyzing data for cleanup preview...', previewCleanupProgress);
    }

    function performCleanup(options) {
        showProgress('Starting cleanup operations...', cleanupProgress);
    }

    // Backup Functions
    function createBackup() {
        showProgress('Creating database backup...', backupProgress);
    }

    function downloadBackup(backupName) {
        // Simulate backup download
        showSuccess(`Backup ${backupName} download started!`);
    }

    function restoreBackup(backupName) {
        showConfirmation(`Restore from backup "${backupName}"? This will overwrite current data.`, () => {
            showProgress('Restoring from backup...', restoreProgress);
        });
    }

    function deleteBackup(backupName) {
        showConfirmation(`Delete backup "${backupName}"? This action cannot be undone.`, () => {
            // Remove the backup row from table
            event.target.closest('tr').remove();
            showSuccess('Backup deleted successfully!');
        });
    }

    // Log Functions
    function refreshLogs() {
        const button = event.target;
        const icon = button.querySelector('i');
        icon.classList.add('fa-spin');

        setTimeout(() => {
            icon.classList.remove('fa-spin');
            showSuccess('Logs refreshed successfully!');
        }, 1500);
    }

    function exportLogs() {
        showProgress('Preparing log export...', exportLogsProgress);
    }

    function clearLogs() {
        showConfirmation('Clear old system logs? Logs older than 30 days will be permanently deleted.', () => {
            showProgress('Clearing old logs...', clearLogsProgress);
        });
    }

    // Import Functions
    function importCSVData() {
        const file = document.getElementById('csvFile').files[0];
        if (!file) {
            alert('Please select a CSV file to import.');
            return;
        }

        showProgress('Processing CSV import...', csvImportProgress);
    }

    function restoreDatabase() {
        const file = document.getElementById('backupFile').files[0];
        if (!file) {
            alert('Please select a backup file.');
            return;
        }

        showProgress('Restoring database...', restoreProgress);
    }

    // Progress Functions
    function showProgress(message, progressFunction) {
        document.getElementById('progressLabel').textContent = message;
        document.getElementById('progressPercent').textContent = '0%';
        document.getElementById('progressBar').style.width = '0%';
        document.getElementById('progressDetails').textContent = '';

        const modal = new bootstrap.Modal(document.getElementById('progressModal'));
        modal.show();

        progressFunction(modal);
    }

    function backupProgress(modal) {
        let progress = 0;
        const interval = setInterval(() => {
            progress += Math.random() * 15;
            if (progress > 100) progress = 100;

            document.getElementById('progressPercent').textContent = Math.round(progress) + '%';
            document.getElementById('progressBar').style.width = progress + '%';

            if (progress < 30) {
                document.getElementById('progressLabel').textContent = 'Preparing backup...';
                document.getElementById('progressDetails').textContent = 'Analyzing database structure...';
            } else if (progress < 70) {
                document.getElementById('progressLabel').textContent = 'Creating backup...';
                document.getElementById('progressDetails').textContent = 'Copying data tables...';
            } else if (progress < 95) {
                document.getElementById('progressLabel').textContent = 'Finalizing backup...';
                document.getElementById('progressDetails').textContent = 'Compressing backup file...';
            } else {
                document.getElementById('progressLabel').textContent = 'Backup complete!';
                document.getElementById('progressDetails').textContent = 'Backup saved successfully.';
            }

            if (progress >= 100) {
                clearInterval(interval);
                setTimeout(() => {
                    modal.hide();
                    showSuccess('Database backup created successfully!');
                    // Add new backup to table
                    addBackupToTable();
                }, 1000);
            }
        }, 200);
    }

    function cleanupProgress(modal) {
        let progress = 0;
        const steps = ['Analyzing data...', 'Removing expired records...', 'Cleaning temporary files...', 'Optimizing tables...', 'Cleanup complete!'];
        let currentStep = 0;

        const interval = setInterval(() => {
            progress += Math.random() * 10;
            if (progress > 100) progress = 100;

            document.getElementById('progressPercent').textContent = Math.round(progress) + '%';
            document.getElementById('progressBar').style.width = progress + '%';

            const stepProgress = Math.floor(progress / 20);
            if (stepProgress !== currentStep && stepProgress < steps.length) {
                currentStep = stepProgress;
                document.getElementById('progressLabel').textContent = steps[currentStep];
            }

            if (progress >= 100) {
                clearInterval(interval);
                setTimeout(() => {
                    modal.hide();
                    showSuccess('Data cleanup completed successfully!');
                    loadStatistics(); // Refresh statistics
                }, 1000);
            }
        }, 300);
    }

    function csvImportProgress(modal) {
        let progress = 0;
        const interval = setInterval(() => {
            progress += Math.random() * 12;
            if (progress > 100) progress = 100;

            document.getElementById('progressPercent').textContent = Math.round(progress) + '%';
            document.getElementById('progressBar').style.width = progress + '%';

            if (progress < 40) {
                document.getElementById('progressLabel').textContent = 'Reading CSV file...';
                document.getElementById('progressDetails').textContent = 'Parsing CSV data...';
            } else if (progress < 80) {
                document.getElementById('progressLabel').textContent = 'Importing records...';
                document.getElementById('progressDetails').textContent = 'Validating and inserting data...';
            } else {
                document.getElementById('progressLabel').textContent = 'Finalizing import...';
                document.getElementById('progressDetails').textContent = 'Updating database indexes...';
            }

            if (progress >= 100) {
                clearInterval(interval);
                setTimeout(() => {
                    modal.hide();
                    showSuccess('CSV data imported successfully!');
                    loadStatistics();
                }, 1000);
            }
        }, 250);
    }

    function exportDataProgress(modal) {
        let progress = 0;
        const interval = setInterval(() => {
            progress += Math.random() * 8;
            if (progress > 100) progress = 100;

            document.getElementById('progressPercent').textContent = Math.round(progress) + '%';
            document.getElementById('progressBar').style.width = progress + '%';
            document.getElementById('progressLabel').textContent = 'Exporting data...';
            document.getElementById('progressDetails').textContent = 'Generating export file...';

            if (progress >= 100) {
                clearInterval(interval);
                setTimeout(() => {
                    modal.hide();
                    showSuccess('Data export completed! Download will start automatically.');
                }, 1000);
            }
        }, 400);
    }

    function previewCleanupProgress(modal) {
        let progress = 0;
        const interval = setInterval(() => {
            progress += Math.random() * 20;
            if (progress > 100) progress = 100;

            document.getElementById('progressPercent').textContent = Math.round(progress) + '%';
            document.getElementById('progressBar').style.width = progress + '%';
            document.getElementById('progressLabel').textContent = 'Analyzing cleanup impact...';

            if (progress >= 100) {
                clearInterval(interval);
                setTimeout(() => {
                    modal.hide();
                    alert('Preview: 1,580 records and 245 MB will be cleaned up.');
                }, 1000);
            }
        }, 150);
    }

    function restoreProgress(modal) {
        let progress = 0;
        const interval = setInterval(() => {
            progress += Math.random() * 5;
            if (progress > 100) progress = 100;

            document.getElementById('progressPercent').textContent = Math.round(progress) + '%';
            document.getElementById('progressBar').style.width = progress + '%';
            document.getElementById('progressLabel').textContent = 'Restoring database...';
            document.getElementById('progressDetails').textContent = 'This may take several minutes...';

            if (progress >= 100) {
                clearInterval(interval);
                setTimeout(() => {
                    modal.hide();
                    showSuccess('Database restored successfully!');
                    loadStatistics();
                }, 1000);
            }
        }, 500);
    }

    function exportLogsProgress(modal) {
        let progress = 0;
        const interval = setInterval(() => {
            progress += Math.random() * 15;
            if (progress > 100) progress = 100;

            document.getElementById('progressPercent').textContent = Math.round(progress) + '%';
            document.getElementById('progressBar').style.width = progress + '%';
            document.getElementById('progressLabel').textContent = 'Exporting system logs...';

            if (progress >= 100) {
                clearInterval(interval);
                setTimeout(() => {
                    modal.hide();
                    showSuccess('System logs exported successfully!');
                }, 1000);
            }
        }, 200);
    }

    function clearLogsProgress(modal) {
        let progress = 0;
        const interval = setInterval(() => {
            progress += Math.random() * 25;
            if (progress > 100) progress = 100;

            document.getElementById('progressPercent').textContent = Math.round(progress) + '%';
            document.getElementById('progressBar').style.width = progress + '%';
            document.getElementById('progressLabel').textContent = 'Clearing old logs...';

            if (progress >= 100) {
                clearInterval(interval);
                setTimeout(() => {
                    modal.hide();
                    showSuccess('Old logs cleared successfully!');
                }, 1000);
            }
        }, 100);
    }

    function performOptimization() {
        showProgress('Optimizing database...', optimizationProgress);
    }

    function optimizationProgress(modal) {
        let progress = 0;
        const interval = setInterval(() => {
            progress += Math.random() * 8;
            if (progress > 100) progress = 100;

            document.getElementById('progressPercent').textContent = Math.round(progress) + '%';
            document.getElementById('progressBar').style.width = progress + '%';
            document.getElementById('progressLabel').textContent = 'Optimizing database...';
            document.getElementById('progressDetails').textContent = 'Rebuilding indexes and compacting tables...';

            if (progress >= 100) {
                clearInterval(interval);
                setTimeout(() => {
                    modal.hide();
                    showSuccess('Database optimization completed successfully!');
                }, 1000);
            }
        }, 400);
    }

    function enableMaintenanceMode() {
        showSuccess('Maintenance mode enabled. Public access is now disabled.');
    }

    // Utility Functions
    function showConfirmation(message, callback) {
        document.getElementById('confirmMessage').textContent = message;
        const modal = new bootstrap.Modal(document.getElementById('confirmModal'));

        document.getElementById('confirmBtn').onclick = () => {
            modal.hide();
            callback();
        };

        modal.show();
    }

    function showSuccess(message) {
        document.getElementById('successMessage').textContent = message;
        const modal = new bootstrap.Modal(document.getElementById('successModal'));
        modal.show();
    }

    function addBackupToTable() {
        const table = document.getElementById('backupTable');
        const now = new Date();
        const backupName = `Manual_Backup_${now.toISOString().split('T')[0].replace(/-/g, '')}`;

        const row = table.insertRow(0);
        row.innerHTML = `
            <td>${backupName}</td>
            <td>${now.toLocaleString()}</td>
            <td>247 MB</td>
            <td><span class="badge bg-info">Manual</span></td>
            <td><span class="status-badge active">Complete</span></td>
            <td>
                <button class="btn btn-sm btn-outline-primary me-1" onclick="downloadBackup('${backupName}')">
                    <i class="fas fa-download"></i>
                </button>
                <button class="btn btn-sm btn-outline-success me-1" onclick="restoreBackup('${backupName}')">
                    <i class="fas fa-undo"></i>
                </button>
                <button class="btn btn-sm btn-outline-danger" onclick="deleteBackup('${backupName}')">
                    <i class="fas fa-trash"></i>
                </button>
            </td>
        `;
    }

    function handleLogout() {
        if (confirm('Are you sure you want to logout?')) {
            window.location.href = '../Index.jsp';
        }
    }
</script>

<style>
    /* Additional styles for data maintenance page */
    .stat-item {
        display: flex;
        justify-content: space-between;
        padding: 8px 0;
        border-bottom: 1px solid var(--color-border-primary);
    }

    .stat-item:last-child {
        border-bottom: none;
    }

    .stat-label {
        font-weight: 500;
        color: var(--color-text-secondary);
    }

    .stat-value {
        font-weight: 600;
        color: var(--color-text-primary);
    }

    .cleanup-option {
        display: flex;
        justify-content: space-between;
        align-items: flex-start;
        padding: 15px;
        border: 1px solid var(--color-border-primary);
        border-radius: 8px;
        margin-bottom: 10px;
        transition: all 0.2s ease;
    }

    .cleanup-option:hover {
        background-color: var(--color-background-secondary);
        border-color: var(--color-border-secondary);
    }

    .cleanup-count {
        font-weight: 600;
        color: var(--color-text-tertiary);
        background: var(--color-background-secondary);
        padding: 4px 8px;
        border-radius: 12px;
        font-size: 0.85rem;
    }

    .log-container {
        max-height: 400px;
        overflow-y: auto;
        border: 1px solid var(--color-border-primary);
        border-radius: 8px;
        padding: 10px;
        background: var(--color-background-secondary);
    }

    .log-entry {
        display: grid;
        grid-template-columns: 150px 60px 1fr;
        gap: 15px;
        padding: 8px 0;
        border-bottom: 1px solid var(--color-border-primary);
        font-size: 0.9rem;
    }

    .log-entry:last-child {
        border-bottom: none;
    }

    .log-time {
        color: var(--color-text-tertiary);
        font-family: monospace;
    }

    .log-level {
        font-weight: 600;
        padding: 2px 6px;
        border-radius: 4px;
        text-align: center;
        font-size: 0.75rem;
    }

    .log-info .log-level {
        background: var(--color-success-surface);
        color: var(--color-success);
    }

    .log-warning .log-level {
        background: var(--color-warning-surface);
        color: var(--color-warning);
    }

    .log-error .log-level {
        background: var(--color-danger-surface);
        color: var(--color-danger);
    }

    .log-message {
        color: var(--color-text-primary);
    }

    .nav-tabs .nav-link {
        border: none;
        color: var(--color-text-secondary);
        font-weight: 500;
        padding: 12px 20px;
    }

    .nav-tabs .nav-link.active {
        background: var(--color-surface-elevated);
        color: var(--color-primary);
        border-bottom: 2px solid var(--color-primary);
    }

    .nav-tabs .nav-link:hover {
        color: var(--color-primary);
    }

    .progress {
        height: 8px;
        background-color: var(--color-background-secondary);
        border-radius: 4px;
    }

    .progress-bar {
        background: linear-gradient(90deg, var(--brand-primary-500), var(--brand-primary-600));
        border-radius: 4px;
    }

    @media (max-width: 768px) {
        .log-entry {
            grid-template-columns: 1fr;
            gap: 5px;
        }

        .cleanup-option {
            flex-direction: column;
            align-items: flex-start;
            gap: 10px;
        }

        .cleanup-count {
            align-self: flex-end;
        }
    }
</style>

</body>
</html>