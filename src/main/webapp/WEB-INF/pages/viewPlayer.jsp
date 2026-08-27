<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Player Profile | Cricket Academy</title>

<!-- Bootstrap -->
<link
    href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
    rel="stylesheet">

<!-- Font Awesome -->
<link
    href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css"
    rel="stylesheet">

<!-- Google Font -->
<link
    href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
    rel="stylesheet">

<link rel="stylesheet"
    href="${pageContext.request.contextPath}/css/style.css">

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:'Poppins',sans-serif;
}

body{

background:url("${pageContext.request.contextPath}/images/dashboard-bg.jpg")
no-repeat center center fixed;

background-size:cover;

min-height:100vh;

overflow-x:hidden;

}

.overlay{

background:rgba(0,0,0,.55);

min-height:100vh;

padding-top:110px;

padding-bottom:50px;

}

/* Hero */

.hero{

text-align:center;

color:white;

margin-bottom:45px;

}

.hero h1{

font-size:48px;

font-weight:700;

text-shadow:3px 3px 12px black;

letter-spacing:1px;

}

.hero p{

font-size:20px;

opacity:.9;

}

/* Main Glass Card */

.profile-card{

background:rgba(255,255,255,.12);

backdrop-filter:blur(18px);

-webkit-backdrop-filter:blur(18px);

border-radius:28px;

padding:45px;

border:1px solid rgba(255,255,255,.18);

box-shadow:0 20px 45px rgba(0,0,0,.35);

color:white;

animation:fadeUp .9s ease;

}

/* Avatar */

