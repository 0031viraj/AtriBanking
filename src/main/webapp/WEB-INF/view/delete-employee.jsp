<%@ page contentType="text/html;charset=UTF-8" %>
<%@ include file="includes/header.jsp" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Delete Employee | Atri Banking</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/delete-employee.css">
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

<section class="hero-section danger-hero">
    <div class="hero-badge danger-badge">ADMIN RESTRICTED</div>
    <h1>Delete Employee</h1>
    <p>This action is permanent and cannot be undone</p>
</section>

<div class="form-wrapper">
    <div class="form-card danger-card">

        <div class="warning-box">
            ⚠ Warning: Deleting an employee will permanently remove access privileges.
        </div>

        <form onsubmit="return false;" id="delete-form">

            <div class="form-group">
                <label>Employee ID</label>
                <input type="text" id="empid" placeholder="Enter Employee ID" required>
            </div>

            <button class="submit-btn danger-btn" onclick="deleteEmployee()">
                Delete Employee
            </button>

            <div class="encryption-text danger-text">
                🔐 SECURE ADMIN AUTHORIZATION REQUIRED
            </div>

        </form>

    </div>
</div>

<footer class="atri-footer">
© 2026 ATRI BANK INSTITUTIONAL CONTROL GROUP. ALL RIGHTS RESERVED.
</footer>


<script>
    const form = document.getElementById("delete-form");
    const empid = document.getElementById("empid");

    function deleteEmployee() {

        if (!form.checkValidity()) {
            form.reportValidity();
            return;
        }

        Swal.fire({
            title: 'Are you sure?',
            text: "This employee will be permanently deleted!",
            icon: 'warning',
            showCancelButton: true,
            confirmButtonColor: '#dc2626',
            cancelButtonColor: '#334155',
            background: '#1e293b',
            color: '#ffffff',
            confirmButtonText: 'Yes, Delete'
        }).then((result) => {

            if (!result.isConfirmed) return;

            const data = {
                empid: empid.value.trim()
            };

            fetch('./delete-employee', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify(data)
            })
            .then(r => r.json())
            .then(d => {

                if (d.status === '0') {
                    Swal.fire({
                        icon: 'success',
                        title: 'Deleted',
                        text: d.message,
                        background: '#1e293b',
                        color: '#ffffff'
                    }).then(() => location.href = './home');

                } else if (d.status === '9') {
                    Swal.fire({
                        icon: 'error',
                        title: 'Session Expired',
                        text: d.message,
                        background: '#1e293b',
                        color: '#ffffff'
                    }).then(() => location.href = './login');

                } else {
                    Swal.fire({
                        icon: 'error',
                        title: 'Failed',
                        text: d.message,
                        background: '#1e293b',
                        color: '#ffffff'
                    });
                }

            })
            .catch(() => {
                Swal.fire({
                    icon: 'error',
                    title: 'Server Error',
                    text: 'Please try again later',
                    background: '#1e293b',
                    color: '#ffffff'
                });
            });

        });
    }
</script>

</body>
</html>