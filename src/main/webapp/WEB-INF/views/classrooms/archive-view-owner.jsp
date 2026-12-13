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

<div class="owner-classroom-page archive-readonly-page">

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
                    <span class="archive-readonly-badge">
                        <i class="bi bi-archive-fill"></i>
                        <span>Archived &middot; Read-only</span>
                    </span>

                    <button type="button"
                            class="archive-unarchive-button"
                            id="openUnarchiveModal">
                        <i class="bi bi-arrow-counterclockwise"></i>
                        <span>Unarchive classroom</span>
                    </button>
                </div>
            </div>

            <c:if test="${not empty classroom.description}">
                <p class="classroom-description">
                    <c:out value="${classroom.description}" />
                </p>
            </c:if>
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
                <p>Archived announcements and attachments in this classroom</p>
            </div>
        </div>

        <div class="announcement-list">
            <c:forEach var="announcement" items="${announcements}">
                <c:if test="${announcement.isDeleted ne true}">

                    <article class="announcement-card archive-readonly-card">
                        <div class="announcement-card-main">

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

                                <c:if test="${not empty announcement.content}">
                                    <div class="announcement-text">
                                        <c:out value="${announcement.content}" />
                                    </div>
                                </c:if>

                                <c:set var="hasAnnounceAttach" value="false" />
                                <c:forEach var="att" items="${attachAnnounce}">
                                    <c:if test="${att.announcementId eq announcement.announcementId}">
                                        <c:set var="hasAnnounceAttach" value="true" />
                                    </c:if>
                                </c:forEach>

                                <c:if test="${hasAnnounceAttach}">
                                    <div class="archive-attachments-grid">
                                        <c:forEach var="att" items="${attachAnnounce}">
                                            <c:if test="${att.announcementId eq announcement.announcementId}">
                                                <a href="${contextPath}/files/download?attachmentId=${att.attachmentId}"
                                                   class="archive-attachment-link"
                                                   title="Download ${fn:escapeXml(att.filename)}">
                                                    <i class="bi bi-file-earmark-arrow-down"></i>
                                                    <span class="archive-attachment-name">
                                                        <c:out value="${att.filename}" />
                                                    </span>
                                                    <i class="bi bi-download archive-attachment-dl-icon"></i>
                                                </a>
                                            </c:if>
                                        </c:forEach>
                                    </div>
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
                    <h3>No announcements</h3>
                    <p>There are no announcements in this archived classroom.</p>
                </div>
            </c:if>
        </div>
    </section>

    <!-- Classworks -->
    <section class="tab-panel" id="classworks">
        <div class="panel-heading">
            <div>
                <h2>Classworks</h2>
                <p>Archived assignments, instructions, and attachments in this classroom</p>
            </div>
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
                    <p>There are no upcoming assignments in this group.</p>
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
                    <p>There are no past assignments in this group.</p>
                </div>
            </div>
        </div>

        <!-- Source pool categorized into Upcoming / Past by due date -->
        <div id="assignmentSourcePool" style="display: none;">
            <c:forEach var="assignment" items="${assignments}">
                <c:if test="${assignment.isDeleted ne true}">

                    <article class="assignment-card archive-readonly-card"
                             data-due-date="${assignment.dueDate}"
                             data-created-at="${assignment.createdAt}">

                        <div class="assignment-card-main">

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
                                    <span class="assignment-meta-divider">&middot;</span>
                                    Due <c:out value="${assignment.dueDate}" />
                                    <c:if test="${not empty assignment.maxScore}">
                                        <span class="assignment-meta-divider">&middot;</span>
                                        <c:out value="${assignment.maxScore}" /> pts
                                    </c:if>
                                </span>

                                <c:if test="${not empty assignment.description}">
                                    <div class="archive-item-body">
                                        <c:out value="${assignment.description}" />
                                    </div>
                                </c:if>

                                <c:set var="hasAssignAttach" value="false" />
                                <c:forEach var="att" items="${attachAssign}">
                                    <c:if test="${att.assignmentId eq assignment.assignmentId}">
                                        <c:set var="hasAssignAttach" value="true" />
                                    </c:if>
                                </c:forEach>

                                <c:if test="${hasAssignAttach}">
                                    <div class="archive-attachments-grid">
                                        <c:forEach var="att" items="${attachAssign}">
                                            <c:if test="${att.assignmentId eq assignment.assignmentId}">
                                                <a href="${contextPath}/files/download?attachmentId=${att.attachmentId}"
                                                   class="archive-attachment-link"
                                                   title="Download ${fn:escapeXml(att.filename)}">
                                                    <i class="bi bi-file-earmark-arrow-down"></i>
                                                    <span class="archive-attachment-name">
                                                        <c:out value="${att.filename}" />
                                                    </span>
                                                    <i class="bi bi-download archive-attachment-dl-icon"></i>
                                                </a>
                                            </c:if>
                                        </c:forEach>
                                    </div>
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
                <p>Teachers and students in this archived classroom</p>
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

                        <div class="person-row archive-readonly-card">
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

                        <div class="person-row student-row archive-readonly-card"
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

