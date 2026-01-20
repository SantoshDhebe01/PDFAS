<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Student Portal | Dashboard</title>
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
            rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
        <link rel="stylesheet" href="css/style.css">
        <style>
            /* Student Specific Profile Styles */
            .student-profile-img {
                width: 120px;
                height: 120px;
                border-radius: 50%;
                background: linear-gradient(135deg, #667eea, #764ba2);
                /* Blue/Purple gradient */
                display: flex;
                justify-content: center;
                align-items: center;
                color: #fff;
                font-size: 2rem;
                font-weight: 600;
                margin: 0 auto 15px;
                box-shadow: 0 5px 15px rgba(118, 75, 162, 0.3);
            }

            .status-badge {
                background: #00b09b;
                /* Teal */
                color: #fff;
                padding: 5px 15px;
                border-radius: 12px;
                font-size: 0.8rem;
                display: inline-block;
                margin-bottom: 20px;
            }

            /* Reusing Faculty Dashboard Layout Classes from style.css (assumed shared) or defining inline for consistency */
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

            .mini-stats {
                display: flex;
                justify-content: space-around;
                margin-top: 20px;
                border-top: 1px solid #eee;
                padding-top: 15px;
            }

            .mini-stat-item h4 {
                margin: 0;
                color: #333;
                font-size: 1.2rem;
            }

            .mini-stat-item span {
                font-size: 0.8rem;
                color: #888;
            }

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
                width: 30%;
            }

            .perf-stat {
                text-align: center;
                width: 20%;
            }

            .perf-stat span {
                display: block;
                font-size: 0.8rem;
                color: #888;
                margin-bottom: 5px;
            }

            .perf-val {
                font-weight: 600;
                color: #333;
            }

            .stat-card.pink-bg {
                background: #fce4ec;
            }

            .stat-card.pink-bg .stat-value {
                color: #d81b60;
            }
        </style>
    </head>

    <body class="dashboard-body">

        <nav class="top-nav">
            <div class="nav-brand">
                <div class="brand-logo"><img src="https://via.placeholder.com/40" style="border-radius: 50%;"></div>
                <div class="brand-text">
                    <h3>NORTHERN UNIVERSITY</h3><span>Student Portal</span>
                </div>
            </div>
            <div class="nav-profile">
                <span>Welcome back, <strong>Alvi Hasan</strong></span>
                <div class="notification-bell"><i class="fas fa-bell"></i></div>
                <div class="theme-toggle"><i class="fas fa-moon"></i></div>
                <div class="logout-btn"><i class="fas fa-sign-out-alt"></i> Logout</div>
            </div>
        </nav>

        <div class="dashboard-container">
            <!-- Sidebar -->
            <aside class="profile-card">
                <div class="profile-header">
                    <div class="student-profile-img">AH</div>
                    <h3>Alvi Hasan</h3>
                    <span class="student-id">ST2024001</span>
                    <span class="status-badge">Final Year Student</span>
                </div>
                <div class="profile-details" style="text-align: center;">
                    <div class="detail-item"><label>Department</label>
                        <p>Computer Science & Engineering</p>
                    </div>
                    <div class="detail-item"><label>CGPA</label>
                        <p style="font-size: 1.2rem; font-weight: 700; color: #00b09b;">3.75</p>
                    </div>
                    <div class="mini-stats">
                        <div class="mini-stat-item">
                            <h4>128</h4><span>Credits</span>
                        </div>
                        <div class="mini-stat-item">
                            <h4>4</h4><span>Courses</span>
                        </div>
                    </div>
                </div>
                <div class="quick-actions-card">
                    <h4>Quick Actions</h4>
                    <a href="student_schedule.jsp" class="action-btn" style="text-decoration: none;"><i
                            class="fas fa-calendar-alt"></i> Class Routine</a>
                    <a href="student_fees.jsp" class="action-btn" style="text-decoration: none;"><i
                            class="fas fa-file-invoice-dollar"></i> Pay Fees</a>
                    <a href="student_results.jsp" class="action-btn" style="text-decoration: none;"><i
                            class="fas fa-graduation-cap"></i> View Results</a>
                </div>
            </aside>

            <!-- Main Content -->
            <main class="main-content">
                <div class="content-tabs">
                    <a href="student_dashboard.jsp" class="tab active">Overview</a>
                    <a href="student_results.jsp" class="tab">Results</a>
                    <a href="student_fees.jsp" class="tab">Fees</a>
                    <a href="student_notices.jsp" class="tab">Notices</a>
                    <a href="student_courses.jsp" class="tab">Courses</a>
                    <a href="student_schedule.jsp" class="tab">Schedule</a>
                </div>

                <!-- Stats Row -->
                <div class="stats-row" style="grid-template-columns: repeat(4, 1fr);">
                    <div class="stat-card purple">
                        <div class="stat-info">
                            <div class="stat-icon" style="font-size: 1.5rem; margin-bottom: 10px; color: #8e2de2;"><i
                                    class="fas fa-book-reader"></i></div>
                            <h3 class="stat-value">4</h3>
                            <span class="stat-label">Enrolled Courses</span>
                        </div>
                    </div>

                    <div class="stat-card green">
                        <div class="stat-info">
                            <div class="stat-icon" style="font-size: 1.5rem; margin-bottom: 10px; color: #2ecc71;"><i
                                    class="fas fa-check-circle"></i></div>
                            <h3 class="stat-value">95%</h3>
                            <span class="stat-label">Attendance</span>
                        </div>
                    </div>

                    <div class="stat-card blue">
                        <div class="stat-info">
                            <div class="stat-icon" style="font-size: 1.5rem; margin-bottom: 10px; color: #3498db;"><i
                                    class="fas fa-chart-line"></i></div>
                            <h3 class="stat-value">3.75</h3>
                            <span class="stat-label">Current CGPA</span>
                        </div>
                    </div>

                    <div class="stat-card pink-bg">
                        <div class="stat-info">
                            <div class="stat-icon" style="font-size: 1.5rem; margin-bottom: 10px; color: #d81b60;"><i
                                    class="fas fa-exclamation-circle"></i></div>
                            <h3 class="stat-value">13k</h3>
                            <span class="stat-label">Pending Fees</span>
                        </div>
                    </div>
                </div>

                <!-- Split Section -->
                <div class="content-split" style="margin-bottom: 30px;">
                    <!-- Recent Activities -->
                    <div class="content-section">
                        <h4 class="section-title"><i class="far fa-clock"></i> Recent Activity</h4>
                        <div class="activity-timeline">
                            <div class="timeline-item">
                                <div class="timeline-dot green"></div>
                                <div class="timeline-content">
                                    <h5>Paid Semester Fees</h5>
                                    <span>Yesterday</span>
                                </div>
                            </div>
                            <div class="timeline-item">
                                <div class="timeline-dot blue"></div>
                                <div class="timeline-content">
                                    <h5>Submitted 'Requirement Analysis'</h5>
                                    <span>2 days ago</span>
                                </div>
                            </div>
                            <div class="timeline-item">
                                <div class="timeline-dot purple"></div>
                                <div class="timeline-content">
                                    <h5>Registered for Spring 2024</h5>
                                    <span>1 week ago</span>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Upcoming Deadlines -->
                    <div class="content-section">
                        <h4 class="section-title"><i class="far fa-calendar-check"></i> Upcoming Deadlines</h4>
                        <div class="task-list">
                            <div class="task-list-item">
                                <div class="task-info">
                                    <h5>CSE401 Mid-Term Exam</h5>
                                    <span>Mar 10, 2024</span>
                                </div>
                                <span class="badge-priority badge-high">High</span>
                            </div>
                            <div class="task-list-item">
                                <div class="task-info">
                                    <h5>Lab Report Submission (CSE301)</h5>
                                    <span>Mar 12, 2024</span>
                                </div>
                                <span class="badge-priority badge-medium">Medium</span>
                            </div>
                            <div class="task-list-item">
                                <div class="task-info">
                                    <h5>Project Proposal</h5>
                                    <span>Mar 15, 2024</span>
                                </div>
                                <span class="badge-priority badge-high">High</span>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Current Semester Overview -->
                <div class="content-section">
                    <h4 class="section-title">Current Semester Courses</h4>

                    <div class="perf-table-row">
                        <div class="perf-course">CSE401 - Software Engineering</div>
                        <div class="perf-stat">
                            <span>Faculty</span>
                            <div class="perf-val">Dr. Sarah Ahmed</div>
                        </div>
                        <div class="perf-stat">
                            <span>Schedule</span>
                            <div class="perf-val">Sun, Tue (10:00 AM)</div>
                        </div>
                        <div class="perf-stat">
                            <span>Mid-Term</span>
                            <div class="badge-grade" style="background: #2ed573;">Upcoming</div>
                        </div>
                    </div>

                    <div class="perf-table-row">
                        <div class="perf-course">CSE301 - Database Systems</div>
                        <div class="perf-stat">
                            <span>Faculty</span>
                            <div class="perf-val">Mr. Rahim Khan</div>
                        </div>
                        <div class="perf-stat">
                            <span>Schedule</span>
                            <div class="perf-val">Mon, Wed (02:00 PM)</div>
                        </div>
                        <div class="perf-stat">
                            <span>Mid-Term</span>
                            <div class="badge-grade" style="background: #ffa502;">Mar 15</div>
                        </div>
                    </div>
                </div>

            </main>
        </div>

        <!-- Scripts -->
        <script>
            // Load User Data
            document.addEventListener('DOMContentLoaded', () => {
                const userData = JSON.parse(localStorage.getItem('currentUser'));
                const db = JSON.parse(localStorage.getItem('uni_users_db') || '[]');
                const details = db.find(u => u.id === userData?.id) || {};

                if (userData && userData.role === 'student') {
                    // Update Top Nav
                    document.querySelector('.nav-profile strong').innerText = userData.name;

                    // Update Sidebar
                    document.querySelector('.profile-header h3').innerText = userData.name;
                    document.querySelector('.student-id').innerText = userData.id;

                    // Update Dept & CGPA
                    if (details.dept) document.querySelector('.detail-item p').innerText = details.dept;
                    if (details.cgpa) {
                        document.querySelectorAll('.stat-value, .detail-item p').forEach(el => {
                            if (el.innerText === '3.75') el.innerText = details.cgpa;
                        });
                    }

                    // Update Avatar Initials
                    const initials = userData.name.split(' ').map(n => n[0]).join('').substring(0, 2).toUpperCase();
                    document.querySelector('.student-profile-img').innerText = initials;
                }
            });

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
                alert("Mid-Term Exam Schedule has been published!");
            });
        </script>
    </body>

    </html>