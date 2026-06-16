<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">

<title>Transfer Funds - OAB</title>

<link href="<%=request.getContextPath()%>/oabbank/assets/css/style.css" rel="stylesheet">

</head>

<body>

<header class="oab-header">
  <div class="inner">
    <h1>OAB Bank</h1>
    <a href="<%=request.getContextPath()%>/oabbank/dashboard.jsp">
      Dashboard
    </a>
  </div>
</header>

<main style="padding:28px">

  <div class="form-card">

    <h3>Transfer Funds</h3>

    <div class="form-msg hidden"></div>

    <form id="transferForm">

      <!-- FROM ACCOUNT -->
      <div class="form-group">
        <label>From Account</label>
        <select id="fromAcc">
          <option>Loading...</option>
        </select>
      </div>

      <!-- TO ACCOUNT -->
      <div class="form-group">
        <label>To Account</label>
        <select id="toAcc">
          <option>Loading...</option>
        </select>
      </div>

      <!-- AMOUNT -->
      <div class="form-group">
        <label>Amount (OMR)</label>
        <input
          id="amount"
          type="number"
          min="0.001"
          step="0.001">
      </div>

      <button class="btn btn-primary" type="submit">
        Transfer
      </button>

    </form>

  </div>

</main>

<script>
(function () {

  const API_BASE = "http://localhost:8086";
  const ACCOUNT_API = "http://localhost:8083";

  // SAME AS WORKING PAGE
  const customerId = sessionStorage.getItem("customerId");

  const msg = document.querySelector(".form-msg");
  const fromSel = document.getElementById("fromAcc");
  const toSel = document.getElementById("toAcc");

  function show(text, ok=false){
    msg.classList.remove("hidden");
    msg.style.color = ok ? "green" : "red";
    msg.textContent = text;
  }

  if (!customerId) {
    show("Customer not identified. Please login.");
    return;
  }

  // ==========================
  // LOAD ACCOUNTS
  // ==========================
  function loadAccounts() {

    fromSel.innerHTML =
        "<option value=''>Select Account</option>";

    toSel.innerHTML =
        "<option value=''>Select Account</option>";

    fetch(ACCOUNT_API + "/account/customer/" + customerId)
        .then(response => {

            if (!response.ok) {
                throw new Error("Failed to fetch accounts");
            }

            return response.json();
        })
        .then(accounts => {

            console.log("Accounts received:", accounts);

            if (!accounts || accounts.length === 0) {

                fromSel.innerHTML =
                    "<option value=''>No accounts found</option>";

                toSel.innerHTML =
                    "<option value=''>No accounts found</option>";

                return;
            }

            accounts.forEach(acc => {

                // Handle possible field names
                const accountNumber =
                    acc.accountNumber ||
                    acc.accountNo ||
                    acc.account_number ||
                    "";

                const accountType =
                    acc.accountType ||
                    "Account";

                const balance =
                    acc.balance || 0;

                const text =
                    accountType +
                    " - " +
                    accountNumber +
                    " - " +
                    balance +
                    " OMR";

                const fromOption =
                    document.createElement("option");

                fromOption.value = accountNumber;
                fromOption.textContent = text;

                const toOption =
                    document.createElement("option");

                toOption.value = accountNumber;
                toOption.textContent = text;

                fromSel.appendChild(fromOption);
                toSel.appendChild(toOption);

            });

        })
        .catch(error => {

            console.error(error);

            fromSel.innerHTML =
                "<option value=''>Failed to load</option>";

            toSel.innerHTML =
                "<option value=''>Failed to load</option>";

            show("Unable to load accounts");
        });
}

  // ==========================
  // TRANSFER
  // ==========================
  document
    .getElementById("transferForm")
    .addEventListener("submit", function(e){

      e.preventDefault();

      const fromAccount =
        fromSel.value;

      const toAccount =
        toSel.value;

      const amount =
        document.getElementById("amount").value;

      if (!fromAccount)
        return show("Select source account");

      if (!toAccount)
        return show("Select destination account");

      if (fromAccount === toAccount)
        return show("Cannot transfer to same account");

      if (!amount || amount <= 0)
        return show("Enter valid amount");

      const url =
        API_BASE +
        "/transaction/transfer" +
        "?fromAccount=" +
        encodeURIComponent(fromAccount) +
        "&toAccount=" +
        encodeURIComponent(toAccount) +
        "&amount=" +
        encodeURIComponent(amount);

      fetch(url,{
        method:"POST"
      })
      .then(async res => {

        const text = await res.text();

        if (res.ok) {

          show(
            "Transfer successful",
            true
          );

          document.getElementById("amount").value = "";

          loadAccounts();

        } else {

          show(
            text || "Transfer failed"
          );

        }

      })
      .catch(err => {

        console.error(err);

        show("Server not reachable");

      });

    });

  loadAccounts();

})();

</script>

</body>
</html>