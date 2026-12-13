<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<c:set var="contextPath" value="${pageContext.request.contextPath}" />

<c:if test="${not empty classroom.classroomBannerPath}">
    <c:set var="bannerPath" value="${classroom.classroomBannerPath}" />
    <c:choose>
        <c:when test="${fn:startsWith(bannerPath, '/uploaded_images/')}">
            <c:set var="bannerUrl" value="${contextPath}${bannerPath}" />
        </c:when>
        <c:when test="${fn:startsWith(bannerPath, 'uploaded_images/')}">
            <c:set var="bannerUrl" value="${contextPath}/${bannerPath}" />
        </c:when>
        <c:otherwise>
            <c:set var="bannerUrl" value="${contextPath}/uploaded_images/${bannerPath}" />
        </c:otherwise>
    </c:choose>
</c:if>

<div class="owner-classroom-page">

    <!-- Classroom banner -->
    <section class="classroom-banner"
        <c:if test="${not empty bannerUrl}">
            style="background-image: linear-gradient(90deg, rgba(15, 23, 42, .82), rgba(15, 23, 42, .28)), url('${bannerUrl}');"
        </c:if>>
        <div class="classroom-banner-content">
            <div class="classroom-banner-heading">
                <div>
                    <h1><c:out value="${classroom.name}" /></h1>

                    <c:if test="${not empty classroom.subject}">
                        <span class="classroom-subject">
                            <c:out value="${classroom.subject}" />
                        </span>
                    </c:if>
                </div>

                <div class="classroom-banner-actions">
                    <a class="classroom-edit-button"
                       href="${contextPath}/classrooms/edit?id=${classroom.classroomId}"
                       aria-label="Edit classroom"
                       title="Edit classroom">
                        <i class="bi bi-gear-fill"></i>
                    </a>
                </div>
            </div>

            <c:if test="${not empty classroom.description}">
                <p class="classroom-description">
                    <c:out value="${classroom.description}" />
                </p>
            </c:if>
        </div>
    </section>

    <!-- To Review -->
    <section class="to-review-section">
        <div class="section-heading">
            <div class="section-heading-title">
                <span class="section-icon">
                    <i class="bi bi-clipboard-check"></i>
                </span>
                <div>
                    <h2>To Review</h2>
                    <p>Assignments past their due dates that have not been added yet</p>
                </div>
            </div>

            <span class="section-count" id="toReviewCount">0</span>
        </div>

        <div class="to-review-list" id="toReviewList">
            <c:forEach var="assignment" items="${assignments}">
                <c:if test="${assignment.isAdded ne true and assignment.isDeleted ne true}">

                    <article class="review-card"
                             data-due-date="${assignment.dueDate}"
                             data-is-added="${assignment.isAdded}">

                        <a class="review-card-main"
                           href="${contextPath}/assignments/teacher?id=${assignment.assignmentId}">

                            <div class="assignment-creator-avatar">
                                <c:choose>
                                    <c:when test="${not empty assignment.profileImgPath}">
                                        <c:set var="assignmentImagePath" value="${assignment.profileImgPath}" />

                                        <c:choose>
                                            <c:when test="${fn:startsWith(assignmentImagePath, '/uploaded_images/')}">
                                                <c:set var="assignmentImageUrl" value="${contextPath}${assignmentImagePath}" />
                                            </c:when>
                                            <c:when test="${fn:startsWith(assignmentImagePath, 'uploaded_images/')}">
                                                <c:set var="assignmentImageUrl" value="${contextPath}/${assignmentImagePath}" />
                                            </c:when>
                                            <c:otherwise>
                                                <c:set var="assignmentImageUrl" value="${contextPath}/uploaded_images/${assignmentImagePath}" />
                                            </c:otherwise>
                                        </c:choose>

                                        <img src="${assignmentImageUrl}"
                                             alt="Profile picture"
                                             onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';" />

                                        <div class="assignment-avatar-fallback" style="display: none;">
                                            <c:choose>
                                                <c:when test="${not empty assignment.username}">
                                                    <c:out value="${fn:substring(assignment.username, 0, 1)}" />
                                                </c:when>
                                                <c:otherwise>?</c:otherwise>
                                            </c:choose>
                                        </div>
                                    </c:when>

                                    <c:otherwise>
                                        <div class="assignment-avatar-fallback">
                                            <c:choose>
                                                <c:when test="${not empty assignment.username}">
                                                    <c:out value="${fn:substring(assignment.username, 0, 1)}" />
                                                </c:when>
                                                <c:otherwise>?</c:otherwise>
                                            </c:choose>
                                        </div>
                                    </c:otherwise>
                                </c:choose>
                            </div>

                            <div class="review-card-content">
                                <div class="review-card-title">
                                    <c:out value="${assignment.username}" /> Assigned:
                                    <strong><c:out value="${assignment.title}" /></strong>
                                </div>

                                <div class="review-card-meta">
                                    <span>
                                        <i class="bi bi-calendar-event"></i>
                                        Due <c:out value="${assignment.dueDate}" />
                                    </span>
                                </div>
                            </div>

                            <i class="bi bi-chevron-right review-card-arrow"></i>
                        </a>
                    </article>

                </c:if>
            </c:forEach>

            <div class="empty-state" id="noReviewAssignments" style="display: none;">
                <div class="empty-state-icon">
                    <i class="bi bi-check2-circle"></i>
                </div>
                <h3>Nothing to review</h3>
                <p>There are no overdue assignments waiting to be added.</p>
            </div>
        </div>
    </section>

    <!-- Classroom tabs -->
    <nav class="classroom-tabs" aria-label="Classroom sections">
        <button type="button" class="classroom-tab active" data-tab="stream">
            <i class="bi bi-chat-left-text"></i>
            Stream
        </button>

        <button type="button" class="classroom-tab" data-tab="classworks">
            <i class="bi bi-journal-text"></i>
            Classworks
        </button>

        <button type="button" class="classroom-tab" data-tab="people">
            <i class="bi bi-people"></i>
            People
        </button>
    </nav>

    <!-- Stream -->
    <section class="tab-panel active" id="stream">
        <div class="panel-heading">
            <div>
                <h2>Announcements</h2>
                <p>Updates and conversations in this classroom</p>
            </div>

            <a href="${contextPath}/announcements/create?classroomId=${classroom.classroomId}"
               class="primary-action">
                <i class="bi bi-plus-lg"></i>
                Create Announcement
            </a>
        </div>

        <div class="announcement-list">
            <c:forEach var="announcement" items="${announcements}">
                <c:if test="${announcement.isDeleted ne true}">

                    <article class="announcement-card">
                        <a class="announcement-card-main"
                           href="${contextPath}/announcements?id=${announcement.announcementId}">

                            <div class="announcement-avatar">
                                <c:choose>
                                    <c:when test="${not empty announcement.profileImgPath}">
                                        <c:set var="announcementImagePath" value="${announcement.profileImgPath}" />

                                        <c:choose>
                                            <c:when test="${fn:startsWith(announcementImagePath, '/uploaded_images/')}">
                                                <c:set var="announcementImageUrl" value="${contextPath}${announcementImagePath}" />
                                            </c:when>
                                            <c:when test="${fn:startsWith(announcementImagePath, 'uploaded_images/')}">
                                                <c:set var="announcementImageUrl" value="${contextPath}/${announcementImagePath}" />
                                            </c:when>
                                            <c:otherwise>
                                                <c:set var="announcementImageUrl" value="${contextPath}/uploaded_images/${announcementImagePath}" />
                                            </c:otherwise>
                                        </c:choose>

                                        <img src="${announcementImageUrl}"
                                             alt="Profile picture"
                                             onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';" />

                                        <div class="announcement-avatar-fallback" style="display: none;">
                                            <c:choose>
                                                <c:when test="${not empty announcement.username}">
                                                    <c:out value="${fn:substring(announcement.username, 0, 1)}" />
                                                </c:when>
                                                <c:otherwise>?</c:otherwise>
                                            </c:choose>
                                        </div>
                                    </c:when>

                                    <c:otherwise>
                                        <div class="announcement-avatar-fallback">
                                            <c:choose>
                                                <c:when test="${not empty announcement.username}">
                                                    <c:out value="${fn:substring(announcement.username, 0, 1)}" />
                                                </c:when>
                                                <c:otherwise>?</c:otherwise>
                                            </c:choose>
                                        </div>
                                    </c:otherwise>
                                </c:choose>
                            </div>

                            <div class="announcement-content">
                                <div class="announcement-header">
                                    <div class="announcement-author">
                                        <strong><c:out value="${announcement.username}" /></strong>
                                        <span>
                                            <c:out value="${announcement.createdAtFormatted}" />
                                        </span>
                                    </div>
                                </div>

                                <c:if test="${not empty announcement.title}">
                                    <h3 class="announcement-title">
                                        <c:out value="${announcement.title}" />
                                    </h3>
                                </c:if>

                                <div class="announcement-text">
                                    <c:out value="${announcement.content}" />
                                </div>
                            </div>
                        </a>

                        <div class="card-menu-wrapper">
                            <button type="button"
                                    class="icon-button menu-toggle"
                                    aria-label="Announcement options">
                                <i class="bi bi-three-dots-vertical"></i>
                            </button>

                            <div class="card-menu">
                                <button type="button"
                                        class="menu-item copy-link"
                                        data-copy-url="${contextPath}/announcements?id=${announcement.announcementId}">
                                    <i class="bi bi-link-45deg"></i>
                                    Copy link
                                </button>

                                <c:set var="isAnnouncementCreator" value="${announcement.membershipId eq member.membershipId}" />
                                <c:if test="${isAnnouncementCreator or member.role eq 'OWNER'}">
                                    <div class="menu-divider"></div>

                                    <c:if test="${isAnnouncementCreator}">
                                        <a class="menu-item"
                                           href="${contextPath}/announcements/edit?id=${announcement.announcementId}">
                                            <i class="bi bi-pencil"></i>
                                            Edit announcement
                                        </a>
                                    </c:if>

                                    <form method="get"
                                          action="${contextPath}/announcements/delete"
                                          class="menu-form">
                                        <input type="hidden"
                                               name="id"
                                               value="${announcement.announcementId}" />

                                        <input type="hidden"
                                               name="classroomId"
                                               value="${classroom.classroomId}" />

                                        <button type="submit"
                                                class="menu-item menu-item-danger">
                                            <i class="bi bi-trash"></i>
                                            Delete announcement
                                        </button>
                                    </form>
                                </c:if>
                            </div>
                        </div>
                    </article>

                </c:if>
            </c:forEach>

            <c:if test="${empty announcements}">
                <div class="empty-state">
                    <div class="empty-state-icon">
                        <i class="bi bi-chat-left-text"></i>
                    </div>
                    <h3>No announcements yet</h3>
                    <p>There are no announcements in this classroom.</p>
                </div>
            </c:if>
        </div>
    </section>

    <!-- Classworks -->
    <section class="tab-panel" id="classworks">
        <div class="panel-heading">
            <div>
                <h2>Classworks</h2>
                <p>Assignments created in this classroom</p>
            </div>

            <a href="${contextPath}/assignments/create?classroomId=${classroom.classroomId}"
               class="primary-action">
                <i class="bi bi-plus-lg"></i>
                Create Assignment
            </a>
        </div>

        <!-- Upcoming -->
        <div class="assignment-group">
            <div class="assignment-group-heading">
                <h3>
                    <i class="bi bi-calendar-check"></i>
                    Upcoming
                </h3>
                <span class="group-count" id="upcomingCount">0</span>
            </div>

            <div class="assignment-list" id="upcomingAssignments">
                <div class="empty-state" id="noUpcomingAssignments" style="display: none;">
                    <div class="empty-state-icon">
                        <i class="bi bi-calendar-check"></i>
                    </div>
                    <h3>No upcoming assignments</h3>
                    <p>There are no upcoming assignments at the moment.</p>
                </div>
            </div>
        </div>

        <!-- Past -->
        <div class="assignment-group">
            <div class="assignment-group-heading">
                <h3>
                    <i class="bi bi-archive"></i>
                    Past
                </h3>
                <span class="group-count" id="pastCount">0</span>
            </div>

            <div class="assignment-list" id="pastAssignments">
                <div class="empty-state" id="noPastAssignments" style="display: none;">
                    <div class="empty-state-icon">
                        <i class="bi bi-archive"></i>
                    </div>
                    <h3>No past assignments</h3>
                    <p>There are no past assignments in this classroom.</p>
                </div>
            </div>
        </div>

        <!-- Source pool categorized into Upcoming / Past by due date -->
        <div id="assignmentSourcePool" style="display: none;">
            <c:forEach var="assignment" items="${assignments}">
                <c:if test="${assignment.isDeleted ne true}">

                    <article class="assignment-card"
                             data-due-date="${assignment.dueDate}"
                             data-created-at="${assignment.createdAt}">

                        <a class="assignment-card-main"
                           href="${contextPath}/assignments/teacher?id=${assignment.assignmentId}">

                            <div class="assignment-creator-avatar">
                                <c:choose>
                                    <c:when test="${not empty assignment.profileImgPath}">
                                        <c:set var="assignmentImagePath" value="${assignment.profileImgPath}" />

                                        <c:choose>
                                            <c:when test="${fn:startsWith(assignmentImagePath, '/uploaded_images/')}">
                                                <c:set var="assignmentImageUrl" value="${contextPath}${assignmentImagePath}" />
                                            </c:when>
                                            <c:when test="${fn:startsWith(assignmentImagePath, 'uploaded_images/')}">
                                                <c:set var="assignmentImageUrl" value="${contextPath}/${assignmentImagePath}" />
                                            </c:when>
                                            <c:otherwise>
                                                <c:set var="assignmentImageUrl" value="${contextPath}/uploaded_images/${assignmentImagePath}" />
                                            </c:otherwise>
                                        </c:choose>

                                        <img src="${assignmentImageUrl}"
                                             alt="Profile picture"
                                             onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';" />

                                        <div class="assignment-avatar-fallback" style="display: none;">
                                            <c:choose>
                                                <c:when test="${not empty assignment.username}">
                                                    <c:out value="${fn:substring(assignment.username, 0, 1)}" />
                                                </c:when>
                                                <c:otherwise>?</c:otherwise>
                                            </c:choose>
                                        </div>
                                    </c:when>

                                    <c:otherwise>
                                        <div class="assignment-avatar-fallback">
                                            <c:choose>
                                                <c:when test="${not empty assignment.username}">
                                                    <c:out value="${fn:substring(assignment.username, 0, 1)}" />
                                                </c:when>
                                                <c:otherwise>?</c:otherwise>
                                            </c:choose>
                                        </div>
                                    </c:otherwise>
                                </c:choose>
                            </div>

                            <div class="assignment-card-content">
                                <strong><c:out value="${assignment.title}" /></strong>

                                <span>
                                    <c:out value="${assignment.username}" />
                                    <span class="assignment-meta-divider">·</span>
                                    Due <c:out value="${assignment.dueDate}" />
                                </span>
                            </div>

                            <i class="bi bi-chevron-right assignment-card-arrow"></i>
                        </a>

                        <div class="card-menu-wrapper">
                            <button type="button"
                                    class="icon-button menu-toggle"
                                    aria-label="Assignment options">
                                <i class="bi bi-three-dots-vertical"></i>
                            </button>

                            <div class="card-menu">
                                <button type="button"
                                        class="menu-item copy-link"
                                        data-copy-url="${contextPath}/assignments/teacher?id=${assignment.assignmentId}">
                                    <i class="bi bi-link-45deg"></i>
                                    Copy link
                                </button>

                                <c:set var="isAssignmentCreator" value="${assignment.membershipId eq member.membershipId}" />
                                <c:if test="${isAssignmentCreator or member.role eq 'OWNER'}">
                                    <div class="menu-divider"></div>

                                    <c:if test="${isAssignmentCreator}">
                                        <a class="menu-item"
                                           href="${contextPath}/assignments/edit?id=${assignment.assignmentId}">
                                            <i class="bi bi-pencil"></i>
                                            Edit assignment
                                        </a>
                                    </c:if>

                                    <a class="menu-item menu-item-danger"
                                       href="${contextPath}/assignments/delete?id=${assignment.assignmentId}">
                                        <i class="bi bi-trash"></i>
                                        Delete assignment
                                    </a>
                                </c:if>
                            </div>
                        </div>
                    </article>

                </c:if>
            </c:forEach>
        </div>
    </section>

    <!-- People -->
    <section class="tab-panel" id="people">
        <div class="panel-heading">
            <div>
                <h2>People</h2>
                <p>Teachers and students in this classroom</p>
            </div>
        </div>

        <!-- Teachers -->
        <div class="people-group">
            <div class="people-group-heading">
                <h3>
                    <i class="bi bi-person-workspace"></i>
                    Teachers
                </h3>

                <span class="group-count">
                    <c:set var="teacherCount" value="0" />

                    <c:forEach var="person" items="${users}">
                        <c:if test="${person.role eq 'TEACHER' or person.role eq 'OWNER'}">
                            <c:set var="teacherCount" value="${teacherCount + 1}" />
                        </c:if>
                    </c:forEach>

                    <c:out value="${teacherCount}" />
                </span>
            </div>

            <div class="people-list">
                <c:forEach var="person" items="${users}">
                    <c:if test="${person.role eq 'TEACHER' or person.role eq 'OWNER'}">

                        <div class="person-row">
                            <div class="person-main">
                                <c:choose>
                                    <c:when test="${not empty person.profileImgPath}">
                                        <c:set var="personImagePath" value="${person.profileImgPath}" />

                                        <c:choose>
                                            <c:when test="${fn:startsWith(personImagePath, '/uploaded_images/')}">
                                                <c:set var="personImageUrl" value="${contextPath}${personImagePath}" />
                                            </c:when>
                                            <c:when test="${fn:startsWith(personImagePath, 'uploaded_images/')}">
                                                <c:set var="personImageUrl" value="${contextPath}/${personImagePath}" />
                                            </c:when>
                                            <c:otherwise>
                                                <c:set var="personImageUrl" value="${contextPath}/uploaded_images/${personImagePath}" />
                                            </c:otherwise>
                                        </c:choose>

                                        <img class="person-avatar"
                                             src="${personImageUrl}"
                                             alt="Profile picture"
                                             onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">

                                        <div class="person-avatar person-avatar-fallback" style="display: none;">
                                            <c:choose>
                                                <c:when test="${not empty person.username}">
                                                    <c:out value="${fn:substring(person.username, 0, 1)}" />
                                                </c:when>
                                                <c:otherwise>?</c:otherwise>
                                            </c:choose>
                                        </div>
                                    </c:when>

                                    <c:otherwise>
                                        <div class="person-avatar person-avatar-fallback">
                                            <c:choose>
                                                <c:when test="${not empty person.username}">
                                                    <c:out value="${fn:substring(person.username, 0, 1)}" />
                                                </c:when>
                                                <c:otherwise>?</c:otherwise>
                                            </c:choose>
                                        </div>
                                    </c:otherwise>
                                </c:choose>

                                <div class="person-details">
                                    <strong><c:out value="${person.username}" /></strong>
                                    <span>
                                        <c:choose>
                                            <c:when test="${person.role eq 'OWNER'}">Classroom Owner</c:when>
                                            <c:otherwise>Teacher</c:otherwise>
                                        </c:choose>
                                    </span>
                                </div>
                            </div>

                            <div class="person-actions">
                                <div class="card-menu-wrapper">
                                    <button type="button"
                                            class="icon-button menu-toggle"
                                            aria-label="Teacher options">
                                        <i class="bi bi-three-dots-vertical"></i>
                                    </button>

                                    <div class="card-menu">
                                        <button type="button"
                                                class="menu-item copy-email"
                                                data-email="${person.email}">
                                            <i class="bi bi-envelope"></i>
                                            Copy Email
                                        </button>

                                        <c:if test="${person.role ne 'OWNER'}">
                                            <div class="menu-divider"></div>

                                            <c:choose>
                                                <c:when test="${person.status ne 'BANNED'}">
                                                    <form method="post"
                                                          action="${contextPath}/users/ban/do"
                                                          class="menu-form">
                                                        <input type="hidden"
                                                               name="classroomId"
                                                               value="${classroom.classroomId}" />

                                                        <input type="hidden"
                                                               name="membershipId"
                                                               value="${person.membershipId}" />

                                                        <button type="submit"
                                                                class="menu-item menu-item-danger">
                                                            <i class="bi bi-slash-circle"></i>
                                                            Ban Teacher
                                                        </button>
                                                    </form>
                                                </c:when>

                                                <c:otherwise>
                                                    <form method="post"
                                                          action="${contextPath}/users/ban/undo"
                                                          class="menu-form">
                                                        <input type="hidden"
                                                               name="classroomId"
                                                               value="${classroom.classroomId}" />

                                                        <input type="hidden"
                                                               name="membershipId"
                                                               value="${person.membershipId}" />

                                                        <button type="submit"
                                                                class="menu-item menu-item-success">
                                                            <i class="bi bi-person-check"></i>
                                                            Un-ban Teacher
                                                        </button>
                                                    </form>
                                                </c:otherwise>
                                            </c:choose>
                                        </c:if>
                                    </div>
                                </div>
                            </div>
                        </div>

                    </c:if>
                </c:forEach>

                <c:if test="${teacherCount eq 0}">
                    <div class="people-empty">No teachers found.</div>
                </c:if>
            </div>
        </div>

        <!-- Students -->
        <div class="people-group">
            <div class="people-group-heading">
                <h3>
                    <i class="bi bi-mortarboard"></i>
                    Students
                </h3>

                <div class="people-group-right">
                    <div class="student-sort-controls" role="group" aria-label="Sort students">
                        <button type="button"
                                class="student-sort-btn"
                                id="sortByMarksBtn"
                                data-sort-group="marks"
                                title="Sort by marks percentage">
                            <i class="bi bi-percent"></i>
                            <span id="sortMarksLabel">Marks</span>
                            <i class="bi bi-arrow-down-short" id="sortMarksIcon"></i>
                        </button>

                        <button type="button"
                                class="student-sort-btn active"
                                id="sortByAlphaBtn"
                                data-sort-group="alpha"
                                title="Sort alphabetically">
                            <i class="bi bi-sort-alpha-down" id="sortAlphaIcon"></i>
                            <span id="sortAlphaLabel">A–Z</span>
                        </button>
                    </div>

                    <span class="group-count">
                        <c:set var="studentCount" value="0" />

                        <c:forEach var="person" items="${users}">
                            <c:if test="${person.role eq 'STUDENT'}">
                                <c:set var="studentCount" value="${studentCount + 1}" />
                            </c:if>
                        </c:forEach>

                        <c:out value="${studentCount}" />
                    </span>
                </div>
            </div>

            <div class="people-list" id="studentsList">
                <c:forEach var="person" items="${users}">
                    <c:if test="${person.role eq 'STUDENT'}">

                        <c:set var="studentScore" value="${null}" />

                        <c:forEach var="score" items="${scores}">
                            <c:if test="${score.membershipId eq person.membershipId}">
                                <c:set var="studentScore" value="${score}" />
                            </c:if>
                        </c:forEach>

                        <c:set var="hasValidScore"
                               value="${not empty studentScore and not empty studentScore.markPercentage}" />

                        <div class="person-row student-row"
                             data-username="<c:out value='${person.username}' />"
                             data-has-score="${hasValidScore}"
                             data-mark-percentage="<c:if test='${hasValidScore}'><c:out value='${studentScore.markPercentage}' /></c:if>">
                            <div class="person-main">
                                <c:choose>
                                    <c:when test="${not empty person.profileImgPath}">
                                        <c:set var="personImagePath" value="${person.profileImgPath}" />

                                        <c:choose>
                                            <c:when test="${fn:startsWith(personImagePath, '/uploaded_images/')}">
                                                <c:set var="personImageUrl" value="${contextPath}${personImagePath}" />
                                            </c:when>
                                            <c:when test="${fn:startsWith(personImagePath, 'uploaded_images/')}">
                                                <c:set var="personImageUrl" value="${contextPath}/${personImagePath}" />
                                            </c:when>
                                            <c:otherwise>
                                                <c:set var="personImageUrl" value="${contextPath}/uploaded_images/${personImagePath}" />
                                            </c:otherwise>
                                        </c:choose>

                                        <img class="person-avatar"
                                             src="${personImageUrl}"
                                             alt="Profile picture"
                                             onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">

                                        <div class="person-avatar person-avatar-fallback" style="display: none;">
                                            <c:choose>
                                                <c:when test="${not empty person.username}">
                                                    <c:out value="${fn:substring(person.username, 0, 1)}" />
                                                </c:when>
                                                <c:otherwise>?</c:otherwise>
                                            </c:choose>
                                        </div>
                                    </c:when>

                                    <c:otherwise>
                                        <div class="person-avatar person-avatar-fallback">
                                            <c:choose>
                                                <c:when test="${not empty person.username}">
                                                    <c:out value="${fn:substring(person.username, 0, 1)}" />
                                                </c:when>
                                                <c:otherwise>?</c:otherwise>
                                            </c:choose>
                                        </div>
                                    </c:otherwise>
                                </c:choose>

                                <div class="person-details">
                                    <strong><c:out value="${person.username}" /></strong>
                                    <span>Student</span>
                                </div>
                            </div>

                            <div class="student-row-right">
                                <div class="student-marks">
                                    <c:choose>
                                        <c:when test="${not empty studentScore}">
                                            <div class="student-marks-total">
                                                <fmt:formatNumber value="${studentScore.totalMarks}"
                                                                  maxFractionDigits="2"
                                                                  groupingUsed="false" />
                                                /
                                                <fmt:formatNumber value="${studentScore.totalMaxScore}"
                                                                  maxFractionDigits="2"
                                                                  groupingUsed="false" />
                                            </div>

                                            <div class="student-marks-percentage">
                                                <fmt:formatNumber value="${studentScore.markPercentage}"
                                                                  maxFractionDigits="2"
                                                                  groupingUsed="false" />%
                                            </div>
                                        </c:when>

                                        <c:otherwise>
                                            <div class="student-marks-total">— / —</div>
                                            <div class="student-marks-percentage">—</div>
                                        </c:otherwise>
                                    </c:choose>
                                </div>

                                <div class="card-menu-wrapper">
                                    <button type="button"
                                            class="icon-button menu-toggle"
                                            aria-label="Student options">
                                        <i class="bi bi-three-dots-vertical"></i>
                                    </button>

                                    <div class="card-menu">
                                        <button type="button"
                                                class="menu-item copy-email"
                                                data-email="${person.email}">
                                            <i class="bi bi-envelope"></i>
                                            Copy Email
                                        </button>

                                        <div class="menu-divider"></div>

                                        <c:if test="${person.status eq 'NORMAL'}">
                                            <form method="post"
                                                  action="${contextPath}/users/suspend/do"
                                                  class="menu-form">
                                                <input type="hidden"
                                                       name="classroomId"
                                                       value="${classroom.classroomId}" />

                                                <input type="hidden"
                                                       name="membershipId"
                                                       value="${person.membershipId}" />

                                                <button type="submit"
                                                        class="menu-item menu-item-danger">
                                                    <i class="bi bi-person-fill-slash"></i>
                                                    Suspend Student
                                                </button>
                                            </form>
                                        </c:if>

                                        <c:if test="${person.status eq 'SUSPENDED'}">
                                            <form method="post"
                                                  action="${contextPath}/users/suspend/undo"
                                                  class="menu-form">
                                                <input type="hidden"
                                                       name="classroomId"
                                                       value="${classroom.classroomId}" />

                                                <input type="hidden"
                                                       name="membershipId"
                                                       value="${person.membershipId}" />

                                                <button type="submit"
                                                        class="menu-item menu-item-success">
                                                    <i class="bi bi-person-check"></i>
                                                    Un-Suspend Student
                                                </button>
                                            </form>
                                        </c:if>

                                        <div class="menu-divider"></div>

                                        <c:choose>
                                            <c:when test="${person.status ne 'BANNED'}">
                                                <form method="post"
                                                      action="${contextPath}/users/ban/do"
                                                      class="menu-form">
                                                    <input type="hidden"
                                                           name="classroomId"
                                                           value="${classroom.classroomId}" />

                                                    <input type="hidden"
                                                           name="membershipId"
                                                           value="${person.membershipId}" />

                                                    <button type="submit"
                                                            class="menu-item menu-item-danger">
                                                        <i class="bi bi-slash-circle"></i>
                                                        Ban Student
                                                    </button>
                                                </form>
                                            </c:when>

                                            <c:otherwise>
                                                <form method="post"
                                                      action="${contextPath}/users/ban/undo"
                                                      class="menu-form">
                                                    <input type="hidden"
                                                           name="classroomId"
                                                           value="${classroom.classroomId}" />

                                                    <input type="hidden"
                                                           name="membershipId"
                                                           value="${person.membershipId}" />

                                                    <button type="submit"
                                                            class="menu-item menu-item-success">
                                                        <i class="bi bi-person-check"></i>
                                                        Un-ban Student
                                                    </button>
                                                </form>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                </div>
                            </div>
                        </div>

                    </c:if>
                </c:forEach>

                <c:if test="${studentCount eq 0}">
                    <div class="people-empty" id="noStudentsEmpty">No students enrolled yet.</div>
                </c:if>
            </div>
        </div>
    </section>

