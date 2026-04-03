<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Atri Banking | EMPLOYEE HOME</title>

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/home.css">
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
</head>
<body>

<nav class="navbar">
    <div class="logo">
        <div class="logo-icon">
            <i class="fas fa-university"></i>
        </div>
        <div class="logo-text">
            <h2>ATRI BANK</h2>
            <div class="status-indicator">
                <span></span> DIGITAL BANKING
            </div>
        </div>
    </div>

    <div class="nav-links">
         <a href="#">DASHBOARD</a>
        <div class="session-info">
            <span><%= session.getAttribute("USER_ROLE") %></span>
            <span>${sessionScope.LOGGED_IN_USER.empid}</span>
        </div>

        <a href="${pageContext.request.contextPath}/logout" class="logout-btn">
            <i class="fas fa-sign-out-alt"></i> LOGOUT
        </a>
    </div>
</nav>


<main class="dashboard-container">

    <section class="hero-panel">
        <div class="hero-content">

            <div class="badge">
                <i class="fas fa-shield-alt"></i>
                RBI-GRADE SECURITY INFRASTRUCTURE
            </div>

            <h1>
                Banking Made Simple <br>
                & <span class="highlight">Secure</span>
            </h1>

            <p>
                Experience next-generation digital banking with encrypted
                transactions, instant processing, and transparent financial management.
            </p>

            <div class="hero-actions">
                <button class="btn-primary" onclick="openStatementDialog()">
                    <i class="fas fa-file-alt"></i> Statements
                </button>
            </div>

            <div class="encryption-status">
                <div class="pulse-dot"></div>
                <span>END-TO-END ACTIVE ENCRYPTION</span>
            </div>

        </div>
    </section>

    <section class="stats-grid">

        <div class="stat-card">
            <div class="stat-header">
                <small>CUSTOMERS</small>
                <i class="fas fa-users"></i>
            </div>
            <div class="stat-value">10M+</div>
            <p>Trusted Nationwide</p>
        </div>

        <div class="stat-card">
            <div class="stat-header">
                <small>UPTIME</small>
                <i class="fas fa-server"></i>
            </div>
            <div class="stat-value">99.9%</div>
            <p>System Reliability</p>
        </div>

        <div class="stat-card">
            <div class="stat-header">
                <small>SUPPORT</small>
                <i class="fas fa-headset"></i>
            </div>
            <div class="stat-value">24×7</div>
            <p>Expert Assistance</p>
        </div>

    </section>

    <div class="section-divider">
        <div class="divider-text">
            <h3>Banking Services</h3>
            <p>Manage your finances securely and efficiently</p>
        </div>
    </div>

    <section class="services-grid">

        <div class="control-card">
            <div class="card-icon blue-bg">
                <i class="fas fa-user-plus"></i>
            </div>
            <h3>Create Account</h3>
            <p>Open a fully digital bank account within minutes.</p>
            <button class="card-btn"
                onclick="location.href='${pageContext.request.contextPath}/create-account'">
                OPEN ACCOUNT
            </button>
        </div>

        <div class="control-card">
            <div class="card-icon indigo-bg">
                <i class="fas fa-exchange-alt"></i>
            </div>
            <h3>Deposit & Withdraw</h3>
            <p>Secure and instant transactions anytime.</p>
            <button class="card-btn"
                onclick="location.href='${pageContext.request.contextPath}/deposit-withdraw'">
                 DEPOSIT & WITHDRAW
            </button>
        </div>

        <div class="control-card">
            <div class="card-icon blue-bg">
                <i class="fas fa-hand-holding-usd"></i>
            </div>
            <h3>Loan Services</h3>
            <p>Apply for personal, education or business loans.</p>
            <button class="card-btn"
                onclick="location.href='${pageContext.request.contextPath}/apply-loan'">
                APPLY LOAN
            </button>
        </div>

        <div class="control-card danger-theme">
            <div class="card-icon red-bg">
                <i class="fas fa-trash-alt"></i>
            </div>
            <h3>Account Closure</h3>
            <p>Request secure account deactivation.</p>
            <button class="card-btn"
                onclick="location.href='${pageContext.request.contextPath}/delete-account'">
                CLOSE ACCOUNT
            </button>
        </div>

        <div class="control-card">
            <div class="card-icon indigo-bg">
                <i class="fas fa-chart-pie"></i>
            </div>
            <h3>360° Account View</h3>
            <p>View balance, profile and transaction history.</p>
            <button class="card-btn"
               onclick="location.href='${pageContext.request.contextPath}/account360'">
                VIEW ACCOUNT
            </button>
        </div>

        <div class="control-card">
            <div class="card-icon blue-bg">
                <i class="fas fa-key"></i>
            </div>
            <h3>Change Password</h3>
            <p>Update credentials to maintain account security.</p>
            <button class="card-btn"
                onclick="location.href='${pageContext.request.contextPath}/change-password'">
                CHANGE PASSWORD
            </button>
        </div>

    </section>

