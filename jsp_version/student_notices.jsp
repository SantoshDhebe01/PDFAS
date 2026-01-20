<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Student Portal | Notices</title>
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
            rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
        <link rel="stylesheet" href="css/style.css">
        <style>
            .notice-card {
                background: #fff;
                padding: 20px;
                border-radius: 12px;
                margin-bottom: 20px;
                border: 1px solid #eee;
                transition: 0.3s;
            }

            .notice-card:hover {
                box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
                transform: translateY(-2px);
            }

            .notice-header {
                display: flex;
                justify-content: space-between;
                margin-bottom: 15px;
            }

            .notice-date {
                font-size: 0.85rem;
                color: #888;
                background: #f8f9fa;
                padding: 5px 10px;
                border-radius: 5px;
            }

            .notice-title {
                font-weight: 600;
                color: var(--secondary);
                font-size: 1.1rem;
                margin-bottom: 10px;
            }

            .notice-body {
                color: #555;
                font-size: 0.95rem;
                line-height: 1.6;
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
                    <a href="student_notices.jsp" class="tab active">Notices</a>
                    <a href="student_courses.jsp" class="tab">Courses</a>
                    <a href="student_schedule.jsp" class="tab">Schedule</a>
                    <a href="student_profile.jsp" class="tab">Profile</a>
                </div>

                <!-- Notices Content -->
                <div class="content-section">
                    <h4 class="section-title"><i class="fas fa-bullhorn"></i> University Notices</h4>

                    <div class="notice-card">
                        <div class="notice-header">
                            <div class="notice-title">Mid-term Exam Schedule Spring 2024</div>
                            <div class="notice-date"><i class="far fa-calendar"></i> Feb 25, 2024</div>
                        </div>
                        <div class="notice-body">
                            The mid-term examinations for Spring 2024 semester will commence from March 10th. Students
                            are
                            advised to clear their dues before collecting admit cards.
                        </div>
                    </div>

                    <div class="notice-card">
                        <div class="notice-header">
                            <div class="notice-title">Course Registration for Summer 2024</div>
                            <div class="notice-date"><i class="far fa-calendar"></i> Feb 20, 2024</div>
                        </div>
                        <div class="notice-body">
                            Course advising and registration for Summer 2024 will start from April 1st. Please consult
                            with
                            your advisors for course selection.
                        </div>
                    </div>

                    <div class="notice-card">
                        <div class="notice-header">
                            <div class="notice-title">Annual Career Fair 2024</div>
                            <div class="notice-date"><i class="far fa-calendar"></i> Mar 5, 2024</div>
                        </div>
                        <div class="notice-body">
                            Join us for the Annual Career Fair on March 20th at the University Campus Grounds. Top
                            companies
                            will be recruiting for internships and full-time positions.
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