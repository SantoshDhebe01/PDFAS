<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Student Portal | Courses</title>
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
            rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
        <link rel="stylesheet" href="css/style.css">
        <style>
            .course-grid {
                display: grid;
                grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
                gap: 20px;
            }

            .course-card {
                background: #fff;
                border-radius: 12px;
                padding: 20px;
                border: 1px solid #eee;
                position: relative;
                overflow: hidden;
            }

            .course-card::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                width: 5px;
                height: 100%;
                background: var(--primary);
            }

            .course-code {
                font-size: 0.85rem;
                color: #888;
                margin-bottom: 5px;
            }

            .course-name {
                font-size: 1.1rem;
                font-weight: 600;
                color: #333;
                margin-bottom: 15px;
                display: block;
            }

            .course-details {
                display: flex;
                justify-content: space-between;
                font-size: 0.9rem;
                color: #666;
                margin-bottom: 15px;
            }

            .course-faculty {
                display: flex;
                align-items: center;
                gap: 10px;
                border-top: 1px solid #eee;
                padding-top: 15px;
            }

            .faculty-avatar {
                width: 30px;
                height: 30px;
                border-radius: 50%;
                background: #ddd;
            }

            .faculty-name {
                font-size: 0.9rem;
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
                    <a href="student_results.jsp" class="tab">Results</a>
                    <a href="student_fees.jsp" class="tab">Fees</a>
                    <a href="student_notices.jsp" class="tab">Notices</a>
                    <a href="student_courses.jsp" class="tab active">Courses</a>
                    <a href="student_schedule.jsp" class="tab">Schedule</a>
                    <a href="student_profile.jsp" class="tab">Profile</a>
                </div>

                <!-- Courses Content -->
                <div class="content-section">
                    <h4 class="section-title"><i class="fas fa-book-open"></i> Enrolled Courses</h4>

                    <div class="course-grid">
                        <div class="course-card">
                            <span class="course-code">CSE401</span>
                            <span class="course-name">Software Engineering</span>
                            <div class="course-details">
                                <span><i class="far fa-clock"></i> Sun, Tue 10:00</span>
                                <span>Room: 302</span>
                            </div>
                            <div class="course-faculty">
                                <div class="faculty-avatar" style="background: #ff7675;"></div>
                                <span class="faculty-name">Dr. Rahman</span>
                            </div>
                        </div>

                        <div class="course-card">
                            <span class="course-code">CSE402</span>
                            <span class="course-name">Database Systems</span>
                            <div class="course-details">
                                <span><i class="far fa-clock"></i> Mon, Wed 11:30</span>
                                <span>Room: 405</span>
                            </div>
                            <div class="course-faculty">
                                <div class="faculty-avatar" style="background: #74b9ff;"></div>
                                <span class="faculty-name">Prof. Alia</span>
                            </div>
                        </div>

                        <div class="course-card">
                            <span class="course-code">CSE404</span>
                            <span class="course-name">AI & Machine Learning</span>
                            <div class="course-details">
                                <span><i class="far fa-clock"></i> Thu 02:00</span>
                                <span>Lab: 101</span>
                            </div>
                            <div class="course-faculty">
                                <div class="faculty-avatar" style="background: #55efc4;"></div>
                                <span class="faculty-name">Mr. S. Khan</span>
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
                    if (document.querySelector('.profile-img')) document.querySelector('.profile-img').innerText = initials;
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