</div>

<style>
.owner-classroom-page {
    color: var(--text-main);
    width: 100%;
    padding-bottom: 35px;
}

.owner-classroom-page * {
    box-sizing: border-box;
}

/* Classroom banner */
.classroom-banner {
    position: relative;
    min-height: 220px;
    display: flex;
    align-items: flex-end;
    padding: 30px 34px;
    margin-bottom: 24px;
    overflow: hidden;
    border-radius: 18px;
    background-color: #34445D;
    background-size: cover;
    background-position: center;
    color: #fff;
}

.classroom-banner-content {
    position: relative;
    z-index: 1;
    width: 100%;
}

.classroom-banner-heading {
    display: flex;
    align-items: flex-end;
    justify-content: space-between;
    gap: 15px;
}

.classroom-banner-actions {
    display: flex;
    align-items: center;
    gap: 10px;
    flex-shrink: 0;
}

.classroom-edit-button {
    width: 42px;
    height: 42px;
    flex-shrink: 0;
    display: inline-flex;
    align-items: center;
    justify-content: center;
    border: 1px solid rgba(255, 255, 255, .35);
    border-radius: 12px;
    background: rgba(255, 255, 255, .14);
    color: #fff;
    text-decoration: none;
    font-size: 1.15rem;
    transition: background .18s ease, transform .18s ease;
}

