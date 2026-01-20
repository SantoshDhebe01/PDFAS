<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>North Uni | Admin Portal</title>
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
            rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
        <link rel="stylesheet" href="css/style.css">
        <style>
            :root {
                --admin-orange: #ff5e3a;
                --admin-blue: #007bff;
                --admin-green: #28a745;
                --admin-purple: #9c27b0;
                --bg-light: #f4f7f6;
            }

            .dashboard-body {
                background-color: #f8f9fa;
            }

            /* Top Nav Overrides */
            .top-nav {
                background: #fff;
                padding: 10px 30px;
                display: flex;
                justify-content: space-between;
                align-items: center;
                border-bottom: 1px solid #eee;
                box-shadow: none;
            }

            .nav-brand {
                display: flex;
                align-items: center;
                gap: 12px;
            }

            .nav-brand img {
                width: 35px;
            }

            .brand-text h3 {
                font-size: 1rem;
                color: #1a1a4b;
                margin: 0;
                font-weight: 700;
            }

            .brand-text span {
                font-size: 0.9rem;
                color: #333;
                font-weight: 600;
            }

            .nav-welcome {
                font-size: 0.85rem;
                color: #666;
                margin-left: 20px;
            }

            .nav-right-tools {
                display: flex;
                align-items: center;
                gap: 20px;
            }

            .nav-tool-btn {
                position: relative;
                cursor: pointer;
                color: #555;
                font-size: 1.1rem;
            }

            .nav-tool-btn .badge {
                position: absolute;
                top: -5px;
                right: -8px;
                background: #ff4757;
                color: #fff;
                font-size: 0.65rem;
                padding: 2px 5px;
                border-radius: 10px;
            }

            /* Sidebar Profile */
            .admin-sidebar {
                width: 280px;
            }

            .admin-profile-box {
                background: #fff;
                border-radius: 15px;
                padding: 30px 20px;
                text-align: center;
                box-shadow: 0 4px 15px rgba(0, 0, 0, 0.03);
                margin-bottom: 20px;
            }

            .avatar-circle {
                width: 90px;
                height: 90px;
                background: var(--admin-orange);
                border-radius: 50%;
                display: flex;
                align-items: center;
                justify-content: center;
                color: #fff;
                font-size: 1.8rem;
                font-weight: 600;
                margin: 0 auto 15px;
                box-shadow: 0 5px 15px rgba(255, 94, 58, 0.3);
            }

            .admin-name {
                font-size: 1rem;
                font-weight: 600;
                color: #333;
                margin-bottom: 5px;
            }

            .admin-id {
                font-size: 0.8rem;
                color: #888;
                margin-bottom: 15px;
                display: block;
            }

            .role-tag {
                background: var(--admin-orange);
                color: #fff;
                padding: 4px 12px;
                border-radius: 4px;
                font-size: 0.7rem;
                font-weight: 700;
                text-transform: uppercase;
                display: inline-block;
                margin-bottom: 15px;
            }

            .admin-details {
                text-align: left;
                border-top: 1px solid #f1f1f1;
                padding-top: 15px;
            }

            .admin-details label {
                font-size: 0.75rem;
                color: #aaa;
                display: block;
                margin-bottom: 2px;
            }

            .admin-details p {
                font-size: 0.85rem;
                color: #555;
                margin-bottom: 12px;
            }

            /* Quick Actions Card */
            .quick-actions-card {
                background: #fff;
                border-radius: 15px;
                padding: 20px;
                box-shadow: 0 4px 15px rgba(0, 0, 0, 0.03);
            }

            .quick-actions-card h4 {
                font-size: 1rem;
                color: #333;
                margin-bottom: 20px;
            }

            .side-action-btn {
                width: 100%;
                background: #fff;
                border: 1px solid #eee;
                padding: 12px 15px;
                border-radius: 10px;
                display: flex;
                align-items: center;
                gap: 12px;
                color: #555;
                font-size: 0.85rem;
                margin-bottom: 10px;
                cursor: pointer;
                transition: 0.3s;
                box-shadow: none;
                justify-content: flex-start;
            }

            .side-action-btn:hover {
                background: #f8f9fa;
                border-color: #ddd;
            }

            .side-action-btn i {
                width: 20px;
                color: #888;
            }

            /* Main Sub Nav */
            .admin-sub-nav {
                background: #fff;
                border-radius: 12px;
                padding: 6px;
                display: flex;
                gap: 5px;
                margin-bottom: 25px;
                box-shadow: 0 2px 10px rgba(0, 0, 0, 0.02);
            }

            .sub-nav-item {
                flex: 1;
                padding: 10px;
                text-align: center;
                font-size: 0.85rem;
                font-weight: 500;
                color: #666;
                cursor: pointer;
                border-radius: 8px;
                transition: 0.3s;
            }

            .sub-nav-item.active {
                background: #fff;
                color: #333;
                box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
            }

            .sub-nav-item:hover:not(.active) {
                background: #fcfcfc;
            }

            /* Overview Stat Grid */
            .ov-stats-grid {
                display: grid;
                grid-template-columns: repeat(4, 1fr);
                gap: 20px;
                margin-bottom: 25px;
            }

            .ov-stat-card {
                background: #fff;
                padding: 20px;
                border-radius: 15px;
                display: flex;
                justify-content: space-between;
                align-items: center;
                border: 1px solid #f1f1f1;
            }

            .ov-stat-info label {
                display: block;
                font-size: 0.8rem;
                color: #888;
                margin-bottom: 5px;
            }

            .ov-stat-info h3 {
                font-size: 1.5rem;
                margin: 0;
                color: #333;
            }

            .ov-stat-icon {
                font-size: 1.8rem;
                opacity: 0.2;
            }

            .stat-blue {
                background: #eef2ff;
                border-left: 4px solid #4e73df;
            }

            .stat-blue h3 {
                color: #4e73df;
            }

            .stat-green {
                background: #f0fff4;
                border-left: 4px solid #28a745;
            }

            .stat-green h3 {
                color: #28a745;
            }

            .stat-purple {
                background: #fcf6ff;
                border-left: 4px solid #9c27b0;
            }

            .stat-purple h3 {
                color: #9c27b0;
            }

            .stat-orange {
                background: #fffaf0;
                border-left: 4px solid #f6ad55;
            }

            .stat-orange h3 {
                color: #f6ad55;
            }

            /* Splitted Section */
            .split-box {
                display: grid;
                grid-template-columns: 1.5fr 1fr;
                gap: 20px;
            }

            .white-card {
                background: #fff;
                padding: 25px;
                border-radius: 15px;
                box-shadow: 0 4px 15px rgba(0, 0, 0, 0.03);
            }

            .card-header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 20px;
            }

            .card-title {
                font-size: 0.95rem;
                font-weight: 600;
                color: #333;
                display: flex;
                align-items: center;
                gap: 8px;
            }

            .health-list {
                list-style: none;
                padding: 0;
            }

            .health-item {
                display: flex;
                justify-content: space-between;
                padding: 12px 0;
                border-bottom: 1px solid #f1f1f1;
                font-size: 0.85rem;
            }

            .health-item:last-child {
                border-bottom: none;
            }

            .health-val {
                font-weight: 600;
                color: #333;
                display: flex;
                align-items: center;
                gap: 5px;
            }

            .activity-item {
                display: flex;
                gap: 15px;
                padding: 15px 0;
                border-bottom: 1px solid #f5f5f5;
            }

            .dot {
                width: 10px;
                height: 10px;
                border-radius: 50%;
                margin-top: 5px;
            }

            .act-details h5 {
                margin: 0 0 5px;
                font-size: 0.9rem;
                color: #333;
            }

            .act-details p {
                margin: 0;
                font-size: 0.8rem;
                color: #888;
            }

            .tag-success {
                background: #e6fffa;
                color: #38b2ac;
                padding: 2px 8px;
                border-radius: 4px;
                font-size: 0.7rem;
                font-weight: 600;
            }
        </style>
    </head>

    <body class="dashboard-body">

        <nav class="top-nav">
            <div class="nav-brand">
                <img src="https://via.placeholder.com/40" style="border-radius: 50%;">
                <div class="brand-text">
                    <h3>NORTHERN UNIVERSITY</h3>
                    <span>Admin Portal</span>
                </div>
                <div class="nav-welcome">Welcome back, Mr. Rahman Ahmed</div>
            </div>
            <div class="nav-right-tools">
                <div class="nav-tool-btn"><i class="fas fa-bell"></i><span class="badge">5</span></div>
                <div class="nav-tool-btn theme-toggle"><i class="fas fa-moon"></i></div>
                <div class="nav-tool-btn logout-btn" style="font-size: 0.85rem; font-weight: 600;">
                    <i class="fas fa-sign-out-alt"></i> Logout
                </div>
            </div>
        </nav>

        <div class="dashboard-container">
            <!-- Sidebar -->
            <aside class="admin-sidebar">
                <div class="admin-profile-box">
                    <div class="avatar-circle">MRA</div>
                    <h3 class="admin-name">Mr. Rahman Ahmed</h3>
                    <span class="admin-id">AD2024001</span>
                    <span class="role-tag">System Administrator</span>

                    <div class="admin-details">
                        <label>Department</label>
                        <p>Administration</p>
                        <label>Access Level</label>
                        <p>Full Administrative Access</p>
                    </div>
                </div>

                <div class="quick-actions-card">
                    <h4>Quick Actions</h4>
                    <button class="side-action-btn"><i class="fas fa-users-cog"></i> Manage Users</button>
                    <button class="side-action-btn"><i class="fas fa-file-invoice"></i> Generate Reports</button>
                    <button class="side-action-btn"><i class="fas fa-cog"></i> System Settings</button>
                    <button class="side-action-btn"><i class="fas fa-shield-alt"></i> Security Audit</button>
                </div>
            </aside>

            <!-- Main Content -->
            <main class="main-content">
                <!-- SPA Tabs -->
                <div class="admin-sub-nav">
                    <div class="sub-nav-item active" data-tab="overview">Overview</div>
                    <div class="sub-nav-item" data-tab="students">Students</div>
                    <div class="sub-nav-item" data-tab="faculty">Faculty</div>
                    <div class="sub-nav-item" data-tab="finances">Finances</div>
                    <div class="sub-nav-item" data-tab="departments">Departments</div>
                    <div class="sub-nav-item" data-tab="system">System</div>
                </div>

                <!-- TAB: Overview -->
                <div id="tab-overview" class="tab-pane">
                    <div class="ov-stats-grid">
                        <div class="ov-stat-card stat-blue">
                            <div class="ov-stat-info">
                                <label>Total Students</label>
                                <h3>15,243</h3>
                            </div>
                            <i class="fas fa-user-graduate ov-stat-icon"></i>
                        </div>
                        <div class="ov-stat-card stat-green">
                            <div class="ov-stat-info">
                                <label>Total Faculty</label>
                                <h3>842</h3>
                            </div>
                            <i class="fas fa-chalkboard-teacher ov-stat-icon"></i>
                        </div>
                        <div class="ov-stat-card stat-purple">
                            <div class="ov-stat-info">
                                <label>Departments</label>
                                <h3>52</h3>
                            </div>
                            <i class="fas fa-university ov-stat-icon"></i>
                        </div>
                        <div class="ov-stat-card stat-orange">
                            <div class="ov-stat-info">
                                <label>Total Revenue</label>
                                <h3>৳45.5M</h3>
                            </div>
                            <i class="fas fa-hand-holding-usd ov-stat-icon"></i>
                        </div>
                    </div>

                    <div class="split-box">
                        <div class="white-card">
                            <div class="card-header">
                                <div class="card-title">Recent System Activities</div>
                            </div>
                            <div class="activity-list">
                                <div class="activity-item">
                                    <div class="dot" style="background:var(--admin-green);"></div>
                                    <div class="act-details">
                                        <h5>New student registration: 145 applications</h5>
                                        <p>2 hours ago</p>
                                    </div>
                                    <span class="tag-success" style="margin-left: auto;">success</span>
                                </div>
                                <div class="activity-item">
                                    <div class="dot" style="background:var(--admin-green);"></div>
                                    <div class="act-details">
                                        <h5>Fee collection: ৳2,850,000 received</h5>
                                        <p>4 hours ago</p>
                                    </div>
                                    <span class="tag-success" style="margin-left: auto;">success</span>
                                </div>
                                <div class="activity-item">
                                    <div class="dot" style="background:var(--admin-blue);"></div>
                                    <div class="act-details">
                                        <h5>Faculty performance review completed</h5>
                                        <p>6 hours ago</p>
                                    </div>
                                    <span class="tag-success"
                                        style="background:#ebf8ff; color:#3182ce; margin-left: auto;">info</span>
                                </div>
                            </div>
                        </div>

                        <div class="white-card">
                            <div class="card-header">
                                <div class="card-title"><i class="fas fa-signal" style="color:var(--admin-blue);"></i>
                                    System Health</div>
                            </div>
                            <ul class="health-list">
                                <li class="health-item">
                                    <span>Server Uptime</span>
                                    <span class="health-val">99.8% <i class="fas fa-check-circle"
                                            style="color:var(--admin-green);"></i></span>
                                </li>
                                <li class="health-item">
                                    <span>Database Health</span>
                                    <span class="health-val">98.5% <i class="fas fa-check-circle"
                                            style="color:var(--admin-green);"></i></span>
                                </li>
                                <li class="health-item">
                                    <span>Last Backup</span>
                                    <span class="health-val" style="color:#888; font-weight:400;">2 hours ago <span
                                            class="tag-success" style="font-size: 0.6rem;">success</span></span>
                                </li>
                            </ul>
                        </div>
                    </div>
                </div>

                <!-- TAB: Students -->
                <div id="tab-students" class="tab-pane" style="display:none;">
                    <div
                        style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 25px;">
                        <h2 style="margin: 0; font-size: 1.3rem;">Student Management</h2>
                        <div style="display: flex; gap: 10px;">
                            <button class="side-action-btn" style="width: auto; margin-bottom: 0;"><i
                                    class="fas fa-file-export"></i> Export Data</button>
                            <button class="btn-add-new"
                                style="background: var(--admin-blue); border-radius: 8px; font-size: 0.85rem;"><i
                                    class="fas fa-plus"></i> Add Student</button>
                        </div>
                    </div>

                    <div class="ov-stats-grid">
                        <div class="ov-stat-card">
                            <div class="ov-stat-info">
                                <label>Total Students</label>
                                <h3>15,243</h3>
                            </div>
                            <i class="fas fa-users ov-stat-icon" style="color:var(--admin-blue);"></i>
                        </div>
                        <div class="ov-stat-card">
                            <div class="ov-stat-info">
                                <label>New This Semester</label>
                                <h3>1,456</h3>
                            </div>
                            <i class="fas fa-user-plus ov-stat-icon" style="color:var(--admin-green);"></i>
                        </div>
                        <div class="ov-stat-card">
                            <div class="ov-stat-info">
                                <label>Graduates This Year</label>
                                <h3>245</h3>
                            </div>
                            <i class="fas fa-graduation-cap ov-stat-icon" style="color:var(--admin-purple);"></i>
                        </div>
                    </div>

                    <div class="white-card" style="margin-top:20px;">
                        <div class="card-header"
                            style="display:flex; justify-content:space-between; align-items:center;">
                            <div class="card-title">All Registered Students</div>
                            <input type="text" id="studentSearch" placeholder="Search by name or ID..."
                                style="padding:8px 15px; border:1px solid #ddd; border-radius:20px; font-size:0.8rem; width:250px;">
                        </div>
                        <div style="overflow-x:auto;">
                            <table style="width:100%; border-collapse:collapse; margin-top:15px; font-size:0.9rem;">
                                <thead>
                                    <tr style="text-align:left; border-bottom:1px solid #eee;">
                                        <th style="padding:12px;">ID</th>
                                        <th style="padding:12px;">Name</th>
                                        <th style="padding:12px;">Department</th>
                                        <th style="padding:12px;">CGPA</th>
                                        <th style="padding:12px; text-align:right;">Actions</th>
                                    </tr>
                                </thead>
                                <tbody id="full-students-table">
                                    <!-- Dynamically populated -->
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>

                <!-- TAB: Faculty -->
                <div id="tab-faculty" class="tab-pane" style="display:none;">
                    <div
                        style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 25px;">
                        <h2 style="margin: 0; font-size: 1.3rem;">Faculty Management</h2>
                        <div style="display: flex; gap: 10px;">
                            <button class="side-action-btn" style="width: auto; margin-bottom: 0;"><i
                                    class="fas fa-chart-line"></i> Performance Review</button>
                            <button class="btn-add-new"
                                style="background: var(--admin-orange); border-radius: 8px; font-size: 0.85rem;"><i
                                    class="fas fa-plus"></i> Add Faculty</button>
                        </div>
                    </div>

                    <div class="ov-stats-grid">
                        <div class="ov-stat-card">
                            <div class="ov-stat-info">
                                <label>Total Faculty</label>
                                <h3>842</h3>
                            </div>
                        </div>
                        <div class="ov-stat-card">
                            <div class="ov-stat-info">
                                <label>Professors</label>
                                <h3>156</h3>
                            </div>
                        </div>
                        <div class="ov-stat-card">
                            <div class="ov-stat-info">
                                <label>Associate Prof.</label>
                                <h3>324</h3>
                            </div>
                        </div>
                        <div class="ov-stat-card">
                            <div class="ov-stat-info">
                                <label>Assistant Prof.</label>
                                <h3>362</h3>
                            </div>
                        </div>
                    </div>
                    <div class="white-card" style="margin-top:20px;">
                        <div class="card-header"
                            style="display:flex; justify-content:space-between; align-items:center;">
                            <div class="card-title">All Registered Faculty</div>
                            <input type="text" id="facultySearch" placeholder="Search by name or ID..."
                                style="padding:8px 15px; border:1px solid #ddd; border-radius:20px; font-size:0.8rem; width:250px;">
                        </div>
                        <div style="overflow-x:auto;">
                            <table style="width:100%; border-collapse:collapse; margin-top:15px; font-size:0.9rem;">
                                <thead>
                                    <tr style="text-align:left; border-bottom:1px solid #eee;">
                                        <th style="padding:12px;">ID</th>
                                        <th style="padding:12px;">Name</th>
                                        <th style="padding:12px;">Department</th>
                                        <th style="padding:12px;">Designation</th>
                                        <th style="padding:12px; text-align:right;">Actions</th>
                                    </tr>
                                </thead>
                                <tbody id="full-faculty-table">
                                    <!-- Dynamically populated -->
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>

                <!-- TAB: Finances -->
                <div id="tab-finances" class="tab-pane" style="display:none;">
                    <div
                        style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 25px;">
                        <h2 style="margin: 0; font-size: 1.3rem;">Financial Management</h2>
                        <div style="display: flex; gap: 10px;">
                            <button class="side-action-btn" style="width: auto; margin-bottom: 0;"><i
                                    class="fas fa-file-invoice-dollar"></i> Generate Report</button>
                            <button class="btn-add-new"
                                style="background: var(--admin-green); border-radius: 8px; font-size: 0.85rem;"><i
                                    class="fas fa-file-export"></i> Export Data</button>
                        </div>
                    </div>

                    <div class="split-box">
                        <div class="white-card">
                            <div class="card-header">
                                <div class="card-title">Revenue Breakdown</div>
                            </div>
                            <ul class="health-list">
                                <li class="health-item"><span>Tuition Fees</span><span class="health-val">৳35.2M
                                        (77%)</span></li>
                                <li class="health-item"><span>Admission Fees</span><span class="health-val">৳4.8M
                                        (11%)</span></li>
                                <li class="health-item"><span>Lab & Library Fees</span><span class="health-val">৳3.2M
                                        (7%)</span></li>
                                <li class="health-item"><span>Other Fees</span><span class="health-val">৳2.3M
                                        (5%)</span>
                                </li>
                            </ul>
                        </div>
                        <div class="white-card">
                            <div class="card-header">
                                <div class="card-title">Payment Methods</div>
                            </div>
                            <ul class="health-list">
                                <li class="health-item"><span>Bank Transfer</span><span class="health-val">45%</span>
                                </li>
                                <li class="health-item"><span>Mobile Banking</span><span class="health-val">35%</span>
                                </li>
                                <li class="health-item"><span>Card Payment</span><span class="health-val">15%</span>
                                </li>
                                <li class="health-item"><span>Cash</span><span class="health-val">5%</span></li>
                            </ul>
                        </div>
                    </div>
                </div>
            </main>
        </div>

        <!-- REGISTRATION MODAL -->
        <div id="registerModal" class="modal-overlay"
            style="display:none; position:fixed; top:0; left:0; width:100%; height:100%; background:rgba(0,0,0,0.5); z-index:2000; align-items:center; justify-content:center;">
            <div class="modal-content"
                style="background:#fff; width:600px; padding:30px; border-radius:15px; position:relative;">
                <h2 style="margin-bottom:20px; font-size:1.4rem;">Register New User</h2>
                <form id="regForm">
                    <div style="display:grid; grid-template-columns: 1fr 1fr; gap:15px; margin-bottom:15px;">
                        <div>
                            <label style="display:block; font-size:0.8rem; color:#888;">Select Role</label>
                            <select id="regRole"
                                style="width:100%; padding:10px; border:1px solid #ddd; border-radius:8px;" required>
                                <option value="student">Student</option>
                                <option value="faculty">Faculty</option>
                            </select>
                        </div>
                        <div>
                            <label style="display:block; font-size:0.8rem; color:#888;">Full Name</label>
                            <input type="text" id="regName"
                                style="width:100%; padding:10px; border:1px solid #ddd; border-radius:8px;"
                                placeholder="Full Name" required>
                        </div>
                        <div>
                            <label style="display:block; font-size:0.8rem; color:#888;">Username / ID</label>
                            <input type="text" id="regID"
                                style="width:100%; padding:10px; border:1px solid #ddd; border-radius:8px;"
                                placeholder="e.g. ST2024005" required>
                        </div>
                        <div>
                            <label style="display:block; font-size:0.8rem; color:#888;">Password</label>
                            <input type="password" id="regPass"
                                style="width:100%; padding:10px; border:1px solid #ddd; border-radius:8px;"
                                placeholder="Password" required>
                        </div>
                        <div>
                            <label style="display:block; font-size:0.8rem; color:#888;">Email Address</label>
                            <input type="email" id="regEmail"
                                style="width:100%; padding:10px; border:1px solid #ddd; border-radius:8px;"
                                placeholder="Email" required>
                        </div>
                        <div>
                            <label style="display:block; font-size:0.8rem; color:#888;">Phone Number</label>
                            <input type="text" id="regPhone"
                                style="width:100%; padding:10px; border:1px solid #ddd; border-radius:8px;"
                                placeholder="Phone Number">
                        </div>
                        <div>
                            <label style="display:block; font-size:0.8rem; color:#888;">Gender</label>
                            <select id="regGender"
                                style="width:100%; padding:10px; border:1px solid #ddd; border-radius:8px;">
                                <option value="Male">Male</option>
                                <option value="Female">Female</option>
                                <option value="Other">Other</option>
                            </select>
                        </div>
                    </div>
                    <div style="margin-bottom:15px;">
                        <label style="display:block; font-size:0.8rem; color:#888;">Address</label>
                        <textarea id="regAddress"
                            style="width:100%; padding:10px; border:1px solid #ddd; border-radius:8px; height:60px;"
                            placeholder="Full Address"></textarea>
                    </div>
                    <div style="margin-bottom:15px; display:grid; grid-template-columns: 1fr 1fr; gap:15px;">
                        <div>
                            <label style="display:block; font-size:0.8rem; color:#888;">Department</label>
                            <select id="regDept"
                                style="width:100%; padding:10px; border:1px solid #ddd; border-radius:8px;">
                                <option>Computer Science & Engineering</option>
                                <option>Business Administration</option>
                                <option>Electrical Engineering</option>
                                <option>Law</option>
                                <option>Pharmacy</option>
                            </select>
                        </div>
                        <div id="studentExtraFields">
                            <label style="display:block; font-size:0.8rem; color:#888;">Current CGPA</label>
                            <input type="number" id="regCGPA" step="0.01" min="0" max="4"
                                style="width:100%; padding:10px; border:1px solid #ddd; border-radius:8px;"
                                placeholder="e.g. 3.85">
                        </div>
                        <div id="facultyExtraFields" style="display:none;">
                            <label style="display:block; font-size:0.8rem; color:#888;">Designation</label>
                            <select id="regDesignation"
                                style="width:100%; padding:10px; border:1px solid #ddd; border-radius:8px;">
                                <option>Professor</option>
                                <option>Associate Professor</option>
                                <option>Assistant Professor</option>
                                <option>Lecturer</option>
                            </select>
                        </div>
                    </div>
                    <div style="display:flex; justify-content:flex-end; gap:10px; margin-top:20px;">
                        <button type="button" onclick="closeModal()"
                            style="width:auto; background:#eee; color:#333; padding:10px 20px; box-shadow:none; border-radius:8px; border:none; cursor:pointer;">Cancel</button>
                        <button type="submit"
                            style="width:auto; background:var(--admin-blue); padding:10px 20px; border-radius:8px; border:none; color:#fff; cursor:pointer; font-weight:600;">Register
                            User</button>
                    </div>
                </form>
            </div>
        </div>

        <script>
            // SPA Routing Logic
            const tabBtns = document.querySelectorAll(".sub-nav-item");
            const tabPanes = document.querySelectorAll(".tab-pane");

            tabBtns.forEach(btn => {
                btn.addEventListener("click", () => {
                    tabBtns.forEach(b => b.classList.remove("active"));
                    tabPanes.forEach(p => p.style.display = "none");
                    btn.classList.add("active");
                    const target = document.getElementById("tab-" + btn.dataset.tab);
                    if (target) target.style.display = "block";
                });
            });

            // Modal Logic
            const openModal = () => document.getElementById('registerModal').style.display = 'flex';
            const closeModal = () => document.getElementById('registerModal').style.display = 'none';

            document.querySelectorAll('.btn-add-new').forEach(btn => btn.addEventListener('click', openModal));

            // Activity Logging
            function logActivity(text, color = 'green') {
                const list = document.querySelector('.activity-list');
                const item = document.createElement('div');
                item.className = 'activity-item';
                item.innerHTML = `
                <div class="dot" style="background:var(--admin-${color});"></div>
                <div class="act-details">
                    <h5>${text}</h5>
                    <p>Just now</p>
                </div>
                <span class="tag-success" style="margin-left: auto;">new</span>
            `;
                list.prepend(item);
            }

            function renderLogs() {
                // Placeholder for real log retrieval
            }

            // Initialize DB with seed data if empty
            function seedDatabase() {
                if (!localStorage.getItem('uni_users_db')) {
                    const seedData = [
                        { id: 'ST2024001', name: 'John Doe', role: 'student', dept: 'Computer Science & Engineering', cgpa: '3.85', password: 'pass123', email: 'john@example.com' },
                        { id: 'ST2024045', name: 'Alvi Hasan', role: 'student', dept: 'Computer Science & Engineering', cgpa: '3.75', password: 'pass123', email: 'alvi@example.com' },
                        { id: 'ZPRN101556', name: 'Shivraj kokare', role: 'student', dept: 'Computer Science & Engineering', cgpa: '3.90', password: 'pass123', email: 'shiv@example.com' },
                        { id: 'FC2024001', name: 'Dr. Sarah Ahmed', role: 'faculty', dept: 'Computer Science & Engineering', designation: 'Associate Professor', password: 'pass123', email: 'sarah@example.com' }
                    ];
                    localStorage.setItem('uni_users_db', JSON.stringify(seedData));
                }
            }
            seedDatabase();

            // Role field toggle
            document.getElementById('regRole').addEventListener('change', function () {
                const isStudent = this.value === 'student';
                document.getElementById('studentExtraFields').style.display = isStudent ? 'block' : 'none';
                document.getElementById('facultyExtraFields').style.display = isStudent ? 'none' : 'block';
            });

            // Simulated Database Logic
            document.getElementById('regForm').addEventListener('submit', (e) => {
                e.preventDefault();
                const role = document.getElementById('regRole').value;
                const newUser = {
                    role: role,
                    name: document.getElementById('regName').value,
                    id: document.getElementById('regID').value,
                    email: document.getElementById('regEmail').value,
                    dept: document.getElementById('regDept').value,
                    password: document.getElementById('regPass').value,
                    cgpa: role === 'student' ? document.getElementById('regCGPA').value : null,
                    designation: role === 'faculty' ? document.getElementById('regDesignation').value : null,
                    phone: document.getElementById('regPhone').value,
                    gender: document.getElementById('regGender').value,
                    address: document.getElementById('regAddress').value
                };

                const db = JSON.parse(localStorage.getItem('uni_users_db') || '[]');
                db.push(newUser);
                localStorage.setItem('uni_users_db', JSON.stringify(db));

                logActivity(`New ${role} registered: ${newUser.name}`, role === 'student' ? 'blue' : 'orange');
                closeModal();
                renderNewUsers();
                alert('User Registered Successfully in Simulated Database!');
            });

            // Function to render EVERYTHING from simulated DB
            function renderNewUsers() {
                const db = JSON.parse(localStorage.getItem('uni_users_db') || '[]');
                const studentTable = document.getElementById('full-students-table');
                const facultyTable = document.getElementById('full-faculty-table');
                const sSearch = document.getElementById('studentSearch')?.value.toLowerCase() || '';
                const fSearch = document.getElementById('facultySearch')?.value.toLowerCase() || '';

                // 1. Update Student Table
                if (studentTable) {
                    const students = db.filter(u => u.role === 'student' && (u.name.toLowerCase().includes(sSearch) || u.id.toLowerCase().includes(sSearch)));
                    studentTable.innerHTML = '';
                    students.forEach(s => {
                        studentTable.innerHTML += `
                        <tr style="border-bottom:1px solid #eee;">
                            <td style="padding:12px; font-weight:600;">${s.id}</td>
                            <td style="padding:12px;">${s.name}</td>
                            <td style="padding:12px;">${s.dept}</td>
                            <td style="padding:12px;"><span style="color:var(--admin-green); font-weight:600;">${s.cgpa || '0.00'}</span></td>
                            <td style="padding:12px; text-align:right;">
                                <button onclick="deleteUser('${s.id}')" style="background:none; border:none; color:#ff4757; cursor:pointer;"><i class="fas fa-trash-alt"></i></button>
                            </td>
                        </tr>
                    `;
                    });
                }

                // 2. Update Faculty Table
                if (facultyTable) {
                    const faculty = db.filter(u => u.role === 'faculty' && (u.name.toLowerCase().includes(fSearch) || u.id.toLowerCase().includes(fSearch)));
                    facultyTable.innerHTML = '';
                    faculty.forEach(f => {
                        facultyTable.innerHTML += `
                        <tr style="border-bottom:1px solid #eee;">
                            <td style="padding:12px; font-weight:600;">${f.id}</td>
                            <td style="padding:12px;">${f.name}</td>
                            <td style="padding:12px;">${f.dept}</td>
                            <td style="padding:12px;"><span style="color:var(--admin-blue); font-weight:600;">${f.designation || 'Faculty'}</span></td>
                            <td style="padding:12px; text-align:right;">
                                <button onclick="deleteUser('${f.id}')" style="background:none; border:none; color:#ff4757; cursor:pointer;"><i class="fas fa-trash-alt"></i></button>
                            </td>
                        </tr>
                    `;
                    });
                }

                // 3. Update Stats Counters (PURE REAL-TIME DATA)
                const studentsCount = db.filter(u => u.role === 'student').length;
                const facultyCount = db.filter(u => u.role === 'faculty').length;
                const deptsCount = new Set(db.map(u => u.dept)).size;

                document.querySelectorAll('.ov-stat-card, .ov-stat-info').forEach(card => {
                    const label = card.querySelector('label');
                    const h3 = card.querySelector('h3');
                    if (!label || !h3) return;

                    const text = label.innerText.trim();
                    if (text === 'Total Students') h3.innerText = studentsCount;
                    else if (text === 'Total Faculty') h3.innerText = facultyCount;
                    else if (text === 'Departments') h3.innerText = deptsCount || 5;
                    else if (text === 'New This Semester') h3.innerText = studentsCount;
                    else if (text === 'Graduates This Year') h3.innerText = '0';
                    else if (text === 'Professors') h3.innerText = db.filter(u => u.designation === 'Professor').length;
                    else if (text === 'Associate Prof.') h3.innerText = db.filter(u => u.designation === 'Associate Professor').length;
                    else if (text === 'Assistant Prof.') h3.innerText = db.filter(u => u.designation === 'Assistant Professor').length;
                });

                // 4. Update Overview Activity Dot (optional check)
                renderLogs();
            }

            // Search listeners
            document.addEventListener('input', (e) => {
                if (e.target.id === 'studentSearch' || e.target.id === 'facultySearch') {
                    renderNewUsers();
                }
            });

            // Initial render
            renderNewUsers();

            function deleteUser(id) {
                if (confirm('Are you sure you want to delete this user permanently?')) {
                    let db = JSON.parse(localStorage.getItem('uni_users_db') || '[]');
                    db = db.filter(u => u.id !== id);
                    localStorage.setItem('uni_users_db', JSON.stringify(db));
                    logActivity(`Deleted user: ${id}`, 'orange');
                    renderNewUsers();
                }
            }

            // Logout
            document.querySelector(".logout-btn").addEventListener("click", () => {
                if (confirm("Logout from Admin Portal?")) window.location.href = "index.jsp";
            });

            // Theme Toggle
            const themeBtn = document.querySelector(".theme-toggle");
            themeBtn.addEventListener("click", () => {
                document.body.classList.toggle("dark-mode");
                themeBtn.innerHTML = document.body.classList.contains("dark-mode") ? '<i class="fas fa-sun"></i>' : '<i class="fas fa-moon"></i>';
            });
        </script>
    </body>

    </html>