<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<nav class="navbar navbar-expand-lg navbar-dark fixed-top">

    <div class="container">

        <a class="navbar-brand fw-bold"
           href="${pageContext.request.contextPath}/">

            🏏 Cricket Academy

        </a>

        <button class="navbar-toggler"
                type="button"
                data-bs-toggle="collapse"
                data-bs-target="#navbarNav">

            <span class="navbar-toggler-icon"></span>

        </button>

        <div class="collapse navbar-collapse" id="navbarNav">

            <ul class="navbar-nav ms-auto">

                <li class="nav-item">

                    <a class="nav-link"
                       href="${pageContext.request.contextPath}/dashboard">

                        🏠 Dashboard

                    </a>

                </li>
                <li class="nav-item">
    <a class="nav-link"
       href="${pageContext.request.contextPath}/statistics">
        Statistics
    </a>
</li>

                <li class="nav-item">

                    <a class="nav-link"
                       href="${pageContext.request.contextPath}/cricketer/add">

                        ➕ Add Cricketer

                    </a>

                </li>

                <li class="nav-item">

                    <a class="nav-link"
                       href="${pageContext.request.contextPath}/cricketer/list">

                        📋 View Players

                    </a>

                </li>

                <li class="nav-item">

                    <a class="nav-link"
                       href="${pageContext.request.contextPath}/">

                        🚪 Home

                    </a>

                </li>

            </ul>

        </div>

    </div>

</nav>