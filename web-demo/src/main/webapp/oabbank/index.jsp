<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width,initial-scale=1">
  <title>OAB Bank - Home</title>
  <link href="assets/css/style.css" rel="stylesheet">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">
</head>
<body>
  <header class="oab-header">
    <div class="inner">
      <div class="brand">
        <div class="logo"><img src="assets/images/logo.svg" alt="OAB Logo" style="width:36px;height:36px"></div>
        <div>
          <h1>OAB Bank</h1>
          <div class="small muted">Modern Banking · Trusted Since 1998</div>
        </div>
      </div>

      <nav class="nav-links">
        <a href="index.jsp">Home</a>
        <a href="login.jsp">Login</a>
        <a href="register.jsp">Register</a>
        <a href="#about">About Us</a>
        <a href="#contact">Contact Us</a>
      </nav>

      <div>
        <button class="menu-toggle btn btn-ghost" aria-label="Toggle menu">Menu</button>
      </div>
    </div>
  </header>

  <div class="oab-container">
    <aside class="oab-sidebar">
      <div style="display:flex;align-items:center;justify-content:space-between;margin-bottom:8px">
        <strong>Navigation</strong>
        <button class="sidebar-collapse btn-ghost" title="Collapse">≡</button>
      </div>
      <div class="menu">
        <a href="#about" class="active"><span class="icon">🏦</span>About Us</a>
        <a href="#contact"><span class="icon">📞</span>Contact Us</a>
        <a href="#support"><span class="icon">💬</span>Customer Support</a>
        <a href="login.jsp"><span class="icon">🔐</span>Online Banking</a>
        <a href="register.jsp"><span class="icon">📝</span>Open Account</a>
      </div>
    </aside>

    <main class="oab-main">
      <section class="hero fade-in">
        <div class="hero-left">
          <h2>Welcome to OAB Bank — Banking Reimagined</h2>
          <p>Secure, modern, and personal banking with award-winning digital services, tailored loans, and wealth solutions.</p>
          <div class="cta">
            <a class="btn btn-primary" href="register.jsp">Open an Account</a>
            <a class="btn btn-ghost" href="login.jsp">Login to Online Banking</a>
          </div>
          <div style="margin-top:18px" class="chip">Trusted. Secure. Customer-first.</div>
        </div>
        <div class="hero-right">
          <h3 class="small">Quick Rates & Offers</h3>
          <div style="display:flex;gap:8px;margin-top:12px">
            <div class="card" style="flex:1">
              <div class="title">Savings Account</div>
              <div class="muted">Up to 3.5% APY</div>
            </div>
            <div class="card" style="flex:1">
              <div class="title">Home Loan</div>
              <div class="muted">Competitive rates from 4.2%</div>
            </div>
          </div>
        </div>
      </section>

      <section class="services">
        <div class="card">
          <div class="title">Personal Banking</div>
          <p class="muted">Checking, Savings, Cards, and more.</p>
        </div>
        <div class="card">
          <div class="title">Business Banking</div>
          <p class="muted">Tailored products for businesses of all sizes.</p>
        </div>
        <div class="card">
          <div class="title">Wealth Management</div>
          <p class="muted">Invest, plan, and grow your assets.</p>
        </div>
        <div class="card">
          <div class="title">Loans & Mortgages</div>
          <p class="muted">Flexible loan options and quick approval.</p>
        </div>
      </section>

      <section id="about" class="why-choose">
        <div>
          <h3>Why Choose OAB Bank?</h3>
          <ul>
            <li>Secure online banking with 24/7 monitoring</li>
            <li>Personalized financial advisers</li>
            <li>Competitive rates and transparent fees</li>
            <li>Fast, friendly customer support</li>
          </ul>
        </div>
        <div>
          <div class="counters">
            <div class="counter card" data-target="250000">0</div>
            <div class="counter card" data-target="12500">0</div>
            <div class="counter card" data-target="98">0</div>
          </div>
          <div style="display:flex;gap:6px;margin-top:8px">
            <div class="small muted">Customers</div>
            <div class="small muted">Accounts</div>
            <div class="small muted">Countries</div>
          </div>
        </div>
      </section>

      <section class="testimonials">
        <div class="testimonial card">
          <strong>Julia M.</strong>
          <p class="muted">"OAB's digital app made refinancing my home easy. Friendly staff and fast approvals."</p>
        </div>
        <div class="testimonial card">
          <strong>Ravi K.</strong>
          <p class="muted">"Their customer support helped me secure a business loan with great terms."</p>
        </div>
      </section>

      <section class="card" style="margin-top:18px">
        <h4>Latest News</h4>
        <ul class="muted">
          <li>OAB launches new rewards card - May 2026</li>
          <li>Mobile banking upgrade rolled out - Mar 2026</li>
        </ul>
      </section>

      <footer id="contact" class="oab-footer">
        <div class="grid">
          <div>
            <img src="assets/images/logo.svg" alt="logo" style="width:48px;height:48px">
            <p class="small">OAB Bank · Excellence in banking and finance</p>
          </div>
          <div>
            <h4>Quick Links</h4>
            <a href="login.jsp">Login</a><br>
            <a href="register.jsp">Register</a>
          </div>
          <div>
            <h4>Services</h4>
            <div class="small">Savings · Loans · Cards · Wealth</div>
          </div>
          <div>
            <h4>Contact</h4>
            <div class="small">Email: support@oabbank.com</div>
            <div class="small">Phone: +1 (800) 555-0100</div>
            <div style="margin-top:8px">
              <a class="small" href="#">Twitter</a> · <a class="small" href="#">LinkedIn</a>
            </div>
          </div>
        </div>
        <div style="margin-top:12px;text-align:center;opacity:0.9">&copy; 2026 OAB Bank. All rights reserved.</div>
      </footer>
    </main>
  </div>

  <script src="assets/js/main.js"></script>
</body>
</html>
