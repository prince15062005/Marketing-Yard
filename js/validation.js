// Validation JavaScript for Rajkot Marketing Yard
// Contains essential form validation functions for ASP.NET integration

// Global MarketingYard object for common functionality
const MarketingYard = {
    // Logout function
    logout: function() {
        if (confirm('Are you sure you want to logout?')) {
            // This will be handled by ASP.NET
            window.location.href = '../index.html';
        }
    },

    // Mobile navigation functionality
    initMobileNav: function() {
        const hamburger = document.querySelector('.hamburger');
        const navMenu = document.querySelector('.nav-menu');
        
        if (hamburger && navMenu) {
            hamburger.addEventListener('click', function() {
                hamburger.classList.toggle('active');
                navMenu.classList.toggle('active');
            });

            // Close menu when clicking on a link
            const navLinks = document.querySelectorAll('.nav-link');
            navLinks.forEach(link => {
                link.addEventListener('click', function() {
                    hamburger.classList.remove('active');
                    navMenu.classList.remove('active');
                });
            });

            // Close menu when clicking outside
            document.addEventListener('click', function(event) {
                if (!hamburger.contains(event.target) && !navMenu.contains(event.target)) {
                    hamburger.classList.remove('active');
                    navMenu.classList.remove('active');
                }
            });
        }
    },

    // Common tab switching function
    showTab: function(tabName) {
        // Hide all tab contents
        const tabContents = document.querySelectorAll('.tab-content');
        tabContents.forEach(content => {
            content.classList.remove('active');
        });

        // Remove active class from all tab buttons
        const tabButtons = document.querySelectorAll('.tab-button');
        tabButtons.forEach(button => {
            button.classList.remove('active');
        });

        // Show selected tab content
        const selectedTab = document.getElementById(tabName);
        if (selectedTab) {
            selectedTab.classList.add('active');
        }

        // Add active class to clicked button
        if (event && event.target) {
            event.target.classList.add('active');
        }
    },

    // Common modal functions
    showModal: function(modalId) {
        const modal = document.getElementById(modalId);
        if (modal) {
            modal.style.display = 'block';
        }
    },

    closeModal: function(modalId) {
        const modal = document.getElementById(modalId);
        if (modal) {
            modal.style.display = 'none';
        }
    },

    // Common notification function
    showNotification: function(message, type = 'info') {
        // Create notification element
        const notification = document.createElement('div');
        notification.className = `notification ${type}`;
        notification.innerHTML = `
            <div class="notification-content">
                <i class="fas ${this.getNotificationIcon(type)}"></i>
                <span>${message}</span>
                <button onclick="this.parentElement.parentElement.remove()">
                    <i class="fas fa-times"></i>
                </button>
            </div>
        `;

        // Add to page
        document.body.appendChild(notification);

        // Auto remove after 5 seconds
        setTimeout(() => {
            if (notification.parentElement) {
                notification.remove();
            }
        }, 5000);
    },

    getNotificationIcon: function(type) {
        const icons = {
            success: 'fa-check-circle',
            error: 'fa-exclamation-circle',
            warning: 'fa-exclamation-triangle',
            info: 'fa-info-circle'
        };
        return icons[type] || icons.info;
    }
};

// Global validation utilities
const ValidationUtils = {
    // Basic validation functions
    validateRequired: function(value) {
        return value && value.trim().length > 0;
    },

    validateEmail: function(email) {
        const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        return emailRegex.test(email);
    },

    validatePhone: function(phone) {
        const phoneRegex = /^[6-9]\d{9}$/;
        return phoneRegex.test(phone);
    },

    validatePincode: function(pincode) {
        return /^[0-9]{6}$/.test(pincode);
    },

    // Show error message for a field
    showFieldError: function(fieldId, message) {
        const field = document.getElementById(fieldId);
        const errorElement = document.getElementById(fieldId + '-error');
        
        if (field) {
            field.classList.add('error');
        }
        if (errorElement) {
            errorElement.textContent = message;
            errorElement.style.display = 'block';
        }
    },

    // Hide error message for a field
    hideFieldError: function(fieldId) {
        const field = document.getElementById(fieldId);
        const errorElement = document.getElementById(fieldId + '-error');
        
        if (field) {
            field.classList.remove('error');
        }
        if (errorElement) {
            errorElement.style.display = 'none';
        }
    },

    // Show general error message
    showError: function(elementId, message) {
        const element = document.getElementById(elementId);
        if (element) {
            element.textContent = message;
            element.style.display = 'block';
            element.className = 'error-message';
        }
    },

    // Hide general error message
    hideError: function(elementId) {
        const element = document.getElementById(elementId);
        if (element) {
            element.style.display = 'none';
        }
    },

    // Show success message
    showSuccess: function(elementId, message) {
        const element = document.getElementById(elementId);
        if (element) {
            element.textContent = message;
            element.style.display = 'block';
            element.className = 'success-message';
        }
    }
};

