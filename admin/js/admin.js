// Admin Panel JavaScript

// Initialize admin panel
document.addEventListener('DOMContentLoaded', function() {
    initializeAdminPanel();
});

function initializeAdminPanel() {
    setupSidebar();
    setupSearchFilters();
    setupDataTables();
    loadDashboardStats();
}

// Sidebar functionality
function setupSidebar() {
    const sidebarToggle = document.querySelector('.sidebar-toggle');
    const sidebar = document.querySelector('.admin-sidebar');
    const main = document.querySelector('.admin-main');
    
    if (sidebarToggle) {
        sidebarToggle.addEventListener('click', function() {
            sidebar.classList.toggle('active');
        });
    }
    
    // Close sidebar on mobile when clicking outside
    document.addEventListener('click', function(event) {
        if (window.innerWidth <= 768) {
            if (!sidebar.contains(event.target) && !sidebarToggle.contains(event.target)) {
                sidebar.classList.remove('active');
            }
        }
    });
    
    // Set active nav item based on current page
    setActiveNavItem();
}

function setActiveNavItem() {
    const currentPage = window.location.pathname.split('/').pop();
    const navItems = document.querySelectorAll('.sidebar-nav .nav-item');
    
    navItems.forEach(item => {
        const link = item.querySelector('.nav-link');
        if (link.getAttribute('href') === currentPage) {
            item.classList.add('active');
        } else {
            item.classList.remove('active');
        }
    });
}

// Search and filter functionality
function setupSearchFilters() {
    const searchInput = document.getElementById('search');
    const userTypeFilter = document.getElementById('user-type');
    const statusFilter = document.getElementById('status');
    const districtFilter = document.getElementById('district');
    
    if (searchInput) {
        searchInput.addEventListener('input', debounce(handleSearch, 300));
    }
    
    if (userTypeFilter) {
        userTypeFilter.addEventListener('change', handleFilterChange);
    }
    
    if (statusFilter) {
        statusFilter.addEventListener('change', handleFilterChange);
    }
    
    if (districtFilter) {
        districtFilter.addEventListener('change', handleFilterChange);
    }
}

function handleSearch() {
    const searchTerm = document.getElementById('search').value.toLowerCase();
    const tableRows = document.querySelectorAll('tbody tr');
    
    tableRows.forEach(row => {
        const text = row.textContent.toLowerCase();
        if (text.includes(searchTerm)) {
            row.style.display = '';
        } else {
            row.style.display = 'none';
        }
    });
}

function handleFilterChange() {
    const userType = document.getElementById('user-type')?.value;
    const status = document.getElementById('status')?.value;
    const district = document.getElementById('district')?.value;
    
    const tableRows = document.querySelectorAll('tbody tr');
    
    tableRows.forEach(row => {
        let showRow = true;
        
        if (userType && userType !== '') {
            const rowType = row.querySelector('td:nth-child(5)')?.textContent.toLowerCase();
            if (rowType !== userType.toLowerCase()) {
                showRow = false;
            }
        }
        
        if (status && status !== '') {
            const rowStatus = row.querySelector('.status-badge')?.textContent.toLowerCase();
            if (rowStatus !== status.toLowerCase()) {
                showRow = false;
            }
        }
        
        if (district && district !== '') {
            const rowDistrict = row.querySelector('td:nth-child(5)')?.textContent.toLowerCase();
            if (rowDistrict !== district.toLowerCase()) {
                showRow = false;
            }
        }
        
        row.style.display = showRow ? '' : 'none';
    });
}

// Data tables functionality
function setupDataTables() {
    // Add sorting functionality to table headers
    const tableHeaders = document.querySelectorAll('th[data-sortable]');
    
    tableHeaders.forEach(header => {
        header.addEventListener('click', function() {
            const column = this.cellIndex;
            const table = this.closest('table');
            const tbody = table.querySelector('tbody');
            const rows = Array.from(tbody.querySelectorAll('tr'));
            
            // Remove existing sort indicators
            tableHeaders.forEach(h => h.classList.remove('sort-asc', 'sort-desc'));
            
            // Add sort indicator
            if (this.classList.contains('sort-asc')) {
                this.classList.remove('sort-asc');
                this.classList.add('sort-desc');
                rows.reverse();
            } else {
                this.classList.remove('sort-desc');
                this.classList.add('sort-asc');
                rows.sort((a, b) => {
                    const aText = a.cells[column].textContent;
                    const bText = b.cells[column].textContent;
                    return aText.localeCompare(bText);
                });
            }
            
            // Reorder rows
            rows.forEach(row => tbody.appendChild(row));
        });
    });
}

