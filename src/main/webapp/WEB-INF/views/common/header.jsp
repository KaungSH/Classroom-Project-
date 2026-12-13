
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:set var="contextPath" value="${pageContext.request.contextPath}" />
<c:set var="currentPath" value="${requestScope['javax.servlet.forward.request_uri']}" />

<c:set var="homePath" value="${contextPath}/home" />
<c:set var="calendarPath" value="${contextPath}/assignments/calender" />
<c:set var="todoPath" value="${contextPath}/assignments/todo" />
<c:set var="reviewPath" value="${contextPath}/assignments/toreview" />
<c:set var="archivedPath" value="${contextPath}/classrooms/archived" />
<c:set var="settingsPath" value="${contextPath}/users/settings" />
<c:set var="classroomViewPath" value="${contextPath}/classrooms/view" />

<%-- Determine the current page title --%>
<c:choose>
    <c:when test="${currentPath eq homePath}">
        <c:set var="pageTitle" value="Home" />
    </c:when>

    <c:when test="${currentPath eq calendarPath}">
        <c:set var="pageTitle" value="Calendar" />
    </c:when>

    <c:when test="${currentPath eq todoPath}">
        <c:set var="pageTitle" value="To-do" />
    </c:when>

    <c:when test="${currentPath eq reviewPath}">
        <c:set var="pageTitle" value="To review" />
    </c:when>

    <c:when test="${currentPath eq archivedPath}">
        <c:set var="pageTitle" value="Archived classes" />
    </c:when>

    <c:when test="${currentPath eq settingsPath}">
        <c:set var="pageTitle" value="Settings" />
    </c:when>

    <c:when test="${currentPath eq classroomViewPath}">
        <c:set var="pageTitle" value="${classroom.name}" />
    </c:when>

    <c:otherwise>
        <c:set var="pageTitle" value="" />
    </c:otherwise>
</c:choose>

<%-- Generate a context-aware URL for the profile picture --%>
<c:if test="${not empty sessionScope.loggedInUser.profileImgPath}">
    <c:url var="profileImageUrl"
           value="/uploaded_images/${sessionScope.loggedInUser.profileImgPath}" />
</c:if>

<style>
    .app-navbar {
        min-height: 64px;
    }

    /* Application branding */
    .app-brand {
        display: inline-flex;
        align-items: center;
        gap: 10px;
        text-decoration: none;
        white-space: nowrap;
        color: var(--text-main);
    }

    .app-brand:hover {
        color: var(--text-main);
    }

    .app-brand-mark {
        width: 36px;
        height: 36px;
        min-width: 36px;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        border-radius: 9px;
        background-color: #a6e3a1;
        color: #20283a;
        font-size: 23px;
        font-weight: 800;
        line-height: 1;
    }

    .app-brand-name {
        color: var(--text-main);
        font-size: 1.12rem;
        font-weight: 750;
        letter-spacing: -0.4px;
    }

    /* Current page title */
    .app-page-title {
        min-width: 0;
        max-width: 350px;
        padding-left: 15px;
        margin-left: 3px;
        overflow: hidden;
        border-left: 1px solid var(--border);
        color: var(--text-muted);
        font-size: 0.92rem;
        font-weight: 500;
        text-overflow: ellipsis;
        white-space: nowrap;
    }

    /* User profile */
    .app-user-info {
        display: inline-flex;
        align-items: center;
        gap: 10px;
        min-width: 0;
    }

    .app-user-avatar,
    .app-user-avatar-fallback {
        width: 36px;
        height: 36px;
        min-width: 36px;
        border: 1px solid var(--border);
        border-radius: 50%;
    }

    .app-user-avatar {
        display: block;
        object-fit: cover;
        background-color: var(--surface-soft);
    }

    .app-user-avatar-fallback {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        background-color: var(--surface-soft);
        color: var(--text-main);
        font-size: 1rem;
    }

    .app-username {
        max-width: 160px;
        overflow: hidden;
        color: var(--text-main);
        font-size: 0.9rem;
        font-weight: 600;
        text-overflow: ellipsis;
        white-space: nowrap;
    }

    /* Responsive adjustments */
    @media (max-width: 575.98px) {
        .app-brand {
            gap: 7px;
        }

        .app-brand-name {
            font-size: 1rem;
        }

        .app-page-title {
            max-width: 130px;
            padding-left: 10px;
            margin-left: 0;
            font-size: 0.82rem;
        }

        .app-user-info {
            gap: 7px;
        }

        .app-username {
            display: none;
        }
    }
</style>

<nav class="navbar app-navbar sticky-top px-3 px-md-4">

    <%-- Left side: navigation and branding --%>
    <div class="d-flex align-items-center gap-3 min-w-0">

        <button class="btn btn-icon d-lg-none"
                type="button"
                data-bs-toggle="offcanvas"
                data-bs-target="#mobileSidebar"
                aria-controls="mobileSidebar"
                aria-label="Toggle navigation">
            <i class="bi bi-list fs-4"></i>
        </button>

        <a href="${contextPath}/home" class="app-brand">
            <span class="app-brand-mark">А</span>
            <span class="app-brand-name">Аудитория</span>
        </a>

        <c:if test="${not empty pageTitle}">
            <span class="app-page-title" title="${pageTitle}">
                <c:out value="${pageTitle}" />
            </span>
        </c:if>

    </div>

    <%-- Right side: user profile --%>
    <div class="app-user-info">

        <c:choose>
            <c:when test="${not empty sessionScope.loggedInUser.profileImgPath}">
                <img src="<c:out value='${profileImageUrl}'/>"
                     class="app-user-avatar"
                     alt="Profile picture">
            </c:when>

            <c:otherwise>
                <span class="app-user-avatar-fallback">
                    <i class="bi bi-person-fill"></i>
                </span>
            </c:otherwise>
        </c:choose>

        <span class="app-username">
            <c:out value="${sessionScope.loggedInUser.username}" />
        </span>

    </div>

</nav>
