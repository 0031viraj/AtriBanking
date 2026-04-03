
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>ATRI Bank - Login</title>

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/login.css">

    <style>
        body.swal2-height-auto {
            height: 100vh !important;
            overflow: hidden;
        }
    </style>
        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
</head>
<body>

<div class="main-container">

    <div class="login-wrapper">

        <div class="left-panel">
            <div class="left-content">
                <div class="orange-line"></div>

                <h1>Core Banking<br>Solutions</h1>

                <p>
                    Access the elite tier of core banking and 
                    global wealth management.
                </p>

                <div class="feature">
                    <span class="icon">🛡</span>
                    <div>
                        <strong>Bank Grade Security</strong><br>
                        CERTIFIED Security
                    </div>
                </div>

                <div class="feature">
                    <span class="icon">🌍</span>
                    <div>
                        <strong>Global Infrastructure</strong><br>
                        24/7 NETWORK OPERATIONS
                    </div>
                </div>
            </div>
        </div>

        <div class="right-panel">
            <div class="login-card">

                <h2>ATRI Bank Login</h2>
                <p class="sub-text">
                    Enter your credentials to access your account
                </p>

                <form id="loginForm" onsubmit="return false;">

                    <div class="input-group">
                        <label>USER ID (EMP ID)</label>
                        <input id="empid" type="text" placeholder="EMP-ID">
                    </div>

                    <div class="input-group">
                        <label>PASSWORD</label>
                        <input id="password" type="password" placeholder="Enter password">
                    </div>

                    <button type="button" onclick="login()" class="login-btn">
                        Login →
                    </button>

                </form>

                <div class="security-info">
                    <span>🔒 ENCRYPTED</span>
                    <span>🛡 SECURE SESSION</span>
                    <span>👆 BANK GRADE SECURE</span>
                </div>

            </div>
        </div>

    </div>

    <div class="footer-text">Secure Banking System</div>

</div>

<script>
const empidInput = document.getElementById("empid");
const passwordInput = document.getElementById("password");

empidInput.focus();

empidInput.addEventListener("keydown", function (e) {
    if (e.key === "Enter") {
        e.preventDefault();
        passwordInput.focus();
    }
});

passwordInput.addEventListener("keydown", function (e) {
    if (e.key === "Enter") {
        e.preventDefault();
        login();
    }
});

function login() {

    const btn = document.querySelector(".login-btn");
    btn.classList.add("loading");

    const empid = empidInput.value.trim();
    const password = passwordInput.value.trim();

    if (empid === "") {
        btn.classList.remove("loading");
        Swal.fire({ icon: 'warning', title: 'Missing Fields', text: 'Please enter User ID' });
        return;
    }

    if (password === "") {
        btn.classList.remove("loading");
        Swal.fire({ icon: 'warning', title: 'Missing Fields', text: 'Please enter Password' });
        return;
    }

    fetch('./api/login', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ empid, password })
    })
    .then(r => r.json())
    .then(d => {

        btn.classList.remove("loading");

        if (d.status === 'locked') {
            let sec = Math.floor(d.lockTime / 1000);
            btn.disabled = true;

            Swal.fire({
                icon:'warning',
                title:'Account Locked',
                html:'Try again in <b id="count">'+sec+'</b> sec',
                showConfirmButton:false,
                allowOutsideClick:false
            });

            const interval = setInterval(() => {
                sec--;
                const countEl = document.getElementById("count");
                if(countEl) countEl.innerText = sec;

                if(sec <= 0){
                    clearInterval(interval);
                    btn.disabled = false;
                    Swal.close();
                }
            },1000);

            return;
        }

        if (d.status === 'success') {
            Swal.fire({
                icon: 'success',
                title: 'Login Successful',
                text: 'Welcome to Banking System'
            }).then(() => location.href = './home');
        } else {
            Swal.fire({
                icon: 'error',
                title: 'Login Failed',
                text: d.message
            });
        }
    })
    .catch(() => {
        btn.classList.remove("loading");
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