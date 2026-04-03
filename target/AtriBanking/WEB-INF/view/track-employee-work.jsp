<%@ page contentType="text/html;charset=UTF-8" %>
<%@ include file="includes/header.jsp" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Track Employee Work | Atri Banking</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/track-employee-work.css">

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
    <div class="hero-badge">ADMIN MONITORING</div>
    <h1>Track Employee Work</h1>
    <p>View system activity logs and operational history</p>
</section>

<div class="form-wrapper">
    <div class="form-card">

        <div class="form-grid name-grid">

            <div class="form-group">
                <label>Employee ID (Optional)</label>
                <input type="number" id="empid" placeholder="Enter Employee ID">
            </div>

        </div>

        <button class="submit-btn" onclick="loadLogs()">
            Load Work Logs
        </button>

        <div class="encryption-text">
            🔐 AUDIT LOG MONITORING SYSTEM
        </div>

    </div>
</div>

<div class="form-wrapper" id="tableBox" style="display:none;">
    <div class="form-card">

        <h3 style="margin-bottom:20px;">Employee Activity Logs</h3>

        <div style="overflow-x:auto;">
            <table class="log-table">
                <thead>
                    <tr>
                        <th>Emp ID</th>
                        <th>Role</th>
                        <th>Action</th>
                        <th>Date Time</th>
                    </tr>
                </thead>
                <tbody id="logBody"></tbody>
            </table>
        </div>

    </div>
</div>

<footer class="atri-footer">
© 2026 ATRI BANK INSTITUTIONAL CONTROL GROUP. ALL RIGHTS RESERVED.
</footer>


<script>
function loadLogs() {

    let empid = document.getElementById("empid").value.trim();

    fetch("${pageContext.request.contextPath}/api/work-log", {
        method: "POST",
        headers: {
            "Content-Type": "application/json"
        },
        body: JSON.stringify({
            empid: empid !== "" ? empid : null
        })
    })
    .then(res => res.json())
    .then(data => {

        if(data.status !== "0"){
            Swal.fire("Error", data.message, "error");
            return;
        }

        let logs = data.logs;
        let tbody = document.getElementById("logBody");

        tbody.innerHTML = "";

        if(!logs || logs.length === 0){
            Swal.fire("Info","No logs found","info");
            document.getElementById("tableBox").style.display = "none";
            return;
        }

        logs.forEach(l => {

            let tr = document.createElement("tr");

            tr.innerHTML =
                "<td>" + l.empid + "</td>" +
                "<td>" + l.role + "</td>" +
                "<td>" + l.action + "</td>" +
                "<td>" + new Date(l.createdAt).toLocaleString() + "</td>";

            tbody.appendChild(tr);
        });

        document.getElementById("tableBox").style.display = "block";
    })
    .catch(()=>{
        Swal.fire("Error","Server Error","error");
    });
}
</script>

</body>
</html>