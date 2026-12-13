<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<link rel="icon" type="image/x-icon" href="${pageContext.request.contextPath}/favicon.ico?v=1" />

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Аудитория | Your Learning Space</title>

    <!-- Bootstrap -->
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/resources/css/bootstrap.min.css">

    <!-- Application Theme -->
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/resources/css/light-mode.css">

    <!-- Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com">

    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&family=JetBrains+Mono:wght@400;500;600;700&display=swap"
          rel="stylesheet">

    <style>
        * {
            box-sizing: border-box;
        }

        html {
            scroll-behavior: smooth;
        }

        body {
            margin: 0;
            background: #F3F5F8;
            color: #20283A;
            font-family: 'Inter', sans-serif;
        }

        a {
            text-decoration: none;
        }

        /* =====================================
           NAVIGATION
        ===================================== */

        .navbar-custom {
            position: sticky;
            top: 0;
            z-index: 100;
            width: 100%;
            height: 76px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 8%;
            background: rgba(255, 255, 255, 0.94);
            border-bottom: 1px solid #E8ECF1;
            backdrop-filter: blur(14px);
        }

        .navbar-brand-custom {
            display: flex;
            align-items: center;
            gap: 12px;
            color: #20283A;
        }

        .navbar-brand-custom:hover {
            color: #20283A;
        }

        .brand-logo {
            width: 42px;
            height: 42px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 12px;
            background: #A6E3A1;
            color: #20283A;
            font-family: 'JetBrains Mono', monospace;
            font-size: 23px;
            font-weight: 800;
        }

        .brand-name {
            font-size: 20px;
            font-weight: 800;
            letter-spacing: -0.8px;
        }

        .brand-name span {
            display: block;
            margin-top: 2px;
            color: #8792A3;
            font-family: 'JetBrains Mono', monospace;
            font-size: 8px;
            font-weight: 500;
            letter-spacing: 1.3px;
        }

        .nav-actions {
            display: flex;
            align-items: center;
            gap: 13px;
        }

        .nav-login {
            padding: 11px 18px;
            color: #364667;
            font-size: 13px;
            font-weight: 600;
            transition: color 0.2s;
        }

        .nav-login:hover {
            color: #7189B2;
        }

        .nav-register {
            padding: 12px 21px;
            border-radius: 8px;
            background: #364667;
            color: #FFFFFF;
            font-size: 12px;
            font-weight: 600;
            transition: all 0.2s;
        }

        .nav-register:hover {
            background: #29364F;
            color: #FFFFFF;
            transform: translateY(-1px);
            box-shadow: 0 5px 15px rgba(41, 54, 79, 0.15);
        }


        /* =====================================
           HERO SECTION
        ===================================== */

        .hero-section {
            position: relative;
            min-height: 590px;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
            background: #20283A;
        }

        .hero-background {
            position: absolute;
            inset: 0;
            width: 100%;
            height: 100%;
            object-fit: cover;
            object-position: center 55%;
            opacity: 0.78;
        }

        .hero-overlay {
            position: absolute;
            inset: 0;
            background: linear-gradient(
                90deg,
                rgba(24, 31, 45, 0.88) 0%,
                rgba(24, 31, 45, 0.66) 48%,
                rgba(24, 31, 45, 0.28) 100%
            );
        }

        .hero-content {
            position: relative;
            z-index: 2;
            width: 100%;
            max-width: 1200px;
            padding: 90px 65px;
            color: #FFFFFF;
        }

        .hero-label {
            display: inline-flex;
            align-items: center;
            gap: 9px;
            margin-bottom: 24px;
            padding: 9px 13px;
            border: 1px solid rgba(166, 227, 161, 0.4);
            border-radius: 6px;
            background: rgba(166, 227, 161, 0.09);
            color: #C1F0BC;
            font-family: 'JetBrains Mono', monospace;
            font-size: 10px;
            font-weight: 600;
            letter-spacing: 1.4px;
        }

        .hero-label-dot {
            width: 7px;
            height: 7px;
            border-radius: 50%;
            background: #A6E3A1;
        }

        .hero-content h1 {
            max-width: 700px;
            margin: 0 0 23px;
            font-size: clamp(42px, 6vw, 66px);
            font-weight: 800;
            line-height: 1.12;
            letter-spacing: -2.7px;
        }

        .hero-content h1 span {
            color: #A6E3A1;
        }

        .hero-description {
            max-width: 570px;
            margin: 0 0 34px;
            color: #D9E0EA;
            font-size: 15px;
            line-height: 1.9;
        }

        .hero-actions {
            display: flex;
            align-items: center;
            flex-wrap: wrap;
            gap: 14px;
        }

        .hero-primary {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            min-height: 49px;
            padding: 0 25px;
            border-radius: 8px;
            background: #A6E3A1;
            color: #20283A;
            font-size: 13px;
            font-weight: 700;
            transition: all 0.2s;
        }

        .hero-primary:hover {
            background: #BDF0B8;
            color: #20283A;
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
        }

        .hero-secondary {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            min-height: 49px;
            padding: 0 24px;
            border: 1px solid rgba(255, 255, 255, 0.45);
            border-radius: 8px;
            color: #FFFFFF;
            font-size: 13px;
            font-weight: 600;
            transition: all 0.2s;
        }

        .hero-secondary:hover {
            border-color: #FFFFFF;
            background: rgba(255, 255, 255, 0.12);
            color: #FFFFFF;
        }

        .hero-bottom-note {
            position: absolute;
            z-index: 2;
            right: 8%;
            bottom: 28px;
            color: rgba(255, 255, 255, 0.7);
            font-family: 'JetBrains Mono', monospace;
            font-size: 9px;
            letter-spacing: 1px;
        }


        /* =====================================
           INTRODUCTION
        ===================================== */

        .intro-section {
            padding: 95px 24px 65px;
            text-align: center;
        }

        .section-eyebrow {
            margin-bottom: 13px;
            color: #7189B2;
            font-family: 'JetBrains Mono', monospace;
            font-size: 10px;
            font-weight: 600;
            letter-spacing: 2px;
        }

        .section-heading {
            margin: 0 0 16px;
            color: #20283A;
            font-size: clamp(27px, 4vw, 36px);
            font-weight: 800;
            letter-spacing: -1.4px;
        }

        .section-description {
            max-width: 590px;
            margin: 0 auto;
            color: #7B8798;
            font-size: 14px;
            line-height: 1.9;
        }


        /* =====================================
           FEATURE SLIDER
        ===================================== */

        .features-section {
            padding: 30px 24px 100px;
        }

        .feature-slider {
            position: relative;
            width: 100%;
            max-width: 880px;
            min-height: 365px;
            margin: 0 auto;
            padding: 48px 65px 35px;
            overflow: hidden;
            border: 1px solid #E5EAF0;
            border-radius: 20px;
            background: #FFFFFF;
            box-shadow: 0 15px 45px rgba(32, 40, 58, 0.06);
        }

        .feature-slides {
            position: relative;
            min-height: 235px;
        }

        .feature-slide {
            display: none;
            animation: slideFade 0.45s ease;
        }

        .feature-slide.active {
            display: block;
        }

        @keyframes slideFade {
            from {
                opacity: 0;
                transform: translateY(12px);
            }

            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .slide-number {
            margin-bottom: 23px;
            color: #9AA6B6;
            font-family: 'JetBrains Mono', monospace;
            font-size: 11px;
            font-weight: 600;
            letter-spacing: 1.5px;
        }

        .slide-icon {
            width: 55px;
            height: 55px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 22px;
            border-radius: 15px;
            background: #EEF3F8;
            color: #364667;
            font-size: 24px;
        }

        .feature-slide h3 {
            margin: 0 0 14px;
            color: #20283A;
            font-size: 25px;
            font-weight: 700;
            letter-spacing: -0.8px;
        }

        .feature-slide p {
            max-width: 610px;
            margin: 0;
            color: #7B8798;
            font-size: 13px;
            line-height: 1.9;
        }

        .slide-footer {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 15px;
            margin-top: 28px;
            padding-top: 20px;
            border-top: 1px solid #EDF0F4;
        }

        .slide-counter {
            color: #929EAE;
            font-family: 'JetBrains Mono', monospace;
            font-size: 10px;
        }

        .slider-controls {
            display: flex;
            align-items: center;
            gap: 9px;
        }

        .slider-arrow {
            width: 36px;
            height: 36px;
            display: flex;
            align-items: center;
            justify-content: center;
            border: 1px solid #DCE2EA;
            border-radius: 9px;
            background: #FFFFFF;
            color: #364667;
            font-size: 17px;
            cursor: pointer;
            transition: all 0.2s;
        }

        .slider-arrow:hover {
            border-color: #364667;
            background: #364667;
            color: #FFFFFF;
        }

        .slider-dots {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            margin-top: 25px;
        }

        .slider-dot {
            width: 8px;
            height: 8px;
            padding: 0;
            border: none;
            border-radius: 10px;
            background: #D7DEE8;
            cursor: pointer;
            transition: all 0.3s;
        }

        .slider-dot.active {
            width: 25px;
            background: #364667;
        }


        /* =====================================
           CALL TO ACTION
        ===================================== */

        .cta-section {
            padding: 75px 24px;
            background: #20283A;
            text-align: center;
        }

        .cta-section h2 {
            margin: 0 0 15px;
            color: #FFFFFF;
            font-size: clamp(27px, 4vw, 36px);
            font-weight: 800;
            letter-spacing: -1.2px;
        }

        .cta-section p {
            max-width: 530px;
            margin: 0 auto 27px;
            color: #B9C4D3;
            font-size: 13px;
            line-height: 1.9;
        }


        /* =====================================
           FOOTER
        ===================================== */

        .footer {
            padding: 45px 8% 25px;
            background: #171D29;
            color: #FFFFFF;
        }

        .footer-main {
            display: flex;
            align-items: flex-start;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 35px;
            padding-bottom: 35px;
        }

        .footer-brand {
            display: flex;
            align-items: center;
            gap: 11px;
            margin-bottom: 15px;
        }

        .footer-brand .brand-logo {
            width: 37px;
            height: 37px;
            border-radius: 10px;
            font-size: 20px;
        }

        .footer-brand-name {
            font-size: 17px;
            font-weight: 700;
        }

        .footer-about {
            max-width: 320px;
            color: #9CAAC0;
            font-size: 11px;
            line-height: 1.9;
        }

        .footer-heading {
            margin-bottom: 15px;
            color: #FFFFFF;
            font-size: 12px;
            font-weight: 700;
        }

        .footer-link {
            display: block;
            margin-bottom: 11px;
            color: #9CAAC0;
            font-size: 11px;
            transition: color 0.2s;
        }

        .footer-link:hover {
            color: #A6E3A1;
        }

        .footer-bottom {
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 12px;
            padding-top: 22px;
            border-top: 1px solid rgba(255, 255, 255, 0.09);
            color: #78869A;
            font-family: 'JetBrains Mono', monospace;
            font-size: 9px;
            letter-spacing: 0.4px;
        }


        /* =====================================
           RESPONSIVE DESIGN
        ===================================== */

        @media (max-width: 700px) {

            .navbar-custom {
                height: 68px;
                padding: 0 5%;
            }

            .brand-logo {
                width: 38px;
                height: 38px;
                font-size: 21px;
            }

            .brand-name {
                font-size: 17px;
            }

            .nav-actions {
                gap: 5px;
            }

            .nav-login {
                padding: 10px;
                font-size: 11px;
            }

            .nav-register {
                padding: 11px 14px;
                font-size: 11px;
            }

            .hero-section {
                min-height: 540px;
            }

            .hero-background {
                object-position: center;
            }

            .hero-overlay {
                background: rgba(24, 31, 45, 0.72);
            }

            .hero-content {
                padding: 75px 30px;
            }

            .hero-content h1 {
                font-size: 43px;
                letter-spacing: -1.8px;
            }

            .hero-description {
                font-size: 13px;
            }

            .hero-bottom-note {
                right: 25px;
                font-size: 8px;
            }

            .intro-section {
                padding-top: 70px;
            }

            .feature-slider {
                min-height: 390px;
                padding: 35px 25px 25px;
            }

            .feature-slides {
                min-height: 270px;
            }

            .feature-slide h3 {
                font-size: 22px;
            }

            .footer {
                padding: 40px 7% 22px;
            }
        }

        @media (max-width: 400px) {

            .brand-name span {
                font-size: 7px;
            }

            .nav-login {
                padding: 8px;
            }

            .nav-register {
                padding: 10px 11px;
            }

            .hero-content h1 {
                font-size: 37px;
            }

            .hero-actions {
                align-items: stretch;
                flex-direction: column;
            }

            .hero-primary,
            .hero-secondary {
                width: 100%;
            }

            .slide-footer {
                align-items: flex-start;
                flex-direction: column;
            }

            .footer-bottom {
                align-items: flex-start;
                flex-direction: column;
            }
        }

    </style>
</head>

<body>

<!-- =====================================
     NAVIGATION
===================================== -->

<nav class="navbar-custom">

    <a class="navbar-brand-custom"
       href="${pageContext.request.contextPath}/">

        <span class="brand-logo">А</span>
        <br>
        <span class="brand-name">
            Аудитория
            <span>YOUR LEARNING SPACE</span>
        </span>

    </a>


    <div class="nav-actions">

        <a class="nav-login"
           href="${pageContext.request.contextPath}/login">
            Sign in
        </a>

        <a class="nav-register"
           href="${pageContext.request.contextPath}/register">
            Get started →
        </a>

    </div>

</nav>


<!-- =====================================
     HERO SECTION
===================================== -->

<section class="hero-section">

    <!-- Main classroom image -->
    <img
        class="hero-background"
        src="${pageContext.request.contextPath}/resources/images/classroom-background.png"
        alt="A pixel-art illustration of an empty classroom">

    <div class="hero-overlay"></div>


    <div class="hero-content">

        <div class="hero-label">
            <span class="hero-label-dot"></span>
            A NEW WAY TO LEARN TOGETHER
        </div>


        <h1>
            Your classroom.<br>
            Your community.<br>
            <span>Your future.</span>
        </h1>


        <p class="hero-description">
            Welcome to Аудитория, a learning space designed
            to bring students and teachers together.
            Organize your classrooms, share knowledge,
            manage assignments, and follow your progress
            in one place.
        </p>


        <div class="hero-actions">

            <a class="hero-primary"
               href="${pageContext.request.contextPath}/register">
                Create your account
                <span>→</span>
            </a>

            <a class="hero-secondary"
               href="#features">
                Explore features
            </a>

        </div>

    </div>


    <div class="hero-bottom-note">
        АУДИТОРИЯ // LEARNING MANAGEMENT SYSTEM
    </div>

</section>


<!-- =====================================
     INTRODUCTION
===================================== -->

<section class="intro-section" id="about">

    <div class="section-eyebrow">
        WHAT IS АУДИТОРИЯ?
    </div>

    <h2 class="section-heading">
        Everything starts in the classroom.
    </h2>

    <p class="section-description">
        Learning is more than attending lessons.
        It's about communication, collaboration,
        assignments, and seeing how far you've come.
        Аудитория brings these elements together
        in one organized learning environment.
    </p>

</section>


<!-- =====================================
     FEATURE PRESENTATION SLIDER
===================================== -->

<section class="features-section" id="features">

    <div class="feature-slider">

        <div class="feature-slides" id="featureSlides">


            <!-- SLIDE 1 -->

            <article class="feature-slide active">

                <div class="slide-number">
                    FEATURE 01 / CLASSROOMS
                </div>

                <div class="slide-icon">▦</div>

                <h3>Your own learning spaces</h3>

                <p>
                    Create and join classrooms where teachers
                    and students can interact. Each classroom
                    has its own learning environment, members,
                    and shared resources.
                </p>

            </article>


            <!-- SLIDE 2 -->

            <article class="feature-slide">

                <div class="slide-number">
                    FEATURE 02 / ANNOUNCEMENTS
                </div>

                <div class="slide-icon">◉</div>

                <h3>Stay in the conversation</h3>

                <p>
                    Share classroom announcements and keep
                    everyone informed. Students and teachers
                    can communicate and participate through
                    classroom discussions and comments.
                </p>

            </article>


            <!-- SLIDE 3 -->

            <article class="feature-slide">

                <div class="slide-number">
                    FEATURE 03 / ASSIGNMENTS
                </div>

                <div class="slide-icon">▤</div>

                <h3>Assignments, organized</h3>

                <p>
                    Teachers can create assignments and provide
                    instructions. Students can submit their work
                    and keep track of their classroom tasks
                    in one convenient place.
                </p>

            </article>


            <!-- SLIDE 4 -->

            <article class="feature-slide">

                <div class="slide-number">
                    FEATURE 04 / SUBMISSIONS
                </div>

                <div class="slide-icon">↗</div>

                <h3>Submit and share your work</h3>

                <p>
                    Keep assignment submissions organized.
                    Attach your work and participate in the
                    learning process without losing track
                    of what needs to be completed.
                </p>

            </article>


            <!-- SLIDE 5 -->

            <article class="feature-slide">

                <div class="slide-number">
                    FEATURE 05 / PROGRESS
                </div>

                <div class="slide-icon">▥</div>

                <h3>See your progress</h3>

                <p>
                    Follow assignment marks and classroom
                    performance. Keep track of your academic
                    progress and understand how you're doing
                    throughout your learning journey.
                </p>

            </article>


        </div>


        <!-- SLIDER FOOTER -->

        <div class="slide-footer">

            <div class="slide-counter" id="slideCounter">
                01 / 05
            </div>


            <div class="slider-controls">

                <button
                    type="button"
                    class="slider-arrow"
                    id="previousSlide"
                    aria-label="Previous feature">
                    ←
                </button>

                <button
                    type="button"
                    class="slider-arrow"
                    id="nextSlide"
                    aria-label="Next feature">
                    →
                </button>

            </div>

        </div>


        <!-- SLIDE INDICATORS -->

        <div class="slider-dots" id="sliderDots">

            <button class="slider-dot active"
                    type="button"
                    aria-label="Go to feature 1"></button>

            <button class="slider-dot"
                    type="button"
                    aria-label="Go to feature 2"></button>

            <button class="slider-dot"
                    type="button"
                    aria-label="Go to feature 3"></button>

            <button class="slider-dot"
                    type="button"
                    aria-label="Go to feature 4"></button>

            <button class="slider-dot"
                    type="button"
                    aria-label="Go to feature 5"></button>

        </div>

    </div>

</section>


<!-- =====================================
     CALL TO ACTION
===================================== -->

<section class="cta-section">

    <div class="section-eyebrow">
        YOUR JOURNEY STARTS HERE
    </div>

    <h2>
        Ready to enter your classroom?
    </h2>

    <p>
        Start building your learning experience today.
        Create an account and discover what Аудитория
        has to offer.
    </p>

    <a class="hero-primary"
       href="${pageContext.request.contextPath}/register">
        Join Аудитория →
    </a>

</section>


<!-- =====================================
     FOOTER
===================================== -->

<footer class="footer">

    <div class="footer-main">


        <!-- BRAND -->

        <div>

            <div class="footer-brand">

                <div class="brand-logo">А</div>

                <div class="footer-brand-name">
                    Аудитория
                </div>

            </div>

            <p class="footer-about">
                A learning management system designed
                to connect students and teachers through
                organized classrooms and shared knowledge.
            </p>

        </div>


        <!-- NAVIGATION LINKS -->

        <div>

            <div class="footer-heading">
                Explore
            </div>

            <a class="footer-link"
               href="${pageContext.request.contextPath}/">
                Home
            </a>

            <a class="footer-link" href="#about">
                About
            </a>

            <a class="footer-link" href="#features">
                Features
            </a>

        </div>


        <!-- ACCOUNT LINKS -->

        <div>

            <div class="footer-heading">
                Your Account
            </div>

            <a class="footer-link"
               href="${pageContext.request.contextPath}/register">
                Create an account
            </a>

            <a class="footer-link"
               href="${pageContext.request.contextPath}/login">
                Sign in
            </a>

        </div>


        <!-- CONTACT -->

        <div>

            <div class="footer-heading">
                Get in touch
            </div>

            <a class="footer-link"
               href="mailto:sattheinkaung@gmail.com">
                sattheinkaung@gmail.com
            </a>

            <a class="footer-link"
               href="mailto:sattheinkaung@gmail.com?subject=Аудитория%20-%20Feedback">
                Send feedback
            </a>

        </div>

    </div>


    <div class="footer-bottom">

        <span>
            © АУДИТОРИЯ · ALL RIGHTS RESERVED
        </span>

        <span>
            MADE FOR LEARNING.
        </span>

    </div>

</footer>


<!-- =====================================
     FEATURE SLIDER JAVASCRIPT
===================================== -->

<script>

    const slides = document.querySelectorAll(".feature-slide");
    const dots = document.querySelectorAll(".slider-dot");

    const previousButton = document.getElementById("previousSlide");
    const nextButton = document.getElementById("nextSlide");

    const slideCounter = document.getElementById("slideCounter");

    let currentSlide = 0;

    let autoSlideInterval;


    // Display a particular slide.

    function showSlide(index) {

        // Wrap around when reaching either end.
        currentSlide = (index + slides.length) % slides.length;

        slides.forEach((slide, i) => {
            slide.classList.toggle("active", i === currentSlide);
        });

        dots.forEach((dot, i) => {
            dot.classList.toggle("active", i === currentSlide);
        });

        // Update the presentation counter.
        const slideNumber = String(currentSlide + 1).padStart(2, "0");
        const totalSlides = String(slides.length).padStart(2, "0");

        slideCounter.textContent =
            slideNumber + " / " + totalSlides;
    }


    // Previous slide.

    previousButton.addEventListener("click", function () {

        showSlide(currentSlide - 1);

        restartAutoSlide();

    });


    // Next slide.

    nextButton.addEventListener("click", function () {

        showSlide(currentSlide + 1);

        restartAutoSlide();

    });


    // Direct navigation using dots.

    dots.forEach((dot, index) => {

        dot.addEventListener("click", function () {

            showSlide(index);

            restartAutoSlide();

        });

    });


    // Automatically advance slides.

    function startAutoSlide() {

        autoSlideInterval = setInterval(function () {

            showSlide(currentSlide + 1);

        }, 6000);

    }


    // Reset the timer after manual navigation.

    function restartAutoSlide() {

        clearInterval(autoSlideInterval);

        startAutoSlide();

    }


    // Pause the presentation when the user leaves the tab.

    document.addEventListener("visibilitychange", function () {

        if (document.hidden) {

            clearInterval(autoSlideInterval);

        } else {

            restartAutoSlide();

        }

    });


    // Initialize.

    showSlide(0);

    startAutoSlide();

</script>

</body>
</html>