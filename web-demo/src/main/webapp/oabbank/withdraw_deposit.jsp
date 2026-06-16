<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width,initial-scale=1">
  <title>Withdraw / Deposit - OAB</title>

  <link href="<%=request.getContextPath()%>/oabbank/assets/css/style.css" rel="stylesheet">
</head>

<body>

<header class="oab-header">
  <div class="inner">
    <h1>OAB Bank</h1>
    <a href="<%=request.getContextPath()%>/oabbank/dashboard.jsp">Dashboard</a>
  </div>
</header>

<main style="padding:28px">

  <div class="form-card">

    <h3>Withdraw / Deposit</h3>

    <div class="form-msg hidden"></div>

    <!-- TYPE -->
    <div class="form-group">
      <label>Transaction Type</label>
      <label><input type="radio" name="type" value="deposit" checked> Deposit</label>
      <label><input type="radio" name="type" value="withdraw"> Withdraw</label>
    </div>

    <form id="txnForm">

      <!-- ACCOUNT -->
      <div class="form-group">
        <label>Select Account</label>
        <select id="accountSelect">
          <option>Loading...</option>
        </select>
      </div>

      <!-- AMOUNT -->
      <div class="form-group">
        <label>Amount (OMR)</label>
        <input id="amount" type="number" min="0.001" step="0.001">
      </div>

      <button class="btn btn-primary" type="submit">
        Submit
      </button>

    </form>

  </div>

</main>

<script>
(function () {

  const API_BASE = "http://localhost:8086";

  const customerId = sessionStorage.getItem("customerId");

  const msg = document.querySelector(".form-msg");
  const sel = document.getElementById("accountSelect");

  function show(text, ok=false){
    msg.classList.remove("hidden");
    msg.style.color = ok ? "green" : "red";
    msg.textContent = text;
  }

  if (!customerId) {
    show("Customer not identified. Please login.");
    return;
  }

  // =========================
  // LOAD ACCOUNTS
  // =========================
  function loadAccounts() {

    sel.innerHTML = "<option>Loading...</option>";

    fetch("http://localhost:8083/account/customer/" + customerId)
      .then(r => r.json())
      .then(data => {

        sel.innerHTML = "";

        if (!Array.isArray(data) || data.length === 0) {
          sel.innerHTML = "<option>No accounts found</option>";
          return;
        }

        data.forEach(acc => {
          const opt = document.createElement("option");

          opt.value = acc.accountNumber;

          opt.textContent =
            acc.accountType +
            " - " +
            acc.accountNumber +
            " - " +
            (acc.balance ?? 0) + " OMR";

          sel.appendChild(opt);
        });

      })
      .catch(() => {
        sel.innerHTML = "<option>Failed to load</option>";
      });
  }

  // =========================
  // SUBMIT TRANSACTION (FIXED FOR @RequestParam)
  // =========================
  document.getElementById("txnForm").addEventListener("submit", function (e) {
    e.preventDefault();

    const accountNumber = sel.value;
    const amount = document.getElementById("amount").value;
    const type = document.querySelector('input[name="type"]:checked').value;

    if (!accountNumber) return show("Select account");
    if (!amount || amount <= 0) return show("Enter valid amount");

    // ✅ IMPORTANT: Spring expects REQUEST PARAMS
    const url =
      API_BASE +
      "/transaction/" +
      type +
      "?accountNumber=" +
      encodeURIComponent(accountNumber) +
      "&amount=" +
      encodeURIComponent(amount);

    fetch(url, {
      method: "POST"
    })
    .then(async res => {

      const text = await res.text();

      if (res.ok) {
        show(type + " successful", true);
      } else {
        show(text || "Transaction failed");
      }

    })
    .catch(() => {
      show("Server not reachable");
    });

  });

  loadAccounts();

})();
</script>

</body>
</html>