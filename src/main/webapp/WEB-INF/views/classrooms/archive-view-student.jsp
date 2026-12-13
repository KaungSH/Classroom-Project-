<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<c:set var="contextPath" value="${pageContext.request.contextPath}" />

<c:set var="markVisibilityName" value="${empty classroom.markVisibility ? '' : classroom.markVisibility.name()}" />
<c:set var="showAllScores" value="${markVisibilityName eq 'ALLSHOWN'}" />
<c:set var="showTotalOnly" value="${markVisibilityName eq 'TOTALSHOWN'}" />
<c:set var="showPercentageOnly" value="${markVisibilityName eq 'TOTALHIDDEN'}" />
<c:set var="marksEnabledByVisibility" value="${showAllScores or showTotalOnly or showPercentageOnly}" />

<c:if test="${not empty classroom.classroomBannerPath}">
    <c:choose>
        <c:when test="${fn:startsWith(classroom.classroomBannerPath, '/uploaded_images/')}">
            <c:url var="classroomBannerUrl" value="${classroom.classroomBannerPath}" />
        </c:when>
        <c:otherwise>
            <c:url var="classroomBannerUrl" value="/uploaded_images/${classroom.classroomBannerPath}" />
        </c:otherwise>
    </c:choose>
</c:if>

<div class="student-classroom-page archive-readonly-page">

    <!-- Classroom banner -->
    <section class="student-classroom-banner">

        <c:if test="${not empty classroomBannerUrl}">
            <img
                class="student-classroom-banner-image"
                src="<c:out value='${classroomBannerUrl}' />"
                alt="Classroom banner">
        </c:if>

        <div class="student-classroom-banner-overlay"></div>

        <span class="archive-readonly-badge">
            <i class="bi bi-archive-fill"></i>
            <span>Archived &middot; Read-only</span>
        </span>

        <div class="student-classroom-banner-content">

            <div class="student-classroom-banner-subject">
                <c:out value="${classroom.subject}" />
            </div>

            <h1 class="student-classroom-name">
                <c:out value="${classroom.name}" />
            </h1>

            <c:if test="${not empty classroom.description}">
                <p class="student-classroom-description">
                    <c:out value="${classroom.description}" />
                </p>
            </c:if>

        </div>
    </section>


    <!-- Classroom tabs -->
    <section class="student-classroom-content">

        <div class="student-classroom-tabs" role="tablist">

            <button
                type="button"
                class="student-tab active"
                data-tab="stream"
                role="tab"
                aria-selected="true">

                <i class="bi bi-chat-square-text"></i>
                Stream
            </button>

            <button
                type="button"
                class="student-tab"
                data-tab="classworks"
                role="tab"
                aria-selected="false">

                <i class="bi bi-journal-text"></i>
                Classworks
            </button>

            <button
                type="button"
                class="student-tab"
                data-tab="people"
                role="tab"
                aria-selected="false">

                <i class="bi bi-people"></i>
                People
            </button>

        </div>


        <!-- ========================================= -->
        <!-- STREAM TAB                                 -->
        <!-- ========================================= -->

        <div class="student-tab-panel active" id="streamPanel" role="tabpanel">

            <div class="student-panel-header">
                <div>
                    <h2>Class announcements</h2>
                    <p>Archived announcements and attachments from this classroom.</p>
                </div>
            </div>


            <div class="student-announcements-list" id="announcementsList">

                <c:forEach items="${announcements}" var="announcement">

                    <c:if test="${announcement.isDeleted ne true}">

                        <div
                            class="student-announcement-card archive-readonly-card"
                            data-created-at="${announcement.createdAt}"
                            data-announcement-id="${announcement.announcementId}">

                            <div class="student-announcement-main">

                                <!-- Announcement author's profile picture -->
                                <div class="student-announcement-avatar">

                                    <span class="student-announcement-avatar-fallback">
                                        <c:if test="${not empty announcement.username}">
                                            <c:out value="${fn:toUpperCase(fn:substring(announcement.username, 0, 1))}" />
                                        </c:if>
                                    </span>

                                    <c:if test="${not empty announcement.profileImgPath}">

                                        <c:choose>
                                            <c:when test="${fn:startsWith(announcement.profileImgPath, '/uploaded_images/')}">
                                                <c:url var="announcementImageUrl" value="${announcement.profileImgPath}" />
                                            </c:when>

                                            <c:otherwise>
                                                <c:url var="announcementImageUrl" value="/uploaded_images/${announcement.profileImgPath}" />
                                            </c:otherwise>
                                        </c:choose>

                                        <img
                                            src="<c:out value='${announcementImageUrl}' />"
                                            alt="Profile picture of ${fn:escapeXml(announcement.username)}"
                                            loading="lazy"
                                            onerror="this.style.display='none';" />

                                    </c:if>

                                </div>


                                <div class="student-announcement-content">

                                    <div class="student-announcement-heading">
                                        <span class="student-announcement-username">
                                            <c:out value="${announcement.username}" />
                                        </span>

                                        <span class="student-announcement-announced">
                                            Announced :
                                        </span>

                                        <span class="student-announcement-title">
                                            <c:out value="${announcement.title}" />
                                        </span>
                                    </div>

                                    <div class="student-announcement-meta">

                                        <span>
                                            <i class="bi bi-clock"></i>
                                            <span class="created-date-formatted">
                                                <c:out value="${announcement.createdAt}" />
                                            </span>
                                        </span>

                                        <c:if test="${not empty announcement.editedAt}">
                                            <span class="student-edited-label">
                                                <i class="bi bi-pencil"></i>
                                                Edited
                                                <span class="edited-date-formatted">
                                                    <c:out value="${announcement.editedAt}" />
                                                </span>
                                            </span>
                                        </c:if>

                                    </div>

                                    <c:if test="${not empty announcement.content}">
                                        <div class="archive-item-body">
                                            <c:out value="${announcement.content}" />
                                        </div>
                                    </c:if>

                                    <c:set var="hasAnnounceAttach" value="false" />
                                    <c:forEach items="${attachAnnounce}" var="att">
                                        <c:if test="${att.announcementId eq announcement.announcementId}">
                                            <c:set var="hasAnnounceAttach" value="true" />
                                        </c:if>
                                    </c:forEach>

                                    <c:if test="${hasAnnounceAttach}">
                                        <div class="archive-attachments-grid">
                                            <c:forEach items="${attachAnnounce}" var="att">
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

                        </div>

                    </c:if>

                </c:forEach>


                <div class="student-empty-state" id="announcementsEmpty">

                    <div class="student-empty-icon">
                        <i class="bi bi-chat-square-text"></i>
                    </div>

                    <h3>No announcements</h3>

                    <p>
                        There are no announcements in this archived classroom.
                    </p>

                </div>

            </div>

        </div>


        <!-- ========================================= -->
        <!-- CLASSWORKS TAB                             -->
        <!-- ========================================= -->

        <div class="student-tab-panel" id="classworksPanel" role="tabpanel">

            <div class="student-panel-header">
                <div>
                    <h2>Classworks</h2>
                    <p>Archived assignments, instructions, and attachments.</p>
                </div>
            </div>


            <!-- Upcoming assignments -->
            <section class="student-assignment-group">

                <div class="student-assignment-group-heading">

                    <div class="student-assignment-group-icon upcoming-icon">
                        <i class="bi bi-calendar-check"></i>
                    </div>

                    <div>
                        <h3>Upcoming assignments</h3>
                        <p>Assignments with due dates on or after archiving</p>
                    </div>

                    <span class="student-group-count" id="upcomingCount">0</span>

                </div>


                <div class="student-assignments-list" id="upcomingAssignmentsList">

                    <div class="student-empty-state" id="upcomingAssignmentsEmpty">

                        <div class="student-empty-icon">
                            <i class="bi bi-calendar-check"></i>
                        </div>

                        <h3>No upcoming assignments</h3>

                        <p>There are no assignments in this group.</p>

                    </div>

                </div>

            </section>


            <!-- Past assignments -->
            <section class="student-assignment-group past-assignment-group">

                <div class="student-assignment-group-heading">

                    <div class="student-assignment-group-icon past-icon">
                        <i class="bi bi-calendar-x"></i>
                    </div>

                    <div>
                        <h3>Past assignments</h3>
                        <p>Assignments whose due dates had passed</p>
                    </div>

                    <span class="student-group-count" id="pastCount">0</span>

                </div>


                <div class="student-assignments-list" id="pastAssignmentsList">

                    <div class="student-empty-state" id="pastAssignmentsEmpty">

                        <div class="student-empty-icon">
                            <i class="bi bi-calendar2-check"></i>
                        </div>

                        <h3>No past assignments</h3>

                        <p>There are no assignments in this group.</p>

                    </div>

                </div>

            </section>


            <!-- Source pool categorized into Upcoming / Past by due date -->
            <div id="studentAssignmentSourcePool" style="display: none;">

                <c:forEach items="${assignments}" var="assignment">

                    <c:if test="${assignment.isDeleted ne true}">

                        <div
                            class="student-assignment-card archive-readonly-card"
                            data-due-date="${assignment.dueDate}"
                            data-created-at="${assignment.createdAt}">

                            <div class="student-assignment-main">

                                <!-- Assignment creator profile picture -->
                                <div class="student-assignment-avatar">

                                    <span class="student-assignment-avatar-fallback">
                                        <c:if test="${not empty assignment.username}">
                                            <c:out value="${fn:toUpperCase(fn:substring(assignment.username, 0, 1))}" />
                                        </c:if>
                                    </span>

                                    <c:if test="${not empty assignment.profileImgPath}">

                                        <c:choose>
                                            <c:when test="${fn:startsWith(assignment.profileImgPath, '/uploaded_images/')}">
                                                <c:url var="assignmentCreatorImageUrl" value="${assignment.profileImgPath}" />
                                            </c:when>

                                            <c:when test="${fn:startsWith(assignment.profileImgPath, 'uploaded_images/')}">
                                                <c:url var="assignmentCreatorImageUrl" value="/${assignment.profileImgPath}" />
                                            </c:when>

                                            <c:otherwise>
                                                <c:url var="assignmentCreatorImageUrl" value="/uploaded_images/${assignment.profileImgPath}" />
                                            </c:otherwise>
                                        </c:choose>

                                        <img
                                            src="<c:out value='${assignmentCreatorImageUrl}' />"
                                            alt="Profile picture of ${fn:escapeXml(assignment.username)}"
                                            loading="lazy"
                                            onerror="this.style.display='none';" />

                                    </c:if>

                                </div>

                                <div class="student-assignment-content">

                                    <div class="student-assignment-heading">
                                        <span class="student-assignment-username">
                                            <c:out value="${assignment.username}" />
                                        </span>

                                        <span class="student-assignment-assigned">
                                            Assigned :
                                        </span>

                                        <span class="student-assignment-title">
                                            <c:out value="${assignment.title}" />
                                        </span>
                                    </div>

                                    <div class="student-assignment-meta">

                                        <span class="student-assignment-due">
                                            <i class="bi bi-calendar-event"></i>
                                            Due <span class="assignment-due-formatted">
                                                <c:out value="${assignment.dueDate}" />
                                            </span>
                                        </span>

                                        <span class="student-assignment-posted">
                                            <i class="bi bi-clock"></i>
                                            Posted <span class="assignment-created-formatted">
                                                <c:out value="${assignment.createdAt}" />
                                            </span>
                                        </span>

                                        <c:if test="${not empty assignment.maxScore}">
                                            <span>
                                                <i class="bi bi-award"></i>
                                                <c:out value="${assignment.maxScore}" /> pts
                                            </span>
                                        </c:if>

                                    </div>

                                    <c:if test="${not empty assignment.description}">
                                        <div class="archive-item-body">
                                            <c:out value="${assignment.description}" />
                                        </div>
                                    </c:if>

                                    <c:set var="hasAssignAttach" value="false" />
                                    <c:forEach items="${attachAssign}" var="att">
                                        <c:if test="${att.assignmentId eq assignment.assignmentId}">
                                            <c:set var="hasAssignAttach" value="true" />
                                        </c:if>
                                    </c:forEach>

                                    <c:if test="${hasAssignAttach}">
                                        <div class="archive-attachments-grid">
                                            <c:forEach items="${attachAssign}" var="att">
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

                        </div>

                    </c:if>

                </c:forEach>

            </div>

        </div>


        <!-- ========================================= -->
        <!-- PEOPLE TAB                                 -->
        <!-- ========================================= -->

        <div class="student-tab-panel" id="peoplePanel" role="tabpanel">

            <div class="student-panel-header">
                <div>
                    <h2>People</h2>
                    <p>Teachers and students in this archived classroom.</p>
                </div>
            </div>


            <!-- Teachers -->
            <section class="student-people-group">

                <div class="student-people-group-heading">
                    <div class="student-people-heading-icon teacher-heading-icon">
                        <i class="bi bi-person-workspace"></i>
                    </div>

                    <div>
                        <h3>Teachers</h3>
                        <p>Classroom teachers and owners</p>
                    </div>

                    <span class="student-group-count" id="teacherCount">0</span>
                </div>


                <div class="student-people-list" id="teachersList">

                    <c:forEach items="${users}" var="person">

                        <c:if test="${person.role eq 'TEACHER' or person.role eq 'OWNER'}">

                            <div class="student-person-card archive-readonly-card">

                                <!-- Teacher avatar -->
                                <div class="student-person-avatar">

                                    <span class="student-person-avatar-fallback">
                                        <c:if test="${not empty person.username}">
                                            <c:out value="${fn:toUpperCase(fn:substring(person.username, 0, 1))}" />
                                        </c:if>
                                    </span>

                                    <c:if test="${not empty person.profileImgPath}">

                                        <c:choose>
                                            <c:when test="${fn:startsWith(person.profileImgPath, '/uploaded_images/')}">
                                                <c:url var="personImageUrl" value="${person.profileImgPath}" />
                                            </c:when>

                                            <c:otherwise>
                                                <c:url var="personImageUrl" value="/uploaded_images/${person.profileImgPath}" />
                                            </c:otherwise>
                                        </c:choose>

                                        <img
                                            src="<c:out value='${personImageUrl}' />"
                                            alt="Profile picture"
                                            loading="lazy"
                                            onerror="this.style.display='none';" />

                                    </c:if>

                                </div>


                                <div class="student-person-info">
                                    <span class="student-person-name">
                                        <c:out value="${person.username}" />
                                    </span>

                                    <span class="student-person-role">
                                        <c:choose>
                                            <c:when test="${person.role eq 'OWNER'}">
                                                Classroom owner
                                            </c:when>
                                            <c:otherwise>
                                                Teacher
                                            </c:otherwise>
                                        </c:choose>
                                    </span>
                                </div>

                            </div>

                        </c:if>

                    </c:forEach>


                    <div class="student-people-empty" id="teachersEmpty">
                        No teachers found.
                    </div>

                </div>

            </section>


            <!-- Students -->
            <section class="student-people-group">

                <div class="student-people-group-heading">
                    <div class="student-people-heading-icon student-heading-icon">
                        <i class="bi bi-people"></i>
                    </div>

                    <div>
                        <h3>Students</h3>
                        <p>Students enrolled in this classroom</p>
                    </div>

                    <div class="student-people-heading-right">
                        <div class="student-sort-controls" role="group" aria-label="Sort students">
                            <c:if test="${marksEnabledByVisibility}">
                                <button type="button"
                                        class="student-sort-btn"
                                        id="sortByMarksBtn"
                                        data-sort-group="marks"
                                        title="Sort by marks">
                                    <i class="bi bi-percent"></i>
                                    <span id="sortMarksLabel">Marks</span>
                                    <i class="bi bi-arrow-down-short" id="sortMarksIcon"></i>
                                </button>
                            </c:if>

                            <button type="button"
                                    class="student-sort-btn active"
                                    id="sortByAlphaBtn"
                                    data-sort-group="alpha"
                                    title="Sort alphabetically">
                                <i class="bi bi-sort-alpha-down" id="sortAlphaIcon"></i>
                                <span id="sortAlphaLabel">A–Z</span>
                            </button>
                        </div>

                        <span class="student-group-count" id="studentCount">0</span>
                    </div>
                </div>


                <div class="student-people-list" id="studentsList"
                     data-marks-enabled="<c:out value='${marksEnabledByVisibility}' />">

                    <c:forEach items="${users}" var="person">

                        <c:if test="${person.role eq 'STUDENT'}">

                            <c:set var="studentScore" value="${null}" />
                            <c:if test="${marksEnabledByVisibility and not empty scores}">
                                <c:forEach var="score" items="${scores}">
                                    <c:if test="${score.membershipId eq person.membershipId}">
                                        <c:set var="studentScore" value="${score}" />
                                    </c:if>
                                </c:forEach>
                            </c:if>

                            <c:set var="scoreClassName"
                                   value="${empty studentScore ? '' : studentScore['class'].simpleName}" />
                            <c:set var="isFullScoreModel"
                                   value="${scoreClassName eq 'ScoresModel'}" />
                            <c:set var="isTotalOnlyModel"
                                   value="${scoreClassName eq 'TotalScoresOnlyModel'}" />
                            <c:set var="isPercentageOnlyModel"
                                   value="${scoreClassName eq 'PercentageOnlyModel'}" />

                            <c:set var="hasTotal" value="false" />
                            <c:set var="scoreTotalMarks" value="" />
                            <c:set var="scoreTotalMax" value="" />
                            <c:if test="${isFullScoreModel or isTotalOnlyModel}">
                                <c:if test="${not empty studentScore.totalMarks and not empty studentScore.totalMaxScore}">
                                    <c:set var="hasTotal" value="true" />
                                    <c:set var="scoreTotalMarks" value="${studentScore.totalMarks}" />
                                    <c:set var="scoreTotalMax" value="${studentScore.totalMaxScore}" />
                                </c:if>
                            </c:if>

                            <c:set var="hasPct" value="false" />
                            <c:set var="scorePct" value="" />
                            <c:if test="${isFullScoreModel or isPercentageOnlyModel}">
                                <c:if test="${not empty studentScore.markPercentage}">
                                    <c:set var="hasPct" value="true" />
                                    <c:set var="scorePct" value="${studentScore.markPercentage}" />
                                </c:if>
                            </c:if>

                            <c:set var="hasSortValue" value="false" />
                            <c:set var="sortMetricValue" value="" />

                            <c:choose>
                                <c:when test="${showAllScores and hasPct}">
                                    <c:set var="hasSortValue" value="true" />
                                    <c:set var="sortMetricValue" value="${scorePct}" />
                                </c:when>
                                <c:when test="${showTotalOnly}">
                                    <c:choose>
                                        <c:when test="${hasPct}">
                                            <c:set var="hasSortValue" value="true" />
                                            <c:set var="sortMetricValue" value="${scorePct}" />
                                        </c:when>
                                        <c:when test="${hasTotal and scoreTotalMax > 0}">
                                            <c:set var="hasSortValue" value="true" />
                                            <c:set var="sortMetricValue" value="${(scoreTotalMarks * 100.0) / scoreTotalMax}" />
                                        </c:when>
                                        <c:when test="${(isFullScoreModel or isTotalOnlyModel) and not empty studentScore.totalMarks}">
                                            <c:set var="hasSortValue" value="true" />
                                            <c:set var="sortMetricValue" value="${studentScore.totalMarks}" />
                                        </c:when>
                                    </c:choose>
                                </c:when>
                                <c:when test="${showPercentageOnly}">
                                    <c:choose>
                                        <c:when test="${hasPct}">
                                            <c:set var="hasSortValue" value="true" />
                                            <c:set var="sortMetricValue" value="${scorePct}" />
                                        </c:when>
                                        <c:when test="${hasTotal and scoreTotalMax > 0}">
                                            <c:set var="hasSortValue" value="true" />
                                            <c:set var="sortMetricValue" value="${(scoreTotalMarks * 100.0) / scoreTotalMax}" />
                                        </c:when>
                                    </c:choose>
                                </c:when>
                            </c:choose>

                            <div class="student-person-card archive-readonly-card"
                                 data-username="<c:out value='${person.username}' />"
                                 data-has-mark="<c:out value='${hasSortValue}' />"
                                 data-mark-value="<c:if test='${hasSortValue}'><c:out value='${sortMetricValue}' /></c:if>">

                                <!-- Student avatar -->
                                <div class="student-person-avatar">

                                    <span class="student-person-avatar-fallback">
                                        <c:if test="${not empty person.username}">
                                            <c:out value="${fn:toUpperCase(fn:substring(person.username, 0, 1))}" />
                                        </c:if>
                                    </span>

                                    <c:if test="${not empty person.profileImgPath}">

                                        <c:choose>
                                            <c:when test="${fn:startsWith(person.profileImgPath, '/uploaded_images/')}">
                                                <c:url var="personImageUrl" value="${person.profileImgPath}" />
                                            </c:when>

                                            <c:otherwise>
                                                <c:url var="personImageUrl" value="/uploaded_images/${person.profileImgPath}" />
                                            </c:otherwise>
                                        </c:choose>

                                        <img
                                            src="<c:out value='${personImageUrl}' />"
                                            alt="Profile picture"
                                            loading="lazy"
                                            onerror="this.style.display='none';" />

                                    </c:if>

                                </div>


                                <div class="student-person-info">
                                    <span class="student-person-name">
                                        <c:out value="${person.username}" />
                                    </span>

                                    <span class="student-person-role">Student</span>
                                </div>

                                <c:if test="${marksEnabledByVisibility}">
                                    <div class="student-person-marks">
                                        <c:if test="${showAllScores or showTotalOnly}">
                                            <c:choose>
                                                <c:when test="${hasTotal}">
                                                    <div class="student-marks-total">
                                                        <fmt:formatNumber value="${scoreTotalMarks}"
                                                                          maxFractionDigits="2"
                                                                          groupingUsed="false" />
                                                        /
                                                        <fmt:formatNumber value="${scoreTotalMax}"
                                                                          maxFractionDigits="2"
                                                                          groupingUsed="false" />
                                                    </div>
                                                </c:when>
                                                <c:otherwise>
                                                    <div class="student-marks-total">— / —</div>
                                                </c:otherwise>
                                            </c:choose>
                                        </c:if>

                                        <c:if test="${showAllScores or showPercentageOnly}">
                                            <c:choose>
                                                <c:when test="${hasPct}">
                                                    <div class="student-marks-percentage">
                                                        <fmt:formatNumber value="${scorePct}"
                                                                          maxFractionDigits="2"
                                                                          groupingUsed="false" />%
                                                    </div>
                                                </c:when>
                                                <c:otherwise>
                                                    <div class="student-marks-percentage">—</div>
                                                </c:otherwise>
                                            </c:choose>
                                        </c:if>
                                    </div>
                                </c:if>

                            </div>

                        </c:if>

                    </c:forEach>


                    <div class="student-people-empty" id="studentsEmpty">
                        No students found.
                    </div>

                </div>

            </section>

        </div>

    </section>