<!-- Unarchive classroom popup -->
<div class="unarchive-modal-overlay"
     id="unarchiveClassroomModal"
     aria-hidden="true">

    <div class="unarchive-modal"
         role="dialog"
         aria-modal="true"
         aria-labelledby="unarchiveClassroomTitle">

        <div class="unarchive-modal-header">

            <div class="unarchive-modal-heading">
                <div class="unarchive-modal-icon">
                    <i class="bi bi-arrow-counterclockwise"></i>
                </div>

                <div>
                    <h3 id="unarchiveClassroomTitle">Unarchive classroom</h3>
                    <p>This will restore the classroom to normal status.</p>
                </div>
            </div>

            <button type="button"
                    class="unarchive-modal-close"
                    data-close-unarchive-modal
                    aria-label="Close">
                <i class="bi bi-x-lg"></i>
            </button>

        </div>

        <div class="unarchive-warning">
            <i class="bi bi-exclamation-triangle-fill"></i>

            <div>
                <strong>Please read before continuing.</strong>
                Unarchiving this classroom will reopen all assignments and reset their added state.
                Any submissions that were <em>auto-submitted</em> while the classroom was archived
                will be <strong>permanently deleted</strong> and cannot be recovered.
            </div>
        </div>

        <form method="post"
              action="${contextPath}/classrooms/unarchive"
              id="unarchiveClassroomForm">

            <input type="hidden"
                   name="id"
                   value="<c:out value='${classroom.classroomId}' />">

            <div class="unarchive-password-field">

                <label for="unarchivePassword">
                    Confirm your password
                </label>

                <input type="password"
                       name="password"
                       id="unarchivePassword"
                       placeholder="Enter your account password"
                       autocomplete="current-password"
                       required>

                <span class="unarchive-hint">
                    Your password is required to confirm this action.
                </span>

            </div>

            <div class="unarchive-modal-actions">

                <button type="button"
                        class="unarchive-modal-cancel"
                        data-close-unarchive-modal>
                    Cancel
                </button>

                <button type="submit"
                        class="unarchive-modal-confirm">
                    <i class="bi bi-arrow-counterclockwise"></i>
                    Unarchive classroom
                </button>

            </div>

        </form>

    </div>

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
    flex-wrap: wrap;
    justify-content: flex-end;
}

.archive-readonly-badge {
    display: inline-flex;
    align-items: center;
    gap: 7px;
    min-height: 36px;
    padding: 8px 13px;
    border: 1px solid rgba(255, 255, 255, .34);
    border-radius: 20px;
    background: rgba(20, 28, 42, .68);
    color: #fff;
    font-size: .78rem;
    font-weight: 650;
    backdrop-filter: blur(8px);
}

.archive-unarchive-button {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    min-height: 36px;
    padding: 8px 14px;
    border: 1px solid rgba(166, 227, 161, .75);
    border-radius: 20px;
    background: rgba(166, 227, 161, .18);
    color: #d7ffd0;
    font-family: inherit;
    font-size: .78rem;
    font-weight: 700;
    cursor: pointer;
    backdrop-filter: blur(8px);
    transition: background .18s ease, border-color .18s ease, color .18s ease;
}

.archive-unarchive-button:hover {
    background: rgba(166, 227, 161, .32);
    border-color: rgba(166, 227, 161, 1);
    color: #fff;
}

