<%@ page contentType="text/html;charset=UTF-8" %>
<%@ include file="includes/header.jsp" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Account 360 View | Atri Banking</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/account360.css">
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
    <div class="hero-badge">ACCOUNT MANAGEMENT</div>
    <h1>Account 360° View</h1>
    <p>Enter <b>ANY ONE</b> field to retrieve complete customer details</p>
</section>

<div class="form-wrapper">
    <div class="form-card">
        <form id="360-form" onsubmit="return false;">
        <div class="form-grid name-grid">

            <div class="form-group">
                <label>Account Number</label>
                <input type="number" name="accountNo" id="accountNo" placeholder="Enter Account Number">
            </div>

            <div class="form-group">
                <label>Customer Name</label>
                <input type="text" id="name" name="name" placeholder="Enter Customer Name">
            </div>

            <div class="form-group">
                <label>Email</label>
                <input type="email" id="email" name="email" placeholder="Enter Email">
            </div>

            <div class="form-group">
                <label>Mobile</label>
                <input type="text" id="mobile" name="mobile" placeholder="Enter Mobile Number">
            </div>

        </div>
        </form>
        <button class="submit-btn" onclick="searchAccount()">
            Search Account
        </button>

        <div class="encryption-text">
            🔐 SECURE BANKING QUERY
        </div>

    </div>
</div>

<div class="form-wrapper" id="result" style="display:none;">
    <div class="form-card">

        <h3 style="margin-bottom:20px;">Account Details</h3>
        
        <div class="form-grid name-grid">

            <div class="form-group">
                <label>Account No</label>
                <input type="text" id="accNo" readonly>
            </div>

            <div class="form-group">
                <label>Name</label>
                <input type="text" id="custName" readonly>
            </div>

            <div class="form-group">
                <label>Email</label>
                <input type="text" id="custEmail" readonly>
            </div>

            <div class="form-group">
                <label>Mobile</label>
                <input type="text" id="custMobile" readonly>
            </div>

            <div class="form-group">
                <label>Account Type</label>
                <input type="text" id="type" readonly>
            </div>

            <div class="form-group">
                <label>Status</label>
                <input type="text" id="status" readonly>
            </div>

            <div class="form-group">
                <label>Balance</label>
                <input type="text" id="balance" readonly>
            </div>

            <div class="form-group">
                <label>Created At</label>
                <input type="text" id="created" readonly>
            </div>

        </div>
    </div>
</div>

<footer class="atri-footer">
© 2026 ATRI BANK INSTITUTIONAL CONTROL GROUP. ALL RIGHTS RESERVED.
</footer>


<script>
    const form = document.getElementById("360-form");
function searchAccount() {

    let accountNo = document.getElementById("accountNo").value;
    let name = document.getElementById("name").value;
    let email = document.getElementById("email").value;
    let mobile = document.getElementById("mobile").value;

    accountNo = accountNo ? accountNo.trim() : "";
    name = name ? name.trim() : "";
    email = email ? email.trim() : "";
    mobile = mobile ? mobile.trim() : "";

    const filled = [accountNo, name, email, mobile].filter(v => v !== "");

    if (filled.length === 0) {
        Swal.fire("Error", "Please enter any ONE input", "error");
        return;
    }

    if (filled.length > 1) {
        Swal.fire("Warning", "Please enter only ONE search field", "warning");
        return;
    }

    const formData = new FormData(form);
    console.log(formData);
    fetch("${pageContext.request.contextPath}/api/account360", {
            method: "POST",
            body: formData
        })
        .then(res => res.json())
        .then(data => {

            if (data.status !== "0") {
                Swal.fire("Error", data.message, "error");
                document.getElementById("result").style.display = "none";
                return;
            }

            const a = data.account;

            document.getElementById("accNo").value = a.accountNo;
            document.getElementById("custName").value =
                [a.firstName, a.lastName].filter(Boolean).join(" ");
            document.getElementById("custEmail").value = a.email;
            document.getElementById("custMobile").value = a.mobile;
            document.getElementById("type").value = a.accountType;
            document.getElementById("status").value = a.status;
            document.getElementById("balance").value = "₹ " + a.balance;
            document.getElementById("created").value =
                new Date(a.createdAt).toLocaleString();

            document.getElementById("result").style.display = "block";
        })
        .catch(() => {
            Swal.fire("Error", "Server Error", "error");
        });
}
</script>

</body>
</html>