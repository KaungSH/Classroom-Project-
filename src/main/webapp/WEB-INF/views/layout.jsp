<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.classroom.ksh.model.LoginModel" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<link rel="icon" type="image/x-icon" href="${pageContext.request.contextPath}/favicon.ico?v=1" />

<%
    LoginModel loggedInUser = (LoginModel) session.getAttribute("loggedInUser");

    boolean isLightMode = loggedInUser == null
            || !Boolean.FALSE.equals(loggedInUser.getIsLightmode());

    String backgroundPath = loggedInUser != null
            ? loggedInUser.getBackgroundPath()
            : null;

    if (backgroundPath != null && !backgroundPath.trim().isEmpty()) {
        if (!backgroundPath.startsWith("/uploaded_images/")) {
            backgroundPath = "/uploaded_images/" + backgroundPath;
        }
    } else {
        backgroundPath = null;
    }

    request.setAttribute("isLightMode", isLightMode);
    request.setAttribute("backgroundPath", backgroundPath);
%>

<%-- Prepare the browser page title --%>
<c:set var="rawPageName" value="${fn:replace(contentPage, '.jsp', '')}" />

<c:choose>
    <c:when test="${not empty rawPageName}">
        <c:set var="pageName"
               value="${fn:toUpperCase(fn:substring(rawPageName, 0, 1))}${fn:substring(rawPageName, 1, fn:length(rawPageName))}" />
    </c:when>
    <c:otherwise>
        <c:set var="pageName" value="Home" />
    </c:otherwise>
</c:choose>

<%-- Prepare the background image URL --%>
<c:if test="${not empty backgroundPath}">
    <c:url var="backgroundImageUrl" value="${backgroundPath}" />
</c:if>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Аудитория | <c:out value="${pageName}" /></title>

    <%-- Bootstrap CSS --%>
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/resources/css/bootstrap.min.css">

    <%-- Bootstrap Icons --%>
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <%-- Application theme --%>
    <c:choose>
        <c:when test="${isLightMode}">
            <link rel="stylesheet"
                  href="${pageContext.request.contextPath}/resources/css/light-mode.css">
        </c:when>

        <c:otherwise>
            <link rel="stylesheet"
                  href="${pageContext.request.contextPath}/resources/css/dark-mode.css">
        </c:otherwise>
    </c:choose>

    <%-- Layout styling --%>
    <style>
        html,
        body {
            width: 100%;
            height: 100%;
            margin: 0;
        }

        body.app-body {
            width: 100%;
            height: 100vh;
            height: 100dvh;
            min-height: 0;
            display: flex;
            flex-direction: column;
            overflow: hidden;
            background-color: var(--page-bg, #f3f5f8);
            background-repeat: no-repeat;
            background-position: center;
            background-size: cover;
            background-attachment: fixed;
        }

        /* Keep the application header stationary */
        .app-body > nav,
        .app-body > header {
            flex: 0 0 auto;
        }

        /* Main area fills the remaining viewport space */
        .app-content-wrapper {
            flex: 1 1 0;
            width: 100%;
            min-height: 0;
            overflow: hidden;
        }

        /* Full-height application row */
        .app-layout-row {
            display: flex;
            flex-wrap: nowrap;
            width: 100%;
            height: 100%;
            min-height: 0;
            margin-right: 0;
            margin-left: 0;
        }

        /* Desktop sidebar column */
        .app-sidebar-column {
            height: 100%;
            min-height: 0;
            padding-right: 0;
            padding-left: 0;
            overflow-y: auto;
            overflow-x: hidden;
        }

        /* Sidebar fills the available vertical space */
        .app-sidebar {
            min-height: 100%;
        }

        /* Only the main content area scrolls */
        .app-main-content {
            height: 100%;
            min-width: 0;
            min-height: 0;
            padding: 24px 24px 36px;
            overflow-y: auto;
            overflow-x: hidden;
            overscroll-behavior-y: contain;
            scrollbar-gutter: stable;
        }

        /* Integrated footer stays stationary */
        .app-footer {
            flex: 0 0 auto;
            width: 100%;
            padding: 16px 24px;
            border-top: 1px solid var(--border);
            background-color: var(--surface);
            color: var(--text-muted);
            text-align: center;
            font-size: 0.82rem;
        }

        .app-footer p {
            margin: 0;
        }

        @media (max-width: 991.98px) {
            .app-main-content {
                padding: 20px 16px 30px;
            }
        }

        @media (max-width: 575.98px) {
            .app-footer {
                padding: 14px 12px;
            }
        }
    </style>

    <%-- Custom background image --%>
    <c:if test="${not empty backgroundImageUrl}">
        <style>
            body.app-body {
                background-image: url("<c:out value='${backgroundImageUrl}'/>");
            }
        </style>
    </c:if>

</head>

<body class="app-body">

    <%-- Application header --%>
    <jsp:include page="/WEB-INF/views/common/header.jsp" />

    <%-- Mobile navigation --%>
    <jsp:include page="/WEB-INF/views/common/mobile-sidebar.jsp" />

    <%-- Main application layout --%>
    <div class="container-fluid app-content-wrapper px-0">

        <div class="row app-layout-row">

            <%-- Desktop sidebar --%>
            <aside class="col-lg-2 d-none d-lg-block app-sidebar-column">
                <jsp:include page="/WEB-INF/views/common/sidebar.jsp" />
            </aside>

            <%-- Individual page content --%>
            <main class="col-12 col-lg-10 app-main-content">

                <c:if test="${not empty contentPage}">
                    <jsp:include page="/WEB-INF/views/${contentPage}" />
                </c:if>

            </main>

        </div>

    </div>

    <%-- Application footer --%>
    <footer class="app-footer">
        <p>
            &copy; <%= java.time.Year.now().getValue() %>
            Аудитория. All rights reserved.
        </p>
    </footer>

    <%-- Bootstrap JavaScript --%>
    <script src="${pageContext.request.contextPath}/resources/js/bootstrap.bundle.min.js"></script>

</body>
</html>