</div>


<style>

/* ========================================= */
/* MAIN PAGE                                  */
/* ========================================= */

.student-classroom-page {
    width: 100%;
    max-width: 1200px;
    margin: 0 auto;
    padding-bottom: 30px;
    color: var(--text-main);
}


/* ========================================= */
/* CLASSROOM BANNER                           */
/* ========================================= */

.student-classroom-banner {
    position: relative;
    display: flex;
    align-items: flex-end;
    width: 100%;
    min-height: 230px;
    overflow: hidden;
    border: 1px solid var(--border);
    border-radius: 16px;
    background: linear-gradient(135deg, #34445d, #20283a);
}

.student-classroom-banner-image {
    position: absolute;
    inset: 0;
    width: 100%;
    height: 100%;
    object-fit: cover;
}

.student-classroom-banner-overlay {
    position: absolute;
    inset: 0;
    background: linear-gradient(
        90deg,
        rgba(15, 20, 30, 0.88) 0%,
        rgba(15, 20, 30, 0.60) 55%,
        rgba(15, 20, 30, 0.18) 100%
    );
}

.student-classroom-banner-content {
    position: relative;
    z-index: 1;
    width: 100%;
    padding: 28px 32px;
    padding-right: 220px;
    color: #fff;
}

.archive-readonly-badge {
    position: absolute;
    top: 20px;
    right: 22px;
    z-index: 2;
    display: inline-flex;
    align-items: center;
    gap: 7px;
    min-height: 36px;
    padding: 8px 13px;
    border: 1px solid rgba(255, 255, 255, 0.34);
    border-radius: 20px;
    background: rgba(20, 28, 42, 0.72);
    color: #fff;
    font-size: 0.78rem;
    font-weight: 650;
    backdrop-filter: blur(8px);
}

.student-classroom-banner-subject {
    display: inline-flex;
    align-items: center;
    margin-bottom: 10px;
    padding: 5px 11px;
    border: 1px solid rgba(255, 255, 255, 0.3);
    border-radius: 20px;
    background: rgba(255, 255, 255, 0.12);
    color: #fff;
    font-size: 0.75rem;
    font-weight: 650;
    letter-spacing: 0.04em;
    text-transform: uppercase;
}

.student-classroom-name {
    margin: 0;
    color: #fff;
    font-size: clamp(1.7rem, 4vw, 2.5rem);
    font-weight: 750;
    letter-spacing: -0.04em;
    overflow-wrap: anywhere;
}

.student-classroom-description {
    max-width: 700px;
    margin: 10px 0 0;
    color: rgba(255, 255, 255, 0.86);
    font-size: 0.9rem;
    line-height: 1.6;
    overflow-wrap: anywhere;
}


/* ========================================= */
/* SECTION HEADINGS                           */
/* ========================================= */

.student-group-count {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    min-width: 27px;
    height: 27px;
    padding: 0 8px;
    border-radius: 20px;
    background: var(--surface-soft);
    color: var(--text-main);
    font-size: 0.75rem;
    font-weight: 700;
}

.student-people-heading-right {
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
    height: 27px;
    padding: 0 10px;
    border: 1px solid var(--border);
    border-radius: 20px;
    background: var(--surface);
    color: var(--text-muted);
    font-family: inherit;
    font-size: 0.74rem;
    font-weight: 650;
    cursor: pointer;
    white-space: nowrap;
    transition: border-color 0.15s, background 0.15s, color 0.15s;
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
    opacity: 0.42;
    cursor: not-allowed;
    pointer-events: none;
}


/* ========================================= */
/* TABS                                       */
/* ========================================= */

.student-classroom-content {
    margin-top: 28px;
}

.student-classroom-tabs {
    display: flex;
    align-items: center;
    gap: 7px;
    overflow-x: auto;
    border-bottom: 1px solid var(--border);
}

.student-tab {
    position: relative;
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 9px;
    min-width: 110px;
    padding: 13px 17px;
    border: 0;
    background: transparent;
    color: var(--text-muted);
    font-family: inherit;
    font-size: 0.88rem;
    font-weight: 650;
    white-space: nowrap;
    cursor: pointer;
    transition: color 0.2s;
}

.student-tab:hover {
    color: var(--text-main);
}

.student-tab.active {
    color: var(--text-main);
}

.student-tab.active::after {
    position: absolute;
    right: 12px;
    bottom: -1px;
    left: 12px;
    height: 3px;
    border-radius: 3px 3px 0 0;
    background: var(--accent);
    content: "";
}

.student-tab i {
    font-size: 1rem;
}

.student-tab-panel {
    display: none;
    padding-top: 24px;
}

.student-tab-panel.active {
    display: block;
}


/* ========================================= */
/* PANEL HEADERS                              */
/* ========================================= */

.student-panel-header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 16px;
    margin-bottom: 20px;
}

