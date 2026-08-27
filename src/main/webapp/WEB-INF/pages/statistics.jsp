<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <title>Cricket Academy Statistics</title>

    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" rel="stylesheet">
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <!-- Chart.js -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

    <style>
        * {
            font-family: 'Poppins', sans-serif;
        }

        body {
            background: url('${pageContext.request.contextPath}/images/dashboard-bg.jpg') no-repeat center center fixed;
            background-size: cover;
            color: #ffffff;
        }

        /* Lighter overlay to let the background image show through clearly */
        .overlay {
            background: linear-gradient(135deg, rgba(15, 23, 42, 0.55), rgba(15, 23, 42, 0.70));
            min-height: 100vh;
            padding-top: 100px;
            padding-bottom: 60px;
        }

        .title {
            font-size: 42px;
            font-weight: 700;
            color: #ffffff;
            text-align: center;
            text-shadow: 0 4px 15px rgba(0, 0, 0, 0.8);
            letter-spacing: 1px;
            margin-bottom: 10px;
        }
        
        .title span {
            color: #ffc107;
            text-shadow: 0 0 15px rgba(255, 193, 7, 0.5);
        }

        .subtitle {
            color: #e2e8f0;
            text-align: center;
            font-size: 17px;
            text-shadow: 0 2px 8px rgba(0, 0, 0, 0.8);
            margin-bottom: 30px;
        }

        /* Top Bar Clock */
        .live-clock-badge {
            background: rgba(15, 23, 42, 0.6);
            border: 1px solid rgba(255, 255, 255, 0.2);
            display: inline-block;
            padding: 8px 20px;
            border-radius: 50px;
            backdrop-filter: blur(12px);
            font-size: 14px;
            color: #38bdf8;
            box-shadow: 0 4px 20px rgba(0,0,0,0.4);
        }

        /* Stat Cards with Translucent Glassmorphism */
        .stat-card {
            background: rgba(15, 23, 42, 0.5);
            backdrop-filter: blur(16px);
            -webkit-backdrop-filter: blur(16px);
            border: 1px solid rgba(255, 255, 255, 0.18);
            border-radius: 24px;
            padding: 25px;
            transition: all 0.4s cubic-bezier(0.165, 0.84, 0.44, 1);
            height: 195px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            position: relative;
            overflow: hidden;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.4);
        }

        /* Accent theme borders */
        .stat-card.players::before { background: #ffc107; }
        .stat-card.matches::before { background: #22c55e; }
        .stat-card.runs::before { background: #38bdf8; }
        .stat-card.wickets::before { background: #ef4444; }

        .stat-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 4px;
            height: 100%;
            opacity: 0.9;
        }

        .stat-card:hover {
            transform: translateY(-6px);
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.6);
            background: rgba(15, 23, 42, 0.65);
            border-color: rgba(255, 255, 255, 0.3);
        }

        .stat-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        /* Dynamic icon themes */
        .stat-card.players .icon { color: #ffc107; background: rgba(255, 193, 7, 0.2); }
        .stat-card.matches .icon { color: #22c55e; background: rgba(34, 197, 94, 0.2); }
        .stat-card.runs .icon { color: #38bdf8; background: rgba(56, 189, 248, 0.2); }
        .stat-card.wickets .icon { color: #ef4444; background: rgba(239, 68, 68, 0.2); }

        .icon {
            font-size: 28px;
            width: 55px;
            height: 55px;
            border-radius: 16px;
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: inset 0 0 10px rgba(255,255,255,0.05);
        }

        .badge-trend {
            font-size: 11px;
            padding: 4px 10px;
            border-radius: 6px;
            font-weight: 600;
        }
        .stat-card.players .badge-trend { background: rgba(255, 193, 7, 0.25); color: #fde047; }
        .stat-card.matches .badge-trend { background: rgba(34, 197, 94, 0.25); color: #86efac; }
        .stat-card.runs .badge-trend { background: rgba(56, 189, 248, 0.25); color: #bae6fd; }
        .stat-card.wickets .badge-trend { background: rgba(239, 68, 68, 0.25); color: #fca5a5; }

        .number h2 {
            color: white;
            font-size: 34px;
            font-weight: 700;
            margin: 0;
            text-shadow: 2px 2px 8px rgba(0,0,0,0.7);
        }

        .label {
            color: #cbd5e1;
            font-size: 14px;
            font-weight: 500;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        /* Chart & Section Cards */
        .chart-card {
            background: rgba(15, 23, 42, 0.5);
            backdrop-filter: blur(16px);
            -webkit-backdrop-filter: blur(16px);
            border: 1px solid rgba(255, 255, 255, 0.18);
            border-radius: 24px;
            padding: 30px;
            height: 100%;
            display: flex;
            flex-direction: column;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.4);
        }

        .chart-container {
            position: relative;
            height: 280px;
            width: 100%;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .card-heading {
            color: #ffffff;
            font-weight: 600;
            font-size: 18px;
            margin-bottom: 25px;
            display: flex;
            align-items: center;
            text-shadow: 0 2px 4px rgba(0,0,0,0.5);
        }
        
        .card-heading i {
            color: #38bdf8;
        }

        /* Progress bars */
        .progress {
            height: 10px;
            background: rgba(255, 255, 255, 0.12);
            border-radius: 10px;
            overflow: hidden;
        }

        .progress-bar {
            border-radius: 10px;
        }

        /* Tables */
        .table-custom {
            background: transparent !important;
            color: white;
            margin-bottom: 0;
        }

        .table-custom th {
            background: rgba(255, 255, 255, 0.1) !important;
            color: #38bdf8 !important;
            border-color: rgba(255, 255, 255, 0.12);
            font-weight: 600;
            text-transform: uppercase;
            font-size: 13px;
            letter-spacing: 0.5px;
        }

        .table-custom td {
            background: transparent !important;
            color: #f1f5f9 !important;
            border-color: rgba(255, 255, 255, 0.08);
            vertical-align: middle;
        }

        .table-custom tbody tr:hover {
            background: rgba(255, 255, 255, 0.08) !important;
        }

        .rank-badge {
            width: 28px;
            height: 28px;
            border-radius: 50%;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
            font-size: 12px;
            background: rgba(255, 255, 255, 0.15);
            color: #ffffff;
        }

        /* Canvas adjustment */
        canvas {
            background: rgba(15, 23, 42, 0.4);
            border-radius: 16px;
            padding: 12px;
            border: 1px solid rgba(255, 255, 255, 0.08);
        }

        /* Action Buttons */
        .action-btns .btn {
            border-radius: 50px;
            padding: 12px 30px;
            font-weight: 600;
            letter-spacing: 0.5px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.4);
            transition: transform 0.3s ease;
        }

        .action-btns .btn:hover {
            transform: translateY(-3px);
        }
    </style>
</head>

<body>

<jsp:include page="navbar.jsp"/>

<div class="overlay">
    <div class="container">

        <h1 class="title">🏏 Academy <span>Analytics</span> Dashboard</h1>
        <p class="subtitle">Complete performance metrics and growth indicators for your roster.</p>

        <div class="text-center mb-5">
            <div class="live-clock-badge">
                <i class="fa-solid fa-calendar-days me-2"></i>
                <span id="dateTime">Loading live clock...</span>
            </div>
        </div>

        <!-- ========================= -->
        <!-- Statistics Cards Start    -->
        <!-- ========================= -->
        <div class="row g-4">
            <!-- Total Players -->
            <div class="col-lg-3 col-md-6">
                <div class="stat-card players">
                    <div class="stat-header">
                        <div class="icon"><i class="fa-solid fa-users"></i></div>
                        <span class="badge-trend">Active</span>
                    </div>
                    <div>
                        <div class="number"><h2 id="totalPlayers">${empty totalPlayers ? 0 : totalPlayers}</h2></div>
                        <div class="label">Total Players</div>
                    </div>
                </div>
            </div>

            <!-- Total Matches -->
            <div class="col-lg-3 col-md-6">
                <div class="stat-card matches">
                    <div class="stat-header">
                        <div class="icon"><i class="fa-solid fa-baseball-bat-ball"></i></div>
                        <span class="badge-trend">Played</span>
                    </div>
                    <div>
                        <div class="number"><h2 id="totalMatches">${empty matches ? 0 : matches}</h2></div>
                        <div class="label">Total Matches</div>
                    </div>
                </div>
            </div>

            <!-- Total Runs -->
            <div class="col-lg-3 col-md-6">
                <div class="stat-card runs">
                    <div class="stat-header">
                        <div class="icon"><i class="fa-solid fa-chart-line"></i></div>
                        <span class="badge-trend">Scored</span>
                    </div>
                    <div>
                        <div class="number"><h2 id="totalRuns">${empty runs ? 0 : runs}</h2></div>
                        <div class="label">Total Runs</div>
                    </div>
                </div>
            </div>

            <!-- Total Wickets -->
            <div class="col-lg-3 col-md-6">
                <div class="stat-card wickets">
                    <div class="stat-header">
                        <div class="icon"><i class="fa-solid fa-bullseye"></i></div>
                        <span class="badge-trend">Captured</span>
                    </div>
                    <div>
                        <div class="number"><h2 id="totalWickets">${empty wickets ? 0 : wickets}</h2></div>
                        <div class="label">Total Wickets</div>
                    </div>
                </div>
            </div>
        </div>

        <!-- ============================= -->
        <!-- Academy Performance Section   -->
        <!-- ============================= -->
        <div class="row mt-5">
            <div class="col-lg-12">
                <div class="chart-card">
                    <h3 class="card-heading">
                        <i class="fa-solid fa-chart-simple me-2"></i> Key Performance Ratios
                    </h3>

                    <div class="row g-4">
                        <!-- Players Progress -->
                        <div class="col-md-6">
                            <div class="d-flex justify-content-between text-white mb-2 small fw-semibold">
                                <span>Active Roster Capacity</span>
                                <span>${empty totalPlayers ? 0 : totalPlayers} Players</span>
                            </div>
                            <div class="progress">
                                <div class="progress-bar bg-warning" style="width: 100%"></div>
                            </div>
                        </div>

                        <!-- Matches Progress -->
                        <div class="col-md-6">
                            <div class="d-flex justify-content-between text-white mb-2 small fw-semibold">
                                <span>Matches Completed</span>
                                <span>${empty matches ? 0 : matches} Matches</span>
                            </div>
                            <div class="progress">
                                <div class="progress-bar bg-success" style="width: 100%"></div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- ===================== -->
        <!-- Charts Section        -->
        <!-- ===================== -->
        <div class="row mt-5">
            <!-- Bar Chart -->
            <div class="col-lg-6 mb-4">
                <div class="chart-card">
                    <h4 class="card-heading">
                        <i class="fa-solid fa-chart-column me-2"></i> Academy Overview Metrics
                    </h4>
                    <div class="chart-container">
                        <canvas id="academyChart"></canvas>
                    </div>
                </div>
            </div>

            <!-- Pie Chart -->
            <div class="col-lg-6 mb-4">
                <div class="chart-card">
                    <h4 class="card-heading">
                        <i class="fa-solid fa-chart-pie me-2"></i> Overall Metric Share
                    </h4>
                    <div class="chart-container">
                        <canvas id="pieChart"></canvas>
                    </div>
                </div>
            </div>
        </div>

        <!-- ===================== -->
        <!-- Second Row Charts     -->
        <!-- ===================== -->
        <div class="row">
            <!-- Runs Line Chart -->
            <div class="col-lg-6 mb-4">
                <div class="chart-card">
                    <h4 class="card-heading">
                        <i class="fa-solid fa-chart-line me-2"></i> Player Runs Growth Trajectory
                    </h4>
                    <div class="chart-container">
                        <canvas id="lineChart"></canvas>
                    </div>
                </div>
            </div>

            <!-- Player Roles Doughnut -->
            <div class="col-lg-6 mb-4">
                <div class="chart-card">
                    <h4 class="card-heading">
                        <i class="fa-solid fa-users-viewfinder me-2"></i> Squad Composition by Role
                    </h4>
                    <div class="chart-container">
                        <canvas id="roleChart"></canvas>
                    </div>
                </div>
            </div>
        </div>

        <!-- ===================== TOP PERFORMERS ===================== -->
        <div class="row mt-3">
            <!-- Top Run Scorers -->
            <div class="col-lg-6 mb-4">
                <div class="chart-card">
                    <h4 class="card-heading">
                        <i class="fa-solid fa-trophy me-2 text-warning"></i> Top 5 Run Scorers
                    </h4>
                    <div class="table-responsive">
                        <table class="table table-custom align-middle">
                            <thead>
                                <tr>
                                    <th>Rank</th>
                                    <th>Player Name</th>
                                    <th class="text-end">Runs Scored</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${topRuns}" var="player" varStatus="status">
                                    <tr>
                                        <td><span class="rank-badge">#${status.count}</span></td>
                                        <td class="fw-semibold">${player.playerName}</td>
                                        <td class="text-end text-warning fw-bold">${player.runs}</td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            <!-- Top Wicket Takers -->
            <div class="col-lg-6 mb-4">
                <div class="chart-card">
                    <h4 class="card-heading">
                        <i class="fa-solid fa-medal me-2 text-info"></i> Top 5 Wicket Takers
                    </h4>
                    <div class="table-responsive">
                        <table class="table table-custom align-middle">
                            <thead>
                                <tr>
                                    <th>Rank</th>
                                    <th>Player Name</th>
                                    <th class="text-end">Wickets Taken</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${topWickets}" var="player" varStatus="status">
                                    <tr>
                                        <td><span class="rank-badge">#${status.count}</span></td>
                                        <td class="fw-semibold">${player.playerName}</td>
                                        <td class="text-end text-info fw-bold">${player.wickets}</td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>

        <!-- ===================== -->
        <!-- Dashboard Navigation  -->
        <!-- ===================== -->
        <div class="text-center mt-4 action-btns">
            <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-warning me-3 text-dark">
                <i class="fa-solid fa-house me-2"></i> Back to Dashboard
            </a>
            <a href="${pageContext.request.contextPath}/cricketer/list" class="btn btn-info text-dark">
                <i class="fa-solid fa-list me-2"></i> View Players List
            </a>
        </div>

    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>
/* ========================== Live Date & Time ========================== */
function updateClock(){
    const now = new Date();
    const elem = document.getElementById("dateTime");
    if (elem) elem.innerHTML = now.toLocaleString(undefined, { 
        weekday: 'short', year: 'numeric', month: 'short', day: 'numeric', 
        hour: '2-digit', minute: '2-digit', second: '2-digit' 
    });
}
setInterval(updateClock, 1000);

/* ========================== Optimized High-Speed Counter Animation ========================== */
function animateValue(id, start, end, duration){
    let obj = document.getElementById(id);
    if (!obj) return;
    let range = end - start;
    if (range === 0) {
        obj.innerHTML = end;
        return;
    }
    
    let current = start;
    let stepTime = Math.abs(Math.floor(duration / range));
    stepTime = Math.max(stepTime, 10);
    
    let increment = 1;
    if (range > 100) {
        increment = Math.ceil(range / (duration / 20));
    }

    let timer = setInterval(function(){
        current += increment;
        if ((increment > 0 && current >= end) || (increment < 0 && current <= end)) {
            current = end;
            clearInterval(timer);
        }
        obj.innerHTML = current;
    }, stepTime);
}

/* ========================== Page Load Initialization ========================== */
window.onload = function() {
    updateClock();

    const totalPlayers = ${empty totalPlayers ? 0 : totalPlayers};
    const totalMatches = ${empty matches ? 0 : matches};
    const totalRuns = ${empty runs ? 0 : runs};
    const totalWickets = ${empty wickets ? 0 : wickets};

    const batsmen = ${empty batsmen ? 0 : batsmen};
    const bowlers = ${empty bowlers ? 0 : bowlers};
    const allRounders = ${empty allRounders ? 0 : allRounders};
    const keepers = ${empty keepers ? 0 : keepers};

    const playerNames = [
        <c:forEach items="${playerNames}" var="name" varStatus="s">
            "${name}"<c:if test="${!s.last}">,</c:if>
        </c:forEach>
    ];

    const playerRuns = [
        <c:forEach items="${playerRuns}" var="run" varStatus="s">
            ${run}<c:if test="${!s.last}">,</c:if>
        </c:forEach>
    ];

    // High-speed smooth counter animations
    animateValue("totalPlayers", 0, totalPlayers, 1200);
    animateValue("totalMatches", 0, totalMatches, 1200);
    animateValue("totalRuns", 0, totalRuns, 1500);
    animateValue("totalWickets", 0, totalWickets, 1500);

    // Global Chart.js Defaults for Dark Theme
    Chart.defaults.color = '#ffffff';
    Chart.defaults.font.family = "'Poppins', sans-serif";

    /* ========================== Bar Chart ========================== */
    new Chart(document.getElementById("academyChart"), {
        type: 'bar',
        data: {
            labels: ['Players', 'Matches', 'Runs', 'Wickets'],
            datasets: [{
                label: 'Academy Metrics',
                data: [totalPlayers, totalMatches, totalRuns, totalWickets],
                backgroundColor: ['#ffc107', '#22c55e', '#38bdf8', '#ef4444'],
                borderRadius: 8
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: { legend: { display: false } },
            scales: {
                x: { ticks: { color: '#cbd5e1' }, grid: { color: 'rgba(255,255,255,0.06)' } },
                y: { beginAtZero: true, ticks: { color: '#cbd5e1' }, grid: { color: 'rgba(255,255,255,0.06)' } }
            }
        }
    });

    /* ========================== Pie Chart ========================== */
    new Chart(document.getElementById("pieChart"), {
        type: 'pie',
        data: {
            labels: ['Players', 'Matches', 'Runs', 'Wickets'],
            datasets: [{
                data: [totalPlayers, totalMatches, totalRuns, totalWickets],
                backgroundColor: ['#ffc107', '#22c55e', '#38bdf8', '#ef4444'],
                borderWidth: 2,
                borderColor: 'rgba(15,23,42,0.8)'
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: {
                legend: {
                    position: 'bottom',
                    labels: { color: '#f1f5f9', font: { size: 12 }, padding: 15 }
                }
            }
        }
    });

    /* ========================== Line Chart ========================== */
    new Chart(document.getElementById("lineChart"), {
        type: 'line',
        data: {
            labels: playerNames.length > 0 ? playerNames : ['Player A', 'Player B', 'Player C'],
            datasets: [{
                label: 'Runs Scored',
                data: playerRuns.length > 0 ? playerRuns : [0, 0, 0],
                borderColor: '#38bdf8',
                backgroundColor: 'rgba(56,189,248,0.15)',
                borderWidth: 3,
                tension: 0.35,
                fill: true,
                pointBackgroundColor: '#38bdf8'
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: { legend: { labels: { color: '#f1f5f9' } } },
            scales: {
                x: { ticks: { color: '#cbd5e1' }, grid: { color: 'rgba(255,255,255,0.06)' } },
                y: { beginAtZero: true, ticks: { color: '#cbd5e1' }, grid: { color: 'rgba(255,255,255,0.06)' } }
            }
        }
    });

    /* ========================== Doughnut Chart ========================== */
    new Chart(document.getElementById("roleChart"), {
        type: 'doughnut',
        data: {
            labels: ['Batsmen', 'Bowlers', 'All-Rounders', 'Wicket Keepers'],
            datasets: [{
                data: [batsmen, bowlers, allRounders, keepers],
                backgroundColor: ['#ffc107', '#22c55e', '#38bdf8', '#ef4444'],
                borderWidth: 2,
                borderColor: 'rgba(15,23,42,0.8)'
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            cutout: '70%',
            plugins: {
                legend: {
                    position: 'bottom',
                    labels: { color: '#f1f5f9', font: { size: 12 }, padding: 15 }
                }
            }
        }
    });
};
</script>

</body>
</html>