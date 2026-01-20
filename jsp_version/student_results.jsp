<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Student Portal | Results</title>
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
            rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
        <link rel="stylesheet" href="css/style.css">
        <style>
            /* Specific Styles for Results */
            .result-item {
                background: #fff;
                border-radius: 12px;
                padding: 20px;
                margin-bottom: 15px;
                border: 1px solid #eee;
                display: flex;
                justify-content: space-between;
                align-items: center;
            }

            .result-info h4 {
                margin: 0 0 5px 0;
                color: #333;
                font-size: 1rem;
            }

            .result-info span {
                font-size: 0.85rem;
                color: #666;
            }

            .grade-badge {
                background: #e8f5e9;
                color: #2ecc71;
                padding: 8px 15px;
                border-radius: 8px;
                text-align: center;
                min-width: 80px;
            }

            .grade-badge.blue {
                background: #e3f2fd;
                color: #1976d2;
            }

            .grade {
                display: block;
                font-weight: 700;
                font-size: 1.1rem;
            }

            .gpa {
                font-size: 0.75rem;
                font-weight: 500;
            }
        </style>
    </head>

    <body class="dashboard-body">

        <!-- Top Nav -->
        <nav class="top-nav">
            <div class="nav-brand">
                <div class="brand-logo"><i class="fas fa-university"></i></div>
                <div class="brand-text">
                    <h3>NORTHERN UNIVERSITY</h3>
                    <span>Student Portal</span>
                </div>
            </div>
            <div class="nav-profile">
                <div class="notification-bell"><i class="fas fa-bell"></i></div>
                <div class="theme-toggle"><i class="fas fa-moon"></i></div>
                <div class="logout-btn"><i class="fas fa-sign-out-alt"></i> Logout</div>
            </div>
        </nav>

        <div class="dashboard-container">
            <!-- Sidebar -->
            <aside class="profile-card">
                <div class="profile-header">
                    <div class="profile-img"><img src="https://via.placeholder.com/150" alt="Student Photo"></div>
                    <h3>MD Alvi Hasan Emon</h3>
                    <span class="student-id">ST2024001</span>
                    <span class="status-badge">Final Year</span>
                </div>
                <div class="profile-details">
                    <div class="detail-item"><label>Department</label>
                        <p>Computer Science & Engineering</p>
                    </div>
                    <div class="detail-item"><label>Current CGPA</label>
                        <p class="highlight-text">3.75</p>
                    </div>
                    <div class="detail-item"><label>Credits Completed</label>
                        <p>128/160</p>
                        <div class="progress-bar">
                            <div class="progress-fill" style="width: 80%;"></div>
                        </div>
                    </div>
                </div>
                <div class="quick-actions-card">
                    <h4>Quick Actions</h4>
                    <a href="student_fees.jsp" class="action-btn" style="text-decoration: none;"><i
                            class="fas fa-file-invoice-dollar"></i> Pay Fees</a>
                    <a href="student_schedule.jsp" class="action-btn" style="text-decoration: none;"><i
                            class="fas fa-calendar-alt"></i> Class Routine</a>
                </div>
            </aside>

            <!-- Main Content -->
            <main class="main-content">
                <!-- Navigation Tabs -->
                <div class="content-tabs">
                    <a href="student_dashboard.jsp" class="tab">Overview</a>
                    <a href="student_results.jsp" class="tab active">Results</a>
                    <a href="student_fees.jsp" class="tab">Fees</a>
                    <a href="student_notices.jsp" class="tab">Notices</a>
                    <a href="student_courses.jsp" class="tab">Courses</a>
                    <a href="student_schedule.jsp" class="tab">Schedule</a>
                    <a href="student_profile.jsp" class="tab">Profile</a>
                </div>

                <!-- Results Content -->
                <div class="content-section">
                    <h4 class="section-title"><i class="fas fa-graduation-cap"></i> Academic Results - Spring 2024</h4>

                    <div class="result-list">
                        <div class="result-item">
                            <div class="result-info">
                                <h4>CSE401: Software Engineering</h4>
                                <span>3 Credits</span>
                            </div>
                            <div class="grade-badge">
                                <span class="grade">A-</span>
                                <span class="gpa">GPA: 3.7</span>
                            </div>
                        </div>

                        <div class="result-item">
                            <div class="result-info">
                                <h4>CSE402: Database Systems</h4>
                                <span>3 Credits</span>
                            </div>
                            <div class="grade-badge">
                                <span class="grade">A</span>
                                <span class="gpa">GPA: 4.0</span>
                            </div>
                        </div>

                        <div class="result-item">
                            <div class="result-info">
                                <h4>CSE403: Computer Networks</h4>
                                <span>3 Credits</span>
                            </div>
                            <div class="grade-badge blue">
                                <span class="grade">B+</span>
                                <span class="gpa">GPA: 3.3</span>
                            </div>
                        </div>

                        <div class="result-item">
                            <div class="result-info">
                                <h4>CSE404: AI & Machine Learning</h4>
                                <span>3 Credits</span>
                            </div>
                            <div class="grade-badge">
                                <span class="grade">A</span>
                                <span class="gpa">GPA: 4.0</span>
                            </div>
                        </div>
                    </div>
                </div>
            </main>
        </div>

        <!-- Logout Logic -->
        <script class="logout-script">
            document.querySelector(".logout-btn").addEventListener("click", function () {
                if (confirm("Are you sure you want to logout?")) {
                    alert("Logout Successful! See you soon.");
                    window.location.href = "index.jsp";
                }
            });
        </script>

        <!-- Theme & Notifications Script -->
        <script>
            // Load User Data
            document.addEventListener('DOMContentLoaded', () => {
                const userData = JSON.parse(localStorage.getItem('currentUser'));
                if (userData && userData.role === 'student') {
                    const name = userData.name;
                    const id = userData.id;
                    const initials = name.split(' ').map(n => n[0]).join('').substring(0, 2).toUpperCase();

                    if (document.querySelector('.nav-profile strong')) document.querySelector('.nav-profile strong').innerText = name;
                    if (document.querySelector('.profile-header h3')) document.querySelector('.profile-header h3').innerText = name;
                    if (document.querySelector('.student-id')) document.querySelector('.student-id').innerText = id;
                    if (document.querySelector('.profile-img img')) {
                        // placeholder logic or hide if not available
                    }
                }
            });

            // Logout
            document.querySelector(".logout-btn").addEventListener("click", () => {
                if (confirm("Logout?")) {
                    localStorage.removeItem('currentUser');
                    window.location.href = "index.jsp";
                }
            });

            // Dark Mode Toggle
            const themeToggle = document.querySelector(".theme-toggle");
            const body = document.body;

            // Check local storage for saved theme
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

            // Notification Bell
            const bell = document.querySelector(".notification-bell");
            bell.addEventListener("click", () => {
                alert("No new notifications at this time!");
            });
        </script>
    </body>

    </html>