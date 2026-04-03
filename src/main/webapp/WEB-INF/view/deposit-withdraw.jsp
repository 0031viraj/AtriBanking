<%@ page contentType="text/html;charset=UTF-8" %>
<%@ include file="includes/header.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Deposit / Withdraw | Atri Banking</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/deposit-withdraw.css">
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
    <div class="hero-content">
        <span class="hero-badge">SECURE TRANSACTION PORTAL</span>
        <h1>Account Transaction</h1>
        <p>Deposit • Withdraw • Check Balance</p>
    </div>
</section>

<section class="form-wrapper">

    <div class="form-card">

        <form id="txn-form" onsubmit="return false;">

            <div class="form-group">
                <label>Transaction Type</label>
                <select id="type" name="type" onchange="onTypeChange()" required>
                    <option value="">Select Transaction</option>
                    <option value="deposit">Deposit</option>
                    <option value="withdraw">Withdraw</option>
                    <option value="check">Check Balance</option>
                </select>
            </div>

            <div class="form-group">
                <label>Account Number</label>
                <input type="text" name="accountNo" id="accountNo"
                       placeholder="Enter Account Number" required>
            </div>

            <div class="form-group" id="amount-group">
                <label>Amount (₹)</label>
                <input type="number" id="amount" name="amount"
                       placeholder="Enter Amount">
            </div>

            <button type="button" class="submit-btn"
                    onclick="submitTransaction()">
                Process Transaction
            </button>

            <p class="encryption-text">
                ● RBI-GRADE ENCRYPTION ACTIVE
            </p>

        </form>
    </div>

</section>

<footer class="atri-footer">
    © 2026 ATRI BANK INSTITUTIONAL CONTROL GROUP. ALL RIGHTS RESERVED.
</footer>

<script>
    const form = document.getElementById("txn-form");
    const amountGroup = document.getElementById("amount-group");

    function onTypeChange() {
        const type = document.getElementById("type").value;

        if (type === "check") {
            amountGroup.style.display = "none";
            document.getElementById("amount").value = "";
        } else {
            amountGroup.style.display = "block";
        }
    }

    function submitTransaction() {

        if (!form.checkValidity()) {
            form.reportValidity();
            return;
        }

        const type = document.getElementById("type").value;
        const formData = new FormData(form);

        fetch("./deposit-withdraw", {
            method: "POST",
            body: formData
        })
        .then(r => r.json())
        .then(d => {

            if (d.status === '0') {

                if (type === "check") {
                    Swal.fire({
                        icon: 'success',
                        title: 'Account Balance',
                        text: 'Available Balance: ₹' + d.balance
                    });
                } else {
                    Swal.fire({
                        icon: 'success',
                        title: 'Transaction Successful',
                        text: d.message
                    });
                }

                form.reset();
                onTypeChange();

            } else if (d.status === '9') {

                Swal.fire({
                    icon: 'error',
                    title: 'Session Expired',
                    text: d.message
                }).then(() => location.href = './login');

            } else {

                Swal.fire({
                    icon: 'error',
                    title: 'Transaction Failed',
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

    window.onload = onTypeChange;
</script>

</body>
</html>