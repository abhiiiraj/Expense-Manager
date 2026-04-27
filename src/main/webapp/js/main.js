document.addEventListener('DOMContentLoaded', () => {
    // 1. Toast Notification System
    setupToastSystem();

    // 2. Interactive Form Validation
    setupFormValidation();

    // 3. Initialize Charts if on Dashboard
    if (document.getElementById('expenseChart')) {
        initDashboardChart();
    }
});

function setupToastSystem() {
    // Check for existing alerts from server parameters and convert to Toasts
    const oldAlerts = document.querySelectorAll('.alert');
    if (oldAlerts.length > 0) {
        oldAlerts.forEach(alert => {
            let type = 'success';
            if (alert.classList.contains('error')) type = 'error';
            if (alert.classList.contains('warning')) type = 'warning';
            
            showToast(alert.textContent, type);
            alert.style.display = 'none'; // Hide the original alert
        });
    }
}

function showToast(message, type = 'success') {
    let container = document.getElementById('toast-container');
    if (!container) {
        container = document.createElement('div');
        container.id = 'toast-container';
        document.body.appendChild(container);
    }

    const toast = document.createElement('div');
    toast.className = `toast ${type}`;
    
    const textNode = document.createElement('span');
    textNode.textContent = message;
    
    const closeBtn = document.createElement('button');
    closeBtn.className = 'toast-close';
    closeBtn.innerHTML = '&times;';
    closeBtn.onclick = () => {
        toast.style.animation = 'fadeOutRight 0.3s ease-in forwards';
        setTimeout(() => toast.remove(), 300);
    };

    toast.appendChild(textNode);
    toast.appendChild(closeBtn);
    container.appendChild(toast);

    // Auto remove after 5 seconds
    setTimeout(() => {
        if (document.body.contains(toast)) {
            toast.style.animation = 'fadeOutRight 0.3s ease-in forwards';
            setTimeout(() => toast.remove(), 300);
        }
    }, 5000);
}

function setupFormValidation() {
    const forms = document.querySelectorAll('form');
    forms.forEach(form => {
        form.addEventListener('submit', (e) => {
            let isValid = true;
            const inputs = form.querySelectorAll('input[required], select[required]');
            
            inputs.forEach(input => {
                if (!input.value.trim()) {
                    isValid = false;
                    input.classList.remove('shake');
                    // trigger reflow
                    void input.offsetWidth;
                    input.classList.add('shake');
                    input.style.borderColor = 'var(--error-color)';
                } else {
                    input.style.borderColor = 'var(--card-border)';
                }
            });

            if (!isValid) {
                e.preventDefault();
                showToast('Please fill in all required fields.', 'error');
            } else {
                // Change button state to loading
                const btn = form.querySelector('button[type="submit"]');
                if (btn) {
                    btn.textContent = 'Processing...';
                    btn.style.opacity = '0.8';
                    btn.style.cursor = 'wait';
                }
            }
        });

        // Clear error style on input
        const allInputs = form.querySelectorAll('input, select');
        allInputs.forEach(input => {
            input.addEventListener('input', () => {
                input.style.borderColor = '';
                input.classList.remove('shake');
            });
        });
    });
}

function initDashboardChart() {
    // Parse data from the table
    const table = document.querySelector('table');
    if (!table) return;

    const rows = table.querySelectorAll('tbody tr');
    const categories = {};
    let totalSpent = 0;

    rows.forEach(row => {
        const cells = row.querySelectorAll('td');
        if (cells.length >= 4) {
            const category = cells[1].textContent.trim();
            const amountStr = cells[3].textContent.trim().replace('$', '');
            const amount = parseFloat(amountStr);
            
            if (!isNaN(amount)) {
                categories[category] = (categories[category] || 0) + amount;
                totalSpent += amount;
            }
        }
    });

    const labels = Object.keys(categories);
    const data = Object.values(categories);

    // If no data, hide chart container
    if (data.length === 0) {
        document.getElementById('expenseChart').style.display = 'none';
        return;
    }

    const ctx = document.getElementById('expenseChart').getContext('2d');
    
    // Set global default color for chart labels to be visible on dark bg
    Chart.defaults.color = '#f8fafc';
    Chart.defaults.borderColor = 'rgba(255, 255, 255, 0.1)';

    new Chart(ctx, {
        type: 'doughnut',
        data: {
            labels: labels,
            datasets: [{
                data: data,
                backgroundColor: [
                    '#6366f1', // Indigo
                    '#ec4899', // Pink
                    '#10b981', // Emerald
                    '#f59e0b', // Amber
                    '#8b5cf6', // Violet
                    '#06b6d4', // Cyan
                    '#ef4444'  // Red
                ],
                borderWidth: 0,
                hoverOffset: 10
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: {
                legend: {
                    position: 'right',
                    labels: {
                        color: '#f8fafc',
                        padding: 20,
                        font: {
                            family: "'Inter', sans-serif",
                            size: 13
                        }
                    }
                },
                tooltip: {
                    backgroundColor: 'rgba(15, 23, 42, 0.9)',
                    titleFont: { family: "'Inter', sans-serif", size: 14 },
                    bodyFont: { family: "'Inter', sans-serif", size: 14 },
                    padding: 12,
                    cornerRadius: 8,
                    callbacks: {
                        label: function(context) {
                            let label = context.label || '';
                            if (label) {
                                label += ': ';
                            }
                            if (context.parsed !== null) {
                                label += new Intl.NumberFormat('en-US', { style: 'currency', currency: 'USD' }).format(context.parsed);
                            }
                            return label;
                        }
                    }
                }
            },
            animation: {
                animateScale: true,
                animateRotate: true,
                duration: 1500,
                easing: 'easeOutQuart'
            }
        }
    });
}
