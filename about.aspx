<%@ Page Title="" Language="C#" MasterPageFile="~/Index.Master" AutoEventWireup="true" CodeBehind="about.aspx.cs" Inherits="Marketing_Yard.about" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" runat="server" ContentPlaceHolderID="ContentPlaceHolder2">
    <main>
        <!-- Hero Section -->
        <section class="hero">
            <div class="hero-background">
                <div class="hero-overlay"></div>
            </div>
            <div class="hero-content">
                <div class="hero-text">
                    <h1>About Rajkot Marketing Yard</h1>
                    <p>Empowering farmers and buyers through digital innovation and transparent agricultural trade</p>
                </div>
                <div class="hero-visual">
                    <div class="hero-image-container">
                    </div>
                </div>
            </div>
        </section>

        <!-- Mission & Vision -->
        <section class="mission-vision">
            <div class="container">
                <div class="mission-vision-grid">
                    <div class="mission-card">
                        <div class="mission-icon">
                            <div class="icon-overlay">
                                <i class="fas fa-bullseye"></i>
                            </div>
                        </div>
                        <h2>Our Mission</h2>
                        <p>To revolutionize agricultural trade by connecting farmers directly with buyers, eliminating middlemen, and ensuring fair prices for all stakeholders in the agricultural ecosystem.</p>
                    </div>
                    <div class="vision-card">
                        <div class="vision-icon">
                            <div class="icon-overlay">
                                <i class="fas fa-eye"></i>
                            </div>
                        </div>
                        <h2>Our Vision</h2>
                        <p>To become the leading digital marketplace for agricultural products, fostering sustainable farming practices and economic growth in rural communities across Gujarat.</p>
                    </div>
                </div>
            </div>
        </section>

        <!-- Our Story -->
        <section class="our-story">
            <div class="container">
                <div class="story-content">
                    <div class="story-text">
                        <h2>Our Story</h2>
                        <p>Rajkot Marketing Yard was established in 2020 with a simple yet powerful vision: to bridge the gap between farmers and buyers through technology. What started as a small initiative has now grown into a comprehensive digital platform serving thousands of farmers and buyers across Gujarat.</p>
                        <p>We understand the challenges faced by farmers in getting fair prices for their produce and the difficulties buyers face in sourcing quality agricultural products. Our platform addresses these challenges by providing a transparent, efficient, and user-friendly marketplace.</p>
                        <div class="story-stats">
                            <div class="stat-item">
                                <h3>3+</h3>
                                <p>Years of Service</p>
                            </div>
                            <div class="stat-item">
                                <h3>1000+</h3>
                                <p>Happy Farmers</p>
                            </div>
                            <div class="stat-item">
                                <h3>500+</h3>
                                <p>Trusted Buyers</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Values -->
        <section class="values">
            <div class="container">
                <div class="section-header">
                    <h2>Our Core Values</h2>
                    <p>The principles that guide everything we do</p>
                </div>
                <div class="values-grid">
                    <div class="value-card">
                        <div class="value-icon">
                            <div class="icon-overlay">
                                <i class="fas fa-handshake"></i>
                            </div>
                        </div>
                        <h3>Transparency</h3>
                        <p>We believe in complete transparency in all our transactions, ensuring fair prices and honest dealings for everyone.</p>
                    </div>
                    <div class="value-card">
                        <div class="value-icon">
                            <div class="icon-overlay">
                                <i class="fas fa-lightbulb"></i>
                            </div>
                        </div>
                        <h3>Innovation</h3>
                        <p>We continuously innovate our platform to provide the best user experience and latest technology solutions.</p>
                    </div>
                    <div class="value-card">
                        <div class="value-icon">
                            <div class="icon-overlay">
                                <i class="fas fa-users"></i>
                            </div>
                        </div>
                        <h3>Community</h3>
                        <p>We foster a strong community of farmers and buyers, supporting each other for mutual growth and success.</p>
                    </div>
                    <div class="value-card">
                        <div class="value-icon">
                            <div class="icon-overlay">
                                <i class="fas fa-leaf"></i>
                            </div>
                        </div>
                        <h3>Sustainability</h3>
                        <p>We promote sustainable farming practices and environmental responsibility in all our operations.</p>
                    </div>
                </div>
            </div>
        </section>

        <!-- Team Section -->
        <section class="team">
            <div class="container">
                <div class="section-header">
                    <h2>Our Team</h2>
                    <p>Meet the dedicated professionals behind Rajkot Marketing Yard</p>
                </div>
                <div class="team-grid">
                    <div class="team-member">
                        <div class="member-info">
                            <h3>Rajesh Patel</h3>
                            <p class="position">CEO & Founder</p>
                            <p class="description">Agricultural expert with 15+ years of experience in farming and market analysis.</p>
                        </div>
                    </div>
                    <div class="team-member">
                        <div class="member-info">
                            <h3>Priya Sharma</h3>
                            <p class="position">CTO</p>
                            <p class="description">Technology leader with expertise in building scalable digital platforms.</p>
                        </div>
                    </div>
                    <div class="team-member">
                        <div class="member-info">
                            <h3>Amit Kumar</h3>
                            <p class="position">Operations Manager</p>
                            <p class="description">Operations specialist ensuring smooth platform operations and user support.</p>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Call to Action -->
        <section class="cta-section">
            <div class="container">
                <div class="cta-content">
                    <div class="cta-text">
                        <h2>Join Our Growing Community</h2>
                        <p>Be part of the digital revolution in agricultural trade. Connect with farmers and buyers across Gujarat.</p>
                        <div class="cta-buttons">
                            <a href="farmer-registration.html" class="btn btn-primary">
                                <i class="fas fa-user-plus"></i>Join as Farmer
                            </a>
                            <a href="buyer-registration.html" class="btn btn-secondary">
                                <i class="fas fa-shopping-cart"></i>Join as Buyer
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </section>
    </main>
</asp:Content>