.avatar{

width:170px;

height:170px;

border-radius:50%;

background:linear-gradient(135deg,#ffc107,#ff9800);

display:flex;

justify-content:center;

align-items:center;

margin:auto;

font-size:80px;

box-shadow:0 12px 30px rgba(0,0,0,.45);

transition:.4s;

}

.avatar:hover{

transform:scale(1.08);

}

.player-name{

font-size:38px;

font-weight:700;

margin-top:20px;

}

.role{

display:inline-block;

margin-top:12px;

padding:8px 25px;

background:#ffc107;

color:#111;

font-weight:600;

border-radius:50px;

}

/* Information */

.info-card{

background:rgba(255,255,255,.08);

border-radius:18px;

padding:25px;

margin-top:25px;

}

.info-card h4{

color:#ffc107;

margin-bottom:20px;

}

.info-row{

display:flex;

justify-content:space-between;

padding:14px 0;

border-bottom:1px solid rgba(255,255,255,.15);

}

.info-row:last-child{

border-bottom:none;

}

.info-label{

font-weight:600;

color:#ffc107;

}

/* Statistics */

.stat-box{

background:rgba(255,255,255,.10);

border-radius:20px;

padding:25px;

text-align:center;

transition:.35s;

height:100%;

border:1px solid rgba(255,255,255,.12);

}

.stat-box:hover{

transform:translateY(-8px);

box-shadow:0 12px 25px rgba(0,0,0,.4);

}

.stat-icon{

font-size:42px;

margin-bottom:12px;

}

.stat-number{

font-size:36px;

font-weight:bold;

}

.stat-title{

font-size:17px;

margin-top:8px;

}

/* Buttons */

.action-btn{

padding:12px 35px;

font-weight:600;

border-radius:50px;

margin:8px;

transition:.3s;

}

.action-btn:hover{

transform:translateY(-3px);

}

/* Footer */

.footer{

margin-top:50px;

text-align:center;

color:white;

opacity:.8;

}

/* Animation */

@keyframes fadeUp{

from{

opacity:0;

transform:translateY(35px);

}

to{

opacity:1;

transform:translateY(0);

}

}

</style>

</head>

<body>

<!-- Navbar -->

<jsp:include page="navbar.jsp"/>

<div class="overlay">

<div class="container">

<div class="hero">

<h1>
🏏 Cricket Academy
</h1>

<p>

Professional Cricket Player Performance Profile

</p>

</div>

<div class="row justify-content-center">

<div class="col-lg-10">

<div class="profile-card">
<!-- ================= PLAYER PROFILE ================= -->

<div class="row align-items-center">

    <!-- Left Side -->
    <div class="col-lg-4 text-center">

        <div class="avatar">

            <c:choose>

                <c:when test="${player.role=='Batsman'}">
                    🏏
                </c:when>

                <c:when test="${player.role=='Bowler'}">
                    🎯
                </c:when>

                <c:when test="${player.role=='All-Rounder'}">
                    ⭐
                </c:when>

                <c:when test="${player.role=='Wicketkeeper'}">
                    🧤
                </c:when>

                <c:otherwise>
                    👤
                </c:otherwise>

            </c:choose>

        </div>

        <h2 class="player-name">

            ${player.playerName}

        </h2>

        <span class="role">

            ${player.role}

        </span>

    </div>

    <!-- Right Side -->

    <div class="col-lg-8">

        <div class="info-card">

            <h4>

                <i class="fa-solid fa-user"></i>

                Player Information

            </h4>

            <div class="info-row">

                <span class="info-label">

                    <i class="fa-solid fa-id-badge"></i>

                    Player ID

                </span>

                <span>

                    #${player.id}

                </span>

            </div>

            <div class="info-row">

                <span class="info-label">

                    <i class="fa-solid fa-user"></i>

                    Full Name

                </span>

                <span>

                    ${player.playerName}

                </span>

            </div>

            <div class="info-row">

                <span class="info-label">

                    <i class="fa-solid fa-cake-candles"></i>

                    Age

                </span>

                <span>

                    ${player.age} Years

                </span>

            </div>

            <div class="info-row">

                <span class="info-label">

                    <i class="fa-solid fa-earth-americas"></i>

                    Country

                </span>

                <span>

                    ${player.country}

                </span>

            </div>

            <div class="info-row">

                <span class="info-label">

                    <i class="fa-solid fa-baseball"></i>

                    Playing Role

                </span>

                <span>

                    ${player.role}

                </span>

            </div>

        </div>

    </div>

</div>

<!-- ================= STATISTICS ================= -->

<hr class="my-5 text-light">

<h3 class="text-center mb-4">

    <i class="fa-solid fa-chart-column"></i>

    Career Statistics

</h3>

<div class="row g-4">

    <div class="col-md-4">

        <div class="stat-box">

            <div class="stat-icon text-warning">

                <i class="fa-solid fa-medal"></i>

            </div>

            <div class="stat-number">

                ${player.matches}

            </div>

            <div class="stat-title">

                Matches Played

            </div>

        </div>

    </div>

    <div class="col-md-4">

        <div class="stat-box">

            <div class="stat-icon text-success">

                <i class="fa-solid fa-trophy"></i>

            </div>

            <div class="stat-number">

                ${player.runs}

            </div>

            <div class="stat-title">

                Total Runs

            </div>

        </div>

    </div>

    <div class="col-md-4">

        <div class="stat-box">

            <div class="stat-icon text-danger">

                <i class="fa-solid fa-bullseye"></i>

            </div>

            <div class="stat-number">

                ${player.wickets}

            </div>

            <div class="stat-title">

                Total Wickets

            </div>

        </div>

    </div>

</div>

<hr class="my-5 text-light">
<!-- ================= ACTION BUTTONS ================= -->

<div class="text-center mt-5">

    <a href="${pageContext.request.contextPath}/dashboard"
       class="btn btn-info action-btn">

        <i class="fa-solid fa-house"></i>

        Dashboard

    </a>

    <a href="${pageContext.request.contextPath}/cricketer/list"
       class="btn btn-secondary action-btn">

        <i class="fa-solid fa-list"></i>

        View Players

    </a>

    <a href="${pageContext.request.contextPath}/cricketer/edit/${player.id}"
       class="btn btn-warning action-btn">

        <i class="fa-solid fa-pen-to-square"></i>

        Edit Player

    </a>

    <a href="${pageContext.request.contextPath}/cricketer/delete/${player.id}"
       class="btn btn-danger action-btn"
       onclick="return confirm('Are you sure you want to permanently delete this player?');">

        <i class="fa-solid fa-trash"></i>

        Delete Player

    </a>

</div>

<!-- ================= ACADEMY INFORMATION ================= -->

<div class="info-card mt-5">

    <h4>

        <i class="fa-solid fa-building-columns"></i>

        Cricket Academy Information

    </h4>

    <p style="line-height:30px; text-align:justify;">

        Our Cricket Academy is committed to developing talented cricketers
        through world-class coaching, modern training facilities, fitness
        programs, match practice, and performance analysis.

        Every registered player is monitored using this management system,
        allowing coaches to track performance, statistics, and overall
        development throughout the season.

    </p>

</div>

<!-- ================= PLAYER ACHIEVEMENTS ================= -->

<div class="row mt-4">

    <div class="col-md-4">

        <div class="stat-box">

            <div class="stat-icon text-warning">

                🏆

            </div>

            <div class="stat-number">

                Elite

            </div>

            <div class="stat-title">

                Academy Level

            </div>

        </div>

    </div>

    <div class="col-md-4">

        <div class="stat-box">

            <div class="stat-icon text-success">

                ⭐

            </div>

            <div class="stat-number">

                Professional

            </div>

            <div class="stat-title">

                Training Program

            </div>

        </div>

    </div>

    <div class="col-md-4">

        <div class="stat-box">

            <div class="stat-icon text-info">

                🎯

            </div>

            <div class="stat-number">

                High

            </div>

            <div class="stat-title">

                Performance Rating

            </div>

        </div>

    </div>

</div>

</div>

</div>

</div>

<!-- ================= FOOTER ================= -->

<div class="footer">

    <hr class="text-light">

    <h5>

        🏏 Cricket Academy Management System

    </h5>

    <p>

        Empowering Future Cricket Champions Through Technology

    </p>

    <small>

        © 2026 Cricket Academy | Designed by Pavan Kumar

    </small>

</div>

</div>

<!-- Bootstrap -->

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>

// Fade-in animation
window.addEventListener("load", function(){

    document.querySelector(".profile-card").style.opacity="0";

    document.querySelector(".profile-card").style.transform="translateY(40px)";

    setTimeout(function(){

        document.querySelector(".profile-card").style.transition="all .8s ease";

        document.querySelector(".profile-card").style.opacity="1";

        document.querySelector(".profile-card").style.transform="translateY(0px)";

    },200);

});

</script>

</body>

</html>