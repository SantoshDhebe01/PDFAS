<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Faculty Portal | Dashboard</title>
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
            rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
        <link rel="stylesheet" href="css/style.css">
        <style>
            /* Faculty Specific Styles Inline for now, will move to style.css */
            .faculty-profile-img {
                width: 120px;
                height: 120px;
                border-radius: 50%;
                background: linear-gradient(135deg, #d53369, #daae51);
                /* Pink/Gold gradient */
                display: flex;
                justify-content: center;
                align-items: center;
                color: #fff;
                font-size: 2rem;
                font-weight: 600;
                margin: 0 auto 15px;
                box-shadow: 0 5px 15px rgba(213, 51, 105, 0.3);
            }

            .designation-badge {
                background: #d500f9;
                color: #fff;
                padding: 5px 15px;
                border-radius: 12px;
                font-size: 0.8rem;
                display: inline-block;
                margin-bottom: 20px;
            }

            .mini-stats {
                display: flex;
                justify-content: space-around;
                margin-top: 20px;
                border-top: 1px solid #eee;
                padding-top: 15px;
            }

            .mini-stat-item h4 {
                margin: 0;
                color: var(--primary);
                font-size: 1.2rem;
            }

            .mini-stat-item span {
                font-size: 0.8rem;
                color: #888;
            }

            /* Timeline Styles */
            .activity-timeline {
                position: relative;
                padding-left: 20px;
            }

            .timeline-item {
                position: relative;
                padding-bottom: 25px;
                border-left: 2px solid #eee;
                padding-left: 20px;
            }

            .timeline-item:last-child {
                border-left: none;
            }

            .timeline-dot {
                position: absolute;
                left: -6px;
                top: 0;
                width: 10px;
                height: 10px;
                border-radius: 50%;
            }

            .timeline-dot.green {
                background: #2ecc71;
            }

            .timeline-dot.blue {
                background: #3498db;
            }

            .timeline-dot.purple {
                background: #9b59b6;
            }

            .timeline-dot.orange {
                background: #e67e22;
            }

            .timeline-content h5 {
                margin: 0 0 5px;
                font-size: 0.95rem;
                color: #333;
            }

            .timeline-content span {
                font-size: 0.8rem;
                color: #888;
            }

            /* Task List */
            .task-list-item {
                display: flex;
                justify-content: space-between;
                align-items: center;
                padding: 15px;
                border-bottom: 1px solid #eee;
            }

            .task-list-item:last-child {
                border-bottom: none;
            }

            .task-info h5 {
                margin: 0 0 5px;
                font-size: 0.95rem;
            }

            .task-info span {
                font-size: 0.8rem;
                color: #888;
            }

            .badge-priority {
                padding: 4px 10px;
                border-radius: 4px;
                font-size: 0.75rem;
                color: #fff;
            }

            .badge-high {
                background: #ff4757;
            }

            .badge-medium {
                background: #ffa502;
            }

            .badge-low {
                background: #2ed573;
            }

            /* Performance Table */
            .perf-table-row {
                display: flex;
                justify-content: space-between;
                align-items: center;
                padding: 15px;
                background: #fff;
                border-radius: 10px;
                margin-bottom: 10px;
                border: 1px solid #eee;
            }

            .perf-course {
                font-weight: 600;
                width: 20%;
            }

            .perf-stat {
                text-align: center;
                width: 25%;
            }

            .perf-stat span {
                display: block;
                font-size: 0.8rem;
                color: #888;
                margin-bottom: 5px;
            }

            .perf-val {
                font-weight: 600;
                color: var(--primary);
            }

            .badge-grade {
                padding: 2px 8px;
                border-radius: 4px;
                color: #fff;
                font-size: 0.8rem;
            }

            .bg-blue {
                background: #3498db;
            }

            .bg-purple {
                background: #9b59b6;
            }

            /* Colored Stat Cards Override */
            .stat-card.pink-bg {
                background: #fce4ec;
            }

            .stat-card.pink-bg .stat-value {
                color: #d81b60;
            }
        </style>
    </head>

    <body class="dashboard-body">

        <!-- Top Nav -->
        <nav class="top-nav">
            <div class="nav-brand">
                <div class="brand-logo"><img src="https://via.placeholder.com/40" style="border-radius: 50%;">
                    <!-- Placeholder for Univ Logo --></div>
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
                            <h4>4</h4>
                            <span>Courses</span>
                        </div>
                        <div class="mini-stat-item">
                            <h4>120</h4>
                            <span>Students</span>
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
                    <a href="faculty_dashboard.jsp" class="tab active">Overview</a>
                    <a href="faculty_courses.jsp" class="tab">Courses</a>
                    <a href="faculty_students.jsp" class="tab">Students</a>
                    <a href="faculty_schedule.jsp" class="tab">Schedule</a>

                </div>

                <!-- Stats Row -->
                <div class="stats-row" style="grid-template-columns: repeat(4, 1fr);">
                    <div class="stat-card purple">
                        <div class="stat-info">
                            <div class="stat-icon" style="font-size: 1.5rem; margin-bottom: 10px; color: #8e2de2;"><i
                                    class="fas fa-book-open"></i></div>
                            <h3 class="stat-value">4</h3>
                            <span class="stat-label">Active Courses</span>
                        </div>
                    </div>

                    <div class="stat-card pink-bg">
                        <div class="stat-info">
                            <div class="stat-icon" style="font-size: 1.5rem; margin-bottom: 10px; color: #d81b60;"><i
                                    class="fas fa-users"></i></div>
                            <h3 class="stat-value">120</h3>
                            <span class="stat-label">Total Students</span>
                        </div>
                    </div>

                    <div class="stat-card blue">
                        <div class="stat-info">
                            <div class="stat-icon" style="font-size: 1.5rem; margin-bottom: 10px; color: #3498db;"><i
                                    class="fas fa-file-alt"></i></div>
                            <h3 class="stat-value">23</h3>
                            <span class="stat-label">Assignments</span>
                        </div>
                    </div>

                    <div class="stat-card green">
                        <div class="stat-info">
                            <div class="stat-icon" style="font-size: 1.5rem; margin-bottom: 10px; color: #2ecc71;"><i
                                    class="fas fa-star"></i></div>
                            <h3 class="stat-value">4.2</h3>
                            <span class="stat-label">Avg Rating</span>
                        </div>
                    </div>
                </div>

                <!-- Split Section: Activities & Tasks -->
                <div class="content-split" style="margin-bottom: 30px;">
                    <!-- Recent Activities -->
                    <div class="content-section">
                        <h4 class="section-title"><i class="far fa-clock"></i> Recent Activities</h4>
                        <div class="activity-timeline">
                            <div class="timeline-item">
                                <div class="timeline-dot green"></div>
                                <div class="timeline-content">
                                    <h5>Graded CSE401 assignments</h5>
                                    <span>2 hours ago</span>
                                </div>
                            </div>
                            <div class="timeline-item">
                                <div class="timeline-dot blue"></div>
                                <div class="timeline-content">
                                    <h5>Posted exam schedule for CSE301</h5>
                                    <span>4 hours ago</span>
                                </div>
                            </div>
                            <div class="timeline-item">
                                <div class="timeline-dot purple"></div>
                                <div class="timeline-content">
                                    <h5>Faculty meeting attendance</h5>
                                    <span>1 day ago</span>
                                </div>
                            </div>
                            <div class="timeline-item">
                                <div class="timeline-dot orange"></div>
                                <div class="timeline-content">
                                    <h5>Submitted research paper</h5>
                                    <span>2 days ago</span>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Upcoming Tasks -->
                    <div class="content-section">
                        <h4 class="section-title"><i class="far fa-calendar-check"></i> Upcoming Tasks</h4>
                        <div class="task-list">
                            <div class="task-list-item">
                                <div class="task-info">
                                    <h5>Submit final grades for CSE401</h5>
                                    <span>Mar 15, 2024</span>
                                </div>
                                <span class="badge-priority badge-high">High</span>
                            </div>
                            <div class="task-list-item">
                                <div class="task-info">
                                    <h5>Faculty meeting</h5>
                                    <span>Mar 10, 2024</span>
                                </div>
                                <span class="badge-priority badge-medium">Medium</span>
                            </div>
                            <div class="task-list-item">
                                <div class="task-info">
                                    <h5>Research paper review</h5>
                                    <span>Mar 20, 2024</span>
                                </div>
                                <span class="badge-priority badge-low">Low</span>
                            </div>
                            <div class="task-list-item">
                                <div class="task-info">
                                    <h5>Thesis defense evaluation</h5>
                                    <span>Mar 12, 2024</span>
                                </div>
                                <span class="badge-priority badge-high">High</span>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Course Performance Overview -->
                <div class="content-section">
                    <h4 class="section-title">Course Performance Overview</h4>

                    <div class="perf-table-row">
                        <div class="perf-course">CSE401</div>
                        <div class="perf-stat">
                            <span>Avg Grade</span>
                            <div class="badge-grade bg-blue">B+</div>
                        </div>
                        <div class="perf-stat">
                            <span>Pass Rate</span>
                            <div class="perf-val" style="color: #2ecc71;">92%</div>
                        </div>
                        <div class="perf-stat">
                            <span>Attendance</span>
                            <div class="perf-val" style="color: #9b59b6;">88%</div>
                        </div>
                    </div>

                    <div class="perf-table-row">
                        <div class="perf-course">CSE301</div>
                        <div class="perf-stat">
                            <span>Avg Grade</span>
                            <div class="badge-grade bg-purple">A-</div>
                        </div>
                        <div class="perf-stat">
                            <span>Pass Rate</span>
                            <div class="perf-val" style="color: #2ecc71;">95%</div>
                        </div>
                        <div class="perf-stat">
                            <span>Attendance</span>
                            <div class="perf-val" style="color: #9b59b6;">91%</div>
                        </div>
                    </div>

                    <div class="perf-table-row">
                        <div class="perf-course">CSE205</div>
                        <div class="perf-stat">
                            <span>Avg Grade</span>
                            <div class="badge-grade bg-blue">B</div>
                        </div>
                        <div class="perf-stat">
                            <span>Pass Rate</span>
                            <div class="perf-val" style="color: #2ecc71;">87%</div>
                        </div>
                        <div class="perf-stat">
                            <span>Attendance</span>
                            <div class="perf-val" style="color: #9b59b6;">85%</div>
                        </div>
                    </div>
                </div>

            </main>
        </div>

        <!-- Scripts for logout/theme copied from student side -->
        <script>
            // Dark Mode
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

            // Logout
            document.querySelector(".logout-btn").addEventListener("click", function () {
                if (confirm("Are you sure you want to logout?")) {
                    alert("Logout Successful! See you soon.");
                    window.location.href = "index.jsp";
                }
            });

            // Notifications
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