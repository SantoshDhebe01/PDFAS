<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Student Portal | Schedule</title>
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

            .schedule-container {
                background: #fff;
                border-radius: 12px;
                padding: 25px;
                box-shadow: 0 5px 15px rgba(0, 0, 0, 0.03);
                border: 1px solid #eee;
            }

            .week-grid {
                display: grid;
                grid-template-columns: 100px repeat(5, 1fr);
                /* Time col + 5 days */
                gap: 1px;
                background: #eee;
                /* Grid lines */
                border-radius: 8px;
                overflow: hidden;
                border: 1px solid #ddd;
            }

            .grid-header,
            .grid-cell,
            .time-cell {
                background: #fff;
                padding: 15px 10px;
                text-align: center;
            }

            .grid-header {
                font-weight: 600;
                color: var(--primary);
                background: #f8f9fa;
            }

            .time-cell {
                font-weight: 500;
                color: #666;
                font-size: 0.9rem;
                display: flex;
                align-items: center;
                justify-content: center;
                background: #fafafa;
            }

            .class-block {
                background: #e3f2fd;
                border-left: 3px solid #3498db;
                padding: 8px;
                border-radius: 4px;
                text-align: left;
                font-size: 0.85rem;
                margin-bottom: 5px;
            }

            .class-block.purple {
                background: #f3e5f5;
                border-left-color: #9b59b6;
            }

            .class-block.green {
                background: #e8f5e9;
                border-left-color: #2ecc71;
            }

            .class-name {
                font-weight: 600;
                display: block;
                color: #333;
            }

            .class-room {
                font-size: 0.75rem;
                color: #666;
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
                    <span>Student Portal</span>
                </div>
            </div>
            <div class="nav-profile">
                <span>Welcome back, <strong>Student</strong></span>
                <div class="notification-bell"><i class="fas fa-bell"></i></div>
                <div class="theme-toggle"><i class="fas fa-moon"></i></div>
                <div class="logout-btn"><i class="fas fa-sign-out-alt"></i> Logout</div>
            </div>
        </nav>

        <div class="dashboard-container">
            <!-- Student Sidebar -->
            <aside class="profile-card">
                <div class="profile-header">
                    <div class="profile-img">ST</div>
                    <h3>John Doe</h3>
                    <span class="student-id">ST2024001</span>
                    <span class="dept-badge">Comp. Science</span>
                </div>
                <div class="profile-details">
                    <div class="detail-item">
                        <label>Semester</label>
                        <p>4th Semester</p>
                    </div>
                    <div class="detail-item">
                        <label>CGPA</label>
                        <p>3.85 / 4.00</p>
                    </div>
                </div>
                <div class="quick-actions-card">
                    <h4>Quick Actions</h4>
                    <a href="student_fees.jsp" class="action-btn" style="text-decoration: none;"><i
                            class="fas fa-file-invoice-dollar"></i> Pay Fees</a>
                    <a href="student_courses.jsp" class="action-btn" style="text-decoration: none;"><i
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
                    <a href="student_courses.jsp" class="tab">Courses</a>
                    <a href="student_schedule.jsp" class="tab active">Schedule</a>
                    <a href="student_profile.jsp" class="tab">Profile</a>
                </div>

                <div class="page-header">
                    <h2 class="page-title">My Class Schedule</h2>
                    <div style="font-size: 0.9rem; color: #666;">Spring 2024 Semester</div>
                </div>

                <div class="schedule-container">
                    <div class="week-grid">
                        <!-- Headers -->
                        <div class="grid-header">Time</div>
                        <div class="grid-header">Monday</div>
                        <div class="grid-header">Tuesday</div>
                        <div class="grid-header">Wednesday</div>
                        <div class="grid-header">Thursday</div>
                        <div class="grid-header">Friday</div>

                        <!-- 9:00 AM Row -->
                        <div class="time-cell">09:00 AM</div>
                        <div class="grid-cell">
                            <div class="class-block purple">
                                <span class="class-name">Data Structures</span>
                                <span class="class-room">Room 304</span>
                            </div>
                        </div>
                        <div class="grid-cell"></div>
                        <div class="grid-cell">
                            <div class="class-block purple">
                                <span class="class-name">Data Structures</span>
                                <span class="class-room">Room 304</span>
                            </div>
                        </div>
                        <div class="grid-cell"></div>
                        <div class="grid-cell">
                            <div class="class-block purple">
                                <span class="class-name">Data Structures</span>
                                <span class="class-room">Room 304</span>
                            </div>
                        </div>

                        <!-- 10:00 AM Row -->
                        <div class="time-cell">10:00 AM</div>
                        <div class="grid-cell"></div>
                        <div class="grid-cell">
                            <div class="class-block">
                                <span class="class-name">Software Eng.</span>
                                <span class="class-room">Lab 2</span>
                            </div>
                        </div>
                        <div class="grid-cell"></div>
                        <div class="grid-cell">
                            <div class="class-block">
                                <span class="class-name">Software Eng.</span>
                                <span class="class-room">Lab 2</span>
                            </div>
                        </div>
                        <div class="grid-cell"></div>

                        <!-- 11:30 AM Row -->
                        <div class="time-cell">11:30 AM</div>
                        <div class="grid-cell"></div>
                        <div class="grid-cell"></div>
                        <div class="grid-cell"></div>
                        <div class="grid-cell"></div>
                        <div class="grid-cell"></div>

                        <!-- 2:00 PM Row -->
                        <div class="time-cell">02:00 PM</div>
                        <div class="grid-cell"></div>
                        <div class="grid-cell">
                            <div class="class-block green">
                                <span class="class-name">Database Sys.</span>
                                <span class="class-room">Room 401</span>
                            </div>
                        </div>
                        <div class="grid-cell"></div>
                        <div class="grid-cell">
                            <div class="class-block green">
                                <span class="class-name">Database Sys.</span>
                                <span class="class-room">Room 401</span>
                            </div>
                        </div>
                        <div class="grid-cell"></div>
                    </div>
                </div>

            </main>
        </div>

        <!-- Scripts -->
        <script>
            // Load User Data
            document.addEventListener('DOMContentLoaded', () => {
                const userData = JSON.parse(localStorage.getItem('currentUser'));
                if (userData && userData.role === 'student') {
                    const name = userData.name;
                    const id = userData.id;
                    const initials = name.split(' ').map(n => n[0]).join('').substring(0, 2).toUpperCase();

                    // Update UI elements
                    if (document.querySelector('.nav-profile strong')) document.querySelector('.nav-profile strong').innerText = name;
                    if (document.querySelector('.profile-header h3')) document.querySelector('.profile-header h3').innerText = name;
                    if (document.querySelector('.student-id')) document.querySelector('.student-id').innerText = id;
                    if (document.querySelector('.profile-img')) document.querySelector('.profile-img').innerText = initials;
                }
            });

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