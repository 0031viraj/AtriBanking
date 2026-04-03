<%@ page contentType="text/html;charset=UTF-8" %>
<%@ include file="includes/header.jsp" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Create Employee | Atri Banking</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/create-employee.css">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
</head>
<body>

<nav class="atri-navbar">
  
<div class="atri-bank-logo">
    <div class="atri-logo-icon">
        <i class="fas fa-university"></i>
    </div>
    <div class="atri-logo-text">
        <h2>ATRI BANK</h2>
        <div class="atri-status">
        </div>
    </div>
</div>

    <button class="back-btn" type="button"
            onclick="location.href='${pageContext.request.contextPath}/home'">
        ← Back to Dashboard
    </button>
</nav>


<section class="hero-section">
    <div class="hero-badge">ADMINISTRATION PANEL</div>
    <h1>Create New Employee</h1>
    <p>Secure • Authorized • Internal Access Only</p>
</section>

<div class="form-wrapper">
    <div class="form-card">

        <form onsubmit="return false;" id="employee-form">

            <div class="form-grid name-grid">

                <div class="form-group">
                    <label>First Name</label>
                    <input type="text" id="firstName" required>
                </div>

                <div class="form-group">
                    <label>Last Name</label>
                    <input type="text" id="lastName" required>
                </div>

                <div class="form-group">
                    <label>Employee ID</label>
                    <input type="text" id="empid" required>
                </div>

                <div class="form-group">
                    <label>Email</label>
                    <input type="email" id="email" required>
                </div>

                <div class="form-group">
                    <label>Password</label>
                    <input type="password" id="password" required>
                </div>

                <div class="form-group">
                    <label>Role</label>
                    <select id="role" required>
                        <option value="">Select Role</option>
                        <option>ADMIN</option>
                        <option>EMPLOYEE</option>
                    </select>
                </div>

            </div>

            <button class="submit-btn" onclick="submitEmployee()">
                Create Employee
            </button>

            <div class="encryption-text">
                🔐 INTERNAL BANKING AUTHORIZATION REQUIRED
            </div>

        </form>

    </div>
</div>

<footer class="atri-footer">
© 2026 ATRI BANK INSTITUTIONAL CONTROL GROUP. ALL RIGHTS RESERVED.
</footer>


<script>
    const form = document.getElementById("employee-form");

    const firstName = document.getElementById("firstName");
    const lastName  = document.getElementById("lastName");
    const empid     = document.getElementById("empid");
    const email     = document.getElementById("email");
    const password  = document.getElementById("password");
    const role      = document.getElementById("role");

    function submitEmployee() {

        if (!form.checkValidity()) {
            form.reportValidity();
            return;
        }

        const data = {
            firstName: firstName.value.trim(),
            lastName: lastName.value.trim(),
            empid: empid.value.trim(),
            email: email.value.trim(),
            password: password.value.trim(),
            role: role.value.trim(),
        };

        fetch('./create-employee', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify(data)
        })
        .then(r => r.json())
        .then(d => {
            if (d.status === '0') {
                Swal.fire({
                    icon: 'success',
                    title: 'Employee Created',
                    text: d.message
                }).then(() => location.href = './home');

            } else if (d.status === '9') {
                Swal.fire({
                    icon: 'error',
                    title: 'Session Expired',
                    text: d.message
                }).then(() => location.href = './login');

            } else {
                Swal.fire({
                    icon: 'error',
                    title: 'Failed',
                    text: d.message
                });
            }
        })
        .catch(() => {
            Swal.fire({
                icon: 'error',
                title: 'Server Error',
                text: 'Please try again later'
            });
        });
    }
</script>

</body>
</html>