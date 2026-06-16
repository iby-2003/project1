<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width,initial-scale=1">
  <title>OAB Bank - Dashboard</title>

  <link href="<%=request.getContextPath()%>/oabbank/assets/css/style.css" rel="stylesheet">
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">
</head>

<body>

<header class="oab-header">
  <div class="inner">
    <div class="brand">
      <div class="logo">
        <img src="<%=request.getContextPath()%>/oabbank/assets/images/logo.svg" style="width:36px;height:36px">
      </div>
      <h1>OAB Bank</h1>
    </div>

    <nav class="nav-links">
      <a href="<%=request.getContextPath()%>/oabbank/index.jsp">Home</a>
      <a href="<%=request.getContextPath()%>/oabbank/login.jsp">Login</a>
      <a href="<%=request.getContextPath()%>/oabbank/register.jsp">Register</a>
    </nav>
  </div>
</header>

<main style="padding:28px">

  <div class="card">
    <h2>Customer Dashboard</h2>
    <div id="customerInfo" class="muted">Loading customer details...</div>

    <div style="margin-top:12px; display:flex; gap:8px; flex-wrap:wrap">
      <button class="btn btn-ghost" id="btnWithdrawDeposit">Withdraw / Deposit</button>
      <button class="btn btn-ghost" id="btnTransfer">Transfer</button>
      <button class="btn btn-ghost" id="btnTransactions">Transaction History</button>
      <button class="btn btn-primary" id="btnCreateAccount">Create New Account</button>
    </div>
  </div>

  <section style="margin-top:18px">
    <h3>Your Accounts</h3>
    <div id="accountsList" class="services">Loading accounts...</div>
  </section>

</main>

<script src="<%=request.getContextPath()%>/oabbank/assets/js/main.js"></script>

<script>
(function () {

  const API_BASE = "http://localhost:8083";

  function getParam(name) {
    return new URL(window.location.href).searchParams.get(name);
  }

  // =========================
  // CUSTOMER ID SAFE FIX
  // =========================
  let customerId =
    getParam("customerId") ||
    sessionStorage.getItem("oab_customerId") ||
    localStorage.getItem("oab_customerId");

  if (!customerId) {
    document.getElementById("customerInfo").textContent =
      "Customer not identified. Please login.";
    return;
  }

  sessionStorage.setItem("oab_customerId", customerId);
  localStorage.setItem("oab_customerId", customerId);

  // =========================
  // NAVIGATION
  // =========================
  function go(page) {
    window.location.href =
      "<%=request.getContextPath()%>/oabbank/" + page +
      "?customerId=" + encodeURIComponent(customerId);
  }

  document.getElementById("btnCreateAccount").addEventListener("click", () => {
    go("createAccount.jsp");
  });

  document.getElementById("btnWithdrawDeposit").addEventListener("click", () => {
    go("withdraw_deposit.jsp");
  });

  document.getElementById("btnTransfer").addEventListener("click", () => {
    go("transfer.jsp");
  });

  document.getElementById("btnTransactions").addEventListener("click", () => {
    go("transactions.jsp");
  });

  // =========================
  // LOAD CUSTOMER (FIXED URL)
  // =========================
  function fetchCustomer() {
    fetch(API_BASE + "/account/customer/" + customerId)
      .then(r => r.json())
      .then(() => {
        document.getElementById("customerInfo").innerHTML =
          "<strong>Customer</strong> ID: " + customerId;
      })
      .catch(() => {
        document.getElementById("customerInfo").textContent =
          "Unable to load customer details";
      });
  }

  // =========================
  // LOAD ACCOUNTS (FIXED CRITICAL BUG)
  // =========================
  function loadAccounts() {

    const accountsDiv = document.getElementById("accountsList");

    accountsDiv.innerHTML = "Loading...";

    fetch(API_BASE + "/account/customer/" + customerId)
      .then(r => r.json())
      .then(data => {

        accountsDiv.innerHTML = "";

        if (!Array.isArray(data) || data.length === 0) {
          accountsDiv.innerHTML = "<div class='muted'>No accounts found.</div>";
          return;
        }

        data.forEach(acc => {

          const div = document.createElement("div");
          div.className = "card";

          div.innerHTML =
            "<div><strong>" +
            (acc.accountType || acc.type) +
            "</strong> • " +
            (acc.accountNumber || acc.number) +
            "</div>" +
            "<div class='muted'>Balance: " +
            (acc.balance ?? "-") +
            " OMR</div>";

          accountsDiv.appendChild(div);
        });

      })
      .catch(() => {
        accountsDiv.innerHTML = "Unable to load accounts";
      });
  }

  // =========================
  // INIT
  // =========================
  fetchCustomer();
  loadAccounts();

})();
</script>

</body>
</html>