.student-panel-header h2 {
    margin: 0;
    color: var(--text-main);
    font-size: 1.15rem;
    font-weight: 750;
}

.student-panel-header p {
    margin: 5px 0 0;
    color: var(--text-muted);
    font-size: 0.82rem;
}


/* ========================================= */
/* ANNOUNCEMENTS & ASSIGNMENTS (READ-ONLY)    */
/* ========================================= */

.student-announcements-list,
.student-assignments-list {
    display: flex;
    flex-direction: column;
    gap: 12px;
}

.student-announcement-card,
.student-assignment-card {
    position: relative;
    display: flex;
    align-items: flex-start;
    min-width: 0;
    border: 1px solid var(--border);
    border-radius: 12px;
    background: var(--surface);
}

.archive-readonly-card {
    cursor: default;
}

.student-announcement-main,
.student-assignment-main {
    display: flex;
    flex: 1;
    align-items: flex-start;
    gap: 14px;
    min-width: 0;
    padding: 16px 18px;
    color: var(--text-main);
}

/* Profile avatars */
.student-announcement-avatar,
.student-assignment-avatar {
    position: relative;
    display: flex;
    flex-shrink: 0;
    align-items: center;
    justify-content: center;
    width: 43px;
    height: 43px;
    overflow: hidden;
    border: 1px solid var(--border);
    border-radius: 50%;
    background: var(--surface-soft);
    color: var(--accent);
    font-size: 1rem;
    font-weight: 750;
}

