<%@ page contentType="text/html;charset=UTF-8" %>
<%@ include file="includes/header.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Open Account | Atri Banking</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/create-account.css">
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
        <div class="atri-status"></div>
    </div>
</div>

<button class="back-btn"
        onclick="location.href='${pageContext.request.contextPath}/home'">
    ← Back to Dashboard
</button>
</nav>

<section class="hero-section">
    <div class="hero-content">
        <span class="hero-badge">RBI-GRADE SECURITY INFRASTRUCTURE</span>
        <h1>Open New Bank Account</h1>
        <p>Secure • Fast • Trusted Banking</p>
    </div>
</section>

<section class="form-wrapper">
<div class="form-card">

<form id="account-form" onsubmit="return false;">

<div class="form-grid name-grid">
    <div class="form-group">
        <label>First Name</label>
        <input type="text" name="firstName" id="firstName" required>
    </div>

    <div class="form-group">
        <label>Middle Name</label>
        <input type="text" name="middleName" id="middleName">
    </div>

    <div class="form-group">
        <label>Last Name</label>
        <input type="text" name="lastName" id="lastName" required>
    </div>
</div>

<div class="form-group">
    <label>Email Address</label>
    <input type="email" name="email" id="email" required>
</div>

<div class="form-group">
    <label>Aadhaar Number</label>
    <input type="text" id="aadhaar" maxlength="12" required>
</div>

<div class="form-group">
    <label>PAN Number</label>
    <input type="text" id="pan" maxlength="10" required>
</div>

<div class="form-group">
    <label>Mobile Number</label>
    <input type="text" name="mobile" id="mobile" required>
</div>

<div class="form-group">
    <label>Account Type</label>
    <select name="accountType" id="accountType" required>
        <option value="">Select Account Type</option>
        <option>Savings Account</option>
        <option>Current Account</option>
    </select>
</div>

<div class="form-group">
    <label>Initial Deposit (₹)</label>
    <input type="number" name="deposit" id="deposit" required>
</div>

<button type="button" class="submit-btn" onclick="submitAccount()">
    Open Account
</button>

<p class="encryption-text">
    ● END-TO-END ENCRYPTION ACTIVE
</p>

</form>
</div>
</section>

<footer class="atri-footer">
© 2026 ATRI BANK INSTITUTIONAL CONTROL GROUP. ALL RIGHTS RESERVED.
</footer>

<script>
const FirstName = document.getElementById("firstName");
const MiddleName = document.getElementById("middleName");
const LastName = document.getElementById("lastName");
const email = document.getElementById("email");
const aadhaar = document.getElementById("aadhaar");
const pan = document.getElementById("pan");
const mobile = document.getElementById("mobile");
const accountType = document.getElementById("accountType");
const balance = document.getElementById("deposit");
const form = document.getElementById("account-form");

function submitAccount() {

    if (!form.checkValidity()) {
        form.reportValidity();
        return;
    }

    // Aadhaar Validation
    if (!/^\d{12}$/.test(aadhaar.value.trim())) {
        Swal.fire({
            icon: 'error',
            title: 'Invalid Aadhaar',
            text: 'Aadhaar must be 12 digit numeric number'
        });
        return;
    }

    // PAN Validation
    if (!/^[A-Z]{5}[0-9]{4}[A-Z]{1}$/.test(pan.value.trim().toUpperCase())) {
        Swal.fire({
            icon: 'error',
            title: 'Invalid PAN Format',
            text: 'PAN format should be ABCDE1234F'
        });
        return;
    }

    // Show Instant KYC Checking
    Swal.fire({
        title: 'Verifying KYC...',
        text: 'Checking PAN & Aadhaar Records',
        allowOutsideClick: false,
        didOpen: () => {
            Swal.showLoading();
        }
    });

    const nn = {
        firstName: FirstName.value.trim(),
        middleName: MiddleName.value.trim(),
        lastName: LastName.value.trim(),
        email: email.value.trim(),
        aadhaar: aadhaar.value.trim(),
        pan: pan.value.trim().toUpperCase(),
        mobile: mobile.value.trim(),
        accountType: accountType.value.trim(),
        balance: balance.value.trim()
    };

    fetch('./create-account', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(nn)
    })
    .then(r => r.json())
    .then(d => {

        Swal.close();

        if (d.status === '0') {
            Swal.fire({
                icon: 'success',
                title: 'KYC Verified & Account Created',
                text: d.message
            }).then(() => location.href = './home');

        } else if (d.status === '1') {
            Swal.fire({
                icon: 'error',
                title: 'KYC Verification Failed',
                text: d.message
            });

        } else if (d.status === '9') {
            Swal.fire({
                icon: 'error',
                title: 'Session Logged Out',
                text: d.message
            }).then(() => location.href = './login');

        } else {
            Swal.fire({
                icon: 'error',
                title: 'Account Creation Failed',
                text: d.message
            });
        }
    })
    .catch(() => {
        Swal.fire({
            icon: 'error',
            title: 'Server Error',
            text: 'Unable to verify KYC. Please try again.'
        });
    });
}
</script>

</body>
</html>