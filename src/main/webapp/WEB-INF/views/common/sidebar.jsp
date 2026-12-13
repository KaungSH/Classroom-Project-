<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:set var="contextPath" value="${pageContext.request.contextPath}" />

<%-- Original URL before Spring forwards to layout.jsp --%>
<c:set var="currentPath"
       value="${requestScope['javax.servlet.forward.request_uri']}" />

<c:set var="homePath" value="${contextPath}/home" />
<c:set var="calendarPath" value="${contextPath}/assignments/calender" />
<c:set var="todoPath" value="${contextPath}/assignments/todo" />
<c:set var="reviewPath" value="${contextPath}/assignments/toreview" />
<c:set var="archivedPath" value="${contextPath}/classrooms/archived" />
<c:set var="trashPath" value="${contextPath}/trash" />
<c:set var="settingsPath" value="${contextPath}/users/settings" />

<style>
    /* Sidebar navigation */
    .app-sidebar .nav-link {
        color: var(--text-main);
        border: 1px solid transparent;
        border-radius: 8px;
        padding: 10px 14px;
        transition: background-color 0.2s ease, border-color 0.2s ease;
    }

    /* Keep the text color consistent */
    .app-sidebar .nav-link,
    .app-sidebar .nav-link:hover,
    .app-sidebar .nav-link:focus,
    .app-sidebar .nav-link.active {
        color: var(--text-main);
    }

    /* Normal hover state */
    .app-sidebar .nav-link:not(.is-current):hover {
        background-color: var(--surface-soft);
    }

    /* Current page: selected appearance, but disabled */
    .app-sidebar .nav-link.is-current {
        background-color: var(--surface);
        border-color: var(--border);
        color: var(--text-main);
        cursor: default;
        pointer-events: none;
        opacity: 1;
    }

    .app-sidebar .nav-link i {
        color: inherit;
    }
</style>

<aside class="app-sidebar d-none d-lg-block">
    <ul class="nav flex-column gap-2">

        <%-- Home --%>
        <li class="nav-item">
            <c:choose>
                <c:when test="${currentPath eq homePath}">
                    <span class="nav-link active is-current"
                          aria-current="page"
                          aria-disabled="true">
                        <i class="bi bi-house-door me-2"></i>
                        Home
                    </span>
                </c:when>
                <c:otherwise>
                    <a class="nav-link"
                       href="${contextPath}/home">
                        <i class="bi bi-house-door me-2"></i>
                        Home
                    </a>
                </c:otherwise>
            </c:choose>
        </li>

        <%-- Calendar --%>
        <li class="nav-item">
            <c:choose>
                <c:when test="${currentPath eq calendarPath}">
                    <span class="nav-link active is-current"
                          aria-current="page"
                          aria-disabled="true">
                        <i class="bi bi-calendar3 me-2"></i>
                        Calendar
                    </span>
                </c:when>
                <c:otherwise>
                    <a class="nav-link"
                       href="${contextPath}/assignments/calender">
                        <i class="bi bi-calendar3 me-2"></i>
                        Calendar
                    </a>
                </c:otherwise>
            </c:choose>
        </li>

        <%-- To-do --%>
        <li class="nav-item">
            <c:choose>
                <c:when test="${currentPath eq todoPath}">
                    <span class="nav-link active is-current"
                          aria-current="page"
                          aria-disabled="true">
                        <i class="bi bi-check2-square me-2"></i>
                        To-do
                    </span>
                </c:when>
                <c:otherwise>
                    <a class="nav-link"
                       href="${contextPath}/assignments/todo">
                        <i class="bi bi-check2-square me-2"></i>
                        To-do
                    </a>
                </c:otherwise>
            </c:choose>
        </li>

        <%-- To review --%>
        <li class="nav-item">
            <c:choose>
                <c:when test="${currentPath eq reviewPath}">
                    <span class="nav-link active is-current"
                          aria-current="page"
                          aria-disabled="true">
                        <i class="bi bi-clipboard-check me-2"></i>
                        To review
                    </span>
                </c:when>
                <c:otherwise>
                    <a class="nav-link"
                       href="${contextPath}/assignments/toreview">
                        <i class="bi bi-clipboard-check me-2"></i>
                        To review
                    </a>
                </c:otherwise>
            </c:choose>
        </li>

        <%-- Archived classes --%>
        <li class="nav-item">
            <c:choose>
                <c:when test="${currentPath eq archivedPath}">
                    <span class="nav-link active is-current"
                          aria-current="page"
                          aria-disabled="true">
                        <i class="bi bi-archive me-2"></i>
                        Archived classes
                    </span>
                </c:when>
                <c:otherwise>
                    <a class="nav-link"
                       href="${contextPath}/classrooms/archived">
                        <i class="bi bi-archive me-2"></i>
                        Archived classes
                    </a>
                </c:otherwise>
            </c:choose>
        </li>

        <%-- Trash --%>
        <li class="nav-item">
            <c:choose>
                <c:when test="${currentPath eq trashPath}">
                    <span class="nav-link active is-current"
                          aria-current="page"
                          aria-disabled="true">
                        <i class="bi bi-trash3 me-2"></i>
                        Trash
                    </span>
                </c:when>
                <c:otherwise>
                    <a class="nav-link"
                       href="${contextPath}/trash">
                        <i class="bi bi-trash3 me-2"></i>
                        Trash
                    </a>
                </c:otherwise>
            </c:choose>
        </li>

        <%-- Settings --%>
        <li class="nav-item">
            <c:choose>
                <c:when test="${currentPath eq settingsPath}">
                    <span class="nav-link active is-current"
                          aria-current="page"
                          aria-disabled="true">
                        <i class="bi bi-gear me-2"></i>
                        Settings
                    </span>
                </c:when>
                <c:otherwise>
                    <a class="nav-link"
                       href="${contextPath}/users/settings">
                        <i class="bi bi-gear me-2"></i>
                        Settings
                    </a>
                </c:otherwise>
            </c:choose>
        </li>

    </ul>
</aside>