.student-announcement-avatar-fallback,
.student-assignment-avatar-fallback {
    display: flex;
    align-items: center;
    justify-content: center;
    width: 100%;
    height: 100%;
}

.student-announcement-avatar img,
.student-assignment-avatar img {
    position: absolute;
    inset: 0;
    z-index: 1;
    display: block;
    width: 100%;
    height: 100%;
    border-radius: 50%;
    object-fit: cover;
}

.student-announcement-content,
.student-assignment-content {
    display: flex;
    flex: 1;
    flex-direction: column;
    min-width: 0;
    gap: 8px;
}

.student-announcement-heading,
.student-assignment-heading {
    display: flex;
    flex-wrap: wrap;
    align-items: baseline;
    gap: 5px;
    min-width: 0;
    font-size: 0.9rem;
    line-height: 1.5;
}

.student-announcement-username,
.student-assignment-username {
    color: var(--text-main);
    font-weight: 750;
}

.student-announcement-announced,
.student-assignment-assigned {
    color: var(--text-muted);
    font-weight: 500;
}

.student-announcement-title,
.student-assignment-title {
    color: var(--text-main);
    font-weight: 700;
    overflow-wrap: anywhere;
}

.student-announcement-meta,
.student-assignment-meta {
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    gap: 14px;
    color: var(--text-muted);
    font-size: 0.74rem;
}

