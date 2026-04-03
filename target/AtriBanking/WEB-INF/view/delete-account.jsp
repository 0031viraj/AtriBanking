<%@ page contentType="text/html;charset=UTF-8" %>
<%@ include file="includes/header.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Close Account | Atri Banking</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/delete-account.css">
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

<section class="hero-section danger-hero">
    <div class="hero-content">
        <span class="hero-badge danger-badge">ACCOUNT TERMINATION REQUEST</span>
        <h1>Close Bank Account</h1>
        <p>This action is permanent and cannot be reversed</p>
    </div>
</section>

<section class="form-wrapper">

    <div class="form-card danger-card">

        <form id="delete-form" onsubmit="return false;">

            <div class="warning-box">
                ⚠ Please ensure your account balance is ZERO before requesting closure.
            </div>

            <div class="form-group">
                <label>Account Number</label>
                <input type="text" name="accountNo" id="accountNo"
                       placeholder="Enter Account Number" required>
            </div>

            <div class="form-group">
                <label>Reason for Closure</label>
                <select name="reason" id="reason" required>
                    <option value="">Select Reason</option>
                    <option>Not satisfied with services</option>
                    <option>Account not in use</option>
                    <option>Opening account in another bank</option>
                    <option>Other</option>
                </select>
            </div>

            <div class="form-group">
                <label>Additional Remarks (Optional)</label>
                <textarea name="remarks" id="remarks"
                          rows="3" placeholder="Any additional information"></textarea>
            </div>

            <button type="button"
                    class="submit-btn danger-btn"
                    onclick="closeAccount()">
                Request Account Closure
            </button>

            <p class="encryption-text danger-text">
                ● SECURE ACCOUNT TERMINATION PROTOCOL ENABLED
            </p>

        </form>
    </div>

</section>

<footer class="atri-footer">
    © 2026 ATRI BANK INSTITUTIONAL CONTROL GROUP. ALL RIGHTS RESERVED.
</footer>

<script>
    const deleteForm = document.getElementById("delete-form");
    const accountNo = document.getElementById("accountNo");
    const reason = document.getElementById("reason");
    const remarks = document.getElementById("remarks");

    function closeAccount() {
    if (!deleteForm.checkValidity()) {
            deleteForm.reportValidity();
            return;
        }

        Swal.fire({
            title: 'Confirm Account Closure',
            text: 'Your account will be permanently closed.',
            icon: 'warning',
            showCancelButton: true,
            confirmButtonColor: '#dc2626',
            cancelButtonColor: '#334155',
            confirmButtonText: 'Yes, Close Account'
        }).then((result) => {
            if (!result.isConfirmed) return;
            const data = {
                accountNo: accountNo.value.trim(),
                reason: reason.value,
                remarks: remarks.value.trim()
            };

            fetch('./close-account', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify(data)
            })
            .then(r => r.json())
            .then(d => {
                if (d.status === '0') {
                    Swal.fire({
                        icon: 'success',
                        title: 'Account Closed Successfully',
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
                        title: 'Closure Failed',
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
        });
    }
</script>        
        
</body>
</html>