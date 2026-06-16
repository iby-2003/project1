/* OAB Bank - Shared JS for interactivity */
document.addEventListener('DOMContentLoaded', function(){
  // Mobile sidebar toggle
  var menuBtn = document.querySelector('.menu-toggle');
  var sidebar = document.querySelector('.oab-sidebar');
  if(menuBtn && sidebar){
    menuBtn.addEventListener('click', function(){
      sidebar.classList.toggle('open');
    });
  }

  // Sidebar collapse for desktop (toggle class)
  var collapseBtn = document.querySelector('.sidebar-collapse');
  if(collapseBtn && sidebar){
    collapseBtn.addEventListener('click', function(){
      sidebar.classList.toggle('collapsed');
      sidebar.style.width = sidebar.classList.contains('collapsed') ? '76px' : '';
    });
  }

  // Password show/hide
  document.querySelectorAll('.pwd-toggle').forEach(function(btn){
    btn.addEventListener('click', function(e){
      var target = document.querySelector(this.dataset.target);
      if(!target) return;
      if(target.type === 'password'){ target.type = 'text'; this.textContent = 'Hide'; }
      else { target.type = 'password'; this.textContent = 'Show'; }
    });
  });

  // Password strength indicator
  var pwdInput = document.querySelector('#reg-password');
  var strengthBar = document.querySelector('#pwd-strength > i');
  if(pwdInput && strengthBar){
    pwdInput.addEventListener('input', function(){
      var v = this.value;
      var score = 0;
      if(v.length >= 8) score++;
      if(/[A-Z]/.test(v)) score++;
      if(/[0-9]/.test(v)) score++;
      if(/[^A-Za-z0-9]/.test(v)) score++;
      var pct = Math.min(100, (score/4)*100);
      strengthBar.style.width = pct + '%';
      if(pct<35) strengthBar.style.background = '#ef476f';
      else if(pct<70) strengthBar.style.background = '#ffb703';
      else strengthBar.style.background = 'linear-gradient(90deg,#d4af37,#ffd66b)';
    });
  }

  // Simple form validation with nice messages
  document.querySelectorAll('form[data-validate]').forEach(function(form){
    form.addEventListener('submit', function(e){
      var valid = true;
      var firstInvalid = null;
      this.querySelectorAll('[data-required]').forEach(function(input){
        var val = input.value.trim();
        if(!val){
          valid = false; input.classList.add('invalid');
          if(!firstInvalid) firstInvalid = input;
        } else input.classList.remove('invalid');
      });
      // email pattern
      var email = this.querySelector('input[type=email]');
      if(email && email.value){
        var re = /^[^@\s]+@[^@\s]+\.[^@\s]+$/;
        if(!re.test(email.value)){ valid=false; email.classList.add('invalid'); if(!firstInvalid) firstInvalid=email; }
      }
      if(!valid){ e.preventDefault(); if(firstInvalid) firstInvalid.focus(); var msg = this.querySelector('.form-msg'); if(msg){ msg.textContent = 'Please correct the highlighted fields.'; msg.classList.remove('hidden'); }}
      else {
        // show success for demo and prevent real submission
        e.preventDefault(); var msg = this.querySelector('.form-msg'); if(msg){ msg.textContent = 'Success! Thank you. (Demo page — no server submit)'; msg.classList.remove('hidden'); msg.style.color='green'; }
      }
    });
  });

  // Animated counters
  document.querySelectorAll('.counter[data-target]').forEach(function(el){
    var target = parseInt(el.dataset.target,10)||0; var duration = 1600; var start = 0; var step = Math.ceil(target/(duration/16));
    function run(){
      start += step; if(start>=target){ el.textContent = target; } else { el.textContent = start; requestAnimationFrame(run); }
    }
    run();
  });

  // Smooth scroll for anchor links
  document.querySelectorAll('a[href^="#"]').forEach(function(a){
    a.addEventListener('click', function(e){
      var id = this.getAttribute('href'); if(id.length>1){ e.preventDefault(); var target = document.querySelector(id); if(target) target.scrollIntoView({behavior:'smooth',block:'start'}); }
    });
  });
  
  
});
