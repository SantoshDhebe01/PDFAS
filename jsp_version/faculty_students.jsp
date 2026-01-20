<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Faculty Portal | Students</title>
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

            .management-toolbar {
                background: #fff;
                padding: 20px;
                border-radius: 12px;
                border: 1px solid #eee;
                margin-bottom: 30px;
                display: flex;
                gap: 15px;
                align-items: center;
            }

            .btn-tool {
                background: #fff;
                border: 1px solid #ddd;
                padding: 10px 20px;
                border-radius: 8px;
                cursor: pointer;
                font-size: 0.9rem;
                color: #555;
                transition: 0.3s;
            }

            .btn-tool:hover {
                background: #f8f9fa;
                border-color: #ccc;
            }

            .btn-tool.active {
                background: #d53369;
                color: #fff;
                border-color: #d53369;
            }

            .btn-add-new {
                background: #d53369;
                color: #fff;
                border: none;
                padding: 10px 20px;
                border-radius: 8px;
                cursor: pointer;
                font-size: 0.9rem;
                display: flex;
                align-items: center;
                gap: 8px;
                transition: background 0.3s ease;
            }

            .btn-add-new:hover {
                background: #c02b5e;
            }

            /* Table Styles */
            .table-container {
                background: #fff;
                border-radius: 12px;
                border: 1px solid #eee;
                overflow: hidden;
            }

            table {
                width: 100%;
                border-collapse: collapse;
            }

            thead {
                background: #f8f9fa;
                border-bottom: 1px solid #eee;
            }

            th,
            td {
                padding: 15px;
                text-align: left;
            }

            th {
                font-weight: 600;
                color: #555;
            }

            tr {
                border-bottom: 1px solid #eee;
            }
        </style>
    </head>

    <body class="dashboard-body">

        <nav class="top-nav">
            <div class="nav-brand">
                <div class="brand-logo"><img src="https://via.placeholder.com/40" style="border-radius: 50%;"></div>
                <div class="brand-text">
                    <h3>NORTHERN UNIVERSITY</h3><span>Faculty Portal</span>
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
                    <div class="detail-item"><label>Department</label>
                        <p>Computer Science & Engineering</p>
                    </div>
                    <div class="detail-item"><label>Experience</label>
                        <p>8 years</p>
                    </div>
                    <div class="mini-stats">
                        <div class="mini-stat-item">
                            <h4>4</h4><span>Courses</span>
                        </div>
                        <div class="mini-stat-item">
                            <h4>120</h4><span>Students</span>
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
                <div class="content-tabs">
                    <a href="faculty_dashboard.jsp" class="tab">Overview</a>
                    <a href="faculty_courses.jsp" class="tab">Courses</a>
                    <a href="faculty_students.jsp" class="tab active">Students</a>
                    <a href="faculty_schedule.jsp" class="tab">Schedule</a>
                </div>

                <!-- Header -->
                <div class="page-header">
                    <h2 class="page-title">Student Management</h2>
                </div>

                <!-- Toolbar -->
                <div class="management-toolbar">
                    <button class="btn-tool active" data-view="view-list" onclick="switchView('view-list')">View All
                        Students</button>
                    <button class="btn-tool" data-view="view-attendance" onclick="switchView('view-attendance')">Mark
                        Attendance</button>
                    <button class="btn-tool" data-view="view-notification"
                        onclick="switchView('view-notification')">Send
                        Notifications</button>
                </div>

                <!-- View: Student List -->
                <div id="view-list" class="view-section">
                    <div class="filter-bar" style="margin-bottom: 20px;">
                        <select class="form-select"
                            style="padding: 10px; border-radius: 8px; border: 1px solid #ddd; min-width: 200px;">
                            <option>Select Course: CSE401</option>
                            <option>Select Course: CSE301</option>
                        </select>
                    </div>

                    <div class="table-container">
                        <table>
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Student Name</th>
                                    <th>Department</th>
                                    <th>CGPA</th>
                                    <th>Attendance</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody id="student-table-body">
                                <!-- Dynamically populated by JavaScript -->
                            </tbody>
                        </table>
                    </div>
                </div>

                <!-- View: Attendance -->
                <div id="view-attendance" class="view-section" style="display: none;">
                    <div class="filter-bar"
                        style="margin-bottom: 20px; display: flex; justify-content: space-between; align-items: center;">
                        <div style="display: flex; gap: 15px;">
                            <input type="date" class="form-input" value="2024-03-12"
                                style="padding: 10px; border-radius: 8px; border: 1px solid #ddd;">
                            <select class="form-select"
                                style="padding: 10px; border-radius: 8px; border: 1px solid #ddd;">
                                <option>CSE401 - Software Engineering</option>
                            </select>
                        </div>
                        <button class="btn-add-new" onclick="saveAttendance()"><i class="fas fa-save"></i> Save
                            Attendance</button>
                    </div>

                    <div class="table-container">
                        <table>
                            <thead>
                                <tr>
                                    <th>Student</th>
                                    <th style="text-align: center;">Status</th>
                                    <th>Remarks</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td>John Doe (ST2024001)</td>
                                    <td style="text-align: center;">
                                        <label style="margin-right: 15px;"><input type="radio" name="att_1" checked>
                                            Present</label>
                                        <label><input type="radio" name="att_1"> Absent</label>
                                    </td>
                                    <td><input type="text" placeholder="Optional"
                                            style="padding: 5px; border: 1px solid #eee; border-radius: 4px;"></td>
                                </tr>
                                <tr>
                                    <td>Alvi Emon (ST2024045)</td>
                                    <td style="text-align: center;">
                                        <label style="margin-right: 15px;"><input type="radio" name="att_2" checked>
                                            Present</label>
                                        <label><input type="radio" name="att_2"> Absent</label>
                                    </td>
                                    <td><input type="text" placeholder="Optional"
                                            style="padding: 5px; border: 1px solid #eee; border-radius: 4px;"></td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>

                <!-- View: Notifications -->
                <div id="view-notification" class="view-section" style="display: none;">
                    <div
                        style="background: #fff; padding: 30px; border-radius: 12px; border: 1px solid #eee; max-width: 600px; margin: 0 auto;">
                        <h3 style="margin-top: 0; margin-bottom: 20px;">Send Notification</h3>
                        <div class="form-group" style="margin-bottom: 15px;">
                            <label style="display: block; margin-bottom: 5px; font-weight: 500;">Recipient</label>
                            <select style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 8px;">
                                <option>All Students (CSE401)</option>
                                <option>Select Individual...</option>
                            </select>
                        </div>
                        <div class="form-group" style="margin-bottom: 15px;">
                            <label style="display: block; margin-bottom: 5px; font-weight: 500;">Subject</label>
                            <input type="text" placeholder="e.g., Class Cancelled"
                                style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 8px;">
                        </div>
                        <div class="form-group" style="margin-bottom: 20px;">
                            <label style="display: block; margin-bottom: 5px; font-weight: 500;">Message</label>
                            <textarea rows="5" placeholder="Type your message here..."
                                style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 8px;"></textarea>
                        </div>
                        <button class="btn-add-new" style="width: 100%; justify-content: center;"
                            onclick="sendNotification()">Send Message</button>
                    </div>
                </div>

            </main>
        </div>

        <!-- Hidden Context Modal for Editing -->
        <div id="addStudentModal"
            style="display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: rgba(0,0,0,0.5); align-items: center; justify-content: center; z-index: 1000;">
            <div
                style="background: #fff; padding: 30px; border-radius: 12px; width: 500px; max-height: 90vh; overflow-y: auto;">
                <h3 style="margin-top: 0; margin-bottom: 20px;">Edit Student</h3>

                <div class="form-group" style="margin-bottom: 12px;">
                    <label style="display: block; font-size: 0.85rem; color: #666; margin-bottom: 5px;">Full
                        Name</label>
                    <input type="text" id="newStudentName" placeholder="e.g. Shivraj Kokare"
                        style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 8px;">
                </div>

                <div class="form-group" style="margin-bottom: 12px;">
                    <label style="display: block; font-size: 0.85rem; color: #666; margin-bottom: 5px;">Student
                        ID</label>
                    <input type="text" id="newStudentId" readonly
                        style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 8px; background: #f8f9fa; cursor: not-allowed;">
                </div>

                <div class="form-group" style="margin-bottom: 12px;">
                    <label
                        style="display: block; font-size: 0.85rem; color: #666; margin-bottom: 5px;">Department</label>
                    <select id="newStudentDept"
                        style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 8px;">
                        <option>Computer Science & Engineering</option>
                        <option>Electrical Engineering</option>
                        <option>Information Technology</option>
                    </select>
                </div>

                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 12px; margin-bottom: 20px;">
                    <div class="form-group">
                        <label style="display: block; font-size: 0.85rem; color: #666; margin-bottom: 5px;">Current
                            CGPA</label>
                        <input type="number" id="newStudentCGPA" step="0.01" placeholder="0.00"
                            style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 8px;">
                    </div>
                    <div class="form-group">
                        <label style="display: block; font-size: 0.85rem; color: #666; margin-bottom: 5px;">Attendance
                            %</label>
                        <input type="number" id="newStudentAttendance" placeholder="0"
                            style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 8px;">
                    </div>
                </div>

                <div style="display: flex; gap: 10px; margin-top: 10px;">
                    <button id="modalSubmitBtn" onclick="saveEdit()"
                        style="flex: 1; background: #d53369; color: #fff; border: none; padding: 12px; border-radius: 8px; cursor: pointer; font-weight: 500;">Save
                        Changes</button>
                    <button onclick="closeModal()"
                        style="flex: 1; background: #eee; color: #333; border: none; padding: 12px; border-radius: 8px; cursor: pointer; font-weight: 500;">Cancel</button>
                </div>
            </div>
        </div>

        <!-- Scripts -->
        <script>
            // Data Persistence Logic
            const STORAGE_KEY = 'university_students';
            let students = [];

            function initStudentData() {
                const adminDb = JSON.parse(localStorage.getItem('uni_users_db') || '[]');
                students = adminDb.filter(u => u.role === 'student').map(s => ({
                    id: s.id,
                    name: s.name,
                    dept: s.dept || 'CSE',
                    cgpa: s.cgpa || '0.00',
                    attendance: s.attendance || (Math.floor(Math.random() * 20) + 80).toString() // Simulated attendance
                }));

                renderStudents();
            }

            function saveToStorage() {
                // In a real JSP app, this would be a server-side DB call. 
                // Here we just update the simulated DB in localStorage for consistency.
                const adminDb = JSON.parse(localStorage.getItem('uni_users_db') || '[]');
                students.forEach(s => {
                    const idx = adminDb.findIndex(u => u.id === s.id);
                    if (idx !== -1) {
                        adminDb[idx].name = s.name;
                        adminDb[idx].dept = s.dept;
                        adminDb[idx].cgpa = s.cgpa;
                        adminDb[idx].attendance = s.attendance;
                    }
                });
                localStorage.setItem('uni_users_db', JSON.stringify(adminDb));
            }

            function renderStudents() {
                const tbody = document.getElementById('student-table-body');
                tbody.innerHTML = '';
                students.forEach((student, index) => {
                    const initials = student.name.split(' ').map(n => n[0]).join('').substring(0, 2).toUpperCase();
                    const row = `
                    <tr>
                        <td>${student.id}</td>
                        <td>
                             <div style="display: flex; align-items: center; gap: 10px;">
                                <div style="width: 32px; height: 32px; background: #e3f2fd; color: #1976d2; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-size: 0.8rem; font-weight: 600;">
                                    ${initials}
                                </div>
                                ${student.name}
                            </div>
                        </td>
                        <td>${student.dept}</td>
                        <td>${student.cgpa}</td>
                        <td>${student.attendance}%</td>
                        <td>
                            <button onclick="openEditModalByIndex(${index})" style="border: none; background: none; color: #666; cursor: pointer;"><i class="fas fa-edit"></i></button>
                            <button onclick="deleteStudent(${index})" style="border: none; background: none; color: #ff4757; cursor: pointer; margin-left: 10px;"><i class="fas fa-trash"></i></button>
                        </td>
                    </tr>`;
                    tbody.insertAdjacentHTML('beforeend', row);
                });
            }

            // View Switching & UI Logic
            function switchView(viewId) {
                document.querySelectorAll('.view-section').forEach(el => el.style.display = 'none');
                document.getElementById(viewId).style.display = 'block';
                document.querySelectorAll('.btn-tool').forEach(btn => btn.classList.remove('active'));
                document.querySelector(`button[data-view="${viewId}"]`).classList.add('active');
            }

            // Modal & CRUD Logic
            let editIndex = null;
            const modal = document.getElementById('addStudentModal');
            const modalTitle = document.querySelector('#addStudentModal h3');

            function closeModal() { modal.style.display = 'none'; }

            function deleteStudent(index) {
                if (confirm("Are you sure you want to delete this student?")) {
                    students.splice(index, 1);
                    saveToStorage();
                    renderStudents();
                }
            }

            function openEditModalByIndex(index) {
                editIndex = index;
                const student = students[index];

                modalTitle.innerText = "Edit Student";
                modalSubmitBtn.innerText = "Save Changes";
                modalSubmitBtn.onclick = saveEdit;

                // Fill fields
                document.getElementById('newStudentId').value = student.id;
                document.getElementById('newStudentName').value = student.name;
                document.getElementById('newStudentDept').value = student.dept === 'CSE' ? 'Computer Science & Engineering' : student.dept;
                document.getElementById('newStudentCGPA').value = student.cgpa;
                document.getElementById('newStudentAttendance').value = student.attendance;

                modal.style.display = 'flex';
            }

            function saveEdit() {
                const name = document.getElementById('newStudentName').value;
                const deptFull = document.getElementById('newStudentDept').value;
                const dept = deptFull.split(' ')[0];
                const cgpa = document.getElementById('newStudentCGPA').value || '0.00';
                const att = document.getElementById('newStudentAttendance').value || '0';

                if (name && editIndex !== null) {
                    students[editIndex].name = name;
                    students[editIndex].dept = dept;
                    students[editIndex].cgpa = cgpa;
                    students[editIndex].attendance = att;
                    saveToStorage();
                    renderStudents();
                    closeModal();
                    alert('Student Updated Successfully!');
                }
            }

            // Initialize on Load
            document.addEventListener('DOMContentLoaded', () => {
                initStudentData();

                // Sync current user profile
                const currentUser = JSON.parse(localStorage.getItem('currentUser'));
                if (currentUser) {
                    document.querySelectorAll('.nav-profile strong, .profile-header h3').forEach(el => el.innerText = currentUser.name);
                    document.querySelectorAll('.student-id').forEach(el => el.innerText = currentUser.id);
                    document.querySelectorAll('.faculty-profile-img').forEach(el => {
                        el.innerText = currentUser.name.split(' ').map(n => n[0]).join('').toUpperCase();
                    });
                }
            });

            // Simulations
            function saveAttendance() {
                const btn = document.querySelector('button[onclick="saveAttendance()"]');
                const original = btn.innerHTML;
                btn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Saving...';
                setTimeout(() => { alert('Attendance Saved Successfully for ' + new Date().toLocaleDateString()); btn.innerHTML = original; }, 1000);
            }

            function sendNotification() {
                const btn = document.querySelector('button[onclick="sendNotification()"]');
                btn.innerHTML = 'Sending...';
                setTimeout(() => { alert('Notification Sent to ' + students.length + ' Students!'); btn.innerHTML = 'Send Message'; document.querySelector('textarea').value = ''; }, 1000);
            }

            // Global Scripts (Theme/Logout)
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
                    localStorage.removeItem("currentUser");
                    alert("Logout Successful! See you soon.");
                    window.location.href = "index.jsp";
                }
            });
            document.querySelector(".notification-bell").addEventListener("click", () => alert("No new notifications!"));

            // Quick Action Listeners
            document.querySelectorAll(".qa-assignment").forEach(btn => btn.addEventListener("click", () => alert("Opening Assignment Creator...")));
            document.querySelectorAll(".qa-notice").forEach(btn => btn.addEventListener("click", () => alert("Opening Notice Board...")));
            document.querySelectorAll(".qa-analytics").forEach(btn => btn.addEventListener("click", () => alert("Generating Analytics Report...")));
        </script>
    </body>

    </html>