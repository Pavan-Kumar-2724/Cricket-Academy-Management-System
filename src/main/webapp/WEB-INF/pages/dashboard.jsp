<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Cricket Academy Dashboard</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" rel="stylesheet">

    <!-- Google Fonts: Poppins -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">

    <!-- Custom CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

    <style>
        body {
            background: url('${pageContext.request.contextPath}/images/dashboard-bg.jpg') no-repeat center center fixed;
            background-size: cover;
            min-height: 100vh;
            font-family: 'Poppins', sans-serif; /* Modern, clean font */
            color: #f8f9fa;
        }

        .overlay {
            background: linear-gradient(135deg, rgba(15, 23, 42, 0.85) 0%, rgba(0, 0, 0, 0.7) 100%);
            min-height: 100vh;
        }

        .page-content {
            padding-top: 100px;
            padding-bottom: 60px;
        }

        /* Glassmorphism Refined */
        .dashboard-card, .welcome-box, .custom-metric-box {
            background: rgba(255, 255, 255, 0.08) !important;
            backdrop-filter: blur(16px) !important;
            -webkit-backdrop-filter: blur(16px) !important;
            border-radius: 24px !important; /* Rounder corners */
            border: 1px solid rgba(255, 255, 255, 0.1) !important;
            box-shadow: 0 8px 32px 0 rgba(0, 0, 0, 0.2);
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275) !important; /* Bouncy transition */
        }

        .dashboard-card {
            padding: 30px;
        }

        .dashboard-card:hover, .custom-metric-box:hover {
            transform: translateY(-8px) !important;
            box-shadow: 0 15px 45px rgba(0, 0, 0, 0.4) !important;
            background: rgba(255, 255, 255, 0.12) !important;
            border: 1px solid rgba(255, 255, 255, 0.2) !important;
        }

        .welcome-box {
            padding: 40px;
            text-align: center;
            margin-bottom: 35px;
        }

        .welcome-box h1 {
            font-size: 3rem;
            font-weight: 800;
            background: linear-gradient(45deg, #ffc107, #ff9800);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            text-shadow: none; /* Removed heavy drop shadow for cleaner gradient look */
        }

        .welcome-box p {
            font-size: 1.2rem;
            color: rgba(255, 255, 255, 0.9);
        }

        /* Custom Metric Boxes */
        .custom-metric-box {
            height: 180px !important;
            display: flex !important;
            flex-direction: column !important;
            justify-content: center !important;
            align-items: center !important;
            text-align: center !important;
            width: 100% !important;
            box-sizing: border-box !important;
        }

        .custom-metric-box i {
            font-size: 42px !important;
            margin-bottom: 15px !important;
            background: linear-gradient(135deg, #0dcaf0, #0d6efd); /* Default Gradient Icons */
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            display: block !important;
        }

        /* Target specific metric icons for different colors */
        .col:nth-child(1) .custom-metric-box i { background: linear-gradient(135deg, #ffc107, #fd7e14); -webkit-background-clip: text; }
        .col:nth-child(3) .custom-metric-box i { background: linear-gradient(135deg, #20c997, #198754); -webkit-background-clip: text; }

        .custom-metric-box h2 {
            font-size: 2.2rem !important;
            font-weight: 700 !important;
            margin-bottom: 5px !important;
            line-height: 1.1 !important;
        }

        .custom-metric-box p {
            font-size: 15px !important;
            margin: 0 !important;
            padding: 0 !important;
            white-space: nowrap !important;
            color: rgba(255, 255, 255, 0.85);
        }

        /* Sleek UI Inputs */
        .form-control {
            border-radius: 50px;
            padding: 0.75rem 1.5rem;
        }
        
        .form-control:focus {
            box-shadow: 0 0 0 0.25rem rgba(255, 193, 7, 0.25);
            border-color: #ffc107;
        }

        .btn-pill {
            border-radius: 50px;
        }

        /* Fade-in Animation on load */
        .animate-fade-up {
            animation: fadeUp 0.8s ease-out forwards;
            opacity: 0;
            transform: translateY(20px);
        }
        
        /* Staggered animation delays */
        .delay-1 { animation-delay: 0.1s; }
        .delay-2 { animation-delay: 0.2s; }
        .delay-3 { animation-delay: 0.3s; }

        @keyframes fadeUp {
            to { opacity: 1; transform: translateY(0); }
        }

        /* Custom scrollbar for AI response */
        #aiResponseContainer {
            max-height: 250px;
            overflow-y: auto;
        }
        #aiResponseContainer::-webkit-scrollbar { width: 6px; }
        #aiResponseContainer::-webkit-scrollbar-thumb { background: rgba(255,255,255,0.2); border-radius: 10px; }

        /* List styling for matches */
        .list-group-item {
            transition: background-color 0.2s ease;
            border-radius: 12px !important;
            margin-bottom: 8px;
            padding: 12px 15px !important;
            border: 1px solid rgba(255,255,255,0.05);
        }
        .list-group-item:hover {
            background-color: rgba(255,255,255,0.08) !important;
        }

        /* Quick Action Buttons */
        .btn-outline-light {
            border-color: rgba(255,255,255,0.2);
            border-radius: 16px;
            transition: all 0.3s ease;
        }
        .btn-outline-light:hover {
            background-color: rgba(255,255,255,0.1);
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }

        footer {
            background: rgba(0, 0, 0, 0.7);
            color: rgba(255, 255, 255, 0.6);
            text-align: center;
            padding: 20px;
            font-size: 14px;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
        }
    </style>
</head>

<body>

    <!-- Included Navigation Bar -->
    <jsp:include page="navbar.jsp"></jsp:include>

    <div class="overlay">
        <div class="container page-content">

            <!-- Welcome Banner -->
            <div class="welcome-box animate-fade-up">
                <h1>🏏 Cricket Academy</h1>
                <p class="mb-0">Welcome to Cricket Academy Management System</p>
            </div>

            <!-- Enhanced Academy AI Assistant & Match Center -->
            <div class="row justify-content-center mb-4 animate-fade-up delay-1">
                <div class="col-md-12">
                    <div class="dashboard-card" style="background: rgba(13, 110, 253, 0.15) !important; border-color: rgba(13, 110, 253, 0.3) !important;">
                        <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center mb-3">
                            <h4 class="text-warning m-0 fw-bold">
                                <i class="fa-solid fa-robot me-2"></i> Academy AI Assistant
                            </h4>
                        </div>
                        
                        <p class="small text-white-50">Ask about registered players in your database (e.g., "Tell me about Virat" or "Who is Rohit?").</p>
                        
                        <!-- Sleek AI Input Group -->
                        <div class="input-group mb-2 shadow-sm rounded-pill p-1" style="background: rgba(0,0,0,0.4);">
                            <input type="text" id="aiPrompt" class="form-control bg-transparent text-white border-0 shadow-none px-4" placeholder="Type player name or general query here..." onkeypress="handleAiKeyPress(event)">
                            <button class="btn btn-warning fw-bold px-4 btn-pill m-1" type="button" id="askAiBtn" onclick="askAIAssistant()">
                                <i class="fa-solid fa-paper-plane me-1"></i> Ask AI
                            </button>
                        </div>
                        
                        <!-- Dynamic Output Container -->
                        <div id="aiResponseContainer" class="mt-3 p-3 rounded-4 bg-dark border border-secondary text-light d-none" style="background: rgba(0,0,0,0.6) !important;">
                            <div class="d-flex justify-content-between align-items-center border-bottom border-secondary pb-2 mb-2">
                                <strong id="outputHeader" class="text-info"><i class="fa-solid fa-comment-dots me-1"></i> Response:</strong>
                                <button type="button" class="btn btn-sm btn-outline-secondary py-0 text-white-50 border-0" onclick="document.getElementById('aiResponseContainer').classList.add('d-none')"><i class="fa-solid fa-xmark"></i></button>
                            </div>
                            <p id="aiResponseText" class="mb-0 small" style="white-space: pre-line; font-family: 'Courier New', Courier, monospace;"></p>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Main Navigation Cards -->
            <div class="row animate-fade-up delay-2">
                <div class="col-lg-6 mb-4">
                    <div class="dashboard-card text-center h-100 d-flex flex-column justify-content-between">
                        <div>
                            <i class="fa-solid fa-user-plus fa-4x text-warning mb-4" style="background: linear-gradient(135deg, #ffc107, #fd7e14); -webkit-background-clip: text; -webkit-text-fill-color: transparent;"></i>
                            <h2 class="fw-bold">Add Cricketer</h2>
                            <p class="text-white-50">Register a new player into the academy database with skill specifications.</p>
                        </div>
                        <div>
                            <a href="${pageContext.request.contextPath}/cricketer/add" class="btn btn-warning btn-lg px-4 mt-3 fw-bold btn-pill shadow">
                                <i class="fa-solid fa-plus me-1"></i> Add Player
                            </a>
                        </div>
                    </div>
                </div>

                <div class="col-lg-6 mb-4">
                    <div class="dashboard-card text-center h-100 d-flex flex-column justify-content-between">
                        <div>
                            <i class="fa-solid fa-users fa-4x text-info mb-4" style="background: linear-gradient(135deg, #0dcaf0, #0d6efd); -webkit-background-clip: text; -webkit-text-fill-color: transparent;"></i>
                            <h2 class="fw-bold">View Cricketers</h2>
                            <p class="text-white-50">Manage, edit, or evaluate all registered players in the academy.</p>
                        </div>
                        <div>
                            <a href="${pageContext.request.contextPath}/cricketer/list" class="btn btn-info btn-lg px-4 mt-3 fw-bold text-white btn-pill shadow">
                                <i class="fa-solid fa-list me-1"></i> View Players
                            </a>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Metrics / Dynamic Statistics Row Grid -->
            <div class="row row-cols-1 row-cols-md-2 row-cols-lg-4 g-4 mt-1 mb-4 animate-fade-up delay-3">
                <div class="col">
                    <div class="custom-metric-box">
                        <i class="fa-solid fa-users"></i>
                        <h2><c:out value="${totalPlayers}" default="100+"/></h2>
                        <p>Total Players</p>
                    </div>
                </div>
                <div class="col">
                    <div class="custom-metric-box">
                        <i class="fa-solid fa-chalkboard-user"></i>
                        <h2><c:out value="${totalCoaches}" default="25"/></h2>
                        <p>Coaches</p>
                    </div>
                </div>
                <div class="col">
                    <div class="custom-metric-box">
                        <i class="fa-solid fa-trophy"></i>
                        <h2><c:out value="${totalTournaments}" default="18"/></h2>
                        <p>Tournaments</p>
                    </div>
                </div>
                <div class="col">
                    <div class="custom-metric-box">
                        <i class="fa-solid fa-location-dot"></i>
                        <h2><c:out value="${totalGrounds}" default="5"/></h2>
                        <p>Practice Grounds</p>
                    </div>
                </div>
            </div>

            <!-- Schedules & Quick Activity Feed Row -->
            <div class="row mb-4 animate-fade-up delay-3">
                <!-- Upcoming Matches / Practice Sessions -->
                <div class="col-lg-6 mb-4 mb-lg-0">
                    <div class="dashboard-card h-100">
                        <h3 class="text-warning mb-4 fw-bold">
                            <i class="fa-solid fa-calendar-check me-2"></i>Upcoming Matches
                        </h3>
                        <ul class="list-group list-group-flush bg-transparent">
                            <li class="list-group-item bg-transparent text-white d-flex justify-content-between align-items-center">
                                <div>
                                    <strong>Under-19 Net Practice</strong><br>
                                    <small class="text-white-50">Ground 1 • Batting & Bowling Drills</small>
                                </div>
                                <span class="badge bg-warning text-dark fw-bold rounded-pill px-3 py-2">Tomorrow 07:00 AM</span>
                            </li>
                            <li class="list-group-item bg-transparent text-white d-flex justify-content-between align-items-center">
                                <div>
                                    <strong>Academy XI vs City Club</strong><br>
                                    <small class="text-white-50">Main Turf • 50-Over Friendly</small>
                                </div>
                                <span class="badge bg-info text-dark fw-bold rounded-pill px-3 py-2">Saturday 09:00 AM</span>
                            </li>
                            <li class="list-group-item bg-transparent text-white d-flex justify-content-between align-items-center">
                                <div>
                                    <strong>State Tournament Trials</strong><br>
                                    <small class="text-white-50">Ground 2 • Fitness & Skill Test</small>
                                </div>
                                <span class="badge bg-success fw-bold rounded-pill px-3 py-2">Next Monday</span>
                            </li>
                        </ul>
                    </div>
                </div>

                <!-- Quick Actions & Links -->
                <div class="col-lg-6">
                    <div class="dashboard-card h-100">
                        <h3 class="text-info mb-4 fw-bold">
                            <i class="fa-solid fa-bolt me-2"></i>Quick Management
                        </h3>
                        <div class="row g-3">
                            <div class="col-6">
                                <a href="${pageContext.request.contextPath}/cricketer/add" class="btn btn-outline-light w-100 py-3 text-start">
                                    <i class="fa-solid fa-user-plus text-warning mb-2 d-block fa-lg"></i>
                                    <strong>Register Player</strong>
                                </a>
                            </div>
                            <div class="col-6">
                                <a href="${pageContext.request.contextPath}/cricketer/list" class="btn btn-outline-light w-100 py-3 text-start">
                                    <i class="fa-solid fa-address-book text-info mb-2 d-block fa-lg"></i>
                                    <strong>Directory</strong>
                                </a>
                            </div>
                            <div class="col-6">
                                <button class="btn btn-outline-light w-100 py-3 text-start" onclick="alert('Ground booking system opens soon!')">
                                    <i class="fa-solid fa-map-location-dot text-success mb-2 d-block fa-lg"></i>
                                    <strong>Book Ground</strong>
                                </button>
                            </div>
                            <div class="col-6">
                                <button class="btn btn-outline-light w-100 py-3 text-start" onclick="alert('Coach schedule feature active soon!')">
                                    <i class="fa-solid fa-chalkboard-user text-danger mb-2 d-block fa-lg"></i>
                                    <strong>Assign Coach</strong>
                                </button>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Academy Information -->
            <div class="dashboard-card animate-fade-up delay-3">
                <h3 class="text-warning mb-3 fw-bold">
                    <i class="fa-solid fa-circle-info me-2"></i>About Cricket Academy
                </h3>
                <p class="mb-0 text-white-50" style="line-height: 1.8;">
                    Our Cricket Academy provides professional coaching for aspiring
                    cricketers. We focus on batting, bowling, fielding, fitness, and
                    match practice. Our experienced coaches help players improve their
                    skills and prepare for district, state, and national-level
                    tournaments.
                </p>
            </div>

        </div>

        <footer>
            © 2026 Cricket Academy Management System | Designed by Pavan Kumar Kancharla
        </footer>

    </div>

    <!-- AJAX JavaScript Execution Logic -->
    <script>
    function handleAiKeyPress(event) {
        if (event.key === "Enter") {
            askAIAssistant();
        }
    }

    function askAIAssistant() {
        var promptInput = document.getElementById("aiPrompt");
        var responseContainer = document.getElementById("aiResponseContainer");
        var responseText = document.getElementById("aiResponseText");
        var askBtn = document.getElementById("askAiBtn");
        var header = document.getElementById("outputHeader");
        
        var query = promptInput.value.trim();
        if (!query) {
            alert("Please enter a question or name first!");
            return;
        }
        
        askBtn.disabled = true;
        askBtn.innerHTML = '<span class="spinner-border spinner-border-sm" role="status" aria-hidden="true"></span> Processing...';
        responseContainer.classList.remove("d-none");
        header.innerHTML = '<i class="fa-solid fa-robot me-1"></i> AI Intelligence Engine';
        responseText.innerText = "Scanning academy registry and database structures...";
        
        fetch('${pageContext.request.contextPath}/api/ai/ask', {
            method: 'POST',
            headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
            body: 'prompt=' + encodeURIComponent(query)
        })
        .then(response => response.text())
        .then(data => { responseText.innerText = data; })
        .catch(error => { responseText.innerText = "Error establishing upstream controller loop context."; })
        .finally(() => {
            askBtn.disabled = false;
            askBtn.innerHTML = '<i class="fa-solid fa-paper-plane me-1"></i> Ask AI';
        });
    }
    </script>

    <!-- Bootstrap JS Bundle -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>