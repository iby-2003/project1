<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width,initial-scale=1">
  <title>Transactions - OAB</title>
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
      <h3>Transaction History</h3>
      <div class="form-group">
        <label for="accSelect">Select Account</label>
        <select id="accSelect"></select>
      </div>
      <div style="display:flex;gap:12px;align-items:center;margin-bottom:12px">
        <label><input type="checkbox" id="recentOnly"> Show recent only</label>
        <button class="btn btn-primary" id="btnLoad">Load</button>
      </div>
      <div id="txList" class="services">Select an account and click Load.</div>
    </div>
  </main>

  <footer class="oab-footer"><div class="grid"></div></footer>

  <script src="<%=request.getContextPath()%>/oabbank/assets/js/main.js"></script>
  <script>
  (function(){
    const API_BASE = 'http://localhost:8083';
    const API_BASE2 = 'http://localhost:8086';
    const params = new URLSearchParams(window.location.search);
    const customerId = params.get('customerId') || localStorage.getItem('oab_customerId');
    const accSelect = document.getElementById('accSelect'); const txList = document.getElementById('txList'); const recentOnly = document.getElementById('recentOnly');

    function loadAccounts(){ accSelect.innerHTML = '<option>Loading...</option>'; fetch(API_BASE + '/account/customer/' + encodeURIComponent(customerId)).then(r=>r.json()).then(data=>{ accSelect.innerHTML=''; if(!Array.isArray(data)||data.length===0){ accSelect.innerHTML='<option value="">No accounts</option>'; return; } data.forEach(acc=>{ const o=document.createElement('option'); o.value=acc.accountNumber||acc.number; o.textContent=(acc.type||acc.accountType)+' • '+(acc.accountNumber||acc.number); accSelect.appendChild(o); }); }).catch(()=>{ accSelect.innerHTML='<option>Error loading</option>'; }); }

    document.getElementById('btnLoad').addEventListener('click', function(){ const acct = accSelect.value; if(!acct){ txList.innerHTML = '<div class="muted">Select an account</div>'; return; } txList.innerHTML='Loading...'; const q = recentOnly.checked ? '?recent=true' : ''; fetch(API_BASE2 + '/transaction/history/' + encodeURIComponent(acct) + q).then(r=>r.json()).then(data=>{ txList.innerHTML=''; if(!Array.isArray(data)||data.length===0){ txList.innerHTML='<div class="muted">No transactions found</div>'; return; } data.forEach(tx=>{ const card = document.createElement('div'); card.className='card'; card.innerHTML = '<div><strong>' + (tx.type||tx.transactionType) + '</strong></div><div class="muted">' + (tx.amount || '-') + ' OMR</div>'; card.style.cursor='pointer'; card.addEventListener('click', ()=>{ const id = tx.transactionId || tx.id; if(id) window.location.href = '<%=request.getContextPath()%>/oabbank/transactionDetails.jsp?transactionId=' + encodeURIComponent(id); }); txList.appendChild(card); }); }).catch(()=>{ txList.innerHTML = '<div class="muted">Unable to load transactions</div>'; }); });

    if(customerId) loadAccounts(); else txList.innerHTML = '<div class="muted">Customer not identified. Please login.</div>';
  })();
  </script>
</body>
</html>
