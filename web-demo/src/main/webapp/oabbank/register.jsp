<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width,initial-scale=1">
  <title>OAB Bank - Register</title>
  <link href="assets/css/style.css" rel="stylesheet">
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">
</head>
<body>
  <header class="oab-header">
    <div class="inner">
      <div class="brand">
        <div class="logo"><img src="assets/images/logo.svg" alt="OAB Logo" style="width:36px;height:36px"></div>
        <div>
          <h1>OAB Bank</h1>
        </div>
      </div>
      <nav class="nav-links">
        <a href="index.jsp">Home</a>
        <a href="login.jsp">Login</a>
        <a href="register.jsp" class="active">Register</a>
      </nav>
      <div>
        <button class="menu-toggle btn btn-ghost">Menu</button>
      </div>
    </div>
  </header>

  <main style="padding:28px">
    <div class="form-card fade-in">
      <h2 class="text-center">Open Your Account</h2>
      <p class="small text-center muted">Create your OAB Bank online profile in just a few steps.</p>

      <form data-validate action="http://localhost:8082/customer/register" method="POST" id="registerForm" >
        <div class="form-msg hidden" style="margin-bottom:10px;color:#d33"></div>
        <div class="form-group">
          <label for="fullname">Full Name</label>
          <input id="fullname" type="text" name="customerName" data-required placeholder="John Doe">
        </div>

        <div class="form-group">
          <label for="email">Email Address</label>
          <input id="email" type="email" name="customerEmail" data-required placeholder="name@domain.com">
        </div>

        <div class="form-group">
          <label for="phone">Phone Number</label>
          <input id="phone" type="tel" name="phone" data-required placeholder="+968 1234 5678">
        </div>

        <div class="form-group">
          <label for="age">Age</label>
          <input id="age" type="number" name="age" min="18" max="120" data-required placeholder="18">
        </div>

        <div class="form-group">
          <label for="reg-password">Password</label>
          <div class="password-row">
            <input id="reg-password" type="password" name="password" data-required placeholder="Create a secure password" style="flex:1">
            <button type="button" class="pwd-toggle" data-target="#reg-password">Show</button>
          </div>
          <div id="pwd-strength" class="strength" style="margin-top:10px"><i></i></div>
          <div class="small muted" style="margin-top:8px">Use at least 8 characters with numbers and special symbols.</div>
        </div>

        <div style="display:flex;gap:8px;align-items:center;margin-top:6px">
          <button class="btn btn-primary" type="submit">Create Account</button>
          <a class="btn btn-ghost" href="login.jsp">Have an account? Login</a>
        </div>
      </form>
    </div>
  </main>

  <script src="assets/js/main.js"> </script>
  
  <script>
(function () {

    const form = document.getElementById('registerForm');

    const fullname = document.getElementById('fullname');
    const email = document.getElementById('email');
    const phone = document.getElementById('phone');
    const age = document.getElementById('age');
    const password = document.getElementById('reg-password');

    const formStatus = document.querySelector('.form-msg');
    const submitBtn = form.querySelector('button[type="submit"]');

    function showMessage(message, isError = true) {
        formStatus.classList.remove('hidden');
        formStatus.style.color = isError ? '#d33' : 'green';
        formStatus.textContent = message;
    }

    function validateAll() {

        if (fullname.value.trim() === '') {
            showMessage('Full name is required');
            return false;
        }

        if (email.value.trim() === '') {
            showMessage('Email is required');
            return false;
        }

        const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

        if (!emailPattern.test(email.value.trim())) {
            showMessage('Please enter a valid email address');
            return false;
        }

        if (phone.value.trim() === '') {
            showMessage('Phone number is required');
            return false;
        }

        if (age.value.trim() === '') {
            showMessage('Age is required');
            return false;
        }

        if (parseInt(age.value) < 18) {
            showMessage('You must be at least 18 years old');
            return false;
        }

        if (password.value.length < 8) {
            showMessage('Password must be at least 8 characters');
            return false;
        }

        return true;
    }

    form.addEventListener('submit', function (e) {

        e.preventDefault();

        formStatus.classList.add('hidden');
        formStatus.textContent = '';

        if (!validateAll()) {
            return;
        }

        const payload = {
            customerName: fullname.value.trim(),
            customerEmail: email.value.trim(),
            phone: phone.value.trim(),
            age: parseInt(age.value),
            password: password.value
        };

        submitBtn.disabled = true;
        submitBtn.textContent = 'Creating...';

        fetch('http://localhost:8082/customer/register', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify(payload)
        })
        .then(async response => {

            let data;

            try {
                data = await response.json();
            } catch (err) {
                data = {};
            }

            if (response.ok) {

                showMessage(
                    data.message || 'Registration successful. Redirecting...',
                    false
                );

                form.reset();

                setTimeout(() => {
                    window.location.href = 'login.jsp';
                }, 1500);

            } else {

                showMessage(
                    data.error ||
                    data.message ||
                    'Registration failed'
                );
            }
        })
        .catch(error => {

            console.error(error);

            showMessage(
                'Unable to connect to registration service'
            );
        })
        .finally(() => {

            submitBtn.disabled = false;
            submitBtn.textContent = 'Create Account';
        });
    });

})();
</script>
  
</body>
</html>
