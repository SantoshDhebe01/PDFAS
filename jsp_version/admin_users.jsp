<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Admin Portal | User Management</title>
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
            rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
        <link rel="stylesheet" href="css/style.css">
        <style>
            .management-ctrls {
                background: #fff;
                padding: 20px;
                border-radius: 12px;
                margin-bottom: 25px;
                display: flex;
                justify-content: space-between;
                align-items: center;
                box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
            }

            .search-box {
                position: relative;
                flex: 1;
                max-width: 400px;
            }

            .search-box i {
                position: absolute;
                left: 15px;
                top: 50%;
                transform: translateY(-50%);
                color: #888;
            }

            .search-box input {
                width: 100%;
                padding: 12px 12px 12px 45px;
                border: 1px solid #ddd;
                border-radius: 10px;
                outline: none;
                transition: 0.3s;
            }

            .search-box input:focus {
                border-color: var(--primary);
                box-shadow: 0 0 0 3px rgba(78, 84, 200, 0.1);
            }

            .role-filter {
                display: flex;
                gap: 10px;
                margin-bottom: 20px;
            }

            .filter-chip {
                padding: 8px 18px;
                border-radius: 20px;
                background: #fff;
                border: 1px solid #ddd;
                font-size: 0.85rem;
                cursor: pointer;
                transition: 0.3s;
                color: #666;
            }

            .filter-chip.active {
                background: var(--primary);
                color: #fff;
                border-color: var(--primary);
            }

            .user-table-container {
                background: #fff;
                border-radius: 15px;
                overflow: hidden;
                box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
            }

            table {
                width: 100%;
                border-collapse: collapse;
            }

            th {
                background: #f8f9fa;
                padding: 15px 20px;
                text-align: left;
                font-size: 0.9rem;
                font-weight: 600;
                color: #555;
                border-bottom: 2px solid #eee;
            }

            td {
                padding: 15px 20px;
                border-bottom: 1px solid #f1f1f1;
                font-size: 0.9rem;
                color: #444;
            }

            .status-badge {
                padding: 5px 12px;
                border-radius: 12px;
                font-size: 0.75rem;
                font-weight: 500;
            }

            .status-active {
                background: #e3fcf0;
                color: #15b763;
            }

            .status-inactive {
                background: #fff1f0;
                color: #f5222d;
            }

            .role-badge {
                padding: 4px 10px;
                border-radius: 6px;
                font-size: 0.7rem;
                font-weight: 600;
                text-transform: uppercase;
            }

            .role-student {
                background: #e6f7ff;
                color: #1890ff;
                border: 1px solid #91d5ff;
            }

            .role-faculty {
                background: #f9f0ff;
                color: #722ed1;
                border: 1px solid #d3adf7;
            }

            .role-admin {
                background: #fff7e6;
                color: #fa8c16;
                border: 1px solid #ffd591;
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
                    <a href="admin_users.jsp" class="active"
                        style="display: flex; align-items: center; gap: 12px; padding: 12px 20px; text-decoration: none; color: var(--primary); background: #f0f4ff; border-radius: 10px; margin-bottom: 10px; font-weight: 500;">
                        <i class="fas fa-users"></i> User Management
                    </a>
                    <a href="admin_academic.jsp"
                        style="display: flex; align-items: center; gap: 12px; padding: 12px 20px; text-decoration: none; color: #666; border-radius: 10px; margin-bottom: 10px; transition: 0.3s;">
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
                <div class="management-ctrls">
                    <div class="search-box">
                        <i class="fas fa-search"></i>
                        <input type="text" placeholder="Search by name, ID, or email..." id="userSearch">
                    </div>
                    <button class="btn-add-new" id="btn-register-user"><i class="fas fa-user-plus"></i> Register New
                        User</button>
                </div>

                <div class="role-filter">
                    <div class="filter-chip active">All Users</div>
                    <div class="filter-chip">Students</div>
                    <div class="filter-chip">Faculty</div>
                    <div class="filter-chip">Admins</div>
                </div>

                <div class="user-table-container">
                    <table>
                        <thead>
                            <tr>
                                <th>User ID</th>
                                <th>Full Name</th>
                                <th>Email Address</th>
                                <th>Role</th>
                                <th>Status</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody id="userTableBody">
                            <tr>
                                <td>ST2024001</td>
                                <td>John Doe</td>
                                <td>john.doe@example.com</td>
                                <td><span class="role-badge role-student">Student</span></td>
                                <td><span class="status-badge status-active">Active</span></td>
                                <td>
                                    <button title="Edit"
                                        style="border: none; background: none; color: #1890ff; cursor: pointer; margin-right: 10px;"><i
                                            class="fas fa-edit"></i></button>
                                    <button title="Deactivate"
                                        style="border: none; background: none; color: #ff4757; cursor: pointer;"><i
                                            class="fas fa-user-minus"></i></button>
                                </td>
                            </tr>
                            <tr>
                                <td>FC2024001</td>
                                <td>Dr. Sarah Ahmed</td>
                                <td>sarah.a@example.com</td>
                                <td><span class="role-badge role-faculty">Faculty</span></td>
                                <td><span class="status-badge status-active">Active</span></td>
                                <td>
                                    <button title="Edit"
                                        style="border: none; background: none; color: #1890ff; cursor: pointer; margin-right: 10px;"><i
                                            class="fas fa-edit"></i></button>
                                    <button title="Deactivate"
                                        style="border: none; background: none; color: #ff4757; cursor: pointer;"><i
                                            class="fas fa-user-minus"></i></button>
                                </td>
                            </tr>
                            <tr>
                                <td>AD2024001</td>
                                <td>Admin User</td>
                                <td>admin@example.com</td>
                                <td><span class="role-badge role-admin">Admin</span></td>
                                <td><span class="status-badge status-active">Active</span></td>
                                <td>
                                    <button title="Edit"
                                        style="border: none; background: none; color: #1890ff; cursor: pointer; margin-right: 10px;"><i
                                            class="fas fa-edit"></i></button>
                                    <button title="Deactivate"
                                        style="border: none; background: none; color: #ff4757; cursor: pointer;"><i
                                            class="fas fa-user-minus"></i></button>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </main>
        </div>

        <!-- Register Modal -->
        <div id="registerModal"
            style="display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: rgba(0,0,0,0.5); align-items: center; justify-content: center; z-index: 1000;">
            <div style="background: #fff; padding: 30px; border-radius: 12px; width: 450px;">
                <h3 style="margin-top: 0; margin-bottom: 20px;">Register New User</h3>
                <div style="margin-bottom: 15px;">
                    <label style="display: block; font-size: 0.85rem; color: #666; margin-bottom: 5px;">Full
                        Name</label>
                    <input type="text" style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 8px;">
                </div>
                <div style="margin-bottom: 15px;">
                    <label style="display: block; font-size: 0.85rem; color: #666; margin-bottom: 5px;">Role</label>
                    <select style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 8px;">
                        <option>Student</option>
                        <option>Faculty</option>
                        <option>Admin</option>
                    </select>
                </div>
                <div style="margin-bottom: 15px;">
                    <label style="display: block; font-size: 0.85rem; color: #666; margin-bottom: 5px;">User ID</label>
                    <input type="text" placeholder="e.g. ST123456"
                        style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 8px;">
                </div>
                <div style="margin-bottom: 20px;">
                    <label style="display: block; font-size: 0.85rem; color: #666; margin-bottom: 5px;">Initial
                        Password</label>
                    <input type="password" value="welcome123"
                        style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 8px;">
                </div>
                <div style="display: flex; gap: 10px;">
                    <button onclick="alert('User Registered Successfully!')"
                        style="flex: 1; background: var(--primary); color: #fff; border: none; padding: 12px; border-radius: 8px; cursor: pointer;">Register
                        User</button>
                    <button onclick="document.getElementById('registerModal').style.display = 'none'"
                        style="flex: 1; background: #eee; color: #333; border: none; padding: 12px; border-radius: 8px; cursor: pointer;">Cancel</button>
                </div>
            </div>
        </div>

        <!-- Scripts -->
        <script>
            // Modal Trigger
            document.getElementById('btn-register-user').addEventListener('click', () => {
                document.getElementById('registerModal').style.display = 'flex';
            });

            // Search Filter
            document.getElementById('userSearch').addEventListener('keyup', (e) => {
                const val = e.target.value.toLowerCase();
                const rows = document.querySelectorAll('#userTableBody tr');
                rows.forEach(row => {
                    const text = row.innerText.toLowerCase();
                    row.style.display = text.includes(val) ? '' : 'none';
                });
            });

            // Theme & Logout (Generic)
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