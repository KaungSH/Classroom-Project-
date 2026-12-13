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

<div class="teacher-classroom-page archive-readonly-page">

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
                <h2>Class stream</h2>
                <p>Archived announcements and attachments from this classroom</p>
            </div>
        </div>

        <div class="announcement-list">

            <c:set var="hasAnnouncements" value="false" />

            <c:forEach var="announcement" items="${announcements}">
                <c:if test="${announcement.isDeleted ne true}">
                    <c:set var="hasAnnouncements" value="true" />

                    <article class="announcement-card archive-readonly-card">

                        <div class="announcement-card-main">

                            <!-- Announcement creator profile picture -->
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

                                    <img class="announcement-avatar"
                                         src="${announcementImageUrl}"
                                         alt="Profile picture of ${fn:escapeXml(announcement.username)}"
                                         onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">

                                    <div class="announcement-avatar announcement-avatar-fallback"
                                         style="display: none;">
                                        <c:choose>
                                            <c:when test="${not empty announcement.username}">
                                                <c:out value="${fn:substring(announcement.username, 0, 1)}" />
                                            </c:when>
                                            <c:otherwise>?</c:otherwise>
                                        </c:choose>
                                    </div>
                                </c:when>

                                <c:otherwise>
                                    <div class="announcement-avatar announcement-avatar-fallback">
                                        <c:choose>
                                            <c:when test="${not empty announcement.username}">
                                                <c:out value="${fn:substring(announcement.username, 0, 1)}" />
                                            </c:when>
                                            <c:otherwise>?</c:otherwise>
                                        </c:choose>
                                    </div>
                                </c:otherwise>
                            </c:choose>

                            <div class="announcement-content">
                                <div class="announcement-title">
                                    <strong><c:out value="${announcement.username}" /></strong>
                                    <span>Announced:</span>
                                    <strong><c:out value="${announcement.title}" /></strong>
                                </div>

                                <div class="announcement-meta">
                                    <span>
                                        <i class="bi bi-clock"></i>
                                        <c:out value="${announcement.createdAtFormatted}" />
                                    </span>

                                    <c:if test="${not empty announcement.editedAtFormatted}">
                                        <span class="edited-label">
                                            <i class="bi bi-pencil"></i>
                                            Edited
                                            <c:out value="${announcement.editedAtFormatted}" />
                                        </span>
                                    </c:if>
                                </div>

                                <c:if test="${not empty announcement.content}">
                                    <div class="archive-item-body">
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

            <c:if test="${not hasAnnouncements}">
                <div class="empty-state">
                    <div class="empty-state-icon">
                        <i class="bi bi-chat-square-text"></i>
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
                <p>Archived assignments, instructions, and attachments for this classroom</p>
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
                        <i class="bi bi-calendar2-plus"></i>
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
                    <i class="bi bi-calendar-x"></i>
                    Past
                </h3>
                <span class="group-count" id="pastCount">0</span>
            </div>

            <div class="assignment-list" id="pastAssignments">
                <div class="empty-state" id="noPastAssignments" style="display: none;">
                    <div class="empty-state-icon">
                        <i class="bi bi-calendar2-check"></i>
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
                             data-created-at="${assignment.createdAtFormatted}">

                        <div class="assignment-card-main">

                            <!-- Assignment creator profile picture -->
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
                                             alt="Profile picture of ${fn:escapeXml(assignment.username)}"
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

                            <div class="assignment-content">
                                <div class="assignment-title">
                                    <c:out value="${assignment.username}" /> Assigned:
                                    <strong><c:out value="${assignment.title}" /></strong>
                                </div>

                                <div class="assignment-meta">
                                    <span>
                                        <i class="bi bi-calendar-event"></i>
                                        Due <c:out value="${assignment.dueDate}" />
                                    </span>

                                    <c:if test="${not empty assignment.maxScore}">
                                        <span>
                                            <i class="bi bi-award"></i>
                                            <c:out value="${assignment.maxScore}" /> points
                                        </span>
                                    </c:if>
                                </div>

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

<style>
.teacher-classroom-page {
    color: var(--text-main);
    width: 100%;
    padding-bottom: 35px;
}

