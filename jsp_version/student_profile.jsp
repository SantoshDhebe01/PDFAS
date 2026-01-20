<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Student Portal | My Profile</title>
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
            rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
        <link rel="stylesheet" href="css/style.css">
        <style>
            .profile-hero-card {
                background: #fff;
                padding: 40px;
                border-radius: 12px;
                text-align: center;
                border: 1px solid #eee;
                margin-bottom: 30px;
            }

            .profile-hero-avatar {
                width: 150px;
                height: 150px;
                border-radius: 50%;
                background: linear-gradient(135deg, #667eea, #764ba2);
                display: flex;
                justify-content: center;
                align-items: center;
                color: #fff;
                font-size: 3rem;
                font-weight: 700;
                margin: 0 auto 20px;
                box-shadow: 0 10px 25px rgba(118, 75, 162, 0.2);
            }

            .info-grid {
                display: grid;
                grid-template-columns: repeat(2, 1fr);
                gap: 25px;
                text-align: left;
                margin-top: 30px;
            }

            .info-item {
                display: flex;
                flex-direction: column;
                gap: 8px;
            }

            .info-item label {
                font-size: 0.85rem;
                color: #888;
                font-weight: 500;
            }

            .info-item input {
                padding: 12px;
                border: 1px solid #eee;
                border-radius: 8px;
                background: #f8f9fa;
                color: #333;
                font-family: inherit;
            }

            .student-profile-img-sidebar {
                width: 120px;
                height: 120px;
                border-radius: 50%;
                background: linear-gradient(135deg, #667eea, #764ba2);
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
                color: #fff;
                padding: 5px 15px;
                border-radius: 12px;
                font-size: 0.8rem;
                display: inline-block;
                margin-bottom: 20px;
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
                <span>Logged in as: <strong id="topNavName">Loading...</strong></span>
                <div class="notification-bell"><i class="fas fa-bell"></i></div>
                <div class="theme-toggle"><i class="fas fa-moon"></i></div>
                <div class="logout-btn"><i class="fas fa-sign-out-alt"></i> Logout</div>
            </div>
        </nav>

        <div class="dashboard-container">
            <!-- Sidebar -->
            <aside class="profile-card">
                <div class="profile-header">
                    <div class="student-profile-img-sidebar" id="sidebarAvatar">??</div>
                    <h3 id="sidebarName">Loading...</h3>
                    <span class="student-id" id="sidebarID">Loading...</span>
                    <span class="status-badge">Final Year Student</span>
                </div>
                <div class="profile-details" style="text-align: center;">
                    <div class="detail-item"><label>Department</label>
                        <p>Computer Science & Engineering</p>
                    </div>
                    <div class="detail-item"><label>Current Status</label>
                        <p>Regular (Spring 2024)</p>
                    </div>
                </div>
                <div class="quick-actions-card">
                    <h4>My Hub</h4>
                    <a href="student_dashboard.jsp" class="action-btn" style="text-decoration: none;"><i
                            class="fas fa-th-large"></i> Dashboard Home</a>
                    <a href="student_fees.jsp" class="action-btn" style="text-decoration: none;"><i
                            class="fas fa-file-invoice-dollar"></i> Tuition & Fees</a>
                    <a href="student_profile.jsp" class="action-btn" style="text-decoration: none;"><i
                            class="fas fa-user-cog"></i> Account Settings</a>
                </div>
            </aside>

            <!-- Main Content -->
            <main class="main-content">
                <div class="content-tabs">
                    <a href="student_dashboard.jsp" class="tab">Overview</a>
                    <a href="student_results.jsp" class="tab">Results</a>
                    <a href="student_fees.jsp" class="tab">Fees</a>
                    <a href="student_notices.jsp" class="tab">Notices</a>
                    <a href="student_courses.jsp" class="tab">Courses</a>
                    <a href="student_schedule.jsp" class="tab">Schedule</a>
                    <a href="student_profile.jsp" class="tab active">Profile</a>
                </div>

                <div class="profile-hero-card">
                    <div class="profile-hero-avatar" id="heroAvatar">??</div>
                    <h2 id="heroName">Loading Profile...</h2>
                    <p id="heroSubtitle">Computer Science & Engineering Student</p>

                    <div class="info-grid">
                        <div class="info-item">
                            <label>Full Name</label>
                            <input type="text" id="inputName" readonly>
                        </div>
                        <div class="info-item">
                            <label>Student ID</label>
                            <input type="text" id="inputID" readonly>
                        </div>
                        <div class="info-item">
                            <label>Institutional Email</label>
                            <input type="email" id="inputEmail" readonly>
                        </div>
                        <div class="info-item">
                            <label>Program</label>
                            <input type="text" value="B.Sc. in Computer Science" readonly>
                        </div>
                        <div class="info-item">
                            <label>Current Semester</label>
                            <input type="text" value="8th Semester" readonly>
                        </div>
                        <div class="info-item">
                            <label>Advisor</label>
                            <input type="text" value="Dr. Sarah Ahmed" readonly>
                        </div>
                    </div>

                    <button class="action-btn"
                        style="margin-top: 30px; width: auto; padding: 12px 30px; background: #667eea; color: #fff; border: none; border-radius: 8px; cursor: pointer;">
                        <i class="fas fa-edit"></i> Edit Personal Info
                    </button>
                </div>
            </main>
        </div>

        <script>
            document.addEventListener('DOMContentLoaded', () => {
                const userData = JSON.parse(localStorage.getItem('currentUser'));
                if (userData && userData.role === 'student') {
                    const name = userData.name;
                    const id = userData.id;
                    const initials = name.split(' ').map(n => n[0]).join('').substring(0, 2).toUpperCase();
                    const email = id.toLowerCase() + "@student.nu.edu.bd";

                    // Update Top Nav
                    if (document.getElementById('topNavName')) document.getElementById('topNavName').innerText = name;

                    // Update Sidebar
                    if (document.getElementById('sidebarName')) document.getElementById('sidebarName').innerText = name;
                    if (document.getElementById('sidebarID')) document.getElementById('sidebarID').innerText = id;
                    if (document.getElementById('sidebarAvatar')) document.getElementById('sidebarAvatar').innerText = initials;

                    // Update Hero Section
                    if (document.getElementById('heroName')) document.getElementById('heroName').innerText = name;
                    if (document.getElementById('heroAvatar')) document.getElementById('heroAvatar').innerText = initials;
                    if (document.getElementById('heroSubtitle')) document.getElementById('heroSubtitle').innerText = "CSE Student | ID: " + id;

                    // Update Form Fields
                    if (document.getElementById('inputName')) document.getElementById('inputName').value = name;
                    if (document.getElementById('inputID')) document.getElementById('inputID').value = id;
                    if (document.getElementById('inputEmail')) document.getElementById('inputEmail').value = email;
                } else {
                    window.location.href = "index.jsp"; // Redirect if not logged in
                }
            });

            // Theme Toggle Logic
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
            document.querySelector(".logout-btn").addEventListener("click", () => {
                if (confirm("Logout?")) {
                    localStorage.removeItem('currentUser');
                    window.location.href = "index.jsp";
                }
            });
        </script>
    </body>

    </html>