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
      <a href="Recruiters.jsp" class="nav-link">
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
  </div>

  <!-- Settings Content -->
  <div class="settings-container">
    <!-- Success Alert (Hidden by default) -->
    <div class="alert alert-success alert-custom d-none" id="successAlert">
      <i class="fas fa-check-circle me-2"></i>
      <span id="successMessage">Profile updated successfully!</span>
    </div>

    <!-- Profile Settings Card -->
    <div class="settings-card">
      <div class="card-header">
        <h5><i class="fas fa-user-cog me-2"></i>Profile Settings</h5>
      </div>
      <div class="card-body">
        <form id="profileForm">
          <div class="row">
            <!-- Profile Photo Section -->
            <div class="col-md-4">
              <div class="profile-photo-section">
                <div class="profile-photo-container">
                  <div class="profile-photo" id="profilePhoto">A</div>
                  <label for="photoUpload" class="photo-upload-btn">
                    <i class="fas fa-camera text-white"></i>
                  </label>
                  <input type="file" id="photoUpload" accept="image/*" style="display: none;">
                </div>
                <button type="button" class="btn btn-outline-secondary btn-sm" id="removePhoto">
                  <i class="fas fa-trash me-1"></i>Remove Photo
                </button>
              </div>
            </div>

            <!-- Profile Form -->
            <div class="col-md-8">
              <div class="row">
                <div class="col-md-6">
                  <div class="form-group">
                    <label for="firstName" class="form-label">First Name</label>
                    <input type="text" class="form-control" id="firstName" value="Admin" required>
                  </div>
                </div>
                <div class="col-md-6">
                  <div class="form-group">
                    <label for="lastName" class="form-label">Last Name</label>
                    <input type="text" class="form-control" id="lastName" value="User" required>
                  </div>
                </div>
              </div>

              <div class="form-group">
                <label for="email" class="form-label">Email Address</label>
                <input type="email" class="form-control" id="email" value="admin@hireza.com" required>
              </div>

              <div class="form-group">
                <label for="phone" class="form-label">Phone Number</label>
                <input type="tel" class="form-control" id="phone" value="+94 77 123 4567">
              </div>
            </div>
          </div>

          <div class="d-flex justify-content-end mt-4">
            <button type="button" class="btn btn-outline-secondary me-2" id="cancelBtn">Cancel</button>
            <button type="submit" class="btn btn-primary">
              <i class="fas fa-save me-1"></i>Save Changes
            </button>
          </div>
        </form>
      </div>
    </div>

    <!-- Security Settings Card -->
    <div class="settings-card">
      <div class="card-header">
        <h5><i class="fas fa-shield-alt me-2"></i>Security Settings</h5>
      </div>
      <div class="card-body">
        <form id="passwordForm">
          <div class="row">
            <div class="col-md-6">
              <div class="form-group">
                <label for="currentPassword" class="form-label">Current Password</label>
                <div class="input-group">
                  <input type="password" class="form-control" id="currentPassword" required>
                  <button class="btn btn-outline-secondary" type="button" id="toggleCurrentPassword">
                    <i class="fas fa-eye"></i>
                  </button>
                </div>
              </div>

              <div class="form-group">
                <label for="newPassword" class="form-label">New Password</label>
                <div class="input-group">
                  <input type="password" class="form-control" id="newPassword" required>
                  <button class="btn btn-outline-secondary" type="button" id="toggleNewPassword">
                    <i class="fas fa-eye"></i>
                  </button>
                </div>
                <div class="password-strength">
                  <div class="password-strength-bar" id="strengthBar"></div>
                </div>
                <small class="text-muted mt-1" id="strengthText">Password strength: <span id="strengthLevel">Enter password</span></small>
              </div>

              <div class="form-group">
                <label for="confirmPassword" class="form-label">Confirm New Password</label>
                <div class="input-group">
                  <input type="password" class="form-control" id="confirmPassword" required>
                  <button class="btn btn-outline-secondary" type="button" id="toggleConfirmPassword">
                    <i class="fas fa-eye"></i>
                  </button>
                </div>
                <div class="invalid-feedback" id="passwordMismatch">Passwords do not match</div>
              </div>
            </div>

            <div class="col-md-6">
              <!-- Security Tips -->
              <div class="security-tip">
                <h6><i class="fas fa-lightbulb me-2 text-warning"></i>Security Tips</h6>
                <ul class="small text-muted mb-0">
                  <li>Use a strong, unique password</li>
                  <li>Keep your password secure and private</li>
                  <li>Regularly update your password</li>
                  <li>Never share your credentials</li>
                </ul>
              </div>
            </div>
          </div>

          <div class="d-flex justify-content-end mt-4">
            <button type="button" class="btn btn-outline-secondary me-2">Cancel</button>
            <button type="submit" class="btn btn-primary">
              <i class="fas fa-key me-1"></i>Update Password
            </button>
          </div>
        </form>
      </div>
    </div>
  </div>
