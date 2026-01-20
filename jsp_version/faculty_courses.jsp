<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Faculty Portal | Courses</title>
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
                text-decoration: none;
                transition: 0.3s;
            }

            .btn-add-new:hover {
                box-shadow: 0 5px 15px rgba(213, 0, 249, 0.3);
                transform: translateY(-2px);
            }

            .courses-grid {
                display: grid;
                grid-template-columns: repeat(2, 1fr);
                gap: 25px;
            }

            .fac-course-card {
                background: #fff;
                border-radius: 12px;
                padding: 25px;
                border: 1px solid #eee;
                position: relative;
                transition: 0.3s;
            }

            .fac-course-card:hover {
                box-shadow: 0 5px 20px rgba(0, 0, 0, 0.05);
            }

            .fac-course-header {
                display: flex;
                justify-content: space-between;
                align-items: flex-start;
                margin-bottom: 20px;
            }

            .course-code-big {
                font-size: 1.2rem;
                font-weight: 700;
                color: #333;
                display: block;
            }

            .course-name-sub {
                font-size: 0.95rem;
                color: #666;
                margin-top: 5px;
                display: block;
            }

            .student-count-badge {
                background: #fff;
                border: 1px solid #eee;
                padding: 5px 10px;
                border-radius: 5px;
                font-size: 0.8rem;
                color: #555;
                font-weight: 500;
            }

            .course-schedule {
                margin-bottom: 25px;
            }

            .schedule-label {
                font-size: 0.8rem;
                color: #888;
                display: block;
                margin-bottom: 5px;
            }

            .schedule-time {
                font-weight: 600;
                color: #333;
            }

            .course-actions {
                display: flex;
                gap: 15px;
            }

            .btn-course-action {
                flex: 1;
                padding: 10px;
                text-align: center;
                border-radius: 8px;
                border: 1px solid #eee;
                background: #fff;
                color: #555;
                text-decoration: none;
                font-size: 0.9rem;
                cursor: pointer;
                transition: 0.3s;
            }

            .btn-course-action:hover {
                background: #f8f9fa;
            }
        </style>
    </head>

    <body class="dashboard-body">

        <!-- Top Nav -->
        <nav class="top-nav">
            <div class="nav-brand">
                <div class="brand-logo"><img src="https://via.placeholder.com/40" style="border-radius: 50%;"></div>
                <div class="brand-text">
                    <h3>NORTHERN UNIVERSITY</h3>
                    <span>Faculty Portal</span>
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
                    <div class="detail-item">
                        <label>Department</label>
                        <p>Computer Science & Engineering</p>
                    </div>
                    <div class="detail-item">
                        <label>Experience</label>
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
                <!-- Navigation Tabs -->
                <div class="content-tabs">
                    <a href="faculty_dashboard.jsp" class="tab">Overview</a>
                    <a href="faculty_courses.jsp" class="tab active">Courses</a>
                    <a href="faculty_students.jsp" class="tab">Students</a>
                    <a href="faculty_schedule.jsp" class="tab">Schedule</a>

                </div>

                <!-- Header -->
                <div class="page-header">
                    <h2 class="page-title">My Courses</h2>
                    <button class="btn-add-new"><i class="fas fa-plus"></i> Add New Course</button>
                </div>

                <!-- Courses Grid -->
                <div class="courses-grid">

                    <div class="fac-course-card">
                        <div class="fac-course-header">
                            <div>
                                <span class="course-code-big">CSE401</span>
                                <span class="course-name-sub">Software Engineering</span>
                            </div>
                            <div class="student-count-badge">45 Students</div>
                        </div>
                        <div class="course-schedule">
                            <span class="schedule-label">Schedule</span>
                            <div class="schedule-time">MW 10:00-11:30</div>
                        </div>
                        <div class="course-actions">
                            <button class="btn-course-action">View Details</button>
                            <button class="btn-course-action">Grade Book</button>
                        </div>
                    </div>

                    <div class="fac-course-card">
                        <div class="fac-course-header">
                            <div>
                                <span class="course-code-big">CSE301</span>
                                <span class="course-name-sub">Database Systems</span>
                            </div>
                            <div class="student-count-badge">38 Students</div>
                        </div>
                        <div class="course-schedule">
                            <span class="schedule-label">Schedule</span>
                            <div class="schedule-time">TTh 2:00-3:30</div>
                        </div>
                        <div class="course-actions">
                            <button class="btn-course-action">View Details</button>
                            <button class="btn-course-action">Grade Book</button>
                        </div>
                    </div>

                    <div class="fac-course-card">
                        <div class="fac-course-header">
                            <div>
                                <span class="course-code-big">CSE205</span>
                                <span class="course-name-sub">Data Structures</span>
                            </div>
                            <div class="student-count-badge">42 Students</div>
                        </div>
                        <div class="course-schedule">
                            <span class="schedule-label">Schedule</span>
                            <div class="schedule-time">MWF 9:00-10:00</div>
                        </div>
                        <div class="course-actions">
                            <button class="btn-course-action">View Details</button>
                            <button class="btn-course-action">Grade Book</button>
                        </div>
                    </div>

                    <div class="fac-course-card">
                        <div class="fac-course-header">
                            <div>
                                <span class="course-code-big">CSE499</span>
                                <span class="course-name-sub">Thesis Supervision</span>
                            </div>
                            <div class="student-count-badge">8 Students</div>
                        </div>
                        <div class="course-schedule">
                            <span class="schedule-label">Schedule</span>
                            <div class="schedule-time">By Appointment</div>
                        </div>
                        <div class="course-actions">
                            <button class="btn-course-action">View Details</button>
                            <button class="btn-course-action">Grade Book</button>
                        </div>
                    </div>

                </div>

            </main>
        </div>

        <!-- Copied Scripts -->
        <script>
            // Use identical script from dashboard for consistency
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

        <script>
            // Quick Actions Script
            document.querySelectorAll(".qa-assignment").forEach(btn => btn.addEventListener("click", () => alert("Opening Assignment Creator...")));
            document.querySelectorAll(".qa-notice").forEach(btn => btn.addEventListener("click", () => alert("Opening Notice Board...")));
            document.querySelectorAll(".qa-analytics").forEach(btn => btn.addEventListener("click", () => alert("Generating Analytics Report...")));
        </script>
    </body>

    </html>