.student-announcement-meta > span,
.student-assignment-meta > span {
    display: inline-flex;
    align-items: center;
    gap: 5px;
}

.student-assignment-meta .student-assignment-due {
    color: var(--text-main);
    font-size: 0.8rem;
    font-weight: 600;
}

.student-edited-label {
    color: var(--text-muted);
}

.archive-item-body {
    margin-top: 4px;
    padding: 12px 14px;
    border: 1px solid var(--border);
    border-radius: 10px;
    background: var(--page-bg);
    color: var(--text-main);
    font-size: 0.84rem;
    line-height: 1.65;
    white-space: pre-wrap;
    overflow-wrap: anywhere;
}

.archive-attachments-grid {
    display: grid;
    grid-template-columns: repeat(2, minmax(0, 1fr));
    gap: 8px;
    margin-top: 4px;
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
    font-size: 0.79rem;
    text-decoration: none;
    transition: border-color 0.15s, background 0.15s;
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
    font-size: 0.85rem;
    flex-shrink: 0;
}


/* ========================================= */
/* ASSIGNMENTS                                */
/* ========================================= */

.student-assignment-group {
    margin-top: 24px;
}

.student-assignment-group:first-of-type {
    margin-top: 0;
}

.past-assignment-group {
    padding-top: 22px;
    border-top: 1px solid var(--border);
}

