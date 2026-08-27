<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Cricketer Profiles</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: url("${pageContext.request.contextPath}/images/form-bg.jpg") no-repeat center center fixed;
            background-size: cover;
            min-height: 100vh;
        }
        .overlay {
            background: linear-gradient(135deg, rgba(0, 0, 0, 0.65), rgba(0, 0, 0, 0.45));
            min-height: 100vh;
            padding: 50px 20px;
        }
        .glass-card {
            background: rgba(255, 255, 255, 0.08);
            backdrop-filter: blur(22px);
            -webkit-backdrop-filter: blur(22px);
            border: 1px solid rgba(255, 255, 255, 0.18);
            border-radius: 24px;
            box-shadow: 0 25px 55px rgba(0, 0, 0, 0.4);
            color: white;
            padding: 35px;
        }
        .table {
            color: white !important;
            margin-bottom: 0;
            border-collapse: separate;
            border-spacing: 0 8px; /* Creates clean separated row style layout */
        }
        .table th {
            background: rgba(0, 0, 0, 0.45) !important;
            color: #ffc107 !important;
            border: none;
            font-weight: 600;
            text-transform: uppercase;
            font-size: 0.85rem;
            letter-spacing: 0.8px;
            padding: 16px 12px;
        }
        .table td {
            background: rgba(255, 255, 255, 0.04) !important;
            color: white !important;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            padding: 16px 12px;
            transition: all 0.2s ease;
        }
        /* Rounds the edges of individual separated rows */
        .table td:first-child { 
            border-left: 3px solid rgba(255, 255, 255, 0.15);
            border-top-left-radius: 12px; 
            border-bottom-left-radius: 12px; 
        }
        .table td:last-child { 
            border-right: 1px solid rgba(255, 255, 255, 0.1);
            border-top-right-radius: 12px; 
            border-bottom-right-radius: 12px; 
        }
        .table-hover tbody tr:hover td {
            background: rgba(255, 255, 255, 0.15) !important;
            transform: scale(1.005);
            box-shadow: 0 4px 15px rgba(0,0,0,0.2);
        }
        .table-hover tbody tr:hover td:first-child {
            border-left-color: #ffc107; /* Highlight marker row color on hover */
        }
        .badge-role {
            background: rgba(255, 193, 7, 0.15);
            color: #ffc107;
            border: 1px solid rgba(255, 193, 7, 0.3);
            padding: 6px 14px;
            border-radius: 8px;
            font-weight: 500;
            font-size: 0.85rem;
        }
        .btn-custom {
            border-radius: 12px;
            padding: 10px 24px;
            font-weight: 600;
            transition: all 0.3s cubic-bezier(0.25, 0.8, 0.25, 1);
        }
        .btn-add {
            background: linear-gradient(45deg, #ffc107, #ffca28);
            color: #111;
            border: none;
            box-shadow: 0 4px 15px rgba(255, 193, 7, 0.25);
        }
        .btn-add:hover {
            background: linear-gradient(45deg, #ffca28, #ffe082);
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(255, 193, 7, 0.45);
            color: #111;
        }
        .btn-home {
            background: rgba(13, 202, 240, 0.15);
            border: 1px solid rgba(13, 202, 240, 0.3);
            color: #0dcaf0;
        }
        .btn-home:hover {
            background: #0dcaf0;
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 4px 15px rgba(13, 202, 240, 0.4);
        }
        .action-link {
            border-radius: 8px;
            padding: 6px 16px;
            font-weight: 500;
            font-size: 0.85rem;
            transition: all 0.2s ease;
        }
        .action-link:hover {
            transform: translateY(-1px);
        }
    </style>
</head>
<body>

<div class="overlay">
    <div class="container">
        
        <%-- Alert Messages System --%>
        <c:if test="${not empty message}">
            <div class="alert alert-${msgType} alert-dismissible fade show border-0 mb-4 shadow" role="alert" style="border-radius: 14px; background: rgba(255,255,255,0.95); color: #222;">
                <strong>Notification:</strong> ${message}
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
        </c:if>

        <%-- Header Actions --%>
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2 class="text-white m-0" style="font-weight: 700; text-shadow: 0 4px 12px rgba(0,0,0,0.4); letter-spacing: 0.5px;">
                🏏 REGISTERED CRICKETERS
            </h2>
            <div>
                <a href="${pageContext.request.contextPath}/" class="btn btn-custom btn-home me-2">🏠 Home</a>
                <a href="${pageContext.request.contextPath}/cricketer/add" class="btn btn-custom btn-add">Add New Player</a>
            </div>
        </div>

        <%-- Glassmorphism Content Table Container --%>
        <div class="glass-card">
            <div class="table-responsive">
                <table class="table table-hover align-middle">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Name</th>
                            <th>Age</th>
                            <th>Role</th>
                            <th>Country</th>
                            <th>Matches</th>
                            <th>Runs</th>
                            <th>Wickets</th>
                            <th class="text-center">Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${players}" var="c">
                            <tr>
                                <td><strong style="color: rgba(255,255,255,0.6);">#${c.id}</strong></td>
                                <td style="font-weight: 600; letter-spacing: 0.3px;">${c.playerName}</td>
                                <td>${c.age}</td>
                                <td><span class="badge-role">${c.role}</span></td>
                                <td>${c.country}</td>
                                <td><strong>${c.matches}</strong></td>
                                <td class="text-warning"><strong>${c.runs}</strong></td>
                                <td class="text-info"><strong>${c.wickets}</strong></td>
                                <td class="text-center">

    <!-- View Button -->
    <a href="${pageContext.request.contextPath}/cricketer/view/${c.id}"
       class="btn btn-primary action-link me-2">
        👁 View
    </a>

    <!-- Edit Button -->
    <a href="${pageContext.request.contextPath}/cricketer/edit/${c.id}"
       class="btn btn-warning action-link me-2">
        ✏ Edit
    </a>

    <!-- Delete Button -->
    <a href="${pageContext.request.contextPath}/cricketer/delete/${c.id}"
       class="btn btn-danger action-link"
       onclick="return confirm('Are you sure you want to remove this player?');">
        🗑 Delete
    </a>

</td>
                            </tr>
                        </c:forEach>
                        
                        <c:if test="${empty players}">
                            <tr>
                                <td colspan="9" class="text-center py-5 text-white-50 fs-5">
                                    No cricketer records found in the database.
                                </td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </div>
        
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>