// Essential validation functions
function validateName(fieldId) {
    const name = document.getElementById(fieldId).value.trim();
    if (!ValidationUtils.validateRequired(name)) {
        ValidationUtils.showFieldError(fieldId, 'Name is required');
        return false;
    }
    if (name.length < 2) {
        ValidationUtils.showFieldError(fieldId, 'Name must be at least 2 characters long');
        return false;
    }
    ValidationUtils.hideFieldError(fieldId);
    return true;
}

function validateEmailField(fieldId) {
    const email = document.getElementById(fieldId).value.trim();
    if (!ValidationUtils.validateRequired(email)) {
        ValidationUtils.showFieldError(fieldId, 'Email is required');
        return false;
    }
    if (!ValidationUtils.validateEmail(email)) {
        ValidationUtils.showFieldError(fieldId, 'Please enter a valid email address');
        return false;
    }
    ValidationUtils.hideFieldError(fieldId);
    return true;
}

function validatePhoneField(fieldId) {
    const phone = document.getElementById(fieldId).value.trim();
    if (!ValidationUtils.validateRequired(phone)) {
        ValidationUtils.showFieldError(fieldId, 'Phone number is required');
        return false;
    }
    if (!ValidationUtils.validatePhone(phone)) {
        ValidationUtils.showFieldError(fieldId, 'Please enter a valid 10-digit mobile number');
        return false;
    }
    ValidationUtils.hideFieldError(fieldId);
    return true;
}

function validatePasswordField(fieldId) {
    const password = document.getElementById(fieldId).value;
    if (!ValidationUtils.validateRequired(password)) {
        ValidationUtils.showFieldError(fieldId, 'Password is required');
        return false;
    }
    if (password.length < 6) {
        ValidationUtils.showFieldError(fieldId, 'Password must be at least 6 characters long');
        return false;
    }
    ValidationUtils.hideFieldError(fieldId);
    return true;
}

function validateConfirmPassword(fieldId) {
    const confirmPassword = document.getElementById(fieldId).value;
    const password = document.getElementById('password').value;
    if (!ValidationUtils.validateRequired(confirmPassword)) {
        ValidationUtils.showFieldError(fieldId, 'Please confirm your password');
        return false;
    }
    if (confirmPassword !== password) {
        ValidationUtils.showFieldError(fieldId, 'Passwords do not match');
        return false;
    }
    ValidationUtils.hideFieldError(fieldId);
    return true;
}

function validateAddress(fieldId) {
    const address = document.getElementById(fieldId).value.trim();
    if (!ValidationUtils.validateRequired(address)) {
        ValidationUtils.showFieldError(fieldId, 'Address is required');
        return false;
    }
    if (address.length < 10) {
        ValidationUtils.showFieldError(fieldId, 'Address must be at least 10 characters long');
        return false;
    }
    ValidationUtils.hideFieldError(fieldId);
    return true;
}

function validatePincode(fieldId) {
    const pincode = document.getElementById(fieldId).value.trim();
    if (!ValidationUtils.validateRequired(pincode)) {
        ValidationUtils.showFieldError(fieldId, 'Pincode is required');
        return false;
    }
    if (!ValidationUtils.validatePincode(pincode)) {
        ValidationUtils.showFieldError(fieldId, 'Please enter a valid 6-digit pincode');
        return false;
    }
    ValidationUtils.hideFieldError(fieldId);
    return true;
}

function validateTerms() {
    const termsCheckbox = document.getElementById('terms');
    if (!termsCheckbox.checked) {
        ValidationUtils.showError('terms-error', 'You must accept the terms and conditions');
        return false;
    }
    ValidationUtils.hideError('terms-error');
    return true;
}

// Setup password confirmation validation
function setupPasswordConfirmation() {
    const confirmPassword = document.getElementById('confirm-password');
    const password = document.getElementById('password');
    if (confirmPassword && password) {
        password.addEventListener('input', () => {
            if (confirmPassword.value) {
                validateConfirmPassword('confirm-password');
            }
        });
    }
}

// Initialize mobile navigation when DOM is loaded
document.addEventListener('DOMContentLoaded', function() {
    MarketingYard.initMobileNav();
});

// Export essential functions to global scope
window.MarketingYard = MarketingYard;
window.ValidationUtils = ValidationUtils;
window.validateName = validateName;
window.validateEmailField = validateEmailField;
window.validatePhoneField = validatePhoneField;
window.validatePasswordField = validatePasswordField;
window.validateConfirmPassword = validateConfirmPassword;
window.validateAddress = validateAddress;
window.validatePincode = validatePincode;
window.validateTerms = validateTerms;
window.setupPasswordConfirmation = setupPasswordConfirmation; 