.classroom-edit-button:hover {
    background: rgba(255, 255, 255, .25);
    color: #fff;
    transform: translateY(-1px);
}

.classroom-banner h1 {
    margin: 0;
    font-size: clamp(1.7rem, 3vw, 2.4rem);
    font-weight: 750;
    letter-spacing: -.7px;
    color: #fff;
}

.classroom-subject {
    display: inline-block;
    margin-top: 8px;
    padding: 5px 11px;
    border-radius: 20px;
    background: rgba(255, 255, 255, .17);
    color: #fff;
    font-size: .82rem;
    font-weight: 600;
}

.classroom-description {
    max-width: 700px;
    margin: 13px 0 0;
    color: rgba(255, 255, 255, .88);
    font-size: .94rem;
    line-height: 1.6;
}

/* Headings */
.section-heading,
.panel-heading,
.assignment-group-heading,
.people-group-heading {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 15px;
}

.section-heading {
    margin-bottom: 15px;
}

.section-heading-title {
    display: flex;
    align-items: center;
    gap: 13px;
}

.section-heading h2,
.panel-heading h2 {
    margin: 0;
    color: var(--text-main);
    font-size: 1.2rem;
    font-weight: 750;
}

.section-heading p,
.panel-heading p {
    margin: 4px 0 0;
    color: var(--text-muted);
    font-size: .85rem;
}