.teacher-classroom-page * {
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

/* Cards */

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

.announcement-card-main,
.assignment-card-main {
    min-width: 0;
    flex: 1;
    display: flex;
    align-items: flex-start;
    gap: 14px;
    padding: 15px 17px;
    color: inherit;
}

/* Assignment creator avatars */

.assignment-creator-avatar {
    position: relative;
    width: 43px;
    height: 43px;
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

/* Announcement profile pictures */

.announcement-avatar {
    width: 43px;
    height: 43px;
    flex-shrink: 0;
    border-radius: 50%;
    object-fit: cover;
}

.announcement-avatar-fallback {
    display: flex;
    align-items: center;
    justify-content: center;
    background: var(--surface-soft);
    color: var(--accent);
    font-size: 1rem;
    font-weight: 750;
}

.announcement-content,
.assignment-content {
    flex: 1;
    min-width: 0;
}

.announcement-title,
.assignment-title {
    color: var(--text-main);
    font-size: .91rem;
    line-height: 1.5;
    overflow-wrap: anywhere;
}

.announcement-title strong,
.assignment-title strong {
    font-weight: 700;
}

.announcement-meta,
.assignment-meta {
    display: flex;
    flex-wrap: wrap;
    gap: 13px;
    margin-top: 7px;
    color: var(--text-muted);
    font-size: .77rem;
}

.announcement-meta span,
.assignment-meta span {
    display: inline-flex;
    align-items: center;
    gap: 5px;
}

.archive-item-body {
    margin-top: 10px;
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
    margin-top: 10px;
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

/* Tabs */

.classroom-tabs {
    display: flex;
    align-items: center;
    gap: 7px;
    margin-bottom: 24px;
    border-bottom: 1px solid var(--border);
}

.classroom-tab {
    position: relative;
    display: inline-flex;
    align-items: center;
    gap: 8px;
    padding: 12px 17px;
    border: 0;
    border-radius: 9px 9px 0 0;
    background: transparent;
    color: var(--text-muted);
    font: inherit;
    font-size: .9rem;
    font-weight: 650;
    cursor: pointer;
    transition: color .18s ease, background .18s ease;
}

.classroom-tab:hover {
    background: var(--surface-soft);
    color: var(--text-main);
}

.classroom-tab.active {
    color: var(--accent);
}

.classroom-tab.active::after {
    position: absolute;
    right: 10px;
    bottom: 0;
    left: 10px;
    height: 3px;
    border-radius: 3px 3px 0 0;
    background: var(--accent);
    content: "";
}

.tab-panel {
    display: none;
}

.tab-panel.active {
    display: block;
}

.panel-heading {
    margin-bottom: 19px;
}

/* Classworks */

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
    border-radius: 50%;
    object-fit: cover;
}

.person-avatar-fallback {
    align-items: center;
    justify-content: center;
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
    white-space: nowrap;
}

.person-details span {
    color: var(--text-muted);
    font-size: .78rem;
}

.student-row-right {
    display: flex;
    align-items: center;
    gap: 16px;
}

.student-marks {
    min-width: 105px;
    text-align: right;
}

.student-marks-total {
    color: var(--text-main);
    font-size: .88rem;
    font-weight: 750;
    font-variant-numeric: tabular-nums;
}

.student-marks-percentage {
    margin-top: 3px;
    color: var(--text-muted);
    font-size: .76rem;
    font-weight: 600;
    font-variant-numeric: tabular-nums;
}

.people-empty {
    padding: 20px 10px;
    color: var(--text-muted);
    font-size: .87rem;
    text-align: center;
}

/* Empty states */

.empty-state {
    padding: 30px 15px;
    border: 1px dashed var(--border);
    border-radius: 13px;
    color: var(--text-muted);
    text-align: center;
}

.empty-state-icon {
    width: 47px;
    height: 47px;
    display: flex;
    align-items: center;
    justify-content: center;
    margin: 0 auto 11px;
    border-radius: 14px;
    background: var(--surface-soft);
    color: var(--accent);
    font-size: 1.35rem;
}

.empty-state h3 {
    margin: 0 0 5px;
    color: var(--text-main);
    font-size: .95rem;
    font-weight: 700;
}

.empty-state p {
    margin: 0;
    font-size: .82rem;
}

/* Responsive */

@media (max-width: 768px) {
    .classroom-banner {
        min-height: 185px;
        padding: 23px;
        border-radius: 14px;
    }

    .classroom-banner-heading {
        flex-direction: column;
        align-items: flex-start;
    }

    .archive-attachments-grid {
        grid-template-columns: 1fr;
    }

    .panel-heading {
        align-items: flex-start;
    }

    .classroom-tab {
        flex: 1;
        justify-content: center;
        padding: 11px 8px;
        font-size: .82rem;
    }

    .announcement-card-main,
    .assignment-card-main {
        gap: 10px;
        padding: 13px 11px;
    }

    .announcement-avatar,
    .announcement-avatar-fallback,
    .assignment-creator-avatar {
        width: 38px;
        height: 38px;
    }
}

@media (max-width: 520px) {
    .classroom-banner {
        min-height: 165px;
        padding: 19px;
    }

    .classroom-banner h1 {
        font-size: 1.55rem;
    }

    .panel-heading h2 {
        font-size: 1.05rem;
    }

    .panel-heading p {
        font-size: .77rem;
    }

    .panel-heading {
        flex-direction: column;
        align-items: stretch;
    }

    .classroom-tabs {
        gap: 2px;
    }

    .classroom-tab {
        gap: 5px;
        padding: 10px 5px;
        font-size: .76rem;
    }

    .student-sort-btn {
        padding: 0 8px;
        font-size: .7rem;
    }

    .student-row-right {
        gap: 5px;
    }

    .student-marks {
        min-width: 75px;
    }

    .student-marks-total {
        font-size: .77rem;
    }

    .student-marks-percentage {
        font-size: .7rem;
    }

    .person-row {
        gap: 7px;
        padding: 9px;
    }

    .person-main {
        gap: 8px;
    }

    .person-avatar {
        width: 37px;
        height: 37px;
    }

    .person-details strong {
        max-width: 125px;
        font-size: .82rem;
    }

    .person-details span {
        font-size: .72rem;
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

            if (currentSortMode === "marks-asc") {
                sortMarksLabel.textContent = "Marks";
                sortMarksIcon.className = "bi bi-arrow-up-short";
            } else {
                sortMarksLabel.textContent = "Marks";
                sortMarksIcon.className = "bi bi-arrow-down-short";
            }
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

});
</script>