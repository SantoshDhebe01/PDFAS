<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Faculty Portal | Assignments</title>
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
            rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
        <link rel="stylesheet" href="css/style.css">
        <style>
            .page-header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 25px;
            }

            .page-title {
                font-size: 1.5rem;
                color: #333;
                margin: 0;
            }

            .assignment-form-card {
                background: #fff;
                padding: 30px;
                border-radius: 12px;
                border: 1px solid #eee;
                margin-bottom: 30px;
                display: none;
                /* Hidden by default */
            }

            .assignment-list {
                display: grid;
                gap: 20px;
            }

            .assignment-card {
                background: #fff;
                padding: 20px;
                border-radius: 12px;
                border: 1px solid #eee;
                position: relative;
                transition: 0.3s;
            }

            .assignment-card:hover {
                transform: translateY(-3px);
                box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
            }

            .ass-header {
                display: flex;
                justify-content: space-between;
                margin-bottom: 10px;
            }

            .ass-title {
                font-weight: 600;
                font-size: 1.1rem;
                color: #333;
            }

            .ass-course {
                font-size: 0.8rem;
                background: #e3f2fd;
                color: #1976d2;
                padding: 3px 8px;
                border-radius: 4px;
            }

            .ass-meta {
                display: flex;
                gap: 20px;
                color: #666;
                font-size: 0.9rem;
                margin-bottom: 15px;
            }

            .ass-meta i {
                margin-right: 5px;
            }

            .ass-attachment {
                font-size: 0.85rem;
                color: #d53369;
                margin-bottom: 15px;
                display: flex;
                align-items: center;
                gap: 5px;
            }

            .ass-actions {
                display: flex;
                gap: 10px;
            }

            .btn-sm-action {
                padding: 5px 10px;
                border-radius: 4px;
                border: 1px solid #ddd;
                background: none;
                cursor: pointer;
                font-size: 0.85rem;
            }

            .btn-sm-action:hover {
                background: #f8f9fa;
            }

            .btn-add-new {
                background: #d500f9;
                color: #fff;
                border: none;
                padding: 10px 20px;
                border-radius: 8px;
                cursor: pointer;
                font-weight: 500;
                display: flex;
                align-items: center;
                gap: 8px;
                transition: 0.3s;
            }
        </style>
    </head>

    <body class="dashboard-body">

        <nav class="top-nav">
            <div class="nav-brand">
                <div class="brand-logo"><img src="https://via.placeholder.com/40" style="border-radius: 50%;"></div>
                <div class="brand-text">
                    <h3>NORTHERN UNIVERSITY</h3><span>Faculty Portal</span>
                </div>
            </div>
            <div class="nav-profile">
                <span>Welcome back, <strong>Dr. Sarah Ahmed</strong></span>
                <div class="notification-bell"><i class="fas fa-bell"></i></div>
                <div class="theme-toggle"><i class="fas fa-moon"></i></div>
                <div class="logout-btn"><i class="fas fa-sign-out-alt"></i> Logout</div>
            </div>
        </nav>

        <div class="dashboard-container">
            <!-- Sidebar -->
            <aside class="profile-card">
                <div class="profile-header">
                    <div class="faculty-profile-img">DSA</div>
                    <h3>Dr. Sarah Ahmed</h3>
                    <span class="student-id">FC2024001</span>
                    <span class="designation-badge">Associate Professor</span>
                </div>
                <div class="profile-details" style="text-align: center;">
                    <div class="detail-item"><label>Department</label>
                        <p>Computer Science & Engineering</p>
                    </div>
                    <div class="detail-item"><label>Experience</label>
                        <p>8 years</p>
                    </div>
                    <div class="mini-stats">
                        <div class="mini-stat-item">
                            <h4>4</h4><span>Courses</span>
                        </div>
                        <div class="mini-stat-item">
                            <h4>120</h4><span>Students</span>
                        </div>
                    </div>
                </div>
                <div class="quick-actions-card">
                    <h4>Quick Actions</h4>
                    <a href="faculty_assignments.jsp" class="action-btn" style="text-decoration: none;"><i
                            class="fas fa-plus-circle"></i> Create Assignment</a>
                    <a href="faculty_students.jsp" class="action-btn" style="text-decoration: none;"><i
                            class="fas fa-user-check"></i> Mark Attendance</a>
                    <a href="faculty_notices.jsp" class="action-btn" style="text-decoration: none;"><i
                            class="fas fa-bullhorn"></i> Post Notice</a>
                </div>
            </aside>

            <!-- Main Content -->
            <main class="main-content">
                <div class="content-tabs">
                    <a href="faculty_dashboard.jsp" class="tab">Overview</a>
                    <a href="faculty_courses.jsp" class="tab">Courses</a>
                    <a href="faculty_students.jsp" class="tab">Students</a>
                    <a href="faculty_schedule.jsp" class="tab">Schedule</a>
                </div>

                <div class="page-header">
                    <h2 class="page-title">Assignments</h2>
                    <button class="btn-add-new" onclick="toggleForm()"><i class="fas fa-plus"></i> Create New</button>
                </div>

                <!-- Create Form -->
                <div class="assignment-form-card" id="createForm">
                    <h4 style="margin-top: 0;">Create New Assignment</h4>

                    <div class="form-group" style="margin-bottom: 15px;">
                        <label style="display: block; margin-bottom: 5px;">Select Course</label>
                        <select class="form-select" id="newAssCourse"
                            style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 8px;">
                            <option value="CSE401">CSE401 - Software Engineering</option>
                            <option value="CSE301">CSE301 - Database Systems</option>
                        </select>
                    </div>

                    <div class="form-group" style="margin-bottom: 15px;">
                        <label style="display: block; margin-bottom: 5px;">Title</label>
                        <input type="text" id="newAssTitle" placeholder="e.g., Requirement Analysis Report"
                            style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 8px;">
                    </div>

                    <div class="form-group" style="margin-bottom: 15px;">
                        <label style="display: block; margin-bottom: 5px;">Due Date</label>
                        <input type="date" id="newAssDate"
                            style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 8px;">
                    </div>

                    <div class="form-group" style="margin-bottom: 20px;">
                        <label style="display: block; margin-bottom: 5px;">Upload Guidelines (PDF/Image)</label>
                        <input type="file" id="newAssFile" accept=".pdf, .png, .jpg, .jpeg"
                            style="width: 100%; padding: 10px; border: 1px dashed #ddd; border-radius: 8px; background: #fafafa; cursor: pointer;">
                    </div>

                    <div style="display: flex; gap: 10px;">
                        <button class="btn-add-new" onclick="submitAssignment()">Publish Assignment</button>
                        <button class="btn-sm-action" onclick="toggleForm()" style="padding: 10px 20px;">Cancel</button>
                    </div>
                </div>

                <!-- List -->
                <div class="assignment-list" id="assignmentList">

                    <div class="assignment-card">
                        <div class="ass-header">
                            <span class="ass-title">Mid-Term Project Proposal</span>
                            <span class="ass-course">CSE401</span>
                        </div>
                        <div class="ass-meta">
                            <span><i class="far fa-calendar-alt"></i> Due: Mar 20, 2024</span>
                            <span><i class="fas fa-users"></i> 42/45 Submitted</span>
                        </div>
                        <div class="ass-attachment">
                            <i class="fas fa-file-pdf"></i> project_guidelines_v2.pdf
                        </div>
                        <div class="ass-actions">
                            <button class="btn-sm-action">View Submissions</button>
                            <button class="btn-sm-action">Edit</button>
                            <button class="btn-sm-action" style="color: red;">Delete</button>
                        </div>
                    </div>

                    <div class="assignment-card">
                        <div class="ass-header">
                            <span class="ass-title">Lab Report 3: ER Diagrams</span>
                            <span class="ass-course">CSE301</span>
                        </div>
                        <div class="ass-meta">
                            <span><i class="far fa-calendar-alt"></i> Due: Mar 15, 2024</span>
                            <span><i class="fas fa-users"></i> 38/40 Submitted</span>
                        </div>
                        <div class="ass-actions">
                            <button class="btn-sm-action">View Submissions</button>
                            <button class="btn-sm-action">Edit</button>
                            <button class="btn-sm-action" style="color: red;">Delete</button>
                        </div>
                    </div>

                </div>

            </main>
        </div>

        <script>
            function toggleForm() {
                const form = document.getElementById('createForm');
                if (form.style.display === 'none' || form.style.display === '') {
                    form.style.display = 'block';
                } else {
                    form.style.display = 'none';
                }
            }

            function submitAssignment() {
                const title = document.getElementById('newAssTitle').value;
                const course = document.getElementById('newAssCourse').value;
                const date = document.getElementById('newAssDate').value;
                const fileInput = document.getElementById('newAssFile');

                // Get file name 
                let fileName = '';
                let fileIcon = 'fa-paperclip';
                if (fileInput.files.length > 0) {
                    fileName = fileInput.files[0].name;
                    if (fileName.endsWith('.pdf')) fileIcon = 'fa-file-pdf';
                    else if (fileName.match(/\.(jpg|jpeg|png)$/)) fileIcon = 'fa-file-image';
                }

                if (title && date) {
                    const list = document.getElementById('assignmentList');

                    let attachmentHtml = '';
                    if (fileName) {
                        attachmentHtml = `
                    <div class="ass-attachment">
                        <i class="fas ${fileIcon}"></i> ${fileName}
                    </div>`;
                    }

                    const card = `
                <div class="assignment-card">
                    <div class="ass-header">
                        <span class="ass-title">${title}</span>
                        <span class="ass-course">${course}</span>
                    </div>
                    <div class="ass-meta">
                        <span><i class="far fa-calendar-alt"></i> Due: ${date}</span>
                        <span><i class="fas fa-users"></i> 0/45 Submitted</span>
                    </div>
                    ${attachmentHtml}
                    <div class="ass-actions">
                        <button class="btn-sm-action">View Submissions</button>
                        <button class="btn-sm-action">Edit</button>
                        <button class="btn-sm-action" style="color: red;">Delete</button>
                    </div>
                </div>`;
                    list.insertAdjacentHTML('afterbegin', card);
                    toggleForm();
                    alert('Assignment Published Successfully!');
                    // Reset form
                    document.getElementById('newAssTitle').value = '';
                    document.getElementById('newAssFile').value = '';
                } else {
                    alert('Please fill requirements');
                }
            }

            // Global Scripts
            const themeToggle = document.querySelector(".theme-toggle");
            const body = document.body;
            if (localStorage.getItem("theme") === "dark") {
                body.classList.add("dark-mode");
                themeToggle.innerHTML = "<i class=\"fas fa-sun\"></i>";
            }
            themeToggle.addEventListener("click", () => {
                body.classList.toggle("dark-mode");
                if (body.classList.contains("dark-mode")) {
                    localStorage.setItem("theme", "dark");
                    themeToggle.innerHTML = "<i class=\"fas fa-sun\"></i>";
                } else {
                    localStorage.setItem("theme", "light");
                    themeToggle.innerHTML = "<i class=\"fas fa-moon\"></i>";
                }
            });
            document.querySelector(".logout-btn").addEventListener("click", function () {
                if (confirm("Are you sure you want to logout?")) {
                    alert("Logout Successful! See you soon.");
                    window.location.href = "index.jsp";
                }
            });
            document.querySelector(".notification-bell").addEventListener("click", () => {
                alert("No new notifications!");
            });
        </script>
    </body>

    </html>