.primary-action {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 8px;
    padding: 10px 15px;
    border: 0;
    border-radius: 10px;
    background: var(--accent);
    color: #fff;
    font-size: .86rem;
    font-weight: 700;
    text-decoration: none;
    white-space: nowrap;
    flex-shrink: 0;
    transition: opacity .18s ease, transform .18s ease;
}

.primary-action:hover {
    color: #fff;
    opacity: .9;
    transform: translateY(-1px);
}

.section-icon {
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

.section-count,
.group-count {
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

.people-group-right {
    display: flex;
    align-items: center;
    gap: 8px;
    flex-shrink: 0;
}

.student-sort-controls {
    display: inline-flex;
    align-items: center;
    gap: 5px;
}

.student-sort-btn {
    display: inline-flex;
    align-items: center;
    gap: 5px;
    height: 28px;
    padding: 0 10px;
    border: 1px solid var(--border);
    border-radius: 20px;
    background: var(--surface);
    color: var(--text-muted);
    font: inherit;
    font-size: .75rem;
    font-weight: 650;
    cursor: pointer;
    white-space: nowrap;
    transition: border-color .15s ease, background .15s ease, color .15s ease;
}

.student-sort-btn:hover:not(:disabled) {
    border-color: var(--accent);
    color: var(--text-main);
}

.student-sort-btn.active {
    border-color: var(--accent);
    background: var(--surface-soft);
    color: var(--text-main);
}

.student-sort-btn:disabled,
.student-sort-btn.sort-btn-disabled {
    opacity: .42;
    cursor: not-allowed;
    pointer-events: none;
}

/* To Review */
.to-review-section {
    margin-bottom: 27px;
    padding: 20px;
    border: 1px solid var(--border);
    border-radius: 16px;
    background: var(--surface);
}

.to-review-list,
.announcement-list,
.assignment-list,
.people-list {
    display: flex;
    flex-direction: column;
    gap: 11px;
}

.review-card,
.announcement-card,
.assignment-card {
    position: relative;
    z-index: 1;
    display: flex;
    align-items: center;
    min-width: 0;
    border: 1px solid var(--border);
    border-radius: 13px;
    background: var(--surface);
    transition: border-color .18s ease, transform .18s ease;
}

.review-card:hover,
.announcement-card:hover,
.assignment-card:hover {
    border-color: var(--accent);
    transform: translateY(-1px);
}

.announcement-card.menu-open,
.assignment-card.menu-open,
.person-row.menu-open {
    z-index: 30;
    transform: none;
}

.review-card-main,
.assignment-card-main {
    min-width: 0;
    flex: 1;
    display: flex;
    align-items: center;
    gap: 13px;
    padding: 14px 16px;
    color: var(--text-main);
    text-decoration: none;
}

.review-card-content,
.assignment-card-content {
    min-width: 0;
    flex: 1;
    display: flex;
    flex-direction: column;
    gap: 5px;
}

.review-card-title,
.assignment-card-content strong {
    overflow: hidden;
    color: var(--text-main);
    font-size: .92rem;
    font-weight: 650;
    text-overflow: ellipsis;
}

.review-card-meta,
.assignment-card-content span {
    color: var(--text-muted);
    font-size: .8rem;
}

.review-card-arrow,
.assignment-card-arrow {
    color: var(--text-muted);
}

/* Assignment creator avatars */
.assignment-creator-avatar {
    position: relative;
    width: 42px;
    height: 42px;
    flex-shrink: 0;
    overflow: hidden;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 50%;
    background: var(--surface-soft);
    color: var(--accent);
    font-size: 1rem;
    font-weight: 750;
    text-transform: uppercase;
}

.assignment-creator-avatar img {
    position: absolute;
    inset: 0;
    width: 100%;
    height: 100%;
    border-radius: 50%;
    object-fit: cover;
}

.assignment-avatar-fallback {
    position: absolute;
    inset: 0;
    width: 100%;
    height: 100%;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 50%;
    background: var(--surface-soft);
    color: var(--accent);
}

/* Empty states */
.empty-state {
    padding: 35px 20px;
    text-align: center;
    color: var(--text-muted);
}

.empty-state-icon {
    width: 48px;
    height: 48px;
    margin: 0 auto 12px;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 15px;
    background: var(--surface-soft);
    color: var(--accent);
    font-size: 1.35rem;
}

.empty-state h3 {
    margin: 0 0 6px;
    color: var(--text-main);
    font-size: 1rem;
    font-weight: 700;
}

.empty-state p {
    margin: 0;
    font-size: .86rem;
}

/* Classroom tabs */
.classroom-tabs {
    display: flex;
    gap: 8px;
    margin-bottom: 20px;
    padding-bottom: 10px;
    border-bottom: 1px solid var(--border);
}

.classroom-tab {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    padding: 10px 15px;
    border: 0;
    border-radius: 10px;
    background: transparent;
    color: var(--text-muted);
    font: inherit;
    font-size: .9rem;
    font-weight: 650;
    cursor: pointer;
    transition: background .18s ease, color .18s ease;
}

.classroom-tab:hover {
    background: var(--surface-soft);
    color: var(--text-main);
}

.classroom-tab.active {
    background: var(--surface-soft);
    color: var(--accent);
}

.tab-panel {
    display: none;
}

.tab-panel.active {
    display: block;
}

.panel-heading {
    margin-bottom: 17px;
}

/* Announcements */
.announcement-card {
    align-items: flex-start;
    padding: 17px;
    gap: 10px;
}

.announcement-card-main {
    min-width: 0;
    flex: 1;
    display: flex;
    align-items: flex-start;
    gap: 13px;
    color: inherit;
    text-decoration: none;
}

.announcement-card-main:hover {
    color: inherit;
}

.announcement-avatar {
    position: relative;
    width: 42px;
    height: 42px;
    flex-shrink: 0;
    overflow: hidden;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 50%;
    background: var(--surface-soft);
    color: var(--accent);
    font-weight: 750;
}

.announcement-avatar img {
    position: absolute;
    inset: 0;
    width: 100%;
    height: 100%;
    border-radius: 50%;
    object-fit: cover;
}

.announcement-avatar-fallback {
    position: absolute;
    inset: 0;
    width: 100%;
    height: 100%;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 50%;
    background: var(--surface-soft);
    color: var(--accent);
    font-weight: 750;
}

.announcement-content {
    min-width: 0;
    flex: 1;
}

.announcement-header {
    display: flex;
    align-items: flex-start;
    justify-content: space-between;
    gap: 12px;
}

.announcement-author {
    display: flex;
    flex-direction: column;
    gap: 3px;
}

.announcement-author strong {
    color: var(--text-main);
    font-size: .9rem;
}

.announcement-author span {
    color: var(--text-muted);
    font-size: .77rem;
}

.announcement-title {
    margin: 13px 0 7px;
    color: var(--text-main);
    font-size: 1rem;
    font-weight: 700;
}

.announcement-text {
    color: var(--text-main);
    font-size: .9rem;
    line-height: 1.65;
    white-space: pre-wrap;
    overflow-wrap: anywhere;
}

/* Assignment groups */
.assignment-group {
    margin-bottom: 28px;
}

.assignment-group-heading,
.people-group-heading {
    margin-bottom: 13px;
    padding-bottom: 11px;
    border-bottom: 1px solid var(--border);
}

.assignment-group-heading h3,
.people-group-heading h3 {
    display: flex;
    align-items: center;
    gap: 9px;
    margin: 0;
    color: var(--text-main);
    font-size: 1rem;
    font-weight: 750;
}

.assignment-group-heading h3 i,
.people-group-heading h3 i {
    color: var(--accent);
}

.assignment-meta-divider {
    margin: 0 4px;
}

/* People */
.people-group {
    margin-bottom: 30px;
}

.person-row {
    position: relative;
    z-index: 1;
    min-height: 75px;
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 15px;
    padding: 10px 13px;
    border: 1px solid var(--border);
    border-radius: 12px;
    background: var(--surface);
    transition: border-color .18s ease;
}

.person-row:hover {
    border-color: var(--accent);
}

.person-main {
    min-width: 0;
    display: flex;
    align-items: center;
    gap: 12px;
}

.person-avatar {
    width: 43px;
    height: 43px;
    flex-shrink: 0;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 50%;
    object-fit: cover;
}

.person-avatar-fallback {
    background: var(--surface-soft);
    color: var(--accent);
    font-size: 1rem;
    font-weight: 750;
}

.person-details {
    min-width: 0;
    display: flex;
    flex-direction: column;
    gap: 4px;
}

.person-details strong {
    overflow: hidden;
    color: var(--text-main);
    font-size: .9rem;
    font-weight: 700;
    text-overflow: ellipsis;
}

.person-details span {
    color: var(--text-muted);
    font-size: .78rem;
}

.person-actions {
    display: flex;
    align-items: center;
    gap: 12px;
}

.student-row-right {
    display: flex;
    align-items: center;
    gap: 18px;
}

.student-marks {
    min-width: 80px;
    display: flex;
    flex-direction: column;
    align-items: flex-end;
    gap: 3px;
}

.student-marks-total {
    color: var(--text-main);
    font-size: .88rem;
    font-weight: 700;
}

.student-marks-percentage {
    color: var(--text-muted);
    font-size: .76rem;
}

.people-empty {
    padding: 25px 15px;
    border: 1px dashed var(--border);
    border-radius: 12px;
    color: var(--text-muted);
    font-size: .86rem;
    text-align: center;
}

/* Dropdown menus */
.card-menu-wrapper {
    position: relative;
    z-index: 2;
    flex-shrink: 0;
}

.card-menu-wrapper.menu-open {
    z-index: 31;
}

.icon-button {
    width: 35px;
    height: 35px;
    display: inline-flex;
    align-items: center;
    justify-content: center;
    border: 0;
    border-radius: 9px;
    background: transparent;
    color: var(--text-muted);
    font-size: 1.05rem;
    cursor: pointer;
    transition: background .18s ease, color .18s ease;
}

.icon-button:hover,
.icon-button[aria-expanded="true"] {
    background: var(--surface-soft);
    color: var(--text-main);
}

.card-menu {
    position: absolute;
    top: calc(100% + 6px);
    right: 0;
    z-index: 50;
    width: 190px;
    display: none;
    padding: 6px;
    border: 1px solid var(--border);
    border-radius: 11px;
    background: var(--surface);
    box-shadow: 0 10px 28px rgba(0, 0, 0, .16);
}

.card-menu.open {
    display: block;
}

.menu-item {
    width: 100%;
    display: flex;
    align-items: center;
    gap: 9px;
    padding: 9px 10px;
    border: 0;
    border-radius: 7px;
    background: transparent;
    color: var(--text-main);
    font: inherit;
    font-size: .82rem;
    text-align: left;
    text-decoration: none;
    cursor: pointer;
    transition: background .18s ease, color .18s ease;
}

.menu-item:hover {
    background: var(--surface-soft);
    color: var(--text-main);
}

.menu-item-danger {
    color: #e05b5b;
}

.menu-item-danger:hover {
    background: rgba(224, 91, 91, .1);
    color: #e05b5b;
}

.menu-item-success {
    color: #36a66b;
}

.menu-item-success:hover {
    background: rgba(54, 166, 107, .1);
    color: #36a66b;
}

.menu-item:disabled {
    opacity: 1;
    cursor: not-allowed;
}

.banned-button,
.banned-button:disabled {
    color: #e05b5b;
    opacity: .75;
}

.banned-button:hover,
.banned-button:disabled:hover {
    background: transparent;
    color: #e05b5b;
}

.menu-divider {
    height: 1px;
    margin: 5px 3px;
    background: var(--border);
}

.menu-form {
    margin: 0;
}

/* Responsive */
@media (max-width: 700px) {
    .classroom-banner {
        min-height: 190px;
        padding: 24px 20px;
    }

    .to-review-section {
        padding: 16px;
    }

    .primary-action {
        padding: 9px 12px;
        font-size: .8rem;
    }

    .person-row {
        gap: 8px;
        padding: 10px;
    }

    .student-row-right {
        gap: 8px;
    }

    .student-marks {
        min-width: 65px;
    }
}

@media (max-width: 480px) {
    .panel-heading {
        flex-direction: column;
        align-items: stretch;
    }

    .panel-heading .primary-action {
        align-self: flex-start;
    }

    .classroom-tabs {
        gap: 3px;
    }

    .classroom-tab {
        gap: 5px;
        padding: 9px 10px;
        font-size: .82rem;
    }

    .student-sort-btn {
        padding: 0 8px;
        font-size: .7rem;
    }

    .person-details strong {
        max-width: 130px;
    }

    .student-marks-total {
        font-size: .8rem;
    }
}
</style>

<script>
document.addEventListener("DOMContentLoaded", function () {

    /* Date helpers */
    function parseLocalDate(value) {
        if (!value) {
            return null;
        }

        const cleanValue = String(value).trim().slice(0, 10);
        const parts = cleanValue.split("-");

        if (parts.length !== 3) {
            return null;
        }

        const date = new Date(
            Number(parts[0]),
            Number(parts[1]) - 1,
            Number(parts[2])
        );

        return Number.isNaN(date.getTime()) ? null : date;
    }

    function getToday() {
        const today = new Date();
        today.setHours(0, 0, 0, 0);
        return today;
    }

    /* To Review */
    const reviewCards = Array.from(
        document.querySelectorAll(".review-card")
    );

    let reviewCount = 0;
    const today = getToday();

    reviewCards.forEach(function (card) {
        const dueDate = parseLocalDate(card.dataset.dueDate);
        const isAdded = card.dataset.isAdded === "true";
        const shouldShow = dueDate && dueDate < today && !isAdded;

        if (shouldShow) {
            reviewCount++;
        } else {
            card.remove();
        }
    });

    document.getElementById("toReviewCount").textContent = reviewCount;

    if (reviewCount === 0) {
        document.getElementById("noReviewAssignments").style.display = "block";
    }

    /* Classworks grouping and sorting */
    const upcomingContainer = document.getElementById("upcomingAssignments");
    const pastContainer = document.getElementById("pastAssignments");
    const upcomingEmpty = document.getElementById("noUpcomingAssignments");
    const pastEmpty = document.getElementById("noPastAssignments");
    const sourcePool = document.getElementById("assignmentSourcePool");

    const assignmentCards = Array.from(
        sourcePool ? sourcePool.querySelectorAll(".assignment-card") : []
    );

    const upcomingCards = [];
    const pastCards = [];

    assignmentCards.forEach(function (card) {
        const dueDate = parseLocalDate(card.dataset.dueDate);

        if (!dueDate) {
            pastCards.push(card);
            return;
        }

        if (dueDate >= today) {
            upcomingCards.push(card);
        } else {
            pastCards.push(card);
        }
    });

    /* Upcoming: earliest due date first */
    upcomingCards.sort(function (a, b) {
        return parseLocalDate(a.dataset.dueDate) -
               parseLocalDate(b.dataset.dueDate);
    });

    /* Past: latest due date first */
    pastCards.sort(function (a, b) {
        const dateA = parseLocalDate(a.dataset.dueDate);
        const dateB = parseLocalDate(b.dataset.dueDate);

        return (dateB ? dateB.getTime() : 0) -
               (dateA ? dateA.getTime() : 0);
    });

    upcomingCards.forEach(function (card) {
        upcomingContainer.insertBefore(card, upcomingEmpty);
    });

    pastCards.forEach(function (card) {
        pastContainer.insertBefore(card, pastEmpty);
    });

    if (sourcePool) {
        sourcePool.remove();
    }

    document.getElementById("upcomingCount").textContent = upcomingCards.length;
    document.getElementById("pastCount").textContent = pastCards.length;

    upcomingEmpty.style.display = upcomingCards.length === 0 ? "block" : "none";
    pastEmpty.style.display = pastCards.length === 0 ? "block" : "none";

    /* Student sorting (4 modes: marks-desc, marks-asc, alpha-asc, alpha-desc) */
    const studentsList = document.getElementById("studentsList");
    const sortByMarksBtn = document.getElementById("sortByMarksBtn");
    const sortByAlphaBtn = document.getElementById("sortByAlphaBtn");
    const sortMarksLabel = document.getElementById("sortMarksLabel");
    const sortMarksIcon = document.getElementById("sortMarksIcon");
    const sortAlphaLabel = document.getElementById("sortAlphaLabel");
    const sortAlphaIcon = document.getElementById("sortAlphaIcon");

    const studentRows = Array.from(
        studentsList ? studentsList.querySelectorAll(".student-row") : []
    );

    function getStudentSortData(row) {
        const username = (row.dataset.username || "").trim();
        const rawPct = row.dataset.markPercentage;
        const hasScoreAttr = row.dataset.hasScore === "true";
        const parsedPct = rawPct !== undefined && rawPct !== "" ? Number(rawPct) : NaN;
        const hasValidScore = hasScoreAttr && Number.isFinite(parsedPct);

        return {
            row: row,
            username: username,
            hasScore: hasValidScore,
            percentage: hasValidScore ? parsedPct : null
        };
    }

    const studentDataList = studentRows.map(getStudentSortData);
    const anyStudentHasScore = studentDataList.some(function (item) {
        return item.hasScore;
    });

    let currentSortMode = "alpha-asc";
    let lastMarksDirection = "desc";
    let lastAlphaDirection = "asc";

    function compareAlphabetical(a, b, direction) {
        const cmp = a.username.localeCompare(b.username, undefined, {
            sensitivity: "base"
        });

        if (cmp !== 0) {
            return direction === "asc" ? cmp : -cmp;
        }

        if (a.username === b.username) {
            return 0;
        }

        const exactCmp = a.username < b.username ? -1 : 1;
        return direction === "asc" ? exactCmp : -exactCmp;
    }

    function sortStudents(mode) {
        if (!studentsList || studentDataList.length === 0) {
            return;
        }

        if ((mode === "marks-desc" || mode === "marks-asc") && !anyStudentHasScore) {
            mode = "alpha-asc";
        }

        currentSortMode = mode;

        const sorted = studentDataList.slice().sort(function (a, b) {
            if (mode === "marks-desc" || mode === "marks-asc") {
                if (a.hasScore && b.hasScore) {
                    if (a.percentage !== b.percentage) {
                        return mode === "marks-desc"
                            ? b.percentage - a.percentage
                            : a.percentage - b.percentage;
                    }
                    return compareAlphabetical(a, b, "asc");
                }

                if (a.hasScore && !b.hasScore) {
                    return -1;
                }

                if (!a.hasScore && b.hasScore) {
                    return 1;
                }

                return compareAlphabetical(a, b, "asc");
            }

            const alphaDir = mode === "alpha-desc" ? "desc" : "asc";
            return compareAlphabetical(a, b, alphaDir);
        });

        const emptyEl = document.getElementById("noStudentsEmpty");
        sorted.forEach(function (item) {
            if (emptyEl) {
                studentsList.insertBefore(item.row, emptyEl);
            } else {
                studentsList.appendChild(item.row);
            }
        });

        updateSortButtonsUI();
    }

    function updateSortButtonsUI() {
        if (!sortByMarksBtn || !sortByAlphaBtn) {
            return;
        }

        if (!anyStudentHasScore) {
            sortByMarksBtn.disabled = true;
            sortByMarksBtn.setAttribute("aria-disabled", "true");
            sortByMarksBtn.classList.add("sort-btn-disabled");
            sortByMarksBtn.classList.remove("active");
            sortMarksLabel.textContent = "Marks";
            sortMarksIcon.className = "bi bi-arrow-down-short";
        } else {
            sortByMarksBtn.disabled = false;
            sortByMarksBtn.removeAttribute("aria-disabled");
            sortByMarksBtn.classList.remove("sort-btn-disabled");

            const isMarksActive = currentSortMode === "marks-desc" || currentSortMode === "marks-asc";
            sortByMarksBtn.classList.toggle("active", isMarksActive);

            sortMarksLabel.textContent = "Marks";
            sortMarksIcon.className = currentSortMode === "marks-asc"
                ? "bi bi-arrow-up-short"
                : "bi bi-arrow-down-short";
        }

        const isAlphaActive = currentSortMode === "alpha-asc" || currentSortMode === "alpha-desc";
        sortByAlphaBtn.classList.toggle("active", isAlphaActive);

        if (currentSortMode === "alpha-desc") {
            sortAlphaLabel.textContent = "Z–A";
            sortAlphaIcon.className = "bi bi-sort-alpha-up";
        } else {
            sortAlphaLabel.textContent = "A–Z";
            sortAlphaIcon.className = "bi bi-sort-alpha-down";
        }
    }

    if (sortByMarksBtn) {
        sortByMarksBtn.addEventListener("click", function () {
            if (!anyStudentHasScore || sortByMarksBtn.disabled) {
                return;
            }

            if (currentSortMode === "marks-desc") {
                lastMarksDirection = "asc";
                sortStudents("marks-asc");
            } else if (currentSortMode === "marks-asc") {
                lastMarksDirection = "desc";
                sortStudents("marks-desc");
            } else {
                sortStudents(lastMarksDirection === "asc" ? "marks-asc" : "marks-desc");
            }
        });
    }

    if (sortByAlphaBtn) {
        sortByAlphaBtn.addEventListener("click", function () {
            if (currentSortMode === "alpha-asc") {
                lastAlphaDirection = "desc";
                sortStudents("alpha-desc");
            } else if (currentSortMode === "alpha-desc") {
                lastAlphaDirection = "asc";
                sortStudents("alpha-asc");
            } else {
                sortStudents(lastAlphaDirection === "desc" ? "alpha-desc" : "alpha-asc");
            }
        });
    }

    sortStudents("alpha-asc");

    /* Classroom tabs */
    const tabButtons = document.querySelectorAll(".classroom-tab");
    const tabPanels = document.querySelectorAll(".tab-panel");

    tabButtons.forEach(function (button) {
        button.addEventListener("click", function () {
            const target = button.dataset.tab;

            tabButtons.forEach(function (tab) {
                tab.classList.remove("active");
            });

            tabPanels.forEach(function (panel) {
                panel.classList.remove("active");
            });

            button.classList.add("active");

            const targetPanel = document.getElementById(target);

            if (targetPanel) {
                targetPanel.classList.add("active");
            }
        });
    });

    /* Dropdown menus */
    function setMenuState(menu, open) {
        if (!menu) {
            return;
        }

        menu.classList.toggle("open", open);

        const wrapper = menu.closest(".card-menu-wrapper");
        if (wrapper) {
            wrapper.classList.toggle("menu-open", open);

            const button = wrapper.querySelector(".menu-toggle");
            if (button) {
                button.setAttribute("aria-expanded", open ? "true" : "false");
            }
        }

        const parentCard = menu.closest(".announcement-card, .assignment-card, .person-row");
        if (parentCard) {
            parentCard.classList.toggle("menu-open", open);
        }
    }

    function closeAllMenus(exceptMenu) {
        document.querySelectorAll(".card-menu.open").forEach(function (menu) {
            if (menu !== exceptMenu) {
                setMenuState(menu, false);
            }
        });
    }

    document.querySelectorAll(".menu-toggle").forEach(function (button) {
        button.setAttribute("aria-expanded", "false");

        button.addEventListener("click", function (event) {
            event.stopPropagation();

            const menu = button.parentElement.querySelector(".card-menu");

            if (!menu) {
                return;
            }

            const shouldOpen = !menu.classList.contains("open");

            closeAllMenus(menu);
            setMenuState(menu, shouldOpen);
        });
    });

    document.addEventListener("click", function (event) {
        if (!event.target.closest(".card-menu-wrapper")) {
            closeAllMenus(null);
        }
    });

    /* Copy link */
    document.querySelectorAll(".copy-link").forEach(function (button) {
        button.addEventListener("click", async function () {
            const url = window.location.origin + button.dataset.copyUrl;

            try {
                await navigator.clipboard.writeText(url);
                button.innerHTML = '<i class="bi bi-check2"></i> Copied!';
            } catch (error) {
                window.prompt("Copy this link:", url);
            }

            const menu = button.closest(".card-menu");

            if (menu) {
                setTimeout(function () {
                    setMenuState(menu, false);
                }, 400);
            }
        });
    });

    /* Copy email */
    document.querySelectorAll(".copy-email").forEach(function (button) {
        button.addEventListener("click", async function () {
            const email = button.dataset.email;

            if (!email) {
                return;
            }

            try {
                await navigator.clipboard.writeText(email);
                button.innerHTML = '<i class="bi bi-check2"></i> Copied!';
            } catch (error) {
                window.prompt("Copy this email address:", email);
            }

            const menu = button.closest(".card-menu");

            if (menu) {
                setTimeout(function () {
                    setMenuState(menu, false);
                }, 400);
            }
        });
    });

});
</script>