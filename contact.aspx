<%@ Page Title="" Language="C#" MasterPageFile="~/Index.Master" AutoEventWireup="true" CodeBehind="contact.aspx.cs" Inherits="Marketing_Yard.contact" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" runat="server" ContentPlaceHolderID="ContentPlaceHolder2">
    <main>
        <!-- Page Header -->
        <section class="hero" style="min-height: auto; padding: 40px 0;">
            <div class="container">
                <div class="text-center">
                    <h1><i class="fas fa-envelope"></i>Contact Us</h1>
                    <p>Get in touch with us for any questions, feedback, or support</p>
                </div>
            </div>
        </section>

        <div class="container">
            <!-- Contact Form and Info -->
            <div class="card-grid">
                <!-- Contact Form -->
                <div class="card">
                    <div class="card-header">
                        <h3><i class="fas fa-paper-plane"></i>Send us a Message</h3>
                    </div>
                    <form id="contact-form">
                        <div class="form-group">
                            <label for="name">Full Name *</label>
                            <input type="text" id="name" name="name" class="form-control" required>
                            <div id="name-error" class="error-message" style="display: none;"></div>
                        </div>

                        <div class="form-group">
                            <label for="email">Email Address *</label>
                            <input type="email" id="email" name="email" class="form-control" required>
                            <div id="email-error" class="error-message" style="display: none;"></div>
                        </div>

                        <div class="form-group">
                            <label for="phone">Phone Number</label>
                            <input type="tel" id="phone" name="phone" class="form-control" placeholder="Optional">
                            <div id="phone-error" class="error-message" style="display: none;"></div>
                        </div>

                        <div class="form-group">
                            <label for="user-type">I am a *</label>
                            <select id="user-type" name="userType" class="form-control" required>
                                <option value="">Select your role</option>
                                <option value="farmer">Farmer</option>
                                <option value="buyer">Buyer</option>
                                <option value="visitor">Visitor/General Public</option>
                                <option value="other">Other</option>
                            </select>
                            <div id="user-type-error" class="error-message" style="display: none;"></div>
                        </div>

                        <div class="form-group">
                            <label for="subject">Subject *</label>
                            <select id="subject" name="subject" class="form-control" required>
                                <option value="">Select subject</option>
                                <option value="general-inquiry">General Inquiry</option>
                                <option value="technical-support">Technical Support</option>
                                <option value="account-issues">Account Issues</option>
                                <option value="crop-listing">Crop Listing Help</option>
                                <option value="payment-issues">Payment Issues</option>
                                <option value="feedback">Feedback/Suggestions</option>
                                <option value="partnership">Partnership Inquiry</option>
                                <option value="other">Other</option>
                            </select>
                            <div id="subject-error" class="error-message" style="display: none;"></div>
                        </div>

                        <div class="form-group">
                            <label for="message">Message *</label>
                            <textarea id="message" name="message" class="form-control" rows="5" placeholder="Please describe your inquiry in detail..." required></textarea>
                            <div id="message-error" class="error-message" style="display: none;"></div>
                        </div>

                        <div class="form-group">
                            <label for="priority">Priority</label>
                            <select id="priority" name="priority" class="form-control">
                                <option value="normal">Normal</option>
                                <option value="high">High</option>
                                <option value="urgent">Urgent</option>
                            </select>
                        </div>

                        <div id="contact-message" class="error-message" style="display: none;"></div>

                        <button type="submit" class="btn btn-primary w-100">
                            <i class="fas fa-paper-plane"></i>Send Message
                        </button>
                    </form>
                </div>

                <!-- Contact Information -->
                <div class="card">
                    <div class="card-header">
                        <h3><i class="fas fa-info-circle"></i>Contact Information</h3>
                    </div>
                    <div class="p-3">
                        <div class="mb-3">
                            <h4><i class="fas fa-map-marker-alt"></i>Address</h4>
                            <p>
                                Rajkot Marketing Yard<br>
                                Agricultural Market Committee<br>
                                Rajkot, Gujarat 360001<br>
                                India
                            </p>
                        </div>

                        <div class="mb-3">
                            <h4><i class="fas fa-phone"></i>Phone</h4>
                            <p>
                                Main Office: <a href="tel:+912812345678">+91-281-2345678</a><br>
                                Support: <a href="tel:+912812345679">+91-281-2345679</a><br>
                                Emergency: <a href="tel:+919876543210">+91-98765-43210</a>
                            </p>
                        </div>

                        <div class="mb-3">
                            <h4><i class="fas fa-envelope"></i>Email</h4>
                            <p>
                                General: <a href="mailto:info@rajkotyard.com">info@rajkotyard.com</a><br>
                                Support: <a href="mailto:support@rajkotyard.com">support@rajkotyard.com</a><br>
                                Admin: <a href="mailto:admin@rajkotyard.com">admin@rajkotyard.com</a>
                            </p>
                        </div>

                        <div class="mb-3">
                            <h4><i class="fas fa-clock"></i>Office Hours</h4>
                            <p>
                                Monday - Friday: 6:00 AM - 8:00 PM<br>
                                Saturday: 6:00 AM - 6:00 PM<br>
                                Sunday: Closed<br>
                                <small class="text-info">Emergency support available 24/7</small>
                            </p>
                        </div>

                        <div class="mb-3">
                            <h4><i class="fas fa-share-alt"></i>Follow Us</h4>
                            <div style="display: flex; gap: 1rem;">
                                <a href="#" class="btn btn-sm btn-outline" title="Facebook">
                                    <i class="fab fa-facebook"></i>
                                </a>
                                <a href="#" class="btn btn-sm btn-outline" title="Twitter">
                                    <i class="fab fa-twitter"></i>
                                </a>
                                <a href="#" class="btn btn-sm btn-outline" title="WhatsApp">
                                    <i class="fab fa-whatsapp"></i>
                                </a>
                                <a href="#" class="btn btn-sm btn-outline" title="LinkedIn">
                                    <i class="fab fa-linkedin"></i>
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- FAQ Section -->
            <div class="card mt-3">
                <div class="card-header">
                    <h3><i class="fas fa-question-circle"></i>Frequently Asked Questions</h3>
                </div>
                <div class="p-3">
                    <div class="faq-item mb-3">
                        <h5>How do I register as a farmer or buyer?</h5>
                        <p>Click on the respective registration links in the navigation menu and fill out the required information. Your account will be activated immediately upon successful registration.</p>
                    </div>

                    <div class="faq-item mb-3">
                        <h5>Is there any fee for using the platform?</h5>
                        <p>No, our platform is completely free for both farmers and buyers. We believe in supporting the agricultural community without any charges.</p>
                    </div>

                    <div class="faq-item mb-3">
                        <h5>How do I list my crops for sale?</h5>
                        <p>After registering as a farmer and logging in, go to your dashboard and click on "Add Crop" to list your produce with details like quantity, price, and location.</p>
                    </div>

                    <div class="faq-item mb-3">
                        <h5>How can buyers contact farmers?</h5>
                        <p>Buyers can view farmer contact information when browsing crops and can directly call or message farmers for negotiations and purchases.</p>
                    </div>

                    <div class="faq-item mb-3">
                        <h5>What if I face technical issues?</h5>
                        <p>Contact our technical support team through this form or call our support number. We provide assistance during office hours and emergency support 24/7.</p>
                    </div>
                </div>
            </div>

            <!-- Emergency Contact -->
            <div class="card mt-3" style="border-left: 4px solid #dc3545;">
                <div class="card-header" style="background: #f8d7da; color: #721c24;">
                    <h4><i class="fas fa-exclamation-triangle"></i>Emergency Contact</h4>
                </div>
                <div class="p-3">
                    <p>
                        For urgent matters related to crop quality issues, payment disputes, or platform security concerns, 
                    please contact our emergency helpline immediately:
                    </p>
                    <div class="text-center">
                        <a href="tel:+919876543210" class="btn btn-danger">
                            <i class="fas fa-phone"></i>Emergency: +91-98765-43210
                        </a>
                    </div>
                    <p class="mt-2 text-center">
                        <small>Available 24/7 for critical issues</small>
                    </p>
                </div>
            </div>
        </div>
    </main>
</asp:Content>

