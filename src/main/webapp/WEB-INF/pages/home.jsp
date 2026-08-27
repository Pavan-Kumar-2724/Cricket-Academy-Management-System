<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Cricket Academy | Home</title>

<meta name="viewport" content="width=device-width, initial-scale=1">

<!-- Bootstrap 5 CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Google Fonts -->
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

<!-- FontAwesome for optional icons -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Poppins', sans-serif;
}

body {
    min-height: 100vh;
    background: url("${pageContext.request.contextPath}/images/home-bg.jpg") no-repeat center center fixed;
    background-size: cover;
    overflow-x: hidden;
}

.overlay {
    width: 100%;
    min-height: 100vh;
    background: linear-gradient(135deg, rgba(0, 0, 0, 0.6), rgba(0, 0, 0, 0.75));
    display: flex;
    justify-content: center;
    align-items: center;
    padding: 20px;
}

.glass-card {
    width: 100%;
    max-width: 750px;
    padding: 50px 40px;
    border-radius: 30px;
    background: rgba(255, 255, 255, 0.1);
    backdrop-filter: blur(20px);
    -webkit-backdrop-filter: blur(20px);
    border: 1px solid rgba(255, 255, 255, 0.2);
    box-shadow: 0 15px 35px rgba(0, 0, 0, 0.5);
    text-align: center;
    color: white;
    animation: fadeInUp 1s ease-in-out;
}

.logo-container {
    width: 90px;
    height: 90px;
    margin: 0 auto 20px auto;
    background: rgba(255, 193, 7, 0.2);
    border-radius: 50%;
    display: flex;
    justify-content: center;
    align-items: center;
    border: 2px solid rgba(255, 193, 7, 0.5);
    box-shadow: 0 0 20px rgba(255, 193, 7, 0.3);
}

.logo {
    font-size: 45px;
}

h1 {
    font-size: 42px;
    font-weight: 700;
    letter-spacing: 2px;
    margin-bottom: 10px;
    text-transform: uppercase;
    background: linear-gradient(to right, #ffffff, #ffc107);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
}

.tagline {
    font-size: 18px;
    font-weight: 500;
    margin-bottom: 25px;
    color: #ffc107;
    letter-spacing: 1px;
}

.description {
    margin: 0 auto 35px auto;
    max-width: 600px;
    line-height: 1.8;
    font-size: 16px;
    color: #e0e0e0;
}

.start-btn {
    display: inline-block;
    padding: 15px 50px;
    border-radius: 50px;
    background: #ffc107;
    color: #111;
    font-size: 18px;
    font-weight: 700;
    text-decoration: none;
    letter-spacing: 1px;
    transition: all 0.4s ease;
    box-shadow: 0 5px 15px rgba(0, 0, 0, 0.3);
    border: none;
}

.start-btn:hover {
    transform: translateY(-4px);
    background: #198754;
    color: white;
    box-shadow: 0 10px 25px rgba(25, 135, 84, 0.4);
}

/* Smooth Fade In Animation */
@keyframes fadeInUp {
    from {
        opacity: 0;
        transform: translateY(30px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

/* Responsive adjustments */
@media (max-width: 768px) {
    .glass-card {
        padding: 30px 20px;
    }
    h1 {
        font-size: 30px;
    }
    .tagline {
        font-size: 15px;
    }
    .description {
        font-size: 14px;
    }
}
</style>

</head>

<body>

<div class="overlay">

    <div class="glass-card">

        <div class="logo-container">
            <div class="logo">🏏</div>
        </div>

        <h1>Cricket Academy</h1>

        <p class="tagline">
            Train Hard &bull; Play Smart &bull; Become a Champion
        </p>

        <p class="description">
            Welcome to the Cricket Academy Management System. Seamlessly manage players, 
            maintain performance records, track training schedules, and build tomorrow's 
            legends through a professional platform.
        </p>

        <a href="${pageContext.request.contextPath}/dashboard" class="start-btn">
            GET STARTED <i class="fa-solid fa-arrow-right ms-2"></i>
        </a>

    </div>

</div>

</body>
</html>