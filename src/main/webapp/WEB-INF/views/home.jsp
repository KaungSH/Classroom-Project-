<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<link rel="icon" type="image/x-icon" href="${pageContext.request.contextPath}/favicon.ico?v=1" />

<style>
    /* Home page tab colors */
    #classTypeTabs .nav-link {
        color: inherit;
        background: transparent;
        border: 1px solid transparent;
        border-bottom-color: var(--border);
        transition: background-color .15s ease, color .15s ease;
    }

    #classTypeTabs .nav-link:hover {
        color: inherit;
        background: var(--surface-soft);
    }

    #classTypeTabs .nav-link.active {
        color: inherit;
        background: var(--surface);
        border-color: var(--border);
        border-bottom-color: var(--surface);
    }

    #classTypeTabs .nav-link .badge {
        color: inherit;
        background: var(--surface-soft);
    }

    /* Due Soon section styled like To Review panels */
    .home-due-section {
        margin-bottom: 27px;
        padding: 20px;
        border: 1px solid var(--border);
        border-radius: 16px;
        background: var(--surface);
    }

    .home-due-heading {
        display: flex;
        align-items: center;
        justify-content: space-between;
        gap: 15px;
        margin-bottom: 15px;
    }

    .home-due-heading-title {
        display: flex;
        align-items: center;
        gap: 13px;
    }

    .home-due-icon {
        width: 43px;
        height: 43px;
        flex-shrink: 0;
        display: flex;
        align-items: center;
        justify-content: center;
        border-radius: 13px;
        background: var(--surface-soft);
        color: var(--accent);
        font-size: 1.2rem;
    }

    .home-due-title {
        margin: 0;
        color: var(--text-main);
        font-size: 1.2rem;
        font-weight: 750;
    }

    .home-due-subtitle {
        margin: 4px 0 0;
        color: var(--text-muted);
        font-size: .85rem;
    }

    .home-due-count {
        min-width: 28px;
        height: 28px;
        padding: 0 9px;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        border-radius: 20px;
        background: var(--surface-soft);
        color: var(--text-muted);
        font-size: .78rem;
        font-weight: 700;
    }

    .home-due-list {
        display: flex;
        flex-direction: column;
        gap: 11px;
    }

    .home-due-section .due-row {
        display: flex;
        align-items: center;
        gap: 13px;
        min-width: 0;
        padding: 14px 16px;
        border: 1px solid var(--border);
        border-radius: 13px;
        background: var(--surface);
        color: var(--text-main);
        text-decoration: none;
        transition: border-color .18s ease, transform .18s ease;
    }

    .home-due-section .due-row:hover {
        border-color: var(--accent);
        color: var(--text-main);
        transform: translateY(-1px);
    }

    .due-row-badge {
        width: 42px;
        height: 42px;
        flex-shrink: 0;
        display: flex;
        align-items: center;
        justify-content: center;
        border-radius: 12px;
        background: var(--surface-soft);
        color: var(--accent);
        font-size: 1.1rem;
    }

    .home-due-section .due-row-main {
        flex: 1;
        min-width: 0;
        display: flex;
        flex-direction: column;
        gap: 4px;
    }

    .home-due-section .due-row-title {
        overflow: hidden;
        color: var(--text-main);
        font-size: .92rem;
        font-weight: 650;
        text-overflow: ellipsis;
        white-space: nowrap;
    }

    .home-due-section .due-row-subtitle {
        display: inline-flex;
        align-items: center;
        color: var(--text-muted);
        font-size: .8rem;
    }

    .home-due-section .due-row-date {
        flex-shrink: 0;
        display: inline-flex;
        align-items: center;
        padding: 6px 10px;
        border-radius: 9px;
        background: var(--surface-soft);
        color: var(--text-muted);
        font-size: .78rem;
        font-weight: 600;
        white-space: nowrap;
    }

    .due-row-arrow {
        flex-shrink: 0;
        color: var(--text-muted);
        font-size: .9rem;
    }

    .home-due-section .empty-state {
        padding: 30px 18px;
        text-align: center;
        color: var(--text-muted);
    }

    .home-due-section .empty-state-icon {
        width: 48px;
        height: 48px;
        margin: 0 auto 11px;
        display: flex;
        align-items: center;
        justify-content: center;
        border-radius: 15px;
        background: var(--surface-soft);
        color: var(--accent);
        font-size: 1.35rem;
    }

    .home-due-section .empty-state h6 {
        margin: 0 0 5px;
        color: var(--text-main);
        font-size: .96rem;
        font-weight: 700;
    }

    .home-due-section .empty-state p {
        margin: 0;
        font-size: .84rem;
    }

    /* Home page action links */
    .home-class-actions {
        display: flex;
        align-items: center;
        gap: 9px;
        flex-wrap: wrap;
    }

    .home-class-actions .btn {
        white-space: nowrap;
    }

    /* Classroom cards */
    .classroom-card {
        display: flex;
        flex-direction: column;
        overflow: hidden;
        text-decoration: none;
        color: var(--text-main);
        transition: transform .2s ease, box-shadow .2s ease;
    }

    .classroom-card:hover {
        color: var(--text-main);
        transform: translateY(-3px);
    }

    /* Classroom banner / thumbnail */
    .classroom-card-banner {
        position: relative;
        width: 100%;
        height: 155px;
        min-height: 155px;
        overflow: hidden;
        display: flex;
        align-items: flex-start;
        justify-content: space-between;
        padding: 19px;
        background-size: cover;
        background-position: center;
        isolation: isolate;
    }

    .classroom-card-banner::after {
        content: "";
        position: absolute;
        inset: 0;
        z-index: -1;
        background: linear-gradient(
            90deg,
            rgba(0, 0, 0, .56) 0%,
            rgba(0, 0, 0, .25) 65%,
            rgba(0, 0, 0, .12) 100%
        );
    }

    .classroom-card-banner-image {
        position: absolute;
        inset: 0;
        z-index: -2;
        width: 100%;
        height: 100%;
        object-fit: cover;
        transition: transform .35s ease;
    }

    .classroom-card:hover .classroom-card-banner-image {
        transform: scale(1.045);
    }

    .classroom-card-banner-content {
        position: relative;
        z-index: 1;
        min-width: 0;
        max-width: calc(100% - 55px);
    }

    .classroom-card-title {
        color: #fff;
        font-size: 1.12rem;
        font-weight: 750;
        line-height: 1.35;
        letter-spacing: -.025em;
        text-shadow: 0 1px 4px rgba(0, 0, 0, .3);
        overflow-wrap: anywhere;
    }

    .classroom-card-meta {
        margin-top: 6px;
        color: rgba(255, 255, 255, .88);
        font-size: .82rem;
        font-weight: 500;
        text-shadow: 0 1px 3px rgba(0, 0, 0, .3);
    }

    .classroom-card-avatar {
        position: relative;
        z-index: 1;
        width: 43px;
        height: 43px;
        flex-shrink: 0;
        display: flex;
        align-items: center;
        justify-content: center;
        border: 1px solid rgba(255, 255, 255, .45);
        border-radius: 50%;
        background: rgba(255, 255, 255, .2);
        color: #fff;
        font-size: 1.1rem;
        backdrop-filter: blur(6px);
    }

    /* Fallback banners for classrooms without an image */
    .classroom-card-banner.banner-default {
        background: linear-gradient(135deg, #567b83, #344f60);
    }

    .classroom-card-banner.banner-mocha {
        background: linear-gradient(135deg, #94745e, #5e463b);
    }

    .classroom-card-banner.banner-espresso {
        background: linear-gradient(135deg, #62504d, #302c34);
    }

    .classroom-card-banner.banner-blue {
        background: linear-gradient(135deg, #5579a8, #354c76);
    }

    .classroom-card-banner.banner-green {
        background: linear-gradient(135deg, #658b76, #385b50);
    }

    /* Card body */
    .classroom-card-body {
        flex: 1;
        min-height: 85px;
        padding: 15px 17px;
    }

    .classroom-card-description {
        display: -webkit-box;
        -webkit-box-orient: vertical;
        -webkit-line-clamp: 3;
        overflow: hidden;
        margin: 0;
        color: var(--text-muted);
        font-size: .84rem;
        line-height: 1.55;
        overflow-wrap: anywhere;
    }

    /* Card footer */
    .classroom-card-footer {
        display: flex;
        align-items: center;
        justify-content: space-between;
        gap: 10px;
        padding: 12px 17px;
        border-top: 1px solid var(--border);
        color: var(--text-muted);
        font-size: .78rem;
    }

    .classroom-card-footer > span:last-child {
        display: flex;
        align-items: center;
        justify-content: center;
        width: 28px;
        height: 28px;
        border-radius: 50%;
        background: var(--surface-soft);
        transition: background .2s, color .2s;
    }

    .classroom-card:hover .classroom-card-footer > span:last-child {
        background: rgba(166, 227, 161, .2);
        color: var(--text-main);
    }

    /* Join class modal */
    .join-class-modal .modal-content {
        background: var(--surface);
        color: var(--text-main);
        border: 1px solid var(--border);
    }

    .join-class-modal .modal-header,
    .join-class-modal .modal-footer {
        border-color: var(--border);
    }

    .join-class-modal .form-control {
        color: var(--text-main);
        background: var(--page-bg);
        border-color: var(--border);
    }

    .join-class-modal .form-control::placeholder {
        color: var(--text-muted);
    }

    .join-class-modal .form-control:focus {
        border-color: var(--accent);
        box-shadow: 0 0 0 .2rem rgba(166, 227, 161, .15);
    }

    @media (max-width: 700px) {
        .home-due-section {
            padding: 16px;
        }

        .home-due-section .due-row {
            flex-wrap: wrap;
            gap: 10px;
            padding: 13px 14px;
        }

        .home-due-section .due-row-date {
            order: 3;
            margin-left: 55px;
        }

        .due-row-arrow {
            display: none;
        }
    }

    @media (max-width: 575px) {
        .classroom-card-banner {
            height: 140px;
            min-height: 140px;
            padding: 15px;
        }

        .classroom-card-title {
            font-size: 1rem;
        }
    }
</style>


<div class="page-container">

    <!-- Page heading -->
    <div class="page-header mb-4">
        <div>
            <h2 class="page-title">
                Welcome back,
                <c:out value="${sessionScope.loggedInUser.username}" />!
            </h2>
            <p class="page-subtitle">
                Pick up where your learning left off.
            </p>
        </div>
    </div>


    <!-- Due Soon -->
    <section class="home-due-section">

        <div class="home-due-heading">
            <div class="home-due-heading-title">
                <span class="home-due-icon">
                    <i class="bi bi-clock-history"></i>
                </span>
                <div>
                    <h2 class="home-due-title">Due soon</h2>
                    <p class="home-due-subtitle">
                        Your upcoming assignments
                    </p>
                </div>
            </div>

            <span class="home-due-count">
                <c:out value="${fn:length(due)}" />
            </span>
        </div>

        <div class="home-due-list">

            <c:choose>
                <c:when test="${not empty due}">

                    <c:forEach items="${due}" var="assignment">

                        <c:set var="dueClassroomName" value="Classroom" />

                        <c:forEach items="${enrolled}" var="classroom">
                            <c:if test="${classroom.classroomId eq assignment.classroomId}">
                                <c:set var="dueClassroomName"
                                       value="${classroom.name}" />
                            </c:if>
                        </c:forEach>

                        <c:forEach items="${teaching}" var="classroom">
                            <c:if test="${classroom.classroomId eq assignment.classroomId}">
                                <c:set var="dueClassroomName"
                                       value="${classroom.name}" />
                            </c:if>
                        </c:forEach>

                        <a class="due-row"
                           href="${pageContext.request.contextPath}/assignments?id=${assignment.assignmentId}">

                            <div class="due-row-badge">
                                <i class="bi bi-journal-text"></i>
                            </div>

                            <div class="due-row-main">
                                <div class="due-row-title">
                                    <c:out value="${assignment.title}" />
                                </div>

                                <div class="due-row-subtitle">
                                    <i class="bi bi-mortarboard me-1"></i>
                                    <c:out value="${dueClassroomName}" />
                                </div>
                            </div>

                            <div class="due-row-date">
                                <i class="bi bi-calendar-event me-1"></i>
                                <c:choose>
                                    <c:when test="${not empty assignment.dueDate}">
                                        Due <c:out value="${assignment.dueDate}" />
                                    </c:when>
                                    <c:otherwise>
                                        Due date unavailable
                                    </c:otherwise>
                                </c:choose>
                            </div>

                            <i class="bi bi-chevron-right due-row-arrow"></i>

                        </a>

                    </c:forEach>

                </c:when>

                <c:otherwise>
                    <div class="empty-state">
                        <div class="empty-state-icon">
                            <i class="bi bi-check2-circle"></i>
                        </div>
                        <h6>You're all caught up!</h6>
                        <p>There are no upcoming assignments.</p>
                    </div>
                </c:otherwise>
            </c:choose>

        </div>
    </section>


    <!-- Your Classes -->
    <section class="classes-section">

        <div class="page-header mb-3">
            <div>
                <h4 class="page-title">Your classes</h4>
                <p class="page-subtitle">
                    Manage the classrooms you're part of.
                </p>
            </div>

            <div class="home-class-actions">

                <button class="btn btn-outline-secondary btn-sm px-3"
                        type="button"
                        data-bs-toggle="modal"
                        data-bs-target="#joinClassModal">

                    <i class="bi bi-box-arrow-in-right me-1"></i>
                    Join class

                </button>

                <a class="btn btn-primary btn-sm px-3"
                   href="${pageContext.request.contextPath}/classrooms/create">

                    <i class="bi bi-plus-lg me-1"></i>
                    Create class

                </a>

            </div>
        </div>


        <!-- Enrolled / Teaching tabs -->
        <ul class="nav nav-tabs mb-4"
            id="classTypeTabs"
            role="tablist">

            <li class="nav-item" role="presentation">
                <button class="nav-link active"
                        id="enrolled-tab"
                        data-bs-toggle="tab"
                        data-bs-target="#enrolled-pane"
                        type="button"
                        role="tab"
                        aria-controls="enrolled-pane"
                        aria-selected="true">

                    <i class="bi bi-mortarboard me-2"></i>
                    Enrolled

                    <span class="badge rounded-pill ms-1">
                        <c:out value="${enrolled.size()}" />
                    </span>

                </button>
            </li>

            <li class="nav-item" role="presentation">
                <button class="nav-link"
                        id="teaching-tab"
                        data-bs-toggle="tab"
                        data-bs-target="#teaching-pane"
                        type="button"
                        role="tab"
                        aria-controls="teaching-pane"
                        aria-selected="false">

                    <i class="bi bi-easel me-2"></i>
                    Teaching

                    <span class="badge rounded-pill ms-1">
                        <c:out value="${teaching.size()}" />
                    </span>

                </button>
            </li>

        </ul>


        <div class="tab-content" id="classTypeTabContent">

            <!-- Enrolled classrooms -->
            <section class="tab-pane fade show active"
                     id="enrolled-pane"
                     role="tabpanel"
                     aria-labelledby="enrolled-tab"
                     tabindex="0">

                <c:choose>

                    <c:when test="${not empty enrolled}">

                        <div class="classroom-grid">

                            <c:forEach items="${enrolled}"
                                       var="classroom"
                                       varStatus="status">

                                <%-- Resolve the banner URL --%>
                                <%-- Resolve the banner URL for this classroom --%>
								<c:set var="classroomBannerUrl" value="" />
								
								<c:if test="${not empty classroom.classroomBannerPath}">
								
								    <c:choose>
								
								        <c:when test="${fn:startsWith(classroom.classroomBannerPath, '/uploaded_images/')}">
								
								            <c:url var="classroomBannerUrl"
								                   value="${classroom.classroomBannerPath}" />
								
								        </c:when>
								
								        <c:otherwise>
								
								            <c:url var="classroomBannerUrl"
								                   value="/uploaded_images/${classroom.classroomBannerPath}" />
								
								        </c:otherwise>
								
								    </c:choose>
								
								</c:if>

                                <a class="classroom-card"
                                   href="${pageContext.request.contextPath}/classrooms?id=${classroom.classroomId}">

                                    <div class="classroom-card-banner
                                        <c:choose>
                                            <c:when test="${status.index % 4 eq 1}">banner-mocha</c:when>
                                            <c:when test="${status.index % 4 eq 2}">banner-espresso</c:when>
                                            <c:when test="${status.index % 4 eq 3}">banner-blue</c:when>
                                            <c:otherwise>banner-default</c:otherwise>
                                        </c:choose>">

                                        <c:if test="${not empty classroom.classroomBannerPath}">
                                            <img
                                                class="classroom-card-banner-image"
                                                src="<c:out value='${classroomBannerUrl}' />"
                                                alt=""
                                                loading="lazy">
                                        </c:if>

                                        <div class="classroom-card-banner-content">

                                            <div class="classroom-card-title">
                                                <c:out value="${classroom.name}" />
                                            </div>

                                            <c:if test="${not empty classroom.subject}">
                                                <div class="classroom-card-meta">
                                                    <c:out value="${classroom.subject}" />
                                                </div>
                                            </c:if>

                                        </div>

                                        <div class="classroom-card-avatar">
                                            <i class="bi bi-mortarboard-fill"></i>
                                        </div>

                                    </div>

                                    <div class="classroom-card-body">

                                        <c:choose>
                                            <c:when test="${not empty classroom.description}">
                                                <p class="classroom-card-description">
                                                    <c:out value="${classroom.description}" />
                                                </p>
                                            </c:when>

                                            <c:otherwise>
                                                <p class="classroom-card-description text-muted">
                                                    No description provided.
                                                </p>
                                            </c:otherwise>
                                        </c:choose>

                                    </div>

                                    <div class="classroom-card-footer">
                                        <span>
                                            <i class="bi bi-person-check me-1"></i>
                                            Student
                                        </span>

                                        <span>
                                            <i class="bi bi-arrow-up-right"></i>
                                        </span>
                                    </div>

                                </a>

                            </c:forEach>

                        </div>

                    </c:when>

                    <c:otherwise>

                        <div class="empty-state">
                            <i class="bi bi-mortarboard"></i>
                            <h6>No enrolled classrooms yet</h6>
                            <p>When you join a classroom, it will appear here.</p>
                        </div>

                    </c:otherwise>

                </c:choose>

            </section>


            <!-- Teaching classrooms -->
            <section class="tab-pane fade"
                     id="teaching-pane"
                     role="tabpanel"
                     aria-labelledby="teaching-tab"
                     tabindex="0">

                <c:choose>

                    <c:when test="${not empty teaching}">

                        <div class="classroom-grid">

                            <c:forEach items="${teaching}"
                                       var="classroom"
                                       varStatus="status">

                                <%-- Resolve the banner URL --%>
                                <c:if test="${not empty classroom.classroomBannerPath}">
                                    <c:choose>
                                        <c:when test="${fn:startsWith(classroom.classroomBannerPath, '/uploaded_images/')}">
                                            <c:url var="classroomBannerUrl"
                                                   value="${classroom.classroomBannerPath}" />
                                        </c:when>
                                        <c:otherwise>
                                            <c:url var="classroomBannerUrl"
                                                   value="/uploaded_images/${classroom.classroomBannerPath}" />
                                        </c:otherwise>
                                    </c:choose>
                                </c:if>

                                <a class="classroom-card"
                                   href="${pageContext.request.contextPath}/classrooms?id=${classroom.classroomId}">

                                    <div class="classroom-card-banner
                                        <c:choose>
                                            <c:when test="${status.index % 4 eq 1}">banner-mocha</c:when>
                                            <c:when test="${status.index % 4 eq 2}">banner-espresso</c:when>
                                            <c:when test="${status.index % 4 eq 3}">banner-blue</c:when>
                                            <c:otherwise>banner-green</c:otherwise>
                                        </c:choose>">

                                        <c:if test="${not empty classroom.classroomBannerPath}">
                                            <img
                                                class="classroom-card-banner-image"
                                                src="<c:out value='${classroomBannerUrl}' />"
                                                alt=""
                                                loading="lazy">
                                        </c:if>

                                        <div class="classroom-card-banner-content">

                                            <div class="classroom-card-title">
                                                <c:out value="${classroom.name}" />
                                            </div>

                                            <c:if test="${not empty classroom.subject}">
                                                <div class="classroom-card-meta">
                                                    <c:out value="${classroom.subject}" />
                                                </div>
                                            </c:if>

                                        </div>

                                        <div class="classroom-card-avatar">
                                            <i class="bi bi-easel-fill"></i>
                                        </div>

                                    </div>

                                    <div class="classroom-card-body">

                                        <c:choose>
                                            <c:when test="${not empty classroom.description}">
                                                <p class="classroom-card-description">
                                                    <c:out value="${classroom.description}" />
                                                </p>
                                            </c:when>

                                            <c:otherwise>
                                                <p class="classroom-card-description text-muted">
                                                    No description provided.
                                                </p>
                                            </c:otherwise>
                                        </c:choose>

                                    </div>

                                    <div class="classroom-card-footer">
                                        <span>
                                            <i class="bi bi-person-workspace me-1"></i>
                                            Teacher / Owner
                                        </span>

                                        <span>
                                            <i class="bi bi-arrow-up-right"></i>
                                        </span>
                                    </div>

                                </a>

                            </c:forEach>

                        </div>

                    </c:when>

                    <c:otherwise>

                        <div class="empty-state">
                            <i class="bi bi-easel"></i>
                            <h6>No teaching classrooms yet</h6>
                            <p>Classrooms you teach or own will appear here.</p>
                        </div>

                    </c:otherwise>

                </c:choose>

            </section>

        </div>

    </section>

</div>


<!-- Join Class Modal -->
<div class="modal fade join-class-modal"
     id="joinClassModal"
     tabindex="-1"
     aria-labelledby="joinClassModalLabel"
     aria-hidden="true">

    <div class="modal-dialog modal-dialog-centered">

        <div class="modal-content">

            <form action="${pageContext.request.contextPath}/classrooms/join"
                  method="get">

                <div class="modal-header">

                    <div>
                        <h5 class="modal-title fw-semibold"
                            id="joinClassModalLabel">

                            <i class="bi bi-box-arrow-in-right me-2"></i>
                            Join a classroom

                        </h5>

                        <p class="page-subtitle small mb-0 mt-1">
                            Enter the class code provided by your instructor.
                        </p>
                    </div>

                    <button type="button"
                            class="btn-close"
                            data-bs-dismiss="modal"
                            aria-label="Close">
                    </button>

                </div>


                <div class="modal-body">

                    <label for="classCode"
                           class="form-label small fw-semibold">

                        Classroom code

                    </label>

                    <input type="text"
                           class="form-control"
                           id="classCode"
                           name="code"
                           placeholder="Enter your class code"
                           autocomplete="off"
                           required>

                </div>


                <div class="modal-footer">

                    <button type="button"
                            class="btn btn-outline-secondary btn-sm"
                            data-bs-dismiss="modal">

                        Cancel

                    </button>

                    <button type="submit"
                            class="btn btn-primary btn-sm px-3">

                        <i class="bi bi-arrow-right me-1"></i>
                        Join classroom

                    </button>

                </div>

            </form>

        </div>

    </div>

</div>