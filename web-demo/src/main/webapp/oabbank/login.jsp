<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width,initial-scale=1">
  <title>OAB Bank - Login</title>

  <link href="assets/css/style.css" rel="stylesheet">
</head>

<body>

<header class="oab-header">
  <div class="inner">
    <h1>OAB Bank</h1>
  </div>
</header>

<main style="padding:28px">

  <div class="form-card">

    <h2>Login</h2>

    <div class="form-msg hidden"></div>

    <form id="loginForm">

      <div class="form-group">
        <label>Email</label>
        <input id="email" type="email" required>
      </div>

      <div class="form-group">
        <label>Password</label>
        <input id="password" type="password" required>
      </div>

      <button class="btn btn-primary" type="submit">Login</button>

    </form>

  </div>

</main>

<script>
(function(){

  const form = document.getElementById("loginForm");
  const msg = document.querySelector(".form-msg");

  function show(text, ok=false){
    msg.classList.remove("hidden");
    msg.style.color = ok ? "green" : "red";
    msg.textContent = text;
  }

  form.addEventListener("submit", function(e){
    e.preventDefault();

    const email = document.getElementById("email").value;
    const password = document.getElementById("password").value;

    fetch("http://localhost:8082/customer/login", {
      method: "POST",
      headers: {
        "Content-Type": "application/json"
      },
      body: JSON.stringify({
        customerEmail: email,
        password: password
      })
    })
    .then(async res => {

      let data = {};
      try { data = await res.json(); } catch(e){}

      if (res.ok) {

        show("Login successful", true);

        // 🔥 CRITICAL FIX: STORE CUSTOMER ID
        if (data.customerId) {
          sessionStorage.setItem("customerId", data.customerId);
        }

        setTimeout(() => {
          window.location.href = "dashboard.jsp";
        }, 800);

      } else {
        show(data.message || "Login failed");
      }

    })
    .catch(() => show("Server error"));

  });

})();
</script>

</body>
</html>