</main>
<footer class="footer">

    <div class="footer-top">
        <i class="fas fa-shield-alt"></i>
        END-TO-END ENCRYPTION PROTOCOL ACTIVE
    </div>

    <div class="footer-main">
        <span>
            © 2026 ATRI BANK CONTROL GROUP. ALL RIGHTS RESERVED.
        </span>
        <div class="footer-links">
            <a href="#">POLICY</a>
            <a href="#">COMPLIANCE</a>
            <a href="#">TERMS</a>
        </div>
    </div>

    <p class="disclaimer">
        Authorized personnel only. All actions performed within this nexus are recorded
        and monitored for regulatory compliance.
    </p>

</footer>


 <script>
function openStatementDialog() {

    Swal.fire({
        title: 'Select Statement Type',
        input: 'select',
        inputOptions: {
            mini: 'Mini Statement',
            full: 'Full Statement',
            audit: 'Audit Report'
        },
        showCancelButton: true,
        confirmButtonText: 'Next'
    }).then(result => {

        if (!result.isConfirmed) return;

        const type = result.value;
        const base = '${pageContext.request.contextPath}';

        /* ===== AUDIT ===== */
        if (type === 'audit') {
            window.location.href = base + '/pdf/admin-audit';
            return;
        }

        /* ===== MINI STATEMENT ===== */
        if (type === 'mini') {
            Swal.fire({
                title: 'Mini Statement',
                input: 'number',
                inputPlaceholder: 'Account Number',
                showCancelButton: true
            }).then(res => {
                if (res.isConfirmed && res.value) {
                    window.location.href =
                        base + '/pdf/mini-statement?accountNo=' + res.value;
                }
            });
            return;
        }

        /* ===== FULL STATEMENT ===== */
       if (type === 'full') {
    Swal.fire({
        title: 'Full Statement',
        html:
            '<input id="accNo" class="swal2-input" placeholder="Account Number">' +
            '<input id="fromDate" type="date" class="swal2-input">' +
            '<input id="toDate" type="date" class="swal2-input">',
        showCancelButton: true,
        preConfirm: () => {

            const accNo = document.getElementById('accNo').value;
            const fromDate = document.getElementById('fromDate').value;
            const toDate = document.getElementById('toDate').value;

            if (!accNo || !fromDate || !toDate) {
                Swal.showValidationMessage('All fields are required');
                return false;
            }

            return { accNo, fromDate, toDate };
        }
    }).then(res => {

        if (!res.isConfirmed) return;

        const d = res.value;

        window.location.href =
            base + '/pdf/full-statement?accNo='
            + encodeURIComponent(d.accNo)
            + '&fromDate='
            + encodeURIComponent(d.fromDate)
            + '&toDate='
            + encodeURIComponent(d.toDate);
    });
}
    });
}
</script>

</body>
</html>


