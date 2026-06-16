<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width,initial-scale=1">
  <title>Create Account</title>

  <!-- Google Font -->
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">

  <style>
    body {
      font-family: 'Poppins', sans-serif;
      background: #f4f7fb;
      margin: 0;
      padding: 0;
    }

    .container {
      max-width: 500px;
      margin: 60px auto;
      background: #fff;
      padding: 30px;
      border-radius: 12px;
      box-shadow: 0 10px 25px rgba(0,0,0,0.08);
    }

    h2 {
      text-align: center;
      margin-bottom: 20px;
      color: #1f3c88;
    }

    label {
      font-weight: 600;
      display: block;
      margin-top: 15px;
      margin-bottom: 5px;
      color: #333;
    }

    select, input {
      width: 100%;
      padding: 12px;
      border: 1px solid #ddd;
      border-radius: 8px;
      outline: none;
      font-size: 14px;
    }

    select:focus, input:focus {
      border-color: #1f3c88;
    }

    button {
      width: 100%;
      margin-top: 20px;
      padding: 12px;
      background: #1f3c88;
      color: white;
      border: none;
      border-radius: 8px;
      font-size: 15px;
      cursor: pointer;
      transition: 0.3s;
    }

    button:hover {
      background: #16306b;
    }

    #msg {
      text-align: center;
      margin-bottom: 10px;
      font-weight: 600;
    }
  </style>
</head>

<body>

<div class="container">

  <h2>Create Account</h2>

  <div id="msg"></div>

  <form id="form">

    <label>Account Type</label>
    <select id="type">
      <option value="SAVINGS">SAVINGS</option>
      <option value="BASIC">BASIC</option>
      <option value="CREDIT">CREDIT</option>
    </select>

    <label>Initial Balance (OMR)</label>
    <input id="balance" type="number" value="0" min="0" step="0.01">

    <button type="submit">Create Account</button>

  </form>

</div>

<script>
(function(){

  const API = "http://localhost:8083";

  const customerId = sessionStorage.getItem("customerId");

  const msg = document.getElementById("msg");

  function show(t, ok=false){
    msg.style.color = ok ? "green" : "red";
    msg.innerText = t;
  }

  if (!customerId) {
    show("Customer not logged in");
    return;
  }

  document.getElementById("form").addEventListener("submit", function(e){
    e.preventDefault();

    const type = document.getElementById("type").value;
    const balance = document.getElementById("balance").value;

    fetch(API + "/account/create", {
      method: "POST",
      headers: {"Content-Type":"application/json"},
      body: JSON.stringify({
        customerId: customerId,
        accountType: type,
        balance: balance
      })
    })
    .then(async res => {
      let data = {};
      try { data = await res.json(); } catch(e){}

      if (res.ok) {
        show("Account created successfully", true);

        setTimeout(() => {
          window.location.href = "dashboard.jsp";
        }, 900);

      } else {
        show(data.message || "Failed to create account");
      }
    })
    .catch(() => show("Server error"));

  });

})();
</script>

</body>
</html>