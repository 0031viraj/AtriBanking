 <%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Manage Loans | Atri Banking</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/manage-loans.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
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
        <div class="atri-status"></div>
    </div>
</div>

    <button class="back-btn"
            onclick="location.href='${pageContext.request.contextPath}/home'">
        ← Back to Dashboard
    </button>
</nav>

<section class="loan-wrapper">
    <h2 style="text-align:center; margin-bottom: 20px;">Pending Loan Applications</h2>


        <table class="loan-table">

            <thead>
                <tr>
                    <th>#</th>
                    <th>Loan ID</th>
                    <th>Account No</th>
                    <th>Loan Type</th>
                    <th>Amount</th>
                    <th>Duration</th>
                    <th>Purpose</th>
                    <th>Status</th>
                    <th>Action</th>
                </tr>
            </thead>

            <tbody id="loanBody"></tbody>

        </table>
    
<footer class="atri-footer">
© 2026 ATRI BANK INSTITUTIONAL CONTROL GROUP. ALL RIGHTS RESERVED.
</footer>


        <script>

            const base = '${pageContext.request.contextPath}';

            function loadLoans() {

                fetch(base + '/api/pending-loans', {
                    method: 'POST'
                })

                        .then(res => res.json())

                        .then(data => {

                            const tbody = document.getElementById("loanBody");

                            tbody.innerHTML = "";

                            if (!data.loans || data.loans.length === 0) {

                                tbody.innerHTML =
                                        "<tr><td colspan='9'>No Pending Loans</td></tr>";

                                return;

                            }
                            data.loans.forEach((l, index) => {
                                const tr = document.createElement("tr");

                                tr.innerHTML = `
        <td>\${index+1}</td>
        <td>\${l.loanId}</td>
        <td>\${l.accountNo}</td>
        <td>\${l.loanType}</td>
        <td>₹\${l.loanAmount}</td>
        <td>\${l.durationYears} yrs</td>
        <td>\${l.purpose}</td>
        <td class="status-pending">\${l.status}</td>

        <td>

        <button class="approve-btn"
        onclick="updateLoan(\${l.loanId},'APPROVED')">
        Approve
        </button>

        <button class="reject-btn"
        onclick="updateLoan(\${l.loanId},'REJECTED')">
        Reject
        </button>

        </td>

        `;
                                tbody.appendChild(tr);

                            });

                        });

            }

           function updateLoan(id, status) {
    Swal.fire({
        title: "Confirm Action",
        text: "Are you sure?",
        icon: "warning",
        showCancelButton: true,
        confirmButtonText: "Yes"
    }).then(result => {
        if (!result.isConfirmed) return;

        fetch(base + '/api/update-loan-status', {
            method: "POST",
            credentials: "same-origin",   
            headers: { "Content-Type": "application/x-www-form-urlencoded" },
            body: "loanId=" + id + "&status=" + status
        })
        .then(res => res.json())
        .then(data => {
           if (data.status === "0") {
        Swal.fire("Success", data.message, "success");
        loadLoans();
    } else {
        Swal.fire("Error", data.message, "error");
    }
        })
        .catch(err => {
            console.error(err);
            Swal.fire("Error", "Request failed", "error");
        });
    });
}

                                window.onload = loadLoans;

        </script>

</body>