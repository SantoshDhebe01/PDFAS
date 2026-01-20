<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Faculty Portal | Notices</title>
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

            .notice-container {
                display: grid;
                grid-template-columns: 1fr 1fr;
                gap: 30px;
            }

            .create-notice-card {
                background: #fff;
                padding: 25px;
                border-radius: 12px;
                border: 1px solid #eee;
                height: fit-content;
            }

            .notice-list-card {
                background: #fff;
                padding: 25px;
                border-radius: 12px;
                border: 1px solid #eee;
            }

            .notice-item {
                padding: 15px;
                border-bottom: 1px solid #eee;
                transition: 0.2s;
            }

            .notice-item:last-child {
                border-bottom: none;
            }

            .notice-item:hover {
                background: #f9f9f9;
            }

            .notice-head {
                display: flex;
                justify-content: space-between;
                margin-bottom: 5px;
            }

            .notice-subject {
                font-weight: 600;
                color: #333;
            }

            .notice-date {
                font-size: 0.8rem;
                color: #888;
            }

            .notice-body {
                font-size: 0.9rem;
                color: #555;
                margin-bottom: 10px;
                display: block;
            }

            .notice-tag {
                font-size: 0.75rem;
                padding: 2px 8px;
                border-radius: 4px;
                background: #eee;
                color: #555;
            }

            .notice-tag.urgent {
                background: #ffebee;
                color: #c62828;
            }

            .btn-add-new {
                background: #d500f9;
                color: #fff;
                border: none;
                padding: 10px 20px;
                border-radius: 8px;
                cursor: pointer;
                font-weight: 500;
                width: 100%;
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
                    <h2 class="page-title">Notice Board</h2>
                </div>

                <div class="notice-container">
                    <!-- Composer -->
                    <div class="create-notice-card">
                        <h3 style="margin-top: 0; margin-bottom: 20px;">Compose Notice</h3>

                        <div class="form-group" style="margin-bottom: 15px;">
                            <label style="display: block; margin-bottom: 5px;">Audience</label>
                            <select id="noticeAudience"
                                style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 8px;">
                                <option>All My Students</option>
                                <option>CSE401 Only</option>
                                <option>CSE301 Only</option>
                            </select>
                        </div>

                        <div class="form-group" style="margin-bottom: 15px;">
                            <label style="display: block; margin-bottom: 5px;">Subject</label>
                            <input type="text" id="noticeSubject"
                                style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 8px;">
                        </div>

                        <div class="form-group" style="margin-bottom: 20px;">
                            <label style="display: block; margin-bottom: 5px;">Content</label>
                            <textarea id="noticeContent" rows="4"
                                style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 8px;"></textarea>
                        </div>

                        <!-- File Upload Input -->
                        <div class="form-group" style="margin-bottom: 20px;">
                            <label style="display: block; margin-bottom: 5px;">Attachment (PDF/Image)</label>
                            <div style="position: relative;">
                                <input type="file" id="noticeFile" accept=".pdf, .png, .jpg, .jpeg"
                                    style="width: 100%; padding: 10px; border: 1px dashed #ddd; border-radius: 8px; background: #fafafa; cursor: pointer;">
                            </div>
                        </div>

                        <button class="btn-add-new" onclick="postNotice()">Post Now</button>
                    </div>

                    <!-- Feed -->
                    <div class="notice-list-card">
                        <h3
                            style="margin-top: 0; margin-bottom: 20px; border-bottom: 1px solid #eee; padding-bottom: 15px;">
                            Recent Posts</h3>
                        <div id="noticeFeed">

                            <div class="notice-item">
                                <div class="notice-head">
                                    <span class="notice-subject">Exam Schedule Change</span>
                                    <span class="notice-date">Mar 10, 2024</span>
                                </div>
                                <span class="notice-body">Mid-term for CSE401 has been moved to Room 305.</span>
                                <div style="margin-top: 8px;">
                                    <span class="notice-tag urgent">Urgent</span>
                                    <a href="#"
                                        style="font-size: 0.8rem; color: #d53369; text-decoration: none; margin-left: 10px; display: inline-flex; align-items: center; gap: 5px;">
                                        <i class="fas fa-file-pdf"></i> revised_schedule.pdf
                                    </a>
                                </div>
                            </div>

                            <div class="notice-item">
                                <div class="notice-head">
                                    <span class="notice-subject">Extra Class</span>
                                    <span class="notice-date">Mar 05, 2024</span>
                                </div>
                                <span class="notice-body">We will have a makeup class this Saturday at 10 AM.</span>
                                <span class="notice-tag">CSE205</span>
                            </div>

                        </div>
                    </div>
                </div>

            </main>
        </div>

        <script>
            function postNotice() {
                const subject = document.getElementById('noticeSubject').value;
                const content = document.getElementById('noticeContent').value;
                const audience = document.getElementById('noticeAudience').value;
                const fileInput = document.getElementById('noticeFile');

                // Get file name if selected
                let fileName = '';
                let fileIcon = 'fa-paperclip'; // default icon

                if (fileInput.files.length > 0) {
                    fileName = fileInput.files[0].name;
                    // Simple icon selection based on extension
                    if (fileName.endsWith('.pdf')) {
                        fileIcon = 'fa-file-pdf';
                    } else if (fileName.match(/\.(jpg|jpeg|png|gif)$/)) {
                        fileIcon = 'fa-file-image';
                    }
                }

                if (subject && content) {
                    const feed = document.getElementById('noticeFeed');

                    // Construct attachment HTML if file exists
                    let attachmentHtml = '';
                    if (fileName) {
                        attachmentHtml = `
                    <a href="#" style="font-size: 0.8rem; color: #d53369; text-decoration: none; margin-left: 10px; display: inline-flex; align-items: center; gap: 5px;">
                        <i class="fas ${fileIcon}"></i> ${fileName}
                    </a>`;
                    }

                    const item = `
                <div class="notice-item">
                    <div class="notice-head">
                        <span class="notice-subject">${subject}</span>
                        <span class="notice-date">Just Now</span>
                    </div>
                    <span class="notice-body">${content}</span>
                    <div style="margin-top: 8px;">
                        <span class="notice-tag">${audience}</span>
                        ${attachmentHtml}
                    </div>
                </div>`;

                    feed.insertAdjacentHTML('afterbegin', item);
                    alert('Notice Posted Successfully!');

                    // Reset Form
                    document.getElementById('noticeSubject').value = '';
                    document.getElementById('noticeContent').value = '';
                    fileInput.value = '';
                } else {
                    alert('Please write something for the Subject and Content!');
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