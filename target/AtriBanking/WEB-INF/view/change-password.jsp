<%@ page contentType="text/html;charset=UTF-8" %>
<%@ include file="includes/header.jsp" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Change Password | Atri Banking</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/change-password.css">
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
    <button class="back-btn"
            onclick="location.href='${pageContext.request.contextPath}/home'">
       ← Back to Dashboard
    </button>
</nav>


<section class="hero-section">
    <div class="hero-badge">SECURITY SETTINGS</div>
    <h1>Change Password</h1>
    <p>Update your credentials securely and protect your account</p>
</section>


<div class="form-wrapper">
    <div class="form-card">

        <div class="form-grid name-grid">

            <div class="form-group">
                <label>Employee ID</label>
                <input type="text" id="empid" placeholder="Enter Employee ID">
            </div>

            <div class="form-group">
                <label>Old Password</label>
                <input type="password" id="oldPassword" placeholder="Enter Old Password">
            </div>

            <div class="form-group">
                <label>New Password</label>
                <input type="password" id="newPassword" placeholder="Enter New Password">
            </div>

            <div class="form-group">
                <label>Confirm New Password</label>
                <input type="password" id="confirmPassword" placeholder="Confirm New Password">
            </div>

        </div>

        <button class="submit-btn" onclick="changePassword()">
            Update Password
        </button>

        <div class="encryption-text">
            🔐 END-TO-END ENCRYPTED SECURITY PROCESS
        </div>

    </div>
</div>

<footer class="atri-footer">
© 2026 ATRI BANK INSTITUTIONAL CONTROL GROUP. ALL RIGHTS RESERVED.
</footer>


<script>
function changePassword() {

    let empid = document.getElementById("empid").value.trim();
    let oldPassword = document.getElementById("oldPassword").value.trim();
    let newPassword = document.getElementById("newPassword").value.trim();
    let confirmPassword = document.getElementById("confirmPassword").value.trim();

    if (!empid || !oldPassword || !newPassword || !confirmPassword) {
        Swal.fire("Error", "All fields are required", "error");
        return;
    }

    if (newPassword !== confirmPassword) {
        Swal.fire("Error", "New passwords do not match", "error");
        return;
    }

    fetch("${pageContext.request.contextPath}/api/change-password", {
        method: "POST",
        headers: {
            "Content-Type": "application/json"
        },
        body: JSON.stringify({
            empid: empid,
            oldPassword: oldPassword,
            newPassword: newPassword
        })
    })
    .then(res => res.json())
    .then(data => {

        if (data.status !== "0") {
            Swal.fire("Error", data.message, "error");
            return;
        }

        Swal.fire("Success", "Password changed successfully", "success")
            .then(() => {
                document.getElementById("empid").value = "";
                document.getElementById("oldPassword").value = "";
                document.getElementById("newPassword").value = "";
                document.getElementById("confirmPassword").value = "";
            });
    })
    .catch(() => {
        Swal.fire("Error", "Server Error", "error");
    });
}
</script>

</body>
</html>