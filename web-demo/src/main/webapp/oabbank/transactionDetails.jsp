<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width,initial-scale=1">
  <title>Transaction Details - OAB</title>
  <link href="<%=request.getContextPath()%>/oabbank/assets/css/style.css" rel="stylesheet">
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">
</head>
<body>
  <header class="oab-header">
    <div class="inner">
      <div class="brand">
        <div class="logo"><img src="<%=request.getContextPath()%>/oabbank/assets/images/logo.svg" alt="OAB Logo" style="width:36px;height:36px"></div>
        <div>
          <h1>OAB Bank</h1>
        </div>
      </div>
      <nav class="nav-links">
        <a href="<%=request.getContextPath()%>/oabbank/dashboard.jsp">Dashboard</a>
      </nav>
      <div>
        <button class="menu-toggle btn btn-ghost">Menu</button>
      </div>
    </div>
  </header>

  <main style="padding:28px">
    <div class="card">
      <h3>Transaction Details</h3>
      <div id="txDetail">Loading...</div>
    </div>
  </main>

  <footer class="oab-footer"><div class="grid"></div></footer>

  <script src="<%=request.getContextPath()%>/oabbank/assets/js/main.js"></script>
  <script>
  (function(){
    const API_BASE = 'http://localhost:8082';
    const params = new URLSearchParams(window.location.search);
    const txId = params.get('transactionId');
    const el = document.getElementById('txDetail');
    if(!txId){ el.textContent = 'Transaction ID missing'; return; }
    fetch(API_BASE + '/transactions/' + encodeURIComponent(txId)).then(r=>r.json()).then(data=>{
      el.innerHTML = '<div><strong>Type:</strong> ' + (data.type||data.transactionType) + '</div>' +
                     '<div><strong>Amount:</strong> ' + (data.amount || '-') + ' OMR</div>' +
                     '<div><strong>Date:</strong> ' + (data.date || data.timestamp || '-') + '</div>' +
                     '<div><strong>From:</strong> ' + (data.fromAccount || data.sourceAccount || '-') + '</div>' +
                     '<div><strong>To:</strong> ' + (data.toAccount || data.destinationAccount || '-') + '</div>' +
                     '<div><strong>Transaction ID:</strong> ' + (data.transactionId || data.id || '-') + '</div>' +
                     '<div class="muted">Description: ' + (data.description || '-') + '</div>';
    }).catch(()=> el.textContent = 'Unable to load transaction');
  })();
  </script>
</body>
</html>
