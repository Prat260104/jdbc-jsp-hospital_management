<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Patient Registration - Hospital Management System</title>
        <link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">
        <style>
            body {
                background: linear-gradient(135deg, hsl(210, 85%, 55%), hsl(160, 70%, 50%));
                min-height: 100vh;
                padding: var(--spacing-xl) var(--spacing-md);
            }

            .register-container {
                max-width: 700px;
                margin: 0 auto;
            }

            .register-card {
                background: rgba(255, 255, 255, 0.95);
                backdrop-filter: blur(10px);
                border-radius: var(--radius-xl);
                padding: var(--spacing-xl);
                box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            }

            .register-header {
                text-align: center;
                margin-bottom: var(--spacing-xl);
            }

            .register-logo {
                font-size: 2.5rem;
                font-weight: 700;
                background: linear-gradient(135deg, hsl(210, 85%, 55%), hsl(160, 70%, 50%));
                -webkit-background-clip: text;
                -webkit-text-fill-color: transparent;
                background-clip: text;
                margin-bottom: var(--spacing-sm);
            }

            .form-row {
                display: grid;
                grid-template-columns: 1fr 1fr;
                gap: var(--spacing-md);
            }

            @media (max-width: 768px) {
                .form-row {
                    grid-template-columns: 1fr;
                }
            }
        </style>
    </head>

    <body>
        <div class="register-container fade-in">
            <div class="register-card">
                <div class="register-header">
                    <div class="register-logo">🏥 HMS</div>
                    <h2>Patient Registration</h2>
                    <p class="text-muted">Create your account to book appointments</p>
                </div>

                <% if (request.getAttribute("error") !=null) { %>
                    <div class="alert alert-error">
                        <%= request.getAttribute("error") %>
                    </div>
                    <% } %>

                        <form action="<%=request.getContextPath()%>/patient" method="post">
                            <input type="hidden" name="action" value="register">

                            <h4 class="mb-3">Account Information</h4>
                            <div class="form-row">
                                <div class="form-group">
                                    <label class="form-label" for="username">Username *</label>
                                    <input type="text" class="form-control" id="username" name="username" required>
                                </div>

                                <div class="form-group">
                                    <label class="form-label" for="email">Email *</label>
                                    <input type="email" class="form-control" id="email" name="email" required>
                                </div>
                            </div>

                            <div class="form-group">
                                <label class="form-label" for="password">Password *</label>
                                <input type="password" class="form-control" id="password" name="password" required>
                            </div>

                            <h4 class="mb-3 mt-4">Personal Information</h4>
                            <div class="form-group">
                                <label class="form-label" for="name">Full Name *</label>
                                <input type="text" class="form-control" id="name" name="name" required>
                            </div>

                            <div class="form-row">
                                <div class="form-group">
                                    <label class="form-label" for="age">Age *</label>
                                    <input type="number" class="form-control" id="age" name="age" min="1" max="120"
                                        required>
                                </div>

                                <div class="form-group">
                                    <label class="form-label" for="gender">Gender *</label>
                                    <select class="form-control" id="gender" name="gender" required>
                                        <option value="">Select Gender</option>
                                        <option value="Male">Male</option>
                                        <option value="Female">Female</option>
                                        <option value="Other">Other</option>
                                    </select>
                                </div>
                            </div>

                            <div class="form-row">
                                <div class="form-group">
                                    <label class="form-label" for="phone">Phone Number *</label>
                                    <input type="tel" class="form-control" id="phone" name="phone" required>
                                </div>

                                <div class="form-group">
                                    <label class="form-label" for="bloodGroup">Blood Group</label>
                                    <select class="form-control" id="bloodGroup" name="bloodGroup">
                                        <option value="">Select Blood Group</option>
                                        <option value="A+">A+</option>
                                        <option value="A-">A-</option>
                                        <option value="B+">B+</option>
                                        <option value="B-">B-</option>
                                        <option value="AB+">AB+</option>
                                        <option value="AB-">AB-</option>
                                        <option value="O+">O+</option>
                                        <option value="O-">O-</option>
                                    </select>
                                </div>
                            </div>

                            <div class="form-group">
                                <label class="form-label" for="address">Address *</label>
                                <textarea class="form-control" id="address" name="address" rows="2" required></textarea>
                            </div>

                            <div class="form-group">
                                <label class="form-label" for="medicalHistory">Medical History</label>
                                <textarea class="form-control" id="medicalHistory" name="medicalHistory" rows="3"
                                    placeholder="Any existing conditions, allergies, or previous surgeries"></textarea>
                            </div>

                            <div class="d-flex gap-2 mt-4">
                                <button type="submit" class="btn btn-primary" style="flex: 1;">
                                    Register
                                </button>
                                <a href="<%=request.getContextPath()%>/index.jsp" class="btn btn-secondary"
                                    style="flex: 1;">
                                    Back to Login
                                </a>
                            </div>
                        </form>
            </div>
        </div>
    </body>

    </html>