// Dashboard statistics
function loadDashboardStats() {
    // This would typically load data from an API
    // For now, we'll use static data
    updateStatCards();
}

function updateStatCards() {
    const statCards = document.querySelectorAll('.stat-card');
    
    statCards.forEach(card => {
        const numberElement = card.querySelector('.stat-number');
        const changeElement = card.querySelector('.stat-change');
        
        if (numberElement && changeElement) {
            // Animate number counting
            animateNumber(numberElement);
        }
    });
}

function animateNumber(element) {
    const target = parseInt(element.textContent.replace(/,/g, ''));
    const duration = 2000;
    const step = target / (duration / 16);
    let current = 0;
    
    const timer = setInterval(() => {
        current += step;
        if (current >= target) {
            current = target;
            clearInterval(timer);
        }
        element.textContent = Math.floor(current).toLocaleString();
    }, 16);
}

// Modal functionality
function showModal(modalId) {
    const modal = document.getElementById(modalId);
    if (modal) {
        modal.style.display = 'block';
        document.body.style.overflow = 'hidden';
    }
}

function closeModal(modalId) {
    const modal = document.getElementById(modalId);
    if (modal) {
        modal.style.display = 'none';
        document.body.style.overflow = 'auto';
    }
}

// User management functions
function viewUser(userId) {
    // Load user data and show modal
    loadUserData(userId);
    showModal('user-modal');
}

function editUser(userId) {
    // Redirect to edit user page
    window.location.href = `edit-user.html?id=${userId}`;
}

function deleteUser(userId) {
    if (confirm('Are you sure you want to delete this user? This action cannot be undone.')) {
        // Delete user logic
        console.log('Deleting user:', userId);
        // Show success message
        showNotification('User deleted successfully', 'success');
    }
}

function approveUser(userId) {
    if (confirm('Are you sure you want to approve this user?')) {
        // Approve user logic
        console.log('Approving user:', userId);
        showNotification('User approved successfully', 'success');
    }
}

function activateUser(userId) {
    if (confirm('Are you sure you want to activate this user?')) {
        // Activate user logic
        console.log('Activating user:', userId);
        showNotification('User activated successfully', 'success');
    }
}

// Farmer management functions
function viewFarmer(farmerId) {
    // Load farmer data and show modal
    loadFarmerData(farmerId);
    showModal('farmer-modal');
}

function editFarmer(farmerId) {
    // Redirect to edit farmer page
    window.location.href = `edit-farmer.html?id=${farmerId}`;
}

function deleteFarmer(farmerId) {
    if (confirm('Are you sure you want to delete this farmer? This action cannot be undone.')) {
        // Delete farmer logic
        console.log('Deleting farmer:', farmerId);
        showNotification('Farmer deleted successfully', 'success');
    }
}

function approveFarmer(farmerId) {
    if (confirm('Are you sure you want to approve this farmer?')) {
        // Approve farmer logic
        console.log('Approving farmer:', farmerId);
        showNotification('Farmer approved successfully', 'success');
    }
}

function activateFarmer(farmerId) {
    if (confirm('Are you sure you want to activate this farmer?')) {
        // Activate farmer logic
        console.log('Activating farmer:', farmerId);
        showNotification('Farmer activated successfully', 'success');
    }
}

function viewCrops(farmerId) {
    // Redirect to farmer's crops page
    window.location.href = `farmer-crops.html?id=${farmerId}`;
}

// Data loading functions
function loadUserData(userId) {
    // This would typically fetch data from an API
    // For now, we'll use mock data
    const userData = {
        id: userId,
        name: 'User Name',
        email: 'user@email.com',
        phone: '9876543210',
        type: 'Farmer',
        status: 'Active',
        date: '2025-01-15'
    };
    
    // Populate modal fields
    document.getElementById('modal-user-id').textContent = '#' + userData.id;
    document.getElementById('modal-user-name').textContent = userData.name;
    document.getElementById('modal-user-email').textContent = userData.email;
    document.getElementById('modal-user-phone').textContent = userData.phone;
    document.getElementById('modal-user-type').textContent = userData.type;
    document.getElementById('modal-user-status').textContent = userData.status;
    document.getElementById('modal-user-date').textContent = userData.date;
}

