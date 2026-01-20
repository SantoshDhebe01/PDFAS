<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Admin Portal | Academic Structure</title>
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
            rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
        <link rel="stylesheet" href="css/style.css">
        <style>
            .academic-tabs {
                display: flex;
                gap: 20px;
                margin-bottom: 25px;
                border-bottom: 2px solid #eee;
                padding-bottom: 10px;
            }

            .academic-tab {
                font-weight: 600;
                color: #888;
                cursor: pointer;
                padding: 5px 15px;
                position: relative;
                transition: 0.3s;
            }

            .academic-tab.active {
                color: var(--primary);
            }

            .academic-tab.active::after {
                content: '';
                position: absolute;
                bottom: -12px;
                left: 0;
                width: 100%;
                height: 3px;
                background: var(--primary);
                border-radius: 10px;
            }

            .struct-grid {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
                gap: 25px;
            }

            .struct-card {
                background: #fff;
                border-radius: 15px;
                padding: 25px;
                box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
                border: 1px solid #f1f1f1;
            }

            .struct-card h3 {
                margin: 0 0 20px;
                font-size: 1.1rem;
                display: flex;
                justify-content: space-between;
                align-items: center;
            }

            .course-list {
                list-style: none;
                padding: 0;
                margin: 0;
            }

            .course-item {
                display: flex;
                align-items: center;
                justify-content: space-between;
                padding: 12px 15px;
                background: #f8f9fa;
                border-radius: 10px;
                margin-bottom: 10px;
                font-size: 0.9rem;
            }

            .course-item .course-code {
                font-weight: 700;
                color: var(--primary);
                font-size: 0.8rem;
                background: #f0f4ff;
                padding: 4px 8px;
                border-radius: 5px;
            }

            .faculty-assignment {
                font-size: 0.8rem;
                color: #777;
                margin-top: 5px;
                display: block;
            }
        </style>
    </head>

    <body class="dashboard-body">

        <nav class="top-nav">
            <div class="nav-brand">
                <div class="brand-logo"><img src="https://via.placeholder.com/40" style="border-radius: 50%;"></div>
                <div class="brand-text">
                    <h3>NORTHERN UNIVERSITY</h3><span>Admin Portal</span>
                </div>
            </div>
            <div class="nav-profile">
                <span>Logged in as <strong>System Administrator</strong></span>
                <div class="notification-bell"><i class="fas fa-bell"></i></div>
                <div class="theme-toggle"><i class="fas fa-moon"></i></div>
                <div class="logout-btn"><i class="fas fa-sign-out-alt"></i> Logout</div>
            </div>
        </nav>

        <div class="dashboard-container">
            <!-- Sidebar -->
            <aside class="profile-card">
                <div class="profile-header">
                    <div class="faculty-profile-img" style="background: linear-gradient(135deg, #4e54c8, #8f94fb);">AD
                    </div>
                    <h3>Super Admin</h3>
                    <span class="student-id">AD2024001</span>
                    <span class="designation-badge" style="background: #1e90ff;">Full Access</span>
                </div>

                <div class="side-nav-links" style="margin-top: 30px;">
                    <a href="admin_dashboard.jsp"
                        style="display: flex; align-items: center; gap: 12px; padding: 12px 20px; text-decoration: none; color: #666; border-radius: 10px; margin-bottom: 10px; transition: 0.3s;">
                        <i class="fas fa-th-large"></i> Dashboard
                    </a>
                    <a href="admin_users.jsp"
                        style="display: flex; align-items: center; gap: 12px; padding: 12px 20px; text-decoration: none; color: #666; border-radius: 10px; margin-bottom: 10px; transition: 0.3s;">
                        <i class="fas fa-users"></i> User Management
                    </a>
                    <a href="admin_academic.jsp" class="active"
                        style="display: flex; align-items: center; gap: 12px; padding: 12px 20px; text-decoration: none; color: var(--primary); background: #f0f4ff; border-radius: 10px; margin-bottom: 10px; font-weight: 500;">
                        <i class="fas fa-university"></i> Academic Structure
                    </a>
                    <a href="admin_notices.jsp"
                        style="display: flex; align-items: center; gap: 12px; padding: 12px 20px; text-decoration: none; color: #666; border-radius: 10px; margin-bottom: 10px; transition: 0.3s;">
                        <i class="fas fa-bullhorn"></i> Global Notices
                    </a>
                    <a href="admin_reports.jsp"
                        style="display: flex; align-items: center; gap: 12px; padding: 12px 20px; text-decoration: none; color: #666; border-radius: 10px; margin-bottom: 10px; transition: 0.3s;">
                        <i class="fas fa-chart-line"></i> System Reports
                    </a>
                </div>
            </aside>

            <!-- Main Content -->
            <main class="main-content">
                <div class="academic-tabs">
                    <div class="academic-tab active">Departments</div>
                    <div class="academic-tab">Course Catalog</div>
                    <div class="academic-tab">Faculty Assignments</div>
                </div>

                <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 25px;">
                    <h2 style="margin: 0; font-size: 1.3rem;">Departments & Programs</h2>
                    <button class="btn-add-new" onclick="alert('Module to add department coming soon!')"><i
                            class="fas fa-plus"></i> Add Department</button>
                </div>

                <div class="struct-grid">
                    <!-- Dept Card -->
                    <div class="struct-card">
                        <h3>CSE <button style="background:none;border:none;color:#888;cursor:pointer;"><i
                                    class="fas fa-ellipsis-v"></i></button></h3>
                        <p style="font-weight: 600; margin-bottom: 15px;">Computer Science & Engineering</p>
                        <div
                            style="display: flex; justify-content: space-between; font-size: 0.85rem; color: #666; margin-bottom: 20px;">
                            <span><i class="fas fa-users"></i> 450 Students</span>
                            <span><i class="fas fa-chalkboard-teacher"></i> 24 Faculty</span>
                        </div>

                        <h4 style="font-size: 0.85rem; text-transform: uppercase; color: #aaa; margin-bottom: 10px;">
                            Primary
                            Courses</h4>
                        <div class="course-list">
                            <div class="course-item">
                                <div>
                                    <span class="course-code">CSE101</span> Introduction to Programming
                                    <span class="faculty-assignment">Assigned: Prof. Maria Garcia</span>
                                </div>
                                <i class="fas fa-chevron-right" style="color:#ddd;"></i>
                            </div>
                            <div class="course-item">
                                <div>
                                    <span class="course-code">CSE401</span> Software Engineering
                                    <span class="faculty-assignment">Assigned: Dr. Sarah Ahmed</span>
                                </div>
                                <i class="fas fa-chevron-right" style="color:#ddd;"></i>
                            </div>
                        </div>
                    </div>

                    <!-- Dept Card 2 -->
                    <div class="struct-card">
                        <h3>EEE <button style="background:none;border:none;color:#888;cursor:pointer;"><i
                                    class="fas fa-ellipsis-v"></i></button></h3>
                        <p style="font-weight: 600; margin-bottom: 15px;">Electrical & Electronics Engineering</p>
                        <div
                            style="display: flex; justify-content: space-between; font-size: 0.85rem; color: #666; margin-bottom: 20px;">
                            <span><i class="fas fa-users"></i> 320 Students</span>
                            <span><i class="fas fa-chalkboard-teacher"></i> 18 Faculty</span>
                        </div>

                        <h4 style="font-size: 0.85rem; text-transform: uppercase; color: #aaa; margin-bottom: 10px;">
                            Primary
                            Courses</h4>
                        <div class="course-list">
                            <div class="course-item">
                                <div>
                                    <span class="course-code">EEE201</span> Circuit Analysis
                                    <span class="faculty-assignment">Assigned: Prof. Robert Wilson</span>
                                </div>
                                <i class="fas fa-chevron-right" style="color:#ddd;"></i>
                            </div>
                            <div class="course-item">
                                <div>
                                    <span class="course-code">EEE305</span> Digital Logic Design
                                    <span class="faculty-assignment">Assigned: Dr. Emily Blunt</span>
                                </div>
                                <i class="fas fa-chevron-right" style="color:#ddd;"></i>
                            </div>
                        </div>
                    </div>

                    <!-- Dept Card 3 -->
                    <div class="struct-card"
                        style="display: flex; align-items: center; justify-content: center; border: 2px dashed #ddd; background: #fafafa; cursor: pointer;">
                        <div style="text-align: center; color: #aaa;">
                            <i class="fas fa-plus-circle" style="font-size: 2rem; margin-bottom: 10px;"></i>
                            <p>Create New Department</p>
                        </div>
                    </div>
                </div>
            </main>
        </div>

        <!-- Scripts -->
        <script>
            // Generic Theme & Logout logic
            const themeToggle = document.querySelector(".theme-toggle");
            if (localStorage.getItem("theme") === "dark") document.body.classList.add("dark-mode");
            themeToggle.addEventListener("click", () => {
                document.body.classList.toggle("dark-mode");
                localStorage.setItem("theme", document.body.classList.contains("dark-mode") ? "dark" : "light");
            });
            document.querySelector(".logout-btn").addEventListener("click", () => {
                if (confirm("Are you sure you want to logout?")) {
                    window.location.href = "index.jsp";
                }
            });
        </script>
    </body>

    </html>