</div>

<script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/js/bootstrap.bundle.min.js"></script>
<script>
  document.addEventListener('DOMContentLoaded', () => {
    // DOM Elements
    const sidebarToggle = document.getElementById('sidebarToggle');
    const sidebar = document.getElementById('sidebar');
    const mainContent = document.getElementById('mainContent');
    const adminProfile = document.getElementById('adminProfile');
    const profileDropdown = document.getElementById('profileDropdown');
    const profileChevron = document.getElementById('profileChevron');

    // Sidebar Toggle Functionality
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
    updatePageTitle();
    handleResize();

    // Initialize settings page functionality
    initializeProfileSettings();
    initializePasswordSettings();
    initializeNotificationSettings();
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

  // Set Active Navigation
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

  // Update Page Title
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
      sidebar.classList.add('collapsed');
      mainContent.classList.add('expanded');
    }
  }

  // Profile Settings Functions
  function initializeProfileSettings() {
    const photoUpload = document.getElementById('photoUpload');
    const profilePhoto = document.getElementById('profilePhoto');
    const removePhoto = document.getElementById('removePhoto');
    const profileForm = document.getElementById('profileForm');

    // Photo upload functionality
    photoUpload.addEventListener('change', function(e) {
      const file = e.target.files[0];
      if (file) {
        const reader = new FileReader();
        reader.onload = function(e) {
          profilePhoto.style.backgroundImage = `url(${e.target.result})`;
          profilePhoto.style.backgroundSize = 'cover';
          profilePhoto.style.backgroundPosition = 'center';
          profilePhoto.innerHTML = '';
        };
        reader.readAsDataURL(file);
      }
    });

    // Remove photo functionality
    removePhoto.addEventListener('click', function() {
      profilePhoto.style.backgroundImage = '';
      profilePhoto.innerHTML = 'A';
      photoUpload.value = '';
    });

    // Profile form submission
    profileForm.addEventListener('submit', function(e) {
      e.preventDefault();
      showSuccessMessage('Profile updated successfully!');
    });
  }

  // Password Settings Functions
  function initializePasswordSettings() {
    const passwordForm = document.getElementById('passwordForm');
    const newPasswordInput = document.getElementById('newPassword');
    const confirmPasswordInput = document.getElementById('confirmPassword');
    const twoFactorToggle = document.getElementById('twoFactorToggle');
    const setup2FA = document.getElementById('setup2FA');

    // Password visibility toggles
    setupPasswordToggle('toggleCurrentPassword', 'currentPassword');
    setupPasswordToggle('toggleNewPassword', 'newPassword');
    setupPasswordToggle('toggleConfirmPassword', 'confirmPassword');

    // Password strength checker
    newPasswordInput.addEventListener('input', function() {
      checkPasswordStrength(this.value);
    });

    // Password confirmation checker
    confirmPasswordInput.addEventListener('input', function() {
      checkPasswordMatch();
    });

    // Two-factor authentication toggle
    if (twoFactorToggle && setup2FA) {
      twoFactorToggle.addEventListener('change', function() {
        setup2FA.disabled = !this.checked;
      });
    }

    // Password form submission
    passwordForm.addEventListener('submit', function(e) {
      e.preventDefault();
      if (checkPasswordMatch()) {
        showSuccessMessage('Password updated successfully!');
        this.reset();
      }
    });
  }

  // Notification Settings Functions
  function initializeNotificationSettings() {
    const notificationForm = document.getElementById('notificationForm');

    notificationForm.addEventListener('submit', function(e) {
      e.preventDefault();
      showSuccessMessage('Notification preferences saved!');
    });
  }

  // Helper Functions
  function setupPasswordToggle(toggleId, passwordId) {
    const toggle = document.getElementById(toggleId);
    const passwordInput = document.getElementById(passwordId);

    if (toggle && passwordInput) {
      toggle.addEventListener('click', function() {
        const icon = this.querySelector('i');
        if (passwordInput.type === 'password') {
          passwordInput.type = 'text';
          icon.classList.remove('fa-eye');
          icon.classList.add('fa-eye-slash');
        } else {
          passwordInput.type = 'password';
          icon.classList.remove('fa-eye-slash');
          icon.classList.add('fa-eye');
        }
      });
    }
  }

  function checkPasswordStrength(password) {
    const strengthBar = document.getElementById('strengthBar');
    const strengthLevel = document.getElementById('strengthLevel');

    if (!strengthBar || !strengthLevel) return;

    let score = 0;
    let level = 'Very Weak';

    if (password.length >= 8) score++;
    if (password.match(/[a-z]/)) score++;
    if (password.match(/[A-Z]/)) score++;
    if (password.match(/[0-9]/)) score++;
    if (password.match(/[^a-zA-Z0-9]/)) score++;

    strengthBar.className = 'password-strength-bar';

    switch(score) {
      case 0:
      case 1:
        strengthBar.classList.add('strength-weak');
        level = 'Weak';
        break;
      case 2:
        strengthBar.classList.add('strength-fair');
        level = 'Fair';
        break;
      case 3:
      case 4:
        strengthBar.classList.add('strength-good');
        level = 'Good';
        break;
      case 5:
        strengthBar.classList.add('strength-strong');
        level = 'Strong';
        break;
    }

    strengthLevel.textContent = level;
  }

  function checkPasswordMatch() {
    const newPassword = document.getElementById('newPassword');
    const confirmPassword = document.getElementById('confirmPassword');
    const confirmInput = document.getElementById('confirmPassword');
    const errorDiv = document.getElementById('passwordMismatch');

    if (!newPassword || !confirmPassword || !confirmInput || !errorDiv) return true;

    if (confirmPassword.value && newPassword.value !== confirmPassword.value) {
      confirmInput.classList.add('is-invalid');
      errorDiv.style.display = 'block';
      return false;
    } else {
      confirmInput.classList.remove('is-invalid');
      errorDiv.style.display = 'none';
      return true;
    }
  }

  function showSuccessMessage(message) {
    const alert = document.getElementById('successAlert');
    const messageSpan = document.getElementById('successMessage');

    if (alert && messageSpan) {
      messageSpan.textContent = message;
      alert.classList.remove('d-none');

      // Auto-hide after 5 seconds
      setTimeout(() => {
        alert.classList.add('d-none');
      }, 5000);

      // Scroll to top to show the alert
      window.scrollTo({ top: 0, behavior: 'smooth' });
    }
  }

  // Initialize other dashboard features (empty functions to prevent errors)
  function initializeStatsCards() {}
  function animateCounters() {}
  function initializeActivityItems() {}
</script>
</body>
</html>