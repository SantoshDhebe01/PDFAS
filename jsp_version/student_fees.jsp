<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Student Portal | Fees</title>
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
            rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
        <link rel="stylesheet" href="css/style.css">
        <style>
            /* Specific Styles for Fees */
            .fee-item {
                background: #fff;
                border-radius: 12px;
                padding: 20px;
                margin-bottom: 15px;
                border: 1px solid #eee;
                display: flex;
                justify-content: space-between;
                align-items: center;
            }

            .fee-info h4 {
                margin: 0 0 5px 0;
                color: #333;
                font-size: 1rem;
            }

            .fee-info span {
                font-size: 0.85rem;
                color: #888;
            }

            .fee-actions {
                display: flex;
                align-items: center;
                gap: 15px;
            }

            .fee-amount {
                font-weight: 700;
                font-size: 1.1rem;
                color: #333;
            }

            .status-tag {
                padding: 5px 12px;
                border-radius: 5px;
                font-size: 0.8rem;
                font-weight: 600;
            }

            .status-tag.paid {
                background: #e8f5e9;
                color: #2ecc71;
            }

            .status-tag.pending {
                background: #ffebee;
                color: #ff4757;
            }

            .btn-pay {
                background: linear-gradient(to right, var(--primary), var(--secondary));
                color: #fff;
                border: none;
                padding: 8px 15px;
                border-radius: 8px;
                /* Standard button look for internal actions */
                cursor: pointer;
                font-size: 0.9rem;
                transition: 0.3s;
                text-decoration: none;
            }

            .btn-pay:hover {
                box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            }

            /* Payment Modal */
            #paymentModal {
                display: none;
                position: fixed;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                background: rgba(0, 0, 0, 0.6);
                backdrop-filter: blur(5px);
                z-index: 2000;
                align-items: center;
                justify-content: center;
            }

            .modal-content {
                background: #fff;
                padding: 30px;
                border-radius: 15px;
                width: 400px;
                box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);
            }

            .payment-methods {
                display: flex;
                gap: 10px;
                margin: 20px 0;
            }

            .method-card {
                flex: 1;
                padding: 10px;
                border: 1px solid #eee;
                border-radius: 8px;
                text-align: center;
                cursor: pointer;
                font-size: 0.8rem;
                transition: 0.3s;
            }

            .method-card.active {
                border-color: var(--primary);
                background: #f0f4ff;
                color: var(--primary);
            }

            .processing-overlay {
                display: none;
                position: absolute;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                background: rgba(255, 255, 255, 0.9);
                border-radius: 15px;
                flex-direction: column;
                align-items: center;
                justify-content: center;
                z-index: 10;
            }

            .spinner {
                width: 40px;
                height: 40px;
                border: 4px solid #f3f3f3;
                border-top: 4px solid var(--primary);
                border-radius: 50%;
                animation: spin 1s linear infinite;
            }

            @keyframes spin {
                0% {
                    transform: rotate(0deg);
                }

                100% {
                    transform: rotate(360deg);
                }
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
                    <a href="student_fees.jsp" class="tab active">Fees</a>
                    <a href="student_notices.jsp" class="tab">Notices</a>
                    <a href="student_courses.jsp" class="tab">Courses</a>
                    <a href="student_schedule.jsp" class="tab">Schedule</a>
                    <a href="student_profile.jsp" class="tab">Profile</a>
                </div>

                <!-- Fees Content -->
                <div class="content-section">
                    <h4 class="section-title"><i class="fas fa-wallet"></i> Fee Management</h4>

                    <div class="fee-list">
                        <div class="fee-item">
                            <div class="fee-info">
                                <h4>Semester Fee</h4>
                                <span>Due: Jan 15, 2024</span>
                            </div>
                            <div class="fee-actions">
                                <span class="fee-amount">৳45,000</span>
                                <span class="status-tag paid">Paid</span>
                            </div>
                        </div>

                        <div class="fee-item">
                            <div class="fee-info">
                                <h4>Exam Fee</h4>
                                <span>Due: Mar 1, 2024</span>
                            </div>
                            <div class="fee-actions">
                                <span class="fee-amount">৳5,000</span>
                                <span class="status-tag pending">Pending</span>
                                <button class="btn-pay" onclick="openPayment('Exam Fee', '৳5,000', this)">Pay
                                    Now</button>
                            </div>
                        </div>

                        <div class="fee-item">
                            <div class="fee-info">
                                <h4>Library Fee</h4>
                                <span>Due: Feb 1, 2024</span>
                            </div>
                            <div class="fee-actions">
                                <span class="fee-amount">৳2,000</span>
                                <span class="status-tag paid">Paid</span>
                            </div>
                        </div>

                        <div class="fee-item">
                            <div class="fee-info">
                                <h4>Lab Fee</h4>
                                <span>Due: Mar 15, 2024</span>
                            </div>
                            <div class="fee-actions">
                                <span class="fee-amount">৳8,000</span>
                                <span class="status-tag pending">Pending</span>
                                <button class="btn-pay" onclick="openPayment('Lab Fee', '৳8,000', this)">Pay
                                    Now</button>
                            </div>
                        </div>

                    </div>
                </div>
            </main>
        </div>

        <!-- Payment Modal -->
        <div id="paymentModal">
            <div class="modal-content" style="position: relative;">
                <div class="processing-overlay" id="processingOverlay">
                    <div class="spinner"></div>
                    <p style="margin-top: 15px; font-weight: 500;">Processing Payment...</p>
                </div>
                <h3 style="margin: 0;">Secure Payment</h3>
                <p style="color: #666; font-size: 0.9rem; margin: 10px 0 20px;">Paying: <strong
                        id="payItem">Fee</strong>
                    (<strong id="payAmount">0</strong>)</p>

                <label style="font-size: 0.8rem; font-weight: 600; color: #888;">SELECT METHOD</label>
                <div class="payment-methods">
                    <div class="method-card active"><i class="fas fa-credit-card"></i><br>Card</div>
                    <div class="method-card"><i class="fas fa-mobile-alt"></i><br>Bkash</div>
                    <div class="method-card"><i class="fas fa-university"></i><br>Net Banking</div>
                </div>

                <input type="text" placeholder="Card Number"
                    style="width: 100%; padding: 12px; margin-bottom: 10px; border: 1px solid #ddd; border-radius: 8px;">
                <div style="display: flex; gap: 10px; margin-bottom: 20px;">
                    <input type="text" placeholder="MM/YY"
                        style="flex: 1; padding: 12px; border: 1px solid #ddd; border-radius: 8px;">
                    <input type="text" placeholder="CVV"
                        style="flex: 1; padding: 12px; border: 1px solid #ddd; border-radius: 8px;">
                </div>

                <button onclick="simulatePayment()"
                    style="width: 100%; padding: 12px; background: #2ecc71; color: white; border: none; border-radius: 8px; font-weight: 600; cursor: pointer;">Confirm
                    Payment</button>
                <button onclick="closePayment()"
                    style="width: 100%; padding: 10px; background: none; border: none; color: #888; font-size: 0.9rem; margin-top: 10px; cursor: pointer;">Cancel</button>
            </div>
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

            // Payment Simulation Logic
            let activeFeeRow = null;
            function openPayment(item, amount, btn) {
                activeFeeRow = btn.closest('.fee-actions');
                document.getElementById('payItem').innerText = item;
                document.getElementById('payAmount').innerText = amount;
                document.getElementById('paymentModal').style.display = 'flex';
            }

            function closePayment() {
                document.getElementById('paymentModal').style.display = 'none';
                document.getElementById('processingOverlay').style.display = 'none';
            }

            function simulatePayment() {
                const overlay = document.getElementById('processingOverlay');
                overlay.style.display = 'flex';

                setTimeout(() => {
                    overlay.innerHTML = '<i class="fas fa-check-circle" style="font-size: 3rem; color: #2ecc71;"></i><p style="margin-top: 15px; font-weight: 600;">Payment Successful!</p>';

                    setTimeout(() => {
                        if (activeFeeRow) {
                            const tag = activeFeeRow.querySelector('.status-tag');
                            tag.className = 'status-tag paid';
                            tag.innerText = 'Paid';
                            activeFeeRow.querySelector('.btn-pay').remove();
                        }
                        closePayment();
                        alert("Receipt generated and sent to your university email.");
                    }, 1500);
                }, 2000);
            }
        </script>
    </body>

    </html>