.student-assignment-group-heading,
.student-people-group-heading {
    display: flex;
    align-items: center;
    gap: 12px;
    margin-bottom: 13px;
}

.student-assignment-group-heading > div:nth-child(2),
.student-people-group-heading > div:nth-child(2) {
    flex: 1;
    min-width: 0;
}

.student-assignment-group-heading h3,
.student-people-group-heading h3 {
    margin: 0;
    color: var(--text-main);
    font-size: 0.96rem;
    font-weight: 750;
}

.student-assignment-group-heading p,
.student-people-group-heading p {
    margin: 4px 0 0;
    color: var(--text-muted);
    font-size: 0.77rem;
}

.student-assignment-group-icon,
.student-people-heading-icon {
    display: flex;
    flex-shrink: 0;
    align-items: center;
    justify-content: center;
    width: 39px;
    height: 39px;
    border-radius: 11px;
    background: var(--surface-soft);
    color: var(--accent);
    font-size: 1rem;
}

.past-icon {
    color: var(--text-muted);
}

.student-assignment-card {
    min-height: 75px;
}

.student-assignment-meta {
    gap: 15px;
}


/* ========================================= */
/* PEOPLE                                     */
/* ========================================= */

.student-people-group {
    margin-top: 25px;
}

.student-people-group:first-of-type {
    margin-top: 0;
}

.student-people-group + .student-people-group {
    padding-top: 23px;
    border-top: 1px solid var(--border);
}

.student-people-list {
    display: flex;
    flex-direction: column;
    gap: 8px;
}

.student-person-card {
    display: flex;
    align-items: center;
    gap: 13px;
    min-height: 76px;
    padding: 11px 14px;
    border: 1px solid var(--border);
    border-radius: 11px;
    background: var(--surface);
}

.student-person-avatar {
    position: relative;
    display: flex;
    flex-shrink: 0;
    align-items: center;
    justify-content: center;
    width: 45px;
    height: 45px;
    overflow: hidden;
    border: 1px solid var(--border);
    border-radius: 50%;
    background: var(--surface-soft);
    color: var(--text-main);
    font-size: 1.05rem;
    font-weight: 750;
}

.student-person-avatar-fallback {
    display: flex;
    align-items: center;
    justify-content: center;
    width: 100%;
    height: 100%;
}

.student-person-avatar img {
    position: absolute;
    inset: 0;
    z-index: 1;
    display: block;
    width: 100%;
    height: 100%;
    border-radius: 50%;
    object-fit: cover;
}

.student-person-info {
    display: flex;
    flex: 1;
    flex-direction: column;
    min-width: 0;
    gap: 4px;
}

.student-person-name {
    overflow: hidden;
    color: var(--text-main);
    font-size: 0.88rem;
    font-weight: 700;
    text-overflow: ellipsis;
    white-space: nowrap;
}

.student-person-role {
    color: var(--text-muted);
    font-size: 0.75rem;
}

.student-person-marks {
    min-width: 82px;
    margin-left: auto;
    display: flex;
    flex-direction: column;
    align-items: flex-end;
    gap: 3px;
    text-align: right;
}

.student-marks-total {
    color: var(--text-main);
    font-size: 0.86rem;
    font-weight: 700;
    font-variant-numeric: tabular-nums;
}

.student-marks-percentage {
    color: var(--text-muted);
    font-size: 0.75rem;
    font-weight: 600;
    font-variant-numeric: tabular-nums;
}

.teacher-heading-icon {
    color: #7ba8e8;
}

.student-heading-icon {
    color: var(--accent);
}

.student-people-empty {
    display: none;
    padding: 15px 0;
    color: var(--text-muted);
    font-size: 0.82rem;
}


/* ========================================= */
/* EMPTY STATES                               */
/* ========================================= */

.student-empty-state {
    display: none;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    padding: 42px 20px;
    border: 1px dashed var(--border);
    border-radius: 12px;
    background: var(--surface);
    text-align: center;
}

.student-empty-icon {
    display: flex;
    align-items: center;
    justify-content: center;
    width: 53px;
    height: 53px;
    margin-bottom: 13px;
    border-radius: 15px;
    background: var(--surface-soft);
    color: var(--accent);
    font-size: 1.4rem;
}

.student-empty-state h3 {
    margin: 0;
    color: var(--text-main);
    font-size: 0.94rem;
    font-weight: 700;
}

.student-empty-state p {
    margin: 6px 0 0;
    color: var(--text-muted);
    font-size: 0.8rem;
}


/* ========================================= */
/* RESPONSIVE                                 */
/* ========================================= */

@media (max-width: 700px) {

    .student-classroom-banner {
        min-height: 195px;
        border-radius: 12px;
    }

    .student-classroom-banner-content {
        padding: 22px;
        padding-right: 22px;
        padding-top: 70px;
    }

    .archive-readonly-badge {
        top: 14px;
        right: 14px;
        min-height: 32px;
        padding: 6px 11px;
        font-size: 0.72rem;
    }

    .student-classroom-name {
        font-size: 1.7rem;
    }

    .archive-attachments-grid {
        grid-template-columns: 1fr;
    }

    .student-panel-header {
        align-items: flex-start;
    }

    .student-announcement-main,
    .student-assignment-main {
        gap: 10px;
        padding: 13px 11px;
    }

    .student-announcement-avatar,
    .student-assignment-avatar {
        width: 37px;
        height: 37px;
    }

    .student-person-marks {
        min-width: 66px;
    }

}

