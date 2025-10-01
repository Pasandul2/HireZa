<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Settings - HireZa</title>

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
            <a href="Maintenance.jsp" class="nav-link">
                <i class="fas fa-database"></i>
                <span class="nav-text">Data Maintenance</span>
            </a>
        </li>

        <li class="nav-header">Settings</li>
        <li class="nav-item">
            <a href="Settings.jsp" class="nav-link active">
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
            <h1 class="page-title" id="pageTitle">Settings</h1>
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

    <!-- Settings Content -->
    <div class="content-area">
        <div class="settings-container">
            <!-- Profile Information Card -->
            <div class="row">
                <div class="col-lg-4 col-md-6">
                    <div class="settings-card">
                        <div class="card-header">
                            <h5><i class="fas fa-user-circle me-2"></i>Profile Information</h5>
                        </div>
                        <div class="card-body">
                            <div class="profile-photo-section">
                                <div class="profile-photo-container">
                                    <div class="profile-photo" id="profilePhoto">AA</div>
                                    <label for="photoUpload" class="photo-upload-btn">
                                        <i class="fas fa-camera"></i>
                                        <input type="file" id="photoUpload" accept="image/*" style="display: none;">
                                    </label>
                                </div>
                                <h6>Admin Assistant</h6>
                                <small class="text-muted">Job Post Manager</small>
                            </div>

                            <form id="profileForm">
                                <div class="form-group">
                                    <label class="form-label">Full Name</label>
                                    <input type="text" class="form-control" value="Admin Assistant" id="fullName">
                                </div>

                                <div class="form-group">
                                    <label class="form-label">Email Address</label>
                                    <input type="email" class="form-control" value="assistant@hireza.com" id="email" readonly>
                                </div>

                                <div class="form-group">
                                    <label class="form-label">Phone Number</label>
                                    <input type="tel" class="form-control" value="+94 77 123 4567" id="phone">
                                </div>

                                <div class="form-group">
                                    <label class="form-label">Department</label>
                                    <select class="form-select" id="department">
                                        <option value="admin">Administration</option>
                                        <option value="hr">Human Resources</option>
                                        <option value="it">Information Technology</option>
                                    </select>
                                </div>

                                <button type="submit" class="btn btn-primary w-100">
                                    <i class="fas fa-save me-2"></i>Update Profile
                                </button>
                            </form>
                        </div>
                    </div>
                </div>

                <!-- Security Settings Card -->
                <div class="col-lg-4 col-md-6">
                    <div class="settings-card">
                        <div class="card-header">
                            <h5><i class="fas fa-shield-alt me-2"></i>Security Settings</h5>
                        </div>
                        <div class="card-body">
                            <form id="passwordForm">
                                <div class="form-group">
                                    <label class="form-label">Current Password</label>
                                    <div class="input-group">
                                        <input type="password" class="form-control" id="currentPassword">
                                        <button class="btn btn-outline-secondary" type="button" onclick="togglePassword('currentPassword')">
                                            <i class="fas fa-eye"></i>
                                        </button>
                                    </div>
                                </div>

                                <div class="form-group">
                                    <label class="form-label">New Password</label>
                                    <div class="input-group">
                                        <input type="password" class="form-control" id="newPassword" onkeyup="checkPasswordStrength()">
                                        <button class="btn btn-outline-secondary" type="button" onclick="togglePassword('newPassword')">
                                            <i class="fas fa-eye"></i>
                                        </button>
                                    </div>
                                    <div class="password-strength">
                                        <div class="password-strength-bar" id="passwordStrengthBar"></div>
                                    </div>
                                    <small class="text-muted" id="passwordStrengthText">Password strength: None</small>
                                </div>

                                <div class="form-group">
                                    <label class="form-label">Confirm New Password</label>
                                    <input type="password" class="form-control" id="confirmPassword">
                                </div>

                                <button type="submit" class="btn btn-primary w-100">
                                    <i class="fas fa-lock me-2"></i>Update Password
                                </button>
                            </form>

                            <hr>

                            <div class="two-factor-section">
                                <h6><i class="fas fa-mobile-alt me-2"></i>Two-Factor Authentication</h6>
                                <p class="text-muted small">Add an extra layer of security to your account</p>
                                <div class="d-flex justify-content-between align-items-center">
                                    <span>Enable 2FA</span>
                                    <label class="switch">
                                        <input type="checkbox" id="twoFactorToggle">
                                        <span class="slider"></span>
                                    </label>
                                </div>
                            </div>

                            <div class="security-tip">
                                <i class="fas fa-lightbulb text-warning me-2"></i>
                                <strong>Security Tip:</strong> Use a strong password with at least 8 characters, including uppercase, lowercase, numbers, and special characters.
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Notification Preferences Card -->
                <div class="col-lg-4 col-md-12">
                    <div class="settings-card">
                        <div class="card-header">
                            <h5><i class="fas fa-bell me-2"></i>Notification Preferences</h5>
                        </div>
                        <div class="card-body">
                            <form id="notificationForm">
                                <div class="notification-item">
                                    <div>
                                        <h6>Email Notifications</h6>
                                        <small class="text-muted">Receive updates via email</small>
                                    </div>
                                    <label class="switch">
                                        <input type="checkbox" id="emailNotifications" checked>
                                        <span class="slider"></span>
                                    </label>
                                </div>

                                <div class="notification-item">
                                    <div>
                                        <h6>New Job Posts</h6>
                                        <small class="text-muted">Notify when new job posts are submitted</small>
                                    </div>
                                    <label class="switch">
                                        <input type="checkbox" id="newJobPosts" checked>
                                        <span class="slider"></span>
                                    </label>
                                </div>

                                <div class="notification-item">
                                    <div>
                                        <h6>Pending Reviews</h6>
                                        <small class="text-muted">Reminder for pending job post reviews</small>
                                    </div>
                                    <label class="switch">
                                        <input type="checkbox" id="pendingReviews" checked>
                                        <span class="slider"></span>
                                    </label>
                                </div>

                                <div class="notification-item">
                                    <div>
                                        <h6>System Updates</h6>
                                        <small class="text-muted">Important system notifications</small>
                                    </div>
                                    <label class="switch">
                                        <input type="checkbox" id="systemUpdates" checked>
                                        <span class="slider"></span>
                                    </label>
                                </div>

                                <div class="notification-item">
                                    <div>
                                        <h6>Weekly Reports</h6>
                                        <small class="text-muted">Weekly activity summary</small>
                                    </div>
                                    <label class="switch">
                                        <input type="checkbox" id="weeklyReports">
                                        <span class="slider"></span>
                                    </label>
                                </div>

                                <button type="submit" class="btn btn-primary w-100 mt-3">
                                    <i class="fas fa-save me-2"></i>Save Preferences
                                </button>
                            </form>
                        </div>
                    </div>
                </div>
            </div>

            <!-- System Preferences Row -->
            <div class="row mt-4">
                <!-- Theme & Display Card -->
                <div class="col-lg-6">
                    <div class="settings-card">
                        <div class="card-header">
                            <h5><i class="fas fa-palette me-2"></i>Theme & Display</h5>
                        </div>
                        <div class="card-body">
                            <form id="displayForm">
                                <div class="form-group">
                                    <label class="form-label">Theme Preference</label>
                                    <select class="form-select" id="themeSelect">
                                        <option value="light">Light Theme</option>
                                        <option value="dark">Dark Theme</option>
                                        <option value="auto">Auto (System)</option>
                                    </select>
                                </div>

                                <div class="form-group">
                                    <label class="form-label">Language</label>
                                    <select class="form-select" id="languageSelect">
                                        <option value="en">English</option>
                                        <option value="si">Sinhala</option>
                                        <option value="ta">Tamil</option>
                                    </select>
                                </div>

                                <div class="form-group">
                                    <label class="form-label">Timezone</label>
                                    <select class="form-select" id="timezoneSelect">
                                        <option value="Asia/Colombo" selected>Asia/Colombo (Sri Lanka)</option>
                                        <option value="UTC">UTC</option>
                                        <option value="Asia/Kolkata">Asia/Kolkata</option>
                                    </select>
                                </div>

                                <div class="form-group">
                                    <label class="form-label">Items per page</label>
                                    <select class="form-select" id="itemsPerPage">
                                        <option value="10">10 items</option>
                                        <option value="25" selected>25 items</option>
                                        <option value="50">50 items</option>
                                        <option value="100">100 items</option>
                                    </select>
                                </div>

                                <button type="submit" class="btn btn-primary w-100">
                                    <i class="fas fa-save me-2"></i>Save Display Settings
                                </button>
                            </form>
                        </div>
                    </div>
                </div>

                <!-- System Settings Card -->
                <div class="col-lg-6">
                    <div class="settings-card">
                        <div class="card-header">
                            <h5><i class="fas fa-tools me-2"></i>System Settings</h5>
                        </div>
                        <div class="card-body">
                            <form id="systemForm">
                                <div class="form-group">
                                    <label class="form-label">Auto-approve job posts from verified employers</label>
                                    <label class="switch">
                                        <input type="checkbox" id="autoApproveVerified">
                                        <span class="slider"></span>
                                    </label>
                                </div>

                                <div class="form-group">
                                    <label class="form-label">Reminder Frequency (days)</label>
                                    <select class="form-select" id="reminderFrequency">
                                        <option value="1">Daily</option>
                                        <option value="3" selected>Every 3 days</option>
                                        <option value="7">Weekly</option>
                                        <option value="14">Bi-weekly</option>
                                    </select>
                                </div>

                                <div class="form-group">
                                    <label class="form-label">Session timeout (minutes)</label>
                                    <select class="form-select" id="sessionTimeout">
                                        <option value="30">30 minutes</option>
                                        <option value="60" selected>1 hour</option>
                                        <option value="120">2 hours</option>
                                        <option value="240">4 hours</option>
                                    </select>
                                </div>

                                <div class="form-group">
                                    <label class="form-label">Enable maintenance mode</label>
                                    <label class="switch">
                                        <input type="checkbox" id="maintenanceMode">
                                        <span class="slider"></span>
                                    </label>
                                    <small class="text-muted">This will disable public access to the job board</small>
                                </div>

                                <button type="submit" class="btn btn-primary w-100">
                                    <i class="fas fa-save me-2"></i>Save System Settings
                                </button>
                            </form>

                            <hr>

                            <div class="d-grid gap-2">
                                <button class="btn btn-outline-secondary" onclick="exportData()">
                                    <i class="fas fa-download me-2"></i>Export Data
                                </button>
                                <button class="btn btn-outline-warning" onclick="clearCache()">
                                    <i class="fas fa-broom me-2"></i>Clear Cache
                                </button>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Success Alert Modal -->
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
                <p id="successMessage">Settings updated successfully!</p>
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
        initializeSettings();
        setupSidebar();
        setupProfileDropdown();
        setupForms();
        loadUserSettings();
    });

    function initializeSettings() {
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
        // Profile Form
        document.getElementById('profileForm').addEventListener('submit', (e) => {
            e.preventDefault();
            updateProfile();
        });

        // Password Form
        document.getElementById('passwordForm').addEventListener('submit', (e) => {
            e.preventDefault();
            updatePassword();
        });

        // Notification Form
        document.getElementById('notificationForm').addEventListener('submit', (e) => {
            e.preventDefault();
            updateNotifications();
        });

        // Display Form
        document.getElementById('displayForm').addEventListener('submit', (e) => {
            e.preventDefault();
            updateDisplaySettings();
        });

        // System Form
        document.getElementById('systemForm').addEventListener('submit', (e) => {
            e.preventDefault();
            updateSystemSettings();
        });

        // Photo Upload
        document.getElementById('photoUpload').addEventListener('change', (e) => {
            handlePhotoUpload(e);
        });
    }

    function loadUserSettings() {
        // Simulate loading user settings
        console.log('Loading user settings...');
    }

    function setActiveNavigation() {
        const navLinks = document.querySelectorAll('.nav-link');
        navLinks.forEach(link => {
            link.classList.remove('active');
            if (link.getAttribute('href') === 'Settings.jsp') {
                link.classList.add('active');
            }
        });
    }

    function updatePageTitle() {
        const pageTitle = document.getElementById('pageTitle');
        if (pageTitle) {
            pageTitle.textContent = 'Settings';
        }
    }

    function updateProfile() {
        const fullName = document.getElementById('fullName').value;
        const phone = document.getElementById('phone').value;
        const department = document.getElementById('department').value;

        // Simulate API call
        setTimeout(() => {
            showSuccessMessage('Profile updated successfully!');
        }, 1000);
    }

    function updatePassword() {
        const currentPassword = document.getElementById('currentPassword').value;
        const newPassword = document.getElementById('newPassword').value;
        const confirmPassword = document.getElementById('confirmPassword').value;

        if (!currentPassword || !newPassword || !confirmPassword) {
            alert('Please fill in all password fields');
            return;
        }

        if (newPassword !== confirmPassword) {
            alert('New passwords do not match');
            return;
        }

        // Simulate API call
        setTimeout(() => {
            showSuccessMessage('Password updated successfully!');
            document.getElementById('passwordForm').reset();
            document.getElementById('passwordStrengthBar').className = 'password-strength-bar';
            document.getElementById('passwordStrengthText').textContent = 'Password strength: None';
        }, 1000);
    }

    function updateNotifications() {
        // Simulate API call
        setTimeout(() => {
            showSuccessMessage('Notification preferences saved!');
        }, 1000);
    }

    function updateDisplaySettings() {
        const theme = document.getElementById('themeSelect').value;
        const language = document.getElementById('languageSelect').value;
        const timezone = document.getElementById('timezoneSelect').value;

        // Apply theme change
        if (theme !== 'auto') {
            document.documentElement.setAttribute('data-theme', theme);
        }

        // Simulate API call
        setTimeout(() => {
            showSuccessMessage('Display settings updated!');
        }, 1000);
    }

    function updateSystemSettings() {
        // Simulate API call
        setTimeout(() => {
            showSuccessMessage('System settings updated!');
        }, 1000);
    }

    function handlePhotoUpload(event) {
        const file = event.target.files[0];
        if (file) {
            const reader = new FileReader();
            reader.onload = function(e) {
                const profilePhoto = document.getElementById('profilePhoto');
                profilePhoto.style.backgroundImage = `url(${e.target.result})`;
                profilePhoto.style.backgroundSize = 'cover';
                profilePhoto.style.backgroundPosition = 'center';
                profilePhoto.textContent = '';
            };
            reader.readAsDataURL(file);
        }
    }

    function togglePassword(fieldId) {
        const field = document.getElementById(fieldId);
        const button = field.nextElementSibling.querySelector('i');

        if (field.type === 'password') {
            field.type = 'text';
            button.classList.replace('fa-eye', 'fa-eye-slash');
        } else {
            field.type = 'password';
            button.classList.replace('fa-eye-slash', 'fa-eye');
        }
    }

    function checkPasswordStrength() {
        const password = document.getElementById('newPassword').value;
        const strengthBar = document.getElementById('passwordStrengthBar');
        const strengthText = document.getElementById('passwordStrengthText');

        let strength = 0;
        let strengthLabel = 'None';

        if (password.length >= 8) strength += 1;
        if (password.match(/[a-z]/)) strength += 1;
        if (password.match(/[A-Z]/)) strength += 1;
        if (password.match(/[0-9]/)) strength += 1;
        if (password.match(/[^a-zA-Z0-9]/)) strength += 1;

        strengthBar.className = 'password-strength-bar';

        switch(strength) {
            case 0:
            case 1:
                strengthBar.classList.add('strength-weak');
                strengthLabel = 'Weak';
                break;
            case 2:
                strengthBar.classList.add('strength-fair');
                strengthLabel = 'Fair';
                break;
            case 3:
            case 4:
                strengthBar.classList.add('strength-good');
                strengthLabel = 'Good';
                break;
            case 5:
                strengthBar.classList.add('strength-strong');
                strengthLabel = 'Strong';
                break;
        }

        strengthText.textContent = `Password strength: ${strengthLabel}`;
    }

    function exportData() {
        // Simulate data export
        alert('Data export initiated. You will receive an email with the download link.');
    }

    function clearCache() {
        if (confirm('Are you sure you want to clear the system cache? This may temporarily slow down the system.')) {
            // Simulate cache clearing
            setTimeout(() => {
                showSuccessMessage('System cache cleared successfully!');
            }, 2000);
        }
    }

    function showSuccessMessage(message) {
        document.getElementById('successMessage').textContent = message;
        const modal = new bootstrap.Modal(document.getElementById('successModal'));
        modal.show();
    }

    function handleLogout() {
        if (confirm('Are you sure you want to logout?')) {
            window.location.href = '../Index.jsp';
        }
    }

    // Theme toggle functionality
    document.getElementById('themeSelect').addEventListener('change', function() {
        const selectedTheme = this.value;
        if (selectedTheme !== 'auto') {
            document.documentElement.setAttribute('data-theme', selectedTheme);
        } else {
            document.documentElement.removeAttribute('data-theme');
        }
    });

    // Auto-save preferences on toggle switches
    document.querySelectorAll('input[type="checkbox"]').forEach(checkbox => {
        checkbox.addEventListener('change', function() {
            // Auto-save notification preferences
            if (this.closest('#notificationForm')) {
                setTimeout(() => {
                    console.log('Notification preference auto-saved');
                }, 500);
            }
        });
    });
</script>

</body>
</html>