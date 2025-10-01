<%--
  Created by IntelliJ IDEA.
  User: dsaje
  Date: 8/17/2025
  Time: 3:27 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.User, dao.CompanyDAO, model.Company" %>
<%@ page import="dao.JobApplicationDAO" %>
<%@ page import="dao.JobPostDAO" %>
<%@ page import="dao.RecruiterDAO, model.Recruiter" %>
<%@ page import="java.util.List, java.util.ArrayList" %>
<%@ page import="java.util.Collections" %>
<%@ page import="java.util.Comparator" %>
<%@ page import="model.JobPost" %>
<%@ page import="model.JobApplication" %>
<%@ page import="dao.UserDAO" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Employer Dashboard - Job Portal</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
  <link rel="icon" type="image/jpeg" href="${pageContext.request.contextPath}/images/employer/2.jpg">
  <style>
    /* Global Styles */
    body {
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      margin: 0;
      padding: 0;
      background-color: #f4f7fa;
      color: #333;
      line-height: 1.6;
      overflow-x: hidden;
    }

    .container {
      display: flex;
      min-height: 100vh;
    }

    /* Navbar Styles */
    .navbar {
      background-color: #ffffff;
      box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
      padding: 1rem 2rem;
      position: fixed;
      width: 100%;
      top: 0;
      z-index: 1000;
      display: flex;
      justify-content: space-between;
      align-items: center;
      box-sizing: border-box;
      transition: top 0.3s ease;
      height: 60px;
    }

    .navbar.hidden {
      top: -60px;
    }

    .navbar .logo {
      font-size: 1.8rem;
      font-weight: bold;
      color: #007bff;
      white-space: nowrap;
      display: flex;
      align-items: center;
    }

    .navbar .logo img {
      height: 2.2rem;
      width: auto;
      margin-right: 0.5rem;
      object-fit: contain;
      vertical-align: middle;
    }

    .navbar .profile-box {
      position: relative;
      cursor: pointer;
      background-color: #f9fbfc;
      padding: 0.3rem 0.8rem;
      border-radius: 5px;
      border: 1px solid #e0e0e0;
      display: flex;
      align-items: center;
      height: 40px;
    }

    .navbar .profile-box img {
      width: 30px;
      height: 30px;
      margin-right: 0.5rem;
      object-fit: cover;
    }

    .navbar .profile-box .profile-info {
      display: flex;
      flex-direction: column;
    }

    .navbar .profile-box .profile-info span {
      font-size: 0.85rem;
      white-space: nowrap;
    }

    .navbar .profile-box .dropdown-content {
      display: none;
      position: absolute;
      background-color: white;
      min-width: 200px;
      box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
      border-radius: 5px;
      right: 0;
      z-index: 1;
      top: 100%;
      font-size: 0.95rem;
    }

    .navbar .profile-box:hover .dropdown-content {
      display: block;
    }

    .navbar .profile-box .dropdown-content a {
      color: #333;
      padding: 0.75rem 1rem;
      text-decoration: none;
      display: block;
      white-space: nowrap;
    }

    .navbar .profile-box .dropdown-content a:hover {
      background-color: #f4f7fa;
    }

    /* Sidebar Styles */
    .sidebar {
      width: 250px;
      background: linear-gradient(135deg, #1e3a8a, #172554);
      color: white;
      padding: 1.5rem;
      box-shadow: 2px 0 10px rgba(0, 0, 0, 0.1);
      position: fixed;
      top: 60px;
      height: calc(100vh - 60px);
      z-index: 900;
      transition: top 0.3s ease;
      display: flex;
      flex-direction: column;
      font-size: 1rem;
    }

    .sidebar.adjusted {
      top: 0;
      height: 100vh;
    }

    .sidebar.hidden {
      transform: translateX(-100%);
    }

    .sidebar.collapsed {
      width: 60px;
      padding: 1rem;
    }

    .sidebar.collapsed .header h2,
    .sidebar.collapsed .group-title,
    .sidebar.collapsed a span {
      display: none;
    }

    .sidebar.collapsed a {
      padding: 0.5rem;
      justify-content: center;
    }

    .sidebar.collapsed a i {
      margin: 0;
      font-size: 1.5rem;
    }

    .sidebar .header {
      display: flex;
      align-items: center;
      margin-bottom: 0.5rem;
      background: none;
      min-height: 1.2rem;
      line-height: 1.3;
    }

    .sidebar h2 {
      font-size: 1.2rem;
      margin: 0;
      color: #ffffff;
      border-bottom: 1px solid #334455;
      padding-bottom: 0.5rem;
      flex-grow: 1;
      background: none;
      line-height: 1.3;
    }

    .sidebar .toggle-icon {
      cursor: pointer;
      color: #aabbcc;
      font-size: 1.2rem;
      transition: transform 0.3s ease;
      padding: 0 0.5rem;
      line-height: 1.3;
      vertical-align: middle;
    }

    .sidebar .toggle-icon:hover {
      color: #ffffff;
    }

    .sidebar ul {
      list-style: none;
      padding: 0;
      margin: 0;
      flex-grow: 1;
    }

    .sidebar li {
      margin-bottom: 0.5rem;
    }

    .sidebar li:first-child {
      margin-bottom: 0.3rem;
    }

    .sidebar a {
      color: #aabbcc;
      text-decoration: none;
      display: flex;
      align-items: center;
      padding: 0.5rem 1rem;
      border-radius: 5px;
      transition: background-color 0.3s, color 0.3s;
      font-size: 0.95rem;
      white-space: nowrap;
      line-height: 1.3;
    }

    .sidebar a i {
      margin-right: 0.5rem;
    }

    .sidebar a:hover {
      background-color: #007bff;
      color: white;
    }

    .sidebar .group-title {
      font-size: 0.85rem;
      color: #ccddee;
      margin: 1rem 0 0.5rem;
      text-transform: uppercase;
      letter-spacing: 1px;
      line-height: 1.3;
    }

    .sidebar .sign-out {
      margin-top: 0.5rem;
      border-top: 1px solid #334455;
      padding-top: 0.5rem;
    }

    /* Toggle Button for Sidebar (Mobile) */
    .mobile-toggle-btn {
      display: none;
      background-color: #007bff;
      color: white;
      border: none;
      padding: 0.5rem 1rem;
      border-radius: 5px;
      cursor: pointer;
      position: fixed;
      top: 10px;
      left: 10px;
      z-index: 950;
    }

    .mobile-toggle-btn:hover {
      background-color: #0056b3;
    }

    /* Main Content Styles */
    .main-content {
      margin-left: 250px;
      padding: 6rem 2rem 2rem 5rem;
      width: calc(100% - 250px);
      box-sizing: border-box;
      min-height: calc(100vh - 60px);
      transition: margin-left 0.3s ease, width 0.3s ease, padding-right 0.3s ease;
    }

    .main-content.collapsed {
      margin-left: 0;
      padding: 6rem 2rem 2rem 4rem;
      width: 100%;
    }

    .main-content.expanded {
      margin-left: 60px;
      width: calc(100% - 60px);
      padding-right: 2rem;
      padding-left: 4rem;
    }

    .search-bar {
      margin-bottom: 1.5rem;
      display: flex;
      align-items: center;
      width: 100%;
      max-width: none;
      gap: 0.5rem;
    }

    .search-bar input {
      flex: 1;
      padding: 0.75rem 1rem;
      border: 1px solid #e0e0e0;
      border-radius: 5px;
      font-size: 1rem;
      box-sizing: border-box;
    }

    .search-bar input:focus {
      outline: none;
      border-color: #007bff;
      box-shadow: 0 0 5px rgba(0, 123, 255, 0.3);
    }

    .search-bar .clear-btn {
      background-color: #f4f7fa;
      border: 1px solid #e0e0e0;
      border-radius: 5px;
      cursor: pointer;
      color: #666;
      font-size: 0.9rem;
      padding: 0.5rem 1rem;
      display: flex;
      align-items: center;
      gap: 0.3rem;
      transition: background-color 0.3s, color 0.3s;
    }

    .search-bar .clear-btn:hover {
      background-color: #007bff;
      color: #ffffff;
    }

    .search-bar .clear-btn i {
      font-size: 0.9rem;
    }

    .header {
      background-color: white;
      padding: 1.5rem;
      border-radius: 10px;
      box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
      margin-bottom: 2rem;
    }

    .header h1 {
      font-size: 1.8rem;
      margin: 0 0 1rem;
      color: #007bff;
    }

    .company-info {
      display: flex;
      align-items: center;
      background-color: #f9fbfc;
      padding: 1rem;
      border-radius: 8px;
      border: 1px solid #e0e0e0;
    }

    .company-logo img {
      width: 150px;
      height: 150px;
      border-radius: 10px;
      margin-left: 1rem;
      margin-right: 1.5rem;
      object-fit: cover;
      border: 2px solid #007bff;
    }

    .company-details p {
      margin: 0.4rem 0;
      font-size: 1rem;
    }

    .company-details strong {
      color: #555;
    }

    /* Button Group for Post New Job and Manage Recruiters */
    .button-group {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
      gap: 1.5rem;
      margin-bottom: 1.5rem;
    }

    .post-new-job-card {
      padding: 1.5rem;
      border-radius: 10px;
      box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
      text-align: center;
      border: none;
      cursor: pointer;
      font-size: 1.2rem;
      font-weight: bold;
      color: #ffffff;
      transition: filter 0.3s;
      box-sizing: border-box;
      display: flex;
      align-items: center;
      justify-content: center;
    }

    .post-new-job-card:nth-child(1) {
      background: linear-gradient(135deg, #dc2626, #991b1b);
    }

    .post-new-job-card:nth-child(2) {
      background: linear-gradient(135deg, #14b8a6, #0f766e);
    }

    .post-new-job-card:hover {
      filter: brightness(110%);
      text-decoration: underline;
    }

    .button-icon {
      margin-right: 0.5rem;
      font-size: 1.2rem;
      color: #ffffff;
    }

    /* Quick Stats */
    .quick-stats {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
      gap: 1.5rem;
      margin-bottom: 2rem;
      visibility: visible;
    }

    .stat-card {
      padding: 1.5rem;
      border-radius: 10px;
      box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
      text-align: center;
      animation: flashout 0.5s ease-out forwards;
    }

    .stat-card .icon {
      font-size: 2rem;
      color: #ffffff;
      margin-bottom: 0.5rem;
    }

    .stat-card h4 {
      font-size: 1rem;
      margin-bottom: 0.75rem;
      color: #ffffff;
    }

    .stat-card p {
      font-size: 1.8rem;
      font-weight: bold;
      margin: 0;
      color: #ffffff;
    }

    .stat-card:nth-child(1) {
      background: linear-gradient(135deg, #f8961e, #f3722c);
      color: #ffffff;
    }

    .stat-card:nth-child(2) {
      background: linear-gradient(135deg, #9d4edd, #7b2cbf);
      color: #ffffff;
    }

    .stat-card:nth-child(3) {
      background: linear-gradient(135deg, #f72585, #b5179e);
      color: #ffffff;
    }

    @keyframes flashout {
      0% { filter: brightness(100%); }
      50% { filter: brightness(150%); }
      100% { filter: brightness(100%); }
    }

    /* Recent Sections */
    .section {
      background-color: white;
      padding: 1.5rem;
      border-radius: 10px;
      box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
      margin-bottom: 2rem;
      position: relative;
    }

    .section h3 {
      font-size: 1.4rem;
      margin: 0 0 1rem;
      color: #333;
      border-bottom: 2px solid #e0e0e0;
      padding-bottom: 0.5rem;
    }

    table {
      width: 100%;
      border-collapse: collapse;
      table-layout: fixed;
    }

    th, td {
      padding: 0.75rem;
      text-align: left;
      border-bottom: 1px solid #e0e0e0;
      font-size: 0.95rem;
      word-wrap: break-word;
    }

    th {
      background-color: #f8f9fa;
      font-weight: bold;
      color: #555;
    }

    td {
      color: #666;
    }

    .no-data {
      text-align: center;
      color: #999;
      font-style: italic;
      padding: 1.5rem;
      font-size: 1rem;
    }

    /* View All Button */
    .view-all-btn {
      display: block;
      padding: 0.4rem 1.2rem;
      background-color: #007bff;
      color: white;
      border: none;
      border-radius: 5px;
      cursor: pointer;
      font-size: 0.9rem;
      text-align: center;
      text-decoration: none;
      width: 120px;
      margin: 1rem auto 0;
      transition: background-color 0.3s;
    }

    .view-all-btn:hover {
      background-color: #0056b3;
    }

    /* Toast Notification */
    .toast-notification {
      position: fixed;
      top: 20px;
      right: 20px;
      background: #007bff;
      color: white;
      padding: 12px 20px;
      border-radius: 5px;
      z-index: 10000;
      font-size: 14px;
      box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
      animation: slideIn 0.3s ease, fadeOut 0.3s ease 2.7s forwards;
    }

    @keyframes slideIn {
      from { transform: translateX(100%); opacity: 0; }
      to { transform: translateX(0); opacity: 1; }
    }

    @keyframes fadeOut {
      from { opacity: 1; }
      to { opacity: 0; }
    }

    /* Sign-out Popup */
    .signout-modal {
      display: none;
      position: fixed;
      z-index: 1000;
      left: 0;
      top: 0;
      width: 100%;
      height: 100%;
      background-color: rgba(0, 0, 0, 0.5);
    }

    .signout-modal-content {
      background-color: white;
      margin: 15% auto;
      padding: 20px;
      border-radius: 5px;
      width: 90%;
      max-width: 400px;
      box-shadow: 0 4px 20px rgba(0, 0, 0, 0.3);
      text-align: center;
    }

    .signout-modal-content h2 {
      font-size: 1.4rem;
      margin: 0 0 1rem;
      color: #333;
    }

    .signout-modal-content p {
      font-size: 1rem;
      color: #666;
      margin-bottom: 1.5rem;
    }

    .signout-modal-content button {
      padding: 0.5rem 1.5rem;
      margin: 0 0.5rem;
      border: none;
      border-radius: 5px;
      cursor: pointer;
      font-size: 0.9rem;
      transition: background-color 0.3s;
    }

    .signout-modal-content .confirm-btn {
      background-color: #007bff;
      color: white;
    }

    .signout-modal-content .confirm-btn:hover {
      background-color: #0056b3;
    }

    .signout-modal-content .cancel-btn {
      background-color: #6c757d;
      color: white;
    }

    .signout-modal-content .cancel-btn:hover {
      background-color: #545b62;
    }

    /* Responsive Design */
    @media (max-width: 1024px) {
      .sidebar {
        width: 200px;
      }

      .main-content {
        margin-left: 200px;
        width: calc(100% - 200px);
        padding: 6rem 2rem 2rem 4rem;
      }

      .main-content.expanded {
        margin-left: 60px;
        width: calc(100% - 60px);
        padding-right: 2rem;
        padding-left: 4rem;
      }

      .quick-stats {
        grid-template-columns: repeat(auto-fit, minmax(160px, 1fr));
      }

      .button-group {
        grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
      }
    }

    @media (max-width: 768px) {
      .container {
        flex-direction: column;
      }

      .navbar {
        flex-direction: row;
        padding: 1rem;
      }

      .sidebar {
        width: 100%;
        position: relative;
        top: 0;
        height: auto;
        padding: 1rem;
      }

      .sidebar.adjusted {
        top: 0;
        height: auto;
      }

      .sidebar.hidden {
        display: none;
      }

      .sidebar.collapsed {
        width: 100%;
      }

      .mobile-toggle-btn {
        display: block;
      }

      .main-content {
        margin-left: 0;
        padding: 6rem 2rem 2rem 4rem;
        width: 100%;
      }

      .main-content.collapsed {
        margin-left: 0;
        width: 100%;
        padding: 6rem 2rem 2rem 4rem;
      }

      .search-bar {
        flex-direction: column;
        align-items: stretch;
      }

      .search-bar .clear-btn {
        width: fit-content;
        align-self: flex-end;
      }

      .button-group {
        grid-template-columns: 1fr;
      }

      .post-new-job-card {
        width: 100%;
      }

      .company-info {
        flex-direction: column;
        align-items: flex-start;
      }

      .company-logo img {
        width: 120px;
        height: 120px;
        margin: 0 0 1rem 1rem;
        margin-right: 1.5rem;
      }

      .quick-stats {
        grid-template-columns: 1fr;
      }

      table {
        font-size: 0.9rem;
      }

      th, td {
        padding: 0.5rem;
      }

      .view-all-btn {
        width: 110px;
      }
    }

    @media (max-width: 480px) {
      .navbar {
        flex-direction: column;
        align-items: flex-start;
      }

      .navbar .logo {
        font-size: 1.4rem;
        margin-bottom: 0.5rem;
      }

      .navbar .logo img {
        height: 1.7rem;
        width: auto;
      }

      .navbar .profile-box {
        padding: 0.2rem 0.6rem;
        height: 35px;
      }

      .navbar .profile-box img {
        width: 25px;
        height: 25px;
      }

      .navbar .profile-box .profile-info span {
        font-size: 0.75rem;
      }

      .header h1 {
        font-size: 1.5rem;
      }

      .stat-card p {
        font-size: 1.5rem;
      }

      .section h3 {
        font-size: 1.2rem;
      }

      .company-logo img {
        width: 100px;
        height: 100px;
        margin-left: 1rem;
        margin-right: 1.5rem;
      }

      .search-bar {
        width: 100%;
      }

      .post-new-job-card {
        width: 100%;
      }

      .view-all-btn {
        width: 100px;
      }
    }
  </style>
</head>
<body>
<div class="container">
  <!-- Navbar -->
  <nav class="navbar" id="navbar">
    <div class="logo">
      <img src="${pageContext.request.contextPath}/images/employer/1.jpg" alt="HireZa Logo">
      HireZa
    </div>
    <div class="profile-box" onmouseover="this.querySelector('.dropdown-content').style.display='block'" onmouseout="this.querySelector('.dropdown-content').style.display='none'">
      <%
        // Get the logged-in user from session
        User user = (User) session.getAttribute("user");
        if (user == null) {
          response.sendRedirect(request.getContextPath() + "/jobseeker/signin.jsp");
          return;
        }

        // Fetch the Company object for the user
        CompanyDAO companyDAO = new CompanyDAO();
        Company company = companyDAO.getCompanyByUserId(user.getId());
        int companyId = (company != null) ? company.getCompanyId() : 0;

        String companyLogo = (company != null) ? request.getContextPath() + "/company/logo?companyId=" + company.getCompanyId() : "https://via.placeholder.com/30?text=Logo";
        String companyName = (company != null && company.getCompanyName() != null) ? company.getCompanyName() : "Company Name";
      %>
      <img src="<%= companyLogo %>" alt="Company Logo">
      <div class="profile-info">
        <span><%= companyName %></span>
      </div>
      <div class="dropdown-content">
        <a href="${pageContext.request.contextPath}/Employer/edit_user_profile.jsp">Edit User Profile</a>
        <a href="${pageContext.request.contextPath}/company/profile">Edit Company Profile</a>
        <a href="#" onclick="showSignOutModal()">Sign Out</a>
      </div>
    </div>
  </nav>

  <!-- Toggle Button for Sidebar (Mobile) -->
  <button class="mobile-toggle-btn" onclick="toggleSidebar()">☰ Menu</button>

  <!-- Sidebar -->
  <nav class="sidebar" id="sidebar">
    <div class="header">
      <h2>Navigation</h2>
      <i class="fas fa-bars toggle-icon" onclick="toggleSidebarCollapse()"></i>
    </div>
    <ul>
      <li><a href="${pageContext.request.contextPath}/Employer/employer_dashboard.jsp"><i class="fas fa-tachometer-alt"></i> <span>Dashboard</span></a></li>
      <li class="group-title">Jobs</li>
      <li><a href="${pageContext.request.contextPath}/company/jobs/post"><i class="fas fa-plus"></i> <span>Post New Job</span></a></li>
      <li><a href="${pageContext.request.contextPath}/company/jobs"><i class="fas fa-tasks"></i> <span>Manage Jobs</span></a></li>
      <li class="group-title">Team</li>
      <li><a href="${pageContext.request.contextPath}/Employer/manage_recruiters.jsp"><i class="fas fa-users"></i> <span>Manage Recruiters</span></a></li>
      <li><a href="${pageContext.request.contextPath}/company/recruiter-activity"><i class="fas fa-chart-line"></i> <span>Recruiter Activity</span></a></li>
      <li class="group-title">Profile</li>
      <li><a href="${pageContext.request.contextPath}/company/profile"><i class="fas fa-building"></i> <span>Company Profile</span></a></li>
      <li><a href="${pageContext.request.contextPath}/Employer/edit_user_profile.jsp"><i class="fas fa-user-edit"></i> <span>Edit User Profile</span></a></li>
      <li class="group-title">Applications</li>
      <li><a href="${pageContext.request.contextPath}/company/employer/applications"><i class="fas fa-file-alt"></i> <span>Employer View Applications</span></a></li>
      <li><a href="${pageContext.request.contextPath}/company/recruiter-activity"><i class="fas fa-eye"></i> <span>Monitor Recruiter Activity</span></a></li>
      <li class="sign-out">
        <a href="#" onclick="showSignOutModal()"><i class="fas fa-sign-out-alt"></i> <span>Sign Out</span></a>
      </li>
    </ul>
  </nav>

  <!-- Sign-out Modal -->
  <div id="signout-modal" class="signout-modal">
    <div class="signout-modal-content">
      <h2>Confirm Sign Out</h2>
      <p>Are you sure you want to sign out?</p>
      <button class="confirm-btn" onclick="signOut()">Yes, Sign Out</button>
      <button class="cancel-btn" onclick="closeSignOutModal()">Cancel</button>
    </div>
  </div>

  <!-- Main Content -->
  <main class="main-content" id="mainContent">
    <div class="header">
      <h1>Welcome, <%= user.getFullName() != null ? user.getFullName() : user.getUsername() %>!</h1>
      <div class="company-info">
        <div class="company-logo">
          <img src="<%= companyLogo %>" alt="Company Logo">
        </div>
        <div class="company-details">
          <div style="margin-top: 1.5rem;"></div>
          <p><strong>Company Name:</strong> <%= companyName %></p>
          <p><strong>Company Email:</strong> <%= (company != null && company.getCompanyEmail() != null) ? company.getCompanyEmail() : "Not provided" %></p>
          <p><strong>Company Mobile:</strong> <%= (company != null && company.getContactNumber() != null) ? company.getContactNumber() : "Not provided" %></p>
          <div style="margin-top: 1rem;"></div>
          <p><strong>User Name:</strong> <%= user.getFullName() != null ? user.getFullName() : user.getUsername() %></p>
          <p><strong>Role:</strong> <%= user.getRole() %></p>
        </div>
      </div>
    </div>

    <!-- Quick Stats -->
    <%
      // Fetch stats
      JobPostDAO jobPostDAO = new JobPostDAO();
      JobApplicationDAO jobApplicationDAO = new JobApplicationDAO();
      RecruiterDAO recruiterDAO = new RecruiterDAO();
      int activeJobsCount = jobPostDAO.getActiveJobsCount(companyId);
      int totalApplicationsCount = jobApplicationDAO.getTotalApplicationsCount(companyId);
      List<Recruiter> recruiters = recruiterDAO.getRecruitersByCompanyId(companyId);
      int totalRecruiters = recruiters.size();
    %>
    <section class="quick-stats">
      <div class="stat-card">
        <div class="icon"><i class="fas fa-briefcase"></i></div>
        <h4>Active Job Posts</h4>
        <p><%= activeJobsCount %></p>
      </div>
      <div class="stat-card">
        <div class="icon"><i class="fas fa-file-alt"></i></div>
        <h4>Total Applications</h4>
        <p><%= totalApplicationsCount %></p>
      </div>
      <div class="stat-card">
        <div class="icon"><i class="fas fa-users"></i></div>
        <h4>Total Recruiters</h4>
        <p><%= totalRecruiters %></p>
      </div>
    </section>

    <!-- Button Group for Post New Job and Manage Recruiters -->
    <section class="button-group">
      <button class="post-new-job-card" onclick="showNotification('Navigating to Post New Job'); window.location.href='${pageContext.request.contextPath}/company/jobs/post';">
        <i class="fas fa-plus button-icon"></i> Post New Job
      </button>
      <button class="post-new-job-card" onclick="showNotification('Navigating to Manage Recruiters'); window.location.href='${pageContext.request.contextPath}/Employer/manage_recruiters.jsp';">
        <i class="fas fa-users button-icon"></i> Manage Recruiters
      </button>
    </section>

    <!-- Search Bar -->
    <div class="search-bar">
      <input type="text" id="searchInput" placeholder="Search jobs, recruiters, or applications..." onkeyup="filterDashboard()">
      <button class="clear-btn" onclick="clearSearch()"><i class="fas fa-times"></i> Clear</button>
    </div>

    <!-- Recent Job Posts -->
    <%
      // Fetch recent jobs (assuming getAllJobPostsByCompanyId returns list sorted by ID asc, so reverse for recent)
      List<JobPost> posts = jobPostDAO.getAllJobPostsByCompanyId(companyId);
      Collections.sort(posts, Comparator.comparingInt(JobPost::getJobId).reversed());
    %>
    <section class="section">
      <h3>Recent Job Posts</h3>
      <% if (posts.isEmpty()) { %>
      <p class="no-data">No job posts found.</p>
      <% } else { %>
      <table id="jobPostsTable">
        <thead>
        <tr>
          <th>Job Title</th>
          <th>Work Mode</th>
          <th>Location</th>
          <th>Employment Type</th>
          <th>Experience Level</th>
        </tr>
        </thead>
        <tbody>
        <% for (int i = 0; i < Math.min(3, posts.size()); i++) {
          JobPost post = posts.get(i);
        %>
        <tr>
          <td><%= post.getJobTitle() %></td>
          <td><%= post.getWorkMode() != null ? post.getWorkMode() : "N/A" %></td>
          <td><%= post.getLocation() != null ? post.getLocation() : "N/A" %></td>
          <td><%= post.getEmploymentType() != null ? post.getEmploymentType() : "N/A" %></td>
          <td><%= post.getExperienceLevel() != null ? post.getExperienceLevel() : "N/A" %></td>
        </tr>
        <% } %>
        </tbody>
      </table>
      <% } %>
      <a href="${pageContext.request.contextPath}/company/jobs" class="view-all-btn" onclick="showNotification('Navigating to Manage Job Posts')">Manage Job Posts</a>
    </section>

    <!-- Applications -->
    <%
      // Fetch all applications for company
      List<JobApplication> applications = new ArrayList<>();
      for (JobPost post : posts) {
        List<JobApplication> jobApps = jobApplicationDAO.getApplicationsByJobId(post.getJobId());
        applications.addAll(jobApps);
      }
      Collections.sort(applications, Comparator.comparing(JobApplication::getAppliedAt).reversed());
    %>
    <section class="section">
      <h3>Recent Applications</h3>
      <% if (applications.isEmpty()) { %>
      <p class="no-data">No applications found.</p>
      <% } else { %>
      <table id="applicationsTable">
        <thead>
        <tr>
          <th>Application ID</th>
          <th>Job Title</th>
          <th>Applicant Name</th>
          <th>Date</th>
        </tr>
        </thead>
        <tbody>
        <% for (int i = 0; i < Math.min(3, applications.size()); i++) {
          JobApplication app = applications.get(i);
          JobPost job = jobPostDAO.getJobPostById(app.getJobId());
          String jobTitle = (job != null) ? job.getJobTitle() : "N/A";
        %>
        <tr>
          <td><%= app.getApplicationId() %></td>
          <td><%= jobTitle %></td>
          <td><%= app.getFullName() %></td>
          <td><%= app.getAppliedAt() %></td>
        </tr>
        <% } %>
        </tbody>
      </table>
      <% } %>
      <a href="${pageContext.request.contextPath}/company/employer/applications" class="view-all-btn" onclick="showNotification('Navigating to View Applications')">View More</a>
    </section>
  </main>
</div>

<script>
  // Notification Function
  function showNotification(message) {
    // Create toast notification
    const toast = document.createElement('div');
    toast.className = 'toast-notification';
    toast.textContent = message;
    document.body.appendChild(toast);

    // Remove toast after 3 seconds
    setTimeout(() => {
      toast.remove();
    }, 3000);

    // Browser notification
    if ('Notification' in window && Notification.permission === 'granted') {
      new Notification('HireZa Dashboard', { body: message });
    } else if ('Notification' in window && Notification.permission === 'default') {
      Notification.requestPermission().then(permission => {
        if (permission === 'granted') {
          new Notification('HireZa Dashboard', { body: message });
        }
      });
    }
  }

  // Sign-out Modal Functions
  function showSignOutModal() {
    document.getElementById('signout-modal').style.display = 'block';
    showNotification('Sign out confirmation prompted');
  }

  function closeSignOutModal() {
    document.getElementById('signout-modal').style.display = 'none';
    showNotification('Sign out cancelled');
  }

  function filterDashboard() {
    const input = document.getElementById('searchInput').value.toLowerCase();
    const jobTable = document.getElementById('jobPostsTable');
    const applicationsTable = document.getElementById('applicationsTable');

    if (input) {
      showNotification(`Searching for: ${input}`);
    }

    if (jobTable) {
      const jobRows = jobTable.getElementsByTagName('tr');
      for (let i = 1; i < jobRows.length; i++) {
        const jobTitle = jobRows[i].getElementsByTagName('td')[0].textContent.toLowerCase();
        jobRows[i].style.display = jobTitle.includes(input) ? '' : 'none';
      }
    }

    if (applicationsTable) {
      const applicationRows = applicationsTable.getElementsByTagName('tr');
      for (let i = 1; i < applicationRows.length; i++) {
        const applicantName = applicationRows[i].getElementsByTagName('td')[2].textContent.toLowerCase();
        const jobTitle = applicationRows[i].getElementsByTagName('td')[1].textContent.toLowerCase();
        applicationRows[i].style.display = (applicantName.includes(input) || jobTitle.includes(input)) ? '' : 'none';
      }
    }
  }

  function toggleSidebar() {
    const sidebar = document.getElementById('sidebar');
    const mainContent = document.getElementById('mainContent');
    sidebar.classList.toggle('hidden');
    mainContent.classList.toggle('collapsed');
    showNotification(sidebar.classList.contains('hidden') ? 'Sidebar hidden' : 'Sidebar shown');
  }

  function toggleSidebarCollapse() {
    const sidebar = document.getElementById('sidebar');
    const mainContent = document.getElementById('mainContent');
    const toggleIcon = document.querySelector('.toggle-icon');
    sidebar.classList.toggle('collapsed');
    mainContent.classList.toggle('expanded');
    toggleIcon.style.transform = sidebar.classList.contains('collapsed') ? 'rotate(180deg)' : 'rotate(0deg)';
    showNotification(sidebar.classList.contains('collapsed') ? 'Sidebar collapsed' : 'Sidebar expanded');
  }

  function clearSearch() {
    const input = document.getElementById('searchInput');
    input.value = '';
    filterDashboard();
    showNotification('Search cleared');
  }

  function signOut() {
    showNotification('Signing out...');
    setTimeout(() => {
      window.location.href = '${pageContext.request.contextPath}/LogoutServlet';
    }, 500);
  }

  // Navbar and Sidebar scroll behavior
  let lastScrollTop = 0;
  const navbar = document.getElementById('navbar');
  const sidebar = document.getElementById('sidebar');
  const navbarHeight = navbar.offsetHeight;

  window.addEventListener('scroll', () => {
    let scrollTop = window.pageYOffset || document.documentElement.scrollTop;

    if (scrollTop > lastScrollTop && scrollTop > navbarHeight) {
      navbar.classList.add('hidden');
      sidebar.classList.add('adjusted');
    } else if (scrollTop < lastScrollTop) {
      navbar.classList.remove('hidden');
      sidebar.classList.remove('adjusted');
    }

    lastScrollTop = scrollTop <= 0 ? 0 : scrollTop;
  });

  // Ensure sidebar adjusts on resize
  window.addEventListener('resize', () => {
    const sidebar = document.getElementById('sidebar');
    if (sidebar.classList.contains('adjusted')) {
      sidebar.style.top = '0';
      sidebar.style.height = '100vh';
    } else {
      sidebar.style.top = '60px';
      sidebar.style.height = `calc(100vh - ${navbarHeight}px)`;
    }
  });

  // Request notification permission on page load
  document.addEventListener('DOMContentLoaded', function() {
    if ('Notification' in window && Notification.permission === 'default') {
      Notification.requestPermission();
    }
  });
</script>
</body>
</html>