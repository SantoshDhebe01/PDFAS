<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Portal Login</title>
        <!-- Google Fonts -->
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
            rel="stylesheet">
        <!-- Font Awesome for Icons -->
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
        <link rel="stylesheet" href="css/style.css">
    </head>

    <body>

        <!-- Background Shapes -->
        <div class="shape"></div>
        <div class="shape"></div>

        <div class="login-container">
            <!-- New Colored Header Section -->
            <div class="login-header">
                <h2>Login to Portal</h2>
                <p>Choose your role to continue</p>
            </div>

            <div class="login-body">
                <!-- Role Switcher -->
                <div class="role-switch">
                    <input type="radio" id="role-admin" name="role" checked>
                    <label for="role-admin" class="role-option"><i class="fas fa-user-shield"></i> Admin</label>

                    <input type="radio" id="role-faculty" name="role">
                    <label for="role-faculty" class="role-option"><i class="fas fa-chalkboard-teacher"></i>
                        Faculty</label>

                    <input type="radio" id="role-student" name="role">
                    <label for="role-student" class="role-option"><i class="fas fa-user-graduate"></i> Student</label>

                    <div class="slider"></div>
                </div>

                <form action="#" method="POST">

                    <div class="input-label">Admin ID</div>
                    <div class="input-group">
                        <input type="text" id="username" placeholder="Enter your ID" required>
                    </div>

                    <div class="input-label">Password</div>
                    <div class="input-group">
                        <input type="password" id="password" placeholder="Enter your password" required>
                        <i class="fas fa-eye show-pass"></i>
                    </div>

                    <button type="submit" class="btn-login">Login as Admin</button>

                    <div class="links">
                        <span>Forgot your password? <a href="#">Reset here</a></span>
                    </div>
                </form>

                <div class="footer-help">
                    Need help? <a href="#">Contact IT Support</a>
                </div>
            </div>
        </div>

        <script>
            // Dynamic Role UI Updates
            const roleInputs = document.querySelectorAll('input[name="role"]');
            const loginBtn = document.querySelector('.btn-login');
            const idLabel = document.querySelector('.input-label');

            roleInputs.forEach(input => {
                input.addEventListener('change', function () {
                    if (this.id === 'role-admin') {
                        loginBtn.innerText = 'Login as Admin';
                        idLabel.innerText = 'Admin ID';
                    } else if (this.id === 'role-faculty') {
                        loginBtn.innerText = 'Login as Faculty';
                        idLabel.innerText = 'Faculty ID';
                    } else {
                        loginBtn.innerText = 'Login as Student';
                        idLabel.innerText = 'Student ID';
                    }
                });
            });

            document.querySelector('form').addEventListener('submit', function (e) {
                e.preventDefault();
                const role = document.querySelector('input[name="role"]:checked').id;
                const username = document.getElementById('username').value;
                const password = document.getElementById('password').value;

                let userMatch = null;

                // 1. Check Hardcoded Users
                if (role === 'role-student') {
                    if (username === 'student123' && password === 'pass123') userMatch = { name: 'Alvi Hasan', id: 'student123', role: 'student' };
                    else if (username === 'ZPRN101556' && password === 'pass123') userMatch = { name: 'Shivraj kokare', id: 'ZPRN101556', role: 'student' };
                } else if (role === 'role-faculty') {
                    if (username === 'faculty123' && password === 'pass123') userMatch = { name: 'Dr. Sarah Ahmed', id: 'faculty123', role: 'faculty' };
                } else if (role === 'role-admin') {
                    if (username === 'admin123' && password === 'pass123') userMatch = { name: 'System Admin', id: 'admin123', role: 'admin' };
                }

                // 2. Check Simulated Database (Registration via Admin)
                if (!userMatch) {
                    const db = JSON.parse(localStorage.getItem('uni_users_db') || '[]');
                    const dbUser = db.find(u => u.id === username && u.password === password && ('role-' + u.role) === role);
                    if (dbUser) userMatch = { name: dbUser.name, id: dbUser.id, role: dbUser.role };
                }

                if (userMatch) {
                    localStorage.setItem('currentUser', JSON.stringify(userMatch));
                    alert('Login Successful! Welcome, ' + userMatch.name + '.');
                    window.location.href = userMatch.role + '_dashboard.jsp';
                } else {
                    alert('Invalid Credentials for selected role!');
                }
            });
        </script>
    </body>

    </html>