function loadFarmerData(farmerId) {
    // This would typically fetch data from an API
    // For now, we'll use mock data
    const farmerData = {
        id: farmerId,
        name: 'Farmer Name',
        email: 'farmer@email.com',
        phone: '9876543210',
        address: 'Farm Address, Village, District',
        district: 'Rajkot',
        size: '25.5 acres',
        experience: '15 years',
        crops: 'Wheat, Cotton, Groundnut',
        status: 'Active'
    };
    
    // Populate modal fields
    document.getElementById('modal-farmer-id').textContent = '#' + farmerData.id;
    document.getElementById('modal-farmer-name').textContent = farmerData.name;
    document.getElementById('modal-farmer-email').textContent = farmerData.email;
    document.getElementById('modal-farmer-phone').textContent = farmerData.phone;
    document.getElementById('modal-farmer-address').textContent = farmerData.address;
    document.getElementById('modal-farmer-district').textContent = farmerData.district;
    document.getElementById('modal-farmer-size').textContent = farmerData.size;
    document.getElementById('modal-farmer-experience').textContent = farmerData.experience;
    document.getElementById('modal-farmer-crops').textContent = farmerData.crops;
    document.getElementById('modal-farmer-status').textContent = farmerData.status;
}

// Notification system
function showNotification(message, type = 'info') {
    const notification = document.createElement('div');
    notification.className = `notification notification-${type}`;
    notification.innerHTML = `
        <div class="notification-content">
            <i class="fas fa-${getNotificationIcon(type)}"></i>
            <span>${message}</span>
            <button class="notification-close" onclick="this.parentElement.parentElement.remove()">
                <i class="fas fa-times"></i>
            </button>
        </div>
    `;
    
    // Add notification styles if not already present
    if (!document.getElementById('notification-styles')) {
        const styles = document.createElement('style');
        styles.id = 'notification-styles';
        styles.textContent = `
            .notification {
                position: fixed;
                top: 20px;
                right: 20px;
                z-index: 10000;
                background: white;
                border-radius: 8px;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
                padding: 1rem;
                min-width: 300px;
                animation: slideIn 0.3s ease;
            }
            
            .notification-content {
                display: flex;
                align-items: center;
                gap: 0.5rem;
            }
            
            .notification-success {
                border-left: 4px solid #28a745;
            }
            
            .notification-error {
                border-left: 4px solid #dc3545;
            }
            
            .notification-warning {
                border-left: 4px solid #ffc107;
            }
            
            .notification-info {
                border-left: 4px solid #17a2b8;
            }
            
            .notification-close {
                background: none;
                border: none;
                cursor: pointer;
                margin-left: auto;
                color: #6c757d;
            }
            
            @keyframes slideIn {
                from {
                    transform: translateX(100%);
                    opacity: 0;
                }
                to {
                    transform: translateX(0);
                    opacity: 1;
                }
            }
        `;
        document.head.appendChild(styles);
    }
    
    document.body.appendChild(notification);
    
    // Auto remove after 5 seconds
    setTimeout(() => {
        if (notification.parentElement) {
            notification.remove();
        }
    }, 5000);
}

function getNotificationIcon(type) {
    switch (type) {
        case 'success': return 'check-circle';
        case 'error': return 'exclamation-circle';
        case 'warning': return 'exclamation-triangle';
        case 'info': return 'info-circle';
        default: return 'info-circle';
    }
}

// Utility functions
function debounce(func, wait) {
    let timeout;
    return function executedFunction(...args) {
        const later = () => {
            clearTimeout(timeout);
            func(...args);
        };
        clearTimeout(timeout);
        timeout = setTimeout(later, wait);
    };
}

// Export functions for use in HTML
window.viewUser = viewUser;
window.editUser = editUser;
window.deleteUser = deleteUser;
window.approveUser = approveUser;
window.activateUser = activateUser;
window.viewFarmer = viewFarmer;
window.editFarmer = editFarmer;
window.deleteFarmer = deleteFarmer;
window.approveFarmer = approveFarmer;
window.activateFarmer = activateFarmer;
window.viewCrops = viewCrops;
window.closeModal = closeModal; 