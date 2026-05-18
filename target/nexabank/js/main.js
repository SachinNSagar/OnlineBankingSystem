/* ============================================================
   NexaBank — Main JavaScript
   ============================================================ */

// ---- Modal helpers ----
function openModal(id) {
  document.getElementById(id).classList.add('open');
}
function closeModal(id) {
  document.getElementById(id).classList.remove('open');
}
// Close modal on backdrop click
document.addEventListener('click', function(e) {
  if (e.target.classList.contains('modal-overlay')) {
    e.target.classList.remove('open');
  }
});

// ---- Auto-dismiss alerts after 4s ----
document.addEventListener('DOMContentLoaded', function() {
  const alerts = document.querySelectorAll('.alert[data-auto-dismiss]');
  alerts.forEach(function(alert) {
    setTimeout(function() {
      alert.style.opacity = '0';
      alert.style.transition = 'opacity 0.4s';
      setTimeout(function() { alert.remove(); }, 400);
    }, 4000);
  });
});

// ---- Confirm delete ----
function confirmDelete(formId, message) {
  if (confirm(message || 'Are you sure you want to delete this record? This cannot be undone.')) {
    document.getElementById(formId).submit();
  }
}

// ---- Sidebar mobile toggle ----
function toggleSidebar() {
  document.querySelector('.sidebar').classList.toggle('open');
}

// ---- Populate edit modals dynamically ----
function populateModal(modalId, data) {
  const modal = document.getElementById(modalId);
  if (!modal) return;
  Object.keys(data).forEach(function(key) {
    const el = modal.querySelector('[name="' + key + '"]');
    if (el) el.value = data[key];
  });
  openModal(modalId);
}

// ---- Transfer — toggle to-account field ----
document.addEventListener('DOMContentLoaded', function() {
  const typeSelect = document.getElementById('txType');
  const toGroup    = document.getElementById('toAccountGroup');
  if (typeSelect && toGroup) {
    function toggleToAccount() {
      toGroup.style.display = typeSelect.value === 'transfer' ? 'block' : 'none';
    }
    typeSelect.addEventListener('change', toggleToAccount);
    toggleToAccount();
  }
});

// ---- Simple client-side table search ----
function filterTable(inputId, tableId) {
  const input = document.getElementById(inputId);
  if (!input) return;
  input.addEventListener('keyup', function() {
    const filter = this.value.toLowerCase();
    const rows   = document.querySelectorAll('#' + tableId + ' tbody tr');
    rows.forEach(function(row) {
      row.style.display = row.textContent.toLowerCase().includes(filter) ? '' : 'none';
    });
  });
}

// ---- Number formatter ----
function formatCurrency(amount) {
  return new Intl.NumberFormat('en-US', { style: 'currency', currency: 'USD' }).format(amount);
}

// ---- Highlight active nav link ----
document.addEventListener('DOMContentLoaded', function() {
  const path  = window.location.pathname;
  const links = document.querySelectorAll('.nav-link');
  links.forEach(function(link) {
    if (link.getAttribute('href') && path.endsWith(link.getAttribute('href').split('?')[0])) {
      link.classList.add('active');
    }
  });
  filterTable('tableSearch', 'dataTable');
});