.archive-unarchive-button i {
    font-size: .95rem;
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
.panel-heading,
.assignment-group-heading,
.people-group-heading {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 15px;
}

.panel-heading h2 {
    margin: 0;
    color: var(--text-main);
    font-size: 1.2rem;
    font-weight: 750;
}

.panel-heading p {
    margin: 4px 0 0;
    color: var(--text-muted);
    font-size: .85rem;
}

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

.announcement-list,
.assignment-list,
.people-list {
    display: flex;
    flex-direction: column;
    gap: 11px;
}

.announcement-card,
.assignment-card {
    position: relative;
    display: flex;
    align-items: flex-start;
    min-width: 0;
    border: 1px solid var(--border);
    border-radius: 13px;
    background: var(--surface);
}

.archive-readonly-card {
    cursor: default;
}

.assignment-card-main {
    min-width: 0;
    flex: 1;
    display: flex;
    align-items: flex-start;
    gap: 13px;
    padding: 16px 18px;
    color: var(--text-main);
}

.assignment-card-content {
    min-width: 0;
    flex: 1;
    display: flex;
    flex-direction: column;
    gap: 6px;
}

.assignment-card-content strong {
    overflow: hidden;
    color: var(--text-main);
    font-size: .95rem;
    font-weight: 700;
    text-overflow: ellipsis;
}

.assignment-card-content span {
    color: var(--text-muted);
    font-size: .8rem;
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
    margin: 12px 0 7px;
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

.archive-item-body {
    margin-top: 4px;
    padding: 12px 14px;
    border: 1px solid var(--border);
    border-radius: 10px;
    background: var(--page-bg);
    color: var(--text-main);
    font-size: .86rem;
    line-height: 1.65;
    white-space: pre-wrap;
    overflow-wrap: anywhere;
}

.archive-attachments-grid {
    display: grid;
    grid-template-columns: repeat(2, minmax(0, 1fr));
    gap: 8px;
    margin-top: 8px;
}

.archive-attachment-link {
    display: flex;
    align-items: center;
    gap: 9px;
    min-width: 0;
    padding: 9px 12px;
    border: 1px solid var(--border);
    border-radius: 9px;
    background: var(--page-bg);
    color: var(--text-main);
    font-size: .8rem;
    text-decoration: none;
    transition: border-color .15s ease, background .15s ease;
}

.archive-attachment-link:hover {
    border-color: var(--accent);
    background: var(--surface-soft);
    color: var(--text-main);
}

.archive-attachment-link > i:first-child {
    color: var(--accent);
    font-size: 1rem;
    flex-shrink: 0;
}

.archive-attachment-name {
    flex: 1;
    min-width: 0;
    overflow: hidden;
    text-overflow: ellipsis;
    white-space: nowrap;
    font-weight: 600;
}

.archive-attachment-dl-icon {
    color: var(--text-muted);
    font-size: .85rem;
    flex-shrink: 0;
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
    min-height: 75px;
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 15px;
    padding: 10px 13px;
    border: 1px solid var(--border);
    border-radius: 12px;
    background: var(--surface);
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

/* Unarchive modal */
.unarchive-modal-overlay {
    position: fixed;
    inset: 0;
    z-index: 10000;
    display: none;
    align-items: center;
    justify-content: center;
    padding: 20px;
    background: rgba(0, 0, 0, 0.58);
    backdrop-filter: blur(3px);
}

.unarchive-modal-overlay.open {
    display: flex;
}

.unarchive-modal {
    width: 100%;
    max-width: 450px;
    max-height: 90vh;
    overflow-y: auto;
    padding: 25px;
    border: 1px solid var(--border);
    border-radius: 16px;
    background: var(--surface);
    box-shadow: 0 18px 55px rgba(0, 0, 0, 0.25);
    animation: unarchiveModalIn 0.18s ease-out;
}

@keyframes unarchiveModalIn {
    from {
        opacity: 0;
        transform: translateY(8px) scale(0.98);
    }
    to {
        opacity: 1;
        transform: translateY(0) scale(1);
    }
}

.unarchive-modal-header {
    display: flex;
    align-items: flex-start;
    justify-content: space-between;
    gap: 15px;
    margin-bottom: 20px;
}

.unarchive-modal-heading {
    display: flex;
    align-items: center;
    gap: 12px;
}

.unarchive-modal-icon {
    width: 42px;
    height: 42px;
    flex-shrink: 0;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 12px;
    background: rgba(166, 227, 161, 0.17);
    color: var(--accent);
    font-size: 1.2rem;
}

.unarchive-modal-header h3 {
    margin: 0 0 4px;
    color: var(--text-main);
    font-size: 1.05rem;
    font-weight: 750;
}

.unarchive-modal-header p {
    margin: 0;
    color: var(--text-muted);
    font-size: 0.8rem;
    line-height: 1.45;
}

.unarchive-modal-close {
    width: 32px;
    height: 32px;
    flex-shrink: 0;
    display: inline-flex;
    align-items: center;
    justify-content: center;
    border: 0;
    border-radius: 8px;
    background: transparent;
    color: var(--text-muted);
    font-size: 1.1rem;
    cursor: pointer;
}

.unarchive-modal-close:hover {
    background: var(--surface-soft);
    color: var(--text-main);
}

.unarchive-warning {
    display: flex;
    gap: 11px;
    margin-bottom: 19px;
    padding: 13px;
    border: 1px solid rgba(220, 107, 107, 0.35);
    border-radius: 10px;
    background: rgba(220, 107, 107, 0.08);
    color: #dc6b6b;
    font-size: 0.82rem;
    line-height: 1.5;
}

.unarchive-warning i {
    flex-shrink: 0;
    margin-top: 2px;
    font-size: 1.05rem;
}

.unarchive-warning strong {
    display: block;
    margin-bottom: 3px;
}

.unarchive-password-field {
    margin-bottom: 20px;
}

.unarchive-password-field label {
    display: block;
    margin-bottom: 8px;
    color: var(--text-main);
    font-size: 0.85rem;
    font-weight: 650;
}

.unarchive-password-field input {
    width: 100%;
    min-height: 44px;
    padding: 10px 13px;
    border: 1px solid var(--border);
    border-radius: 9px;
    outline: none;
    background: var(--surface-soft);
    color: var(--text-main);
    font-family: inherit;
    font-size: 0.9rem;
}

.unarchive-password-field input:focus {
    border-color: var(--accent);
    box-shadow: 0 0 0 3px rgba(166, 227, 161, 0.15);
}

.unarchive-hint {
    display: block;
    margin-top: 7px;
    color: var(--text-muted);
    font-size: 0.79rem;
    line-height: 1.5;
}

.unarchive-modal-actions {
    display: flex;
    align-items: center;
    justify-content: flex-end;
    gap: 9px;
    margin-top: 20px;
}

.unarchive-modal-cancel,
.unarchive-modal-confirm {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 7px;
    min-height: 39px;
    padding: 9px 14px;
    border-radius: 8px;
    font-family: inherit;
    font-size: 0.83rem;
    font-weight: 700;
    cursor: pointer;
}

.unarchive-modal-cancel {
    border: 1px solid var(--border);
    background: var(--surface);
    color: var(--text-main);
}

.unarchive-modal-cancel:hover {
    background: var(--surface-soft);
}

.unarchive-modal-confirm {
    border: 1px solid var(--accent);
    background: var(--accent);
    color: #20283a;
}

.unarchive-modal-confirm:hover {
    opacity: 0.88;
}

/* Responsive */
@media (max-width: 700px) {
    .classroom-banner {
        min-height: 190px;
        padding: 24px 20px;
    }

    .classroom-banner-heading {
        flex-direction: column;
        align-items: flex-start;
    }

    .classroom-banner-actions {
        justify-content: flex-start;
    }

    .archive-attachments-grid {
        grid-template-columns: 1fr;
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

    .unarchive-modal {
        padding: 20px;
    }

    .unarchive-modal-actions {
        flex-direction: column-reverse;
    }

    .unarchive-modal-actions button {
        width: 100%;
    }

    .archive-unarchive-button {
        width: 100%;
        justify-content: center;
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

    const today = getToday();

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
            updateSortButtonsUI();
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

    /* Unarchive modal handling */
    const unarchiveModal = document.getElementById("unarchiveClassroomModal");
    const unarchivePasswordInput = document.getElementById("unarchivePassword");

    function syncUnarchiveBodyScroll() {
        document.body.style.overflow = unarchiveModal &&
            unarchiveModal.classList.contains("open") ? "hidden" : "";
    }

    function openUnarchiveModal() {
        if (!unarchiveModal) {
            return;
        }

        unarchiveModal.classList.add("open");
        unarchiveModal.setAttribute("aria-hidden", "false");
        syncUnarchiveBodyScroll();

        if (unarchivePasswordInput) {
            unarchivePasswordInput.value = "";
            setTimeout(function () {
                unarchivePasswordInput.focus();
            }, 30);
        }
    }

    function closeUnarchiveModal() {
        if (!unarchiveModal) {
            return;
        }

        unarchiveModal.classList.remove("open");
        unarchiveModal.setAttribute("aria-hidden", "true");

        if (unarchivePasswordInput) {
            unarchivePasswordInput.value = "";
        }

        syncUnarchiveBodyScroll();
    }

    const openUnarchiveBtn = document.getElementById("openUnarchiveModal");
    if (openUnarchiveBtn) {
        openUnarchiveBtn.addEventListener("click", openUnarchiveModal);
    }

    document.querySelectorAll("[data-close-unarchive-modal]").forEach(function (button) {
        button.addEventListener("click", closeUnarchiveModal);
    });

    if (unarchiveModal) {
        unarchiveModal.addEventListener("click", function (event) {
            if (event.target === unarchiveModal) {
                closeUnarchiveModal();
            }
        });
    }

    document.addEventListener("keydown", function (event) {
        if (event.key === "Escape" && unarchiveModal &&
            unarchiveModal.classList.contains("open")) {
            closeUnarchiveModal();
        }
    });

});
</script>