@media (max-width: 480px) {

    .student-classroom-banner {
        min-height: 175px;
    }

    .student-classroom-banner-content {
        padding: 18px;
        padding-top: 65px;
    }

    .student-classroom-name {
        font-size: 1.45rem;
    }

    .student-classroom-description {
        font-size: 0.8rem;
    }

    .student-panel-header {
        flex-direction: column;
    }

    .student-announcement-heading,
    .student-assignment-heading {
        font-size: 0.8rem;
    }

    .student-announcement-meta,
    .student-assignment-meta {
        flex-direction: column;
        align-items: flex-start;
        gap: 5px;
    }

    .student-assignment-meta .student-assignment-due {
        font-size: 0.78rem;
    }

    .student-tab {
        min-width: 95px;
        padding: 12px 10px;
        font-size: 0.8rem;
    }

    .student-sort-btn {
        padding: 0 8px;
        font-size: 0.7rem;
    }

    .student-person-name {
        max-width: 125px;
    }

    .student-marks-total {
        font-size: 0.78rem;
    }

}

</style>


<script>
document.addEventListener("DOMContentLoaded", function () {

    /* ========================================= */
    /* TAB SWITCHING                              */
    /* ========================================= */

    const tabButtons = document.querySelectorAll(".student-tab");

    const tabPanels = {
        stream: document.getElementById("streamPanel"),
        classworks: document.getElementById("classworksPanel"),
        people: document.getElementById("peoplePanel")
    };

    tabButtons.forEach(function (button) {

        button.addEventListener("click", function () {

            const selectedTab = button.dataset.tab;

            tabButtons.forEach(function (tab) {
                const isActive = tab === button;

                tab.classList.toggle("active", isActive);
                tab.setAttribute("aria-selected", isActive ? "true" : "false");
            });

            Object.keys(tabPanels).forEach(function (key) {
                tabPanels[key].classList.toggle(
                    "active",
                    key === selectedTab
                );
            });

        });

    });


    /* ========================================= */
    /* DATE FORMATTING                            */
    /* ========================================= */

    function parseDate(value) {

        if (!value) {
            return null;
        }

        const localDateTimeMatch = value.match(
            /^(\d{4})-(\d{2})-(\d{2})T(\d{2}):(\d{2})(?::(\d{2}))?$/
        );

        if (localDateTimeMatch) {
            return new Date(
                Number(localDateTimeMatch[1]),
                Number(localDateTimeMatch[2]) - 1,
                Number(localDateTimeMatch[3]),
                Number(localDateTimeMatch[4]),
                Number(localDateTimeMatch[5]),
                Number(localDateTimeMatch[6] || 0)
            );
        }

        const dateOnlyMatch = value.match(
            /^(\d{4})-(\d{2})-(\d{2})$/
        );

        if (dateOnlyMatch) {
            return new Date(
                Number(dateOnlyMatch[1]),
                Number(dateOnlyMatch[2]) - 1,
                Number(dateOnlyMatch[3])
            );
        }

        const date = new Date(value);

        if (Number.isNaN(date.getTime())) {
            return null;
        }

        return date;
    }

    function formatDate(value, includeTime) {

        const date = parseDate(value);

        if (!date) {
            return value || "";
        }

        const options = {
            year: "numeric",
            month: "short",
            day: "numeric"
        };

        if (includeTime) {
            options.hour = "2-digit";
            options.minute = "2-digit";
        }

        return new Intl.DateTimeFormat(undefined, options).format(date);
    }


    document.querySelectorAll(".created-date-formatted").forEach(function (element) {
        element.textContent = formatDate(element.textContent.trim(), true);
    });

    document.querySelectorAll(".edited-date-formatted").forEach(function (element) {
        element.textContent = formatDate(element.textContent.trim(), true);
    });

    document.querySelectorAll(".assignment-created-formatted").forEach(function (element) {
        element.textContent = formatDate(element.textContent.trim(), true);
    });

    document.querySelectorAll(".assignment-due-formatted").forEach(function (element) {
        element.textContent = formatDate(element.textContent.trim(), false);
    });


    /* ========================================= */
    /* ANNOUNCEMENT ORDERING                      */
    /* Latest created announcement first         */
    /* ========================================= */

    const announcementsList = document.getElementById("announcementsList");

    const announcementCards = Array.from(
        announcementsList.querySelectorAll(".student-announcement-card")
    );

    announcementCards.sort(function (a, b) {

        const dateA = parseDate(a.dataset.createdAt);
        const dateB = parseDate(b.dataset.createdAt);

        return (dateB ? dateB.getTime() : 0) -
               (dateA ? dateA.getTime() : 0);

    });

    announcementCards.forEach(function (card) {
        announcementsList.insertBefore(
            card,
            document.getElementById("announcementsEmpty")
        );
    });

    if (announcementCards.length > 0) {
        document.getElementById("announcementsEmpty").style.display = "none";
    } else {
        document.getElementById("announcementsEmpty").style.display = "flex";
    }


    /* ========================================= */
    /* ASSIGNMENT GROUPING AND ORDERING          */
    /* ========================================= */

    const today = new Date();
    today.setHours(0, 0, 0, 0);

    const upcomingList = document.getElementById("upcomingAssignmentsList");
    const pastList = document.getElementById("pastAssignmentsList");
    const upcomingEmpty = document.getElementById("upcomingAssignmentsEmpty");
    const pastEmpty = document.getElementById("pastAssignmentsEmpty");
    const assignmentSourcePool = document.getElementById("studentAssignmentSourcePool");

    const upcomingCards = [];
    const pastCards = [];

    const allAssignmentCards = Array.from(
        assignmentSourcePool ? assignmentSourcePool.querySelectorAll(".student-assignment-card") : []
    );

    allAssignmentCards.forEach(function (card) {

        const dueDate = parseDate(card.dataset.dueDate);

        if (!dueDate) {
            card.remove();
            return;
        }

        dueDate.setHours(0, 0, 0, 0);

        if (dueDate >= today) {
            upcomingCards.push(card);
        } else {
            pastCards.push(card);
        }

    });

    /* Upcoming: earliest due date first */
    upcomingCards.sort(function (a, b) {

        const dateA = parseDate(a.dataset.dueDate);
        const dateB = parseDate(b.dataset.dueDate);

        return (dateA ? dateA.getTime() : 0) -
               (dateB ? dateB.getTime() : 0);

    });

    /* Past: latest due date first */
    pastCards.sort(function (a, b) {

        const dateA = parseDate(a.dataset.dueDate);
        const dateB = parseDate(b.dataset.dueDate);

        return (dateB ? dateB.getTime() : 0) -
               (dateA ? dateA.getTime() : 0);

    });

    upcomingCards.forEach(function (card) {
        upcomingList.insertBefore(card, upcomingEmpty);
        card.style.display = "flex";
    });

    pastCards.forEach(function (card) {
        pastList.insertBefore(card, pastEmpty);
        card.style.display = "flex";
    });

    if (assignmentSourcePool) {
        assignmentSourcePool.remove();
    }

    document.getElementById("upcomingCount").textContent = upcomingCards.length;
    document.getElementById("pastCount").textContent = pastCards.length;

    upcomingEmpty.style.display = upcomingCards.length === 0 ? "flex" : "none";
    pastEmpty.style.display = pastCards.length === 0 ? "flex" : "none";


    /* ========================================= */
    /* PEOPLE COUNTS & STUDENT SORTING            */
    /* ========================================= */

    const teacherCards = document.querySelectorAll(
        "#teachersList .student-person-card"
    );

    const studentsList = document.getElementById("studentsList");
    const studentCards = Array.from(
        studentsList ? studentsList.querySelectorAll(".student-person-card") : []
    );

    document.getElementById("teacherCount").textContent =
        teacherCards.length;

    document.getElementById("studentCount").textContent =
        studentCards.length;

    document.getElementById("teachersEmpty").style.display =
        teacherCards.length === 0 ? "block" : "none";

    document.getElementById("studentsEmpty").style.display =
        studentCards.length === 0 ? "block" : "none";

    const marksEnabledByVisibility = studentsList
        ? studentsList.dataset.marksEnabled === "true"
        : false;

    const sortByMarksBtn = document.getElementById("sortByMarksBtn");
    const sortByAlphaBtn = document.getElementById("sortByAlphaBtn");
    const sortMarksLabel = document.getElementById("sortMarksLabel");
    const sortMarksIcon = document.getElementById("sortMarksIcon");
    const sortAlphaLabel = document.getElementById("sortAlphaLabel");
    const sortAlphaIcon = document.getElementById("sortAlphaIcon");

    const studentDataList = studentCards.map(function (card) {
        const username = (card.dataset.username || "").trim();
        const hasMarkAttr = card.dataset.hasMark === "true";
        const rawMark = card.dataset.markValue;
        const parsedMark = rawMark !== undefined && rawMark !== "" ? Number(rawMark) : NaN;
        const hasValidMark = marksEnabledByVisibility && hasMarkAttr && Number.isFinite(parsedMark);

        return {
            card: card,
            username: username,
            hasMark: hasValidMark,
            markValue: hasValidMark ? parsedMark : null
        };
    });

    const anyStudentHasMark = marksEnabledByVisibility && studentDataList.some(function (item) {
        return item.hasMark;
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

    function updateStudentSortUI() {
        if (sortByMarksBtn) {
            if (!anyStudentHasMark) {
                sortByMarksBtn.disabled = true;
                sortByMarksBtn.setAttribute("aria-disabled", "true");
                sortByMarksBtn.classList.add("sort-btn-disabled");
                sortByMarksBtn.classList.remove("active");
                if (sortMarksLabel) sortMarksLabel.textContent = "Marks";
                if (sortMarksIcon) sortMarksIcon.className = "bi bi-arrow-down-short";
            } else {
                sortByMarksBtn.disabled = false;
                sortByMarksBtn.removeAttribute("aria-disabled");
                sortByMarksBtn.classList.remove("sort-btn-disabled");

                const isMarksActive = currentSortMode === "marks-desc" || currentSortMode === "marks-asc";
                sortByMarksBtn.classList.toggle("active", isMarksActive);

                if (sortMarksLabel) sortMarksLabel.textContent = "Marks";
                if (sortMarksIcon) {
                    sortMarksIcon.className = currentSortMode === "marks-asc"
                        ? "bi bi-arrow-up-short"
                        : "bi bi-arrow-down-short";
                }
            }
        }

        if (sortByAlphaBtn) {
            const isAlphaActive = currentSortMode === "alpha-asc" || currentSortMode === "alpha-desc";
            sortByAlphaBtn.classList.toggle("active", isAlphaActive);

            if (currentSortMode === "alpha-desc") {
                if (sortAlphaLabel) sortAlphaLabel.textContent = "Z–A";
                if (sortAlphaIcon) sortAlphaIcon.className = "bi bi-sort-alpha-up";
            } else {
                if (sortAlphaLabel) sortAlphaLabel.textContent = "A–Z";
                if (sortAlphaIcon) sortAlphaIcon.className = "bi bi-sort-alpha-down";
            }
        }
    }

    function sortStudents(mode) {
        if (!studentsList || studentDataList.length === 0) {
            updateStudentSortUI();
            return;
        }

        if ((mode === "marks-desc" || mode === "marks-asc") && !anyStudentHasMark) {
            mode = "alpha-asc";
        }

        currentSortMode = mode;

        const sorted = studentDataList.slice().sort(function (a, b) {
            if (mode === "marks-desc" || mode === "marks-asc") {
                if (a.hasMark && b.hasMark) {
                    if (a.markValue !== b.markValue) {
                        return mode === "marks-desc"
                            ? b.markValue - a.markValue
                            : a.markValue - b.markValue;
                    }
                    return compareAlphabetical(a, b, "asc");
                }

                if (a.hasMark && !b.hasMark) {
                    return -1;
                }

                if (!a.hasMark && b.hasMark) {
                    return 1;
                }

                return compareAlphabetical(a, b, "asc");
            }

            const alphaDir = mode === "alpha-desc" ? "desc" : "asc";
            return compareAlphabetical(a, b, alphaDir);
        });

        const emptyEl = document.getElementById("studentsEmpty");
        sorted.forEach(function (item) {
            if (emptyEl) {
                studentsList.insertBefore(item.card, emptyEl);
            } else {
                studentsList.appendChild(item.card);
            }
        });

        updateStudentSortUI();
    }

    if (sortByMarksBtn) {
        sortByMarksBtn.addEventListener("click", function () {
            if (!anyStudentHasMark || sortByMarksBtn.disabled) {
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

});
</script>