

<%@ page import="model.JobApplication" %>
<%
    JobApplication app = (JobApplication) request.getAttribute("application");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Update Application - Job Portal</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
            background: linear-gradient(135deg, #f0f8ff 0%, #e6f3ff 100%);
            color: #1a1a1a;
            line-height: 1.6;
            min-height: 100vh;
            padding: 2rem 0;
        }

        /* Header */
        .header {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-bottom: 1px solid rgba(37, 99, 235, 0.1);
            padding: 0;
            margin-bottom: 2rem;
            box-shadow: 0 4px 20px rgba(37, 99, 235, 0.08);
        }

        .header-content {
            max-width: 900px;
            margin: 0 auto;
            padding: 1rem 2rem;
            display: flex;
            align-items: center;
            justify-content: space-between;
            height: 64px;
        }

        .back-link {
            display: flex;
            align-items: center;
            gap: 0.5rem;
            color: #3b82f6;
            text-decoration: none;
            font-weight: 500;
            padding: 0.5rem 0.75rem;
            border-radius: 8px;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            font-size: 0.875rem;
        }

        .back-link:hover {
            background: linear-gradient(135deg, #dbeafe, #bfdbfe);
            color: #1d4ed8;
            transform: translateX(-2px);
        }

        .logo {
            font-size: 1.25rem;
            font-weight: 600;
            background: linear-gradient(135deg, #2563eb, #3b82f6);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        /* Container */
        .container {
            max-width: 900px;
            margin: 0 auto;
            padding: 0 2rem;
        }

        /* Card */
        .application-card {
            background: linear-gradient(135deg, #ffffff 0%, #f8faff 100%);
            border: 1px solid rgba(37, 99, 235, 0.15);
            border-radius: 16px;
            box-shadow: 0 8px 32px rgba(37, 99, 235, 0.12);
            overflow: hidden;
            position: relative;
        }

        .application-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(90deg, #2563eb, #3b82f6, #60a5fa);
            background-size: 200% 100%;
            animation: shimmer 3s linear infinite;
        }

        @keyframes shimmer {
            0% { background-position: -200% 0; }
            100% { background-position: 200% 0; }
        }

        /* Card Header */
        .card-header {
            padding: 2rem;
            border-bottom: 1px solid rgba(37, 99, 235, 0.1);
        }

        .card-header h3 {
            font-size: 1.75rem;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 0.5rem;
            display: flex;
            align-items: center;
            gap: 0.75rem;
        }

        .card-header h3 i {
            color: #3b82f6;
        }

        .job-title-subtitle {
            color: #64748b;
            font-size: 0.95rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        /* Card Body */
        .card-body {
            padding: 2rem;
        }

        .info-alert {
            background: #eff6ff;
            border-left: 4px solid #3b82f6;
            padding: 1rem 1.25rem;
            border-radius: 8px;
            margin-bottom: 2rem;
            color: #1e40af;
            display: flex;
            align-items: start;
            gap: 0.75rem;
            font-size: 0.9rem;
        }

        /* Form Elements */
        .form-label {
            font-weight: 600;
            color: #1e293b;
            margin-bottom: 0.5rem;
            font-size: 0.9rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .form-label i {
            color: #3b82f6;
            width: 18px;
        }

        .required {
            color: #ef4444;
            margin-left: 0.25rem;
        }

        .form-control, .form-select {
            border: 1px solid #e1e5e9;
            border-radius: 8px;
            padding: 0.75rem 1rem;
            font-size: 0.95rem;
            transition: all 0.3s ease;
            background: white;
        }

        .form-control:focus, .form-select:focus {
            border-color: #3b82f6;
            box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.1);
            outline: none;
        }

        .form-control:hover, .form-select:hover {
            border-color: #3b82f6;
        }

        textarea.form-control {
            resize: vertical;
            min-height: 120px;
        }

        .file-note {
            font-size: 0.8rem;
            color: #64748b;
            margin-top: 0.5rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        /* Buttons */
        .btn-group-custom {
            display: flex;
            gap: 0.75rem;
            margin-top: 2rem;
            padding-top: 2rem;
            border-top: 1px solid rgba(37, 99, 235, 0.1);
        }

        .btn {
            padding: 0.75rem 1.5rem;
            border: none;
            border-radius: 8px;
            font-size: 0.9rem;
            font-weight: 500;
            cursor: pointer;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            position: relative;
            overflow: hidden;
        }

        .btn::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);
            transition: left 0.6s ease;
        }

        .btn:hover::before {
            left: 100%;
        }

        .btn:active {
            transform: translateY(1px);
        }

        .btn-primary {
            background: linear-gradient(135deg, #2563eb, #3b82f6);
            color: white;
            border: 1px solid #2563eb;
            box-shadow: 0 2px 8px rgba(37, 99, 235, 0.3);
        }

        .btn-primary:hover {
            background: linear-gradient(135deg, #1d4ed8, #2563eb);
            box-shadow: 0 4px 12px rgba(37, 99, 235, 0.4);
            transform: translateY(-2px);
        }

        .btn-secondary {
            background: white;
            color: #64748b;
            border: 1px solid #e1e5e9;
        }

        .btn-secondary:hover {
            background: linear-gradient(135deg, #dbeafe, #bfdbfe);
            color: #1d4ed8;
            border-color: #3b82f6;
            transform: translateY(-2px);
        }

        @media (max-width: 768px) {
            .container {
                padding: 0 1rem;
            }

            .card-body {
                padding: 1.5rem;
            }

            .btn-group-custom {
                flex-direction: column;
            }

            .btn {
                width: 100%;
                justify-content: center;
            }
        }
    </style>
</head>
<body>


<div class="container">
    <div class="application-card">
        <div class="card-header">
            <h3>
                <i class="fas fa-edit"></i>
                Update Application
            </h3>
            <div class="job-title-subtitle">
                <i class="fas fa-briefcase"></i>
                <%= app.getJobTitle() %>
            </div>
        </div>

        <div class="card-body">
            <div class="info-alert">
                <i class="fas fa-info-circle"></i>
                <div>
                    Please review and update your application details below. All fields marked with <span class="required">*</span> are required.
                </div>
            </div>

            <form action="UpdateApplicationServlet" method="post">
                <input type="hidden" name="applicationId" value="<%= app.getApplicationId() %>"/>

                <div class="mb-4">
                    <label class="form-label">
                        <i class="fas fa-user"></i>
                        Full Name<span class="required">*</span>
                    </label>
                    <input type="text"
                           name="fullName"
                           class="form-control"
                           value="<%= app.getFullName() %>"
                           placeholder="Enter your full name"
                           required/>
                </div>

                <div class="mb-4">
                    <label class="form-label">
                        <i class="fas fa-envelope"></i>
                        Email Address<span class="required">*</span>
                    </label>
                    <input type="email"
                           name="email"
                           class="form-control"
                           value="<%= app.getEmail() %>"
                           placeholder="your.email@example.com"
                           required/>
                </div>

                <div class="mb-4">
                    <label class="form-label">
                        <i class="fas fa-phone"></i>
                        Phone Number<span class="required">*</span>
                    </label>
                    <input type="text"
                           name="phone"
                           class="form-control"
                           value="<%= app.getPhone() %>"
                           placeholder="+1 (555) 000-0000"
                           required/>
                </div>

                <div class="mb-4">
                    <label class="form-label">
                        <i class="fas fa-file-alt"></i>
                        Cover Letter
                    </label>
                    <textarea name="coverLetter"
                              class="form-control"
                              rows="6"
                              placeholder="Tell us why you're interested in this position and what makes you a great fit..."><%= app.getCoverLetter() %></textarea>
                </div>

                <div class="mb-4">
                    <label class="form-label">
                        <i class="fas fa-file-pdf"></i>
                        Resume File
                    </label>
                    <input type="file"
                           name="resumeFile"
                           class="form-control"/>
                    <div class="file-note">
                        <i class="fas fa-info-circle"></i>
                        Current file: <%= app.getResumeFile() != null && !app.getResumeFile().isEmpty() ? app.getResumeFile() : "No file uploaded" %>
                    </div>
                </div>


                <div class="btn-group-custom">
                    <button type="submit" class="btn btn-primary">
                        <i class="fas fa-save"></i>
                        Update Application
                    </button>
                    <a href="${pageContext.request.contextPath}/jobseeker/Myapplication.jsp" class="btn btn-secondary">
                        <i class="fas fa-times"></i>
                        Cancel
                    </a>
                </div>
            </form>
        </div>
    </div>
</div>

<script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/js/bootstrap.bundle.min.js"></script>
</body>
</html>
