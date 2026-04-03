<%@ page contentType="text/html;charset=UTF-8" %>
<%@ include file="includes/header.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Apply Loan | Atri Banking</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/apply-loan.css">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
</head>
<body>

<nav class="loan-navbar">
     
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

<section class="loan-hero">
    <div class="hero-content">
        <span class="hero-badge">RBI-GRADE SECURITY INFRASTRUCTURE</span>
        <h1>Loan Application</h1>
        <p>Apply easily • Transparent • Secure</p>
    </div>
</section>

<section class="loan-wrapper">

    <div class="loan-card">
        <form class="loan-form" id="loan-form" onsubmit="return false;">

            <div class="form-grid">

                <div class="form-group">
                    <label>Account Number</label>
                    <input type="text" name="accountNo" id="accountNo"
                           placeholder="Enter Account Number" required>
                </div>

                <div class="form-group">
                    <label>Loan Type</label>
                    <select name="loanType" id="loanType" required>
                        <option value="">Select Loan Type</option>
                        <option value="PERSONAL">Personal Loan</option>
                        <option value="EDUCATION">Education Loan</option>
                        <option value="BUSINESS">Business Loan</option>
                        <option value="HOME">Home Loan</option>
                    </select>
                </div>

                <div class="form-group">
                    <label>Loan Amount (₹)</label>
                    <input type="number" name="loanAmount" id="loanAmount"
                           placeholder="Enter Amount" required>
                </div>

                <div class="form-group">
                    <label>Loan Duration (Years)</label>
                    <select name="durationYears" id="durationYears" required>
                        <option value="">Select Duration</option>
                        <option value="1">1 Year</option>
                        <option value="3">3 Years</option>
                        <option value="5">5 Years</option>
                        <option value="10">10 Years</option>
                        <option value="15">15 Years</option>
                    </select>
                </div>

            </div>

            <div class="form-group full-width">
                <label>Purpose</label>
                <textarea name="purpose" id="purpose"
                          rows="4" placeholder="Reason for loan" required></textarea>
            </div>

            <div class="info-box">
                By submitting this application, you agree to Atri Bank's
                terms and conditions. Our representative will contact you
                within 24–48 business hours.
            </div>

            <button type="button" class="submit-btn" onclick="submitLoan()">
                Submit Loan Application
            </button>

            <p class="encryption-text">
                ● END-TO-END ENCRYPTION ACTIVE
            </p>

        </form>
    </div>

</section>

<footer class="loan-footer">
    <p>© 2026 ATRI BANK INSTITUTIONAL CONTROL GROUP. ALL RIGHTS RESERVED.</p>
</footer>

<script>
    const loanForm = document.getElementById("loan-form");

    function submitLoan() {

        if (!loanForm.checkValidity()) {
            loanForm.reportValidity();
            return;
        }

        const formData = new FormData(loanForm);

        fetch('./apply-loan', {
            method: 'POST',
            body: formData
        })
        .then(r => r.json())
        .then(d => {

            if (d.status === '0') {
                Swal.fire({
                    icon: 'success',
                    title: 'Loan Applied Successfully',
                    text: d.message
                }).then(() => location.href = './home');
                loanForm.reset();

            } else if (d.status === '9') {
                Swal.fire({
                    icon: 'error',
                    title: 'Session Logged Out',
                    text: d.message,
                    timer: 1900,
                    showConfirmButton: false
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