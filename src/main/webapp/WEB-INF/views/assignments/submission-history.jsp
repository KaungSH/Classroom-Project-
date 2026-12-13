<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<c:set var="contextPath" value="${pageContext.request.contextPath}" />

<div class="submission-history-page">

    <!-- Page header -->
    <div class="history-page-header">
        <div class="history-header-main">
            <div class="history-header-icon">
                <i class="bi bi-clock-history"></i>
            </div>

            <div>
                <div class="history-eyebrow">SUBMISSION RECORDS</div>
                <h1>Submission History</h1>
                <p>Review all submission attempts for this assignment.</p>
            </div>
        </div>
    </div>

    <!-- Assignment information -->
    <section class="history-assignment-card">
        <div class="assignment-icon">
            <i class="bi bi-journal-text"></i>
        </div>

        <div class="assignment-info">
            <span class="history-section-label">SUBMISSION HISTORY OF</span>

            <h2>
                <c:if test="${not empty submissions}">
                    <c:out value="${submissions[0].username}" />
                </c:if>
            </h2>

            <div class="assignment-name">
                <span>For assignment:</span>
                <strong><c:out value="${assignment.title}" /></strong>
            </div>
        </div>

        <div class="history-count">
            <strong><c:out value="${fn:length(submissions)}" /></strong>
            <span>
                <c:choose>
                    <c:when test="${fn:length(submissions) == 1}">
                        Submission
                    </c:when>
                    <c:otherwise>
                        Submissions
                    </c:otherwise>
                </c:choose>
            </span>
        </div>
    </section>

    <!-- Student profile -->
    <c:if test="${not empty submissions}">
        <section class="history-student-card">
            <div class="history-student-avatar">
                <c:choose>
                    <c:when test="${not empty submissions[0].profileImgPath}">
                        <c:set var="studentImage" value="${submissions[0].profileImgPath}" />

                        <c:choose>
                            <c:when test="${fn:startsWith(studentImage, 'http://') or fn:startsWith(studentImage, 'https://') or fn:startsWith(studentImage, '/')}">
                                <img src="<c:out value='${studentImage}' />" alt="Student profile">
                            </c:when>
                            <c:otherwise>
                                <img src="${contextPath}/uploaded_images/${studentImage}" alt="Student profile">
                            </c:otherwise>
                        </c:choose>
                    </c:when>

                    <c:otherwise>
                        <span>
                            <c:out value="${fn:substring(submissions[0].username, 0, 1)}" />
                        </span>
                    </c:otherwise>
                </c:choose>
            </div>

            <div class="history-student-info">
                <span class="history-section-label">STUDENT</span>
                <h3><c:out value="${submissions[0].username}" /></h3>
                <p>All recorded attempts for this assignment</p>
            </div>

            <div class="student-history-badge">
                <i class="bi bi-person-check"></i>
                Student
            </div>
        </section>
    </c:if>

    <!-- Timeline -->
    <section class="history-timeline-section">
        <div class="timeline-heading">
            <div>
                <h2>Submission Timeline</h2>
                <p>Arranged from the earliest submission to the latest.</p>
            </div>
        </div>

        <c:choose>
            <c:when test="${not empty submissions}">
                <div class="submission-timeline">

                    <c:forEach var="submission" items="${submissions}" varStatus="loop">
                        <div class="timeline-entry">

                            <div class="timeline-marker-column">
                                <div class="timeline-marker">
                                    <span><c:out value="${loop.count}" /></span>
                                </div>

                                <c:if test="${!loop.last}">
                                    <div class="timeline-line"></div>
                                </c:if>
                            </div>

                            <div class="timeline-submission-card">

                                <!-- Attempt header -->
                                <div class="attempt-header">
                                    <div class="attempt-heading">
                                        <span class="attempt-number">
                                            ATTEMPT <c:out value="${loop.count}" />
                                        </span>

                                        <h3>
                                            <c:out value="${submission.title}" />
                                        </h3>
                                    </div>

                                    <div class="attempt-status">
                                        <c:choose>
                                            <c:when test="${submission.isGraded}">
                                                <span class="history-status graded">
                                                    <i class="bi bi-check-circle-fill"></i>
                                                    Graded
                                                </span>
                                            </c:when>

                                            <c:otherwise>
                                                <span class="history-status pending">
                                                    <i class="bi bi-hourglass-split"></i>
                                                    Not Graded
                                                </span>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                </div>

                                <!-- Submission date -->
                                <div class="attempt-date">
                                    <i class="bi bi-calendar3"></i>
                                    <span>
                                        <c:out value="${submission.submittedAtFormatted}" />
                                    </span>
                                </div>

                                <!-- Submission content -->
                                <div class="attempt-content">
                                    <span class="history-content-label">
                                        SUBMITTED CONTENT
                                    </span>

                                    <div class="attempt-text"><c:out value="${submission.content}" /></div>
                                </div>

                                <!-- Attachments -->
                                <div class="attempt-attachments">
                                    <div class="attachment-heading">
                                        <i class="bi bi-paperclip"></i>
                                        <span>Attachments</span>
                                    </div>

                                    <c:set var="hasAttachments" value="false" />

                                    <c:forEach var="attachment" items="${attachments}">
                                        <c:if test="${attachment.submissionId eq submission.submissionId}">
                                            <c:set var="hasAttachments" value="true" />
                                        </c:if>
                                    </c:forEach>

                                    <c:choose>
                                        <c:when test="${hasAttachments}">
                                            <div class="history-attachment-list">
                                                <c:forEach var="attachment" items="${attachments}">
                                                    <c:if test="${attachment.submissionId eq submission.submissionId}">
                                                        <div class="history-attachment-item">
                                                            <i class="bi bi-file-earmark"></i>
                                                            <span>
                                                                <c:out value="${attachment.filename}" />
                                                            </span>
                                                        </div>
                                                    </c:if>
                                                </c:forEach>
                                            </div>
                                        </c:when>

                                        <c:otherwise>
                                            <span class="no-history-attachments">
                                                No attachments in this attempt.
                                            </span>
                                        </c:otherwise>
                                    </c:choose>
                                </div>

                                <!-- Grade information -->
                                <c:if test="${submission.isGraded}">
                                    <div class="attempt-grade">
                                        <div class="attempt-grade-mark">
                                            <i class="bi bi-award"></i>
                                            <span>Mark awarded</span>
                                        </div>

                                        <strong>
                                            <c:out value="${submission.marks}" />
                                            <span>/ <c:out value="${submission.maxScore}" /></span>
                                        </strong>
                                    </div>
                                </c:if>

                            </div>
                        </div>
                    </c:forEach>

                </div>
            </c:when>

            <c:otherwise>
                <div class="empty-history">
                    <div class="empty-history-icon">
                        <i class="bi bi-inbox"></i>
                    </div>

                    <h3>No Submission History</h3>
                    <p>There are no recorded submissions for this assignment yet.</p>
                </div>
            </c:otherwise>
        </c:choose>
    </section>

    <!-- Back button -->
    <c:if test="${not empty submissions}">
        <div class="history-page-footer">
            <a href="${contextPath}/submissions/teacher?id=${submissions[0].submissionId}"
               class="history-back-button">
                <i class="bi bi-arrow-left"></i>
                Back to Submission
            </a>
        </div>
    </c:if>

</div>

<style>
.submission-history-page {
    width: 100%;
    max-width: 1100px;
    margin: 0 auto;
    padding: 28px 24px 55px;
    color: var(--text-primary);
}

/* Header */

.history-page-header {
    margin-bottom: 25px;
}

.history-header-main {
    display: flex;
    align-items: center;
    gap: 17px;
}

.history-header-icon {
    width: 55px;
    height: 55px;
    flex-shrink: 0;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 16px;
    background: var(--badge-success-bg);
    color: var(--badge-success-text);
    font-size: 25px;
}

.history-eyebrow {
    margin-bottom: 5px;
    color: var(--success);
    font-family: "JetBrains Mono", monospace;
    font-size: 10px;
    font-weight: 700;
    letter-spacing: 1.7px;
}

.history-page-header h1 {
    margin: 0;
    color: var(--text-primary);
    font-size: 27px;
    font-weight: 750;
}

.history-page-header p {
    margin: 5px 0 0;
    color: var(--text-muted);
    font-size: 13px;
}

/* Assignment card */

.history-assignment-card {
    display: flex;
    align-items: center;
    gap: 16px;
    padding: 20px 22px;
    margin-bottom: 17px;
    border: 1px solid var(--border-strong);
    border-radius: 15px;
    background: var(--banner-bg);
    box-shadow: var(--shadow-sm);
    color: var(--banner-text);
}

.assignment-icon {
    width: 48px;
    height: 48px;
    flex-shrink: 0;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 12px;
    background: rgba(166, 227, 161, 0.18);
    color: #a6e3a1;
    font-size: 22px;
}

.assignment-info {
    flex: 1;
    min-width: 0;
}

.history-section-label {
    display: block;
    color: var(--text-muted);
    font-family: "JetBrains Mono", monospace;
    font-size: 9px;
    font-weight: 700;
    letter-spacing: 1.1px;
}

.history-assignment-card .history-section-label {
    color: rgba(255, 255, 255, 0.72);
}

.assignment-info h2 {
    margin: 5px 0;
    color: var(--banner-text);
    font-size: 17px;
    font-weight: 750;
}

.assignment-name {
    display: flex;
    flex-wrap: wrap;
    gap: 5px;
    color: rgba(255, 255, 255, 0.75);
    font-size: 12px;
}

.assignment-name strong {
    color: #ffffff;
    font-weight: 650;
}

.history-count {
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    min-width: 75px;
    padding-left: 16px;
    border-left: 1px solid rgba(255, 255, 255, 0.25);
}

.history-count strong {
    color: #a6e3a1;
    font-family: "JetBrains Mono", monospace;
    font-size: 24px;
}

.history-count span {
    color: rgba(255, 255, 255, 0.75);
    font-size: 10px;
}

/* Student card */

.history-student-card {
    display: flex;
    align-items: center;
    gap: 14px;
    padding: 18px 21px;
    margin-bottom: 30px;
    border: 1px solid var(--border);
    border-radius: 14px;
    background: var(--surface);
    box-shadow: var(--shadow-sm);
}

.history-student-avatar {
    width: 49px;
    height: 49px;
    flex-shrink: 0;
    display: flex;
    align-items: center;
    justify-content: center;
    overflow: hidden;
    border-radius: 50%;
    background: var(--badge-neutral-bg);
    color: var(--badge-success-text);
    font-size: 20px;
    font-weight: 750;
}

.history-student-avatar img {
    width: 100%;
    height: 100%;
    object-fit: cover;
}

.history-student-info {
    flex: 1;
    min-width: 0;
}

.history-student-info h3 {
    margin: 4px 0;
    color: var(--text-primary);
    font-size: 16px;
    font-weight: 700;
}

.history-student-info p {
    margin: 0;
    color: var(--text-muted);
    font-size: 11px;
}

.student-history-badge {
    display: inline-flex;
    align-items: center;
    gap: 7px;
    padding: 7px 11px;
    border-radius: 30px;
    background: var(--badge-success-bg);
    color: var(--badge-success-text);
    font-size: 11px;
    font-weight: 700;
}

/* Timeline heading */

.timeline-heading {
    display: flex;
    align-items: center;
    justify-content: space-between;
    margin-bottom: 20px;
}

.timeline-heading h2 {
    margin: 0;
    color: var(--text-primary);
    font-size: 18px;
    font-weight: 750;
}

.timeline-heading p {
    margin: 5px 0 0;
    color: var(--text-muted);
    font-size: 12px;
}

/* Timeline */

.submission-timeline {
    display: flex;
    flex-direction: column;
}

.timeline-entry {
    display: grid;
    grid-template-columns: 43px minmax(0, 1fr);
    gap: 12px;
}

.timeline-marker-column {
    display: flex;
    flex-direction: column;
    align-items: center;
}

.timeline-marker {
    width: 35px;
    height: 35px;
    flex-shrink: 0;
    display: flex;
    align-items: center;
    justify-content: center;
    border: 2px solid var(--success);
    border-radius: 50%;
    background: var(--badge-success-bg);
    color: var(--badge-success-text);
    font-family: "JetBrains Mono", monospace;
    font-size: 12px;
    font-weight: 750;
    z-index: 1;
}

.timeline-line {
    width: 2px;
    flex: 1;
    min-height: 30px;
    background: var(--border-strong);
}

.timeline-submission-card {
    min-width: 0;
    margin-bottom: 24px;
    padding: 20px;
    border: 1px solid var(--border);
    border-radius: 14px;
    background: var(--surface);
    box-shadow: var(--shadow-sm);
}

/* Attempt header */

.attempt-header {
    display: flex;
    align-items: flex-start;
    justify-content: space-between;
    gap: 12px;
}

.attempt-heading {
    min-width: 0;
}

.attempt-number {
    display: inline-block;
    margin-bottom: 7px;
    color: var(--success);
    font-family: "JetBrains Mono", monospace;
    font-size: 9px;
    font-weight: 750;
    letter-spacing: 1.2px;
}

.attempt-heading h3 {
    margin: 0;
    color: var(--text-primary);
    font-size: 17px;
    font-weight: 700;
    overflow-wrap: anywhere;
}

.history-status {
    display: inline-flex;
    align-items: center;
    gap: 6px;
    padding: 6px 10px;
    border-radius: 30px;
    font-size: 10px;
    font-weight: 700;
    white-space: nowrap;
}

.history-status.graded {
    background: var(--badge-success-bg);
    color: var(--badge-success-text);
}

.history-status.pending {
    background: var(--badge-warning-bg);
    color: var(--badge-warning-text);
}

/* Date */

.attempt-date {
    display: flex;
    align-items: center;
    gap: 7px;
    margin-top: 11px;
    color: var(--text-muted);
    font-size: 11px;
}

.attempt-date i {
    color: var(--success);
}

/* Content */

.attempt-content {
    margin-top: 19px;
    padding: 16px;
    border: 1px solid var(--border);
    border-radius: 10px;
    background: var(--surface-alt);
}

.history-content-label {
    color: var(--text-muted);
    font-family: "JetBrains Mono", monospace;
    font-size: 9px;
    font-weight: 700;
    letter-spacing: 1px;
}

.attempt-text {
    margin-top: 10px;
    color: var(--text-secondary);
    font-size: 13px;
    line-height: 1.8;
    white-space: pre-wrap;
    overflow-wrap: anywhere;
}

/* Attachments */

.attempt-attachments {
    margin-top: 18px;
}

.attachment-heading {
    display: flex;
    align-items: center;
    gap: 8px;
    margin-bottom: 10px;
    color: var(--text-primary);
    font-size: 12px;
    font-weight: 700;
}

.attachment-heading i {
    color: var(--success);
    font-size: 15px;
}

.history-attachment-list {
    display: flex;
    flex-wrap: wrap;
    gap: 8px;
}

.history-attachment-item {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    max-width: 100%;
    padding: 8px 11px;
    border: 1px solid var(--border);
    border-radius: 8px;
    background: var(--surface-alt);
    color: var(--text-secondary);
    font-size: 11px;
}

.history-attachment-item i {
    flex-shrink: 0;
    color: var(--success);
}

.history-attachment-item span {
    overflow-wrap: anywhere;
}

.no-history-attachments {
    color: var(--text-muted);
    font-size: 11px;
}

/* Grade information */

.attempt-grade {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 12px;
    margin-top: 18px;
    padding: 12px 14px;
    border: 1px solid var(--badge-success-bg);
    border-radius: 9px;
    background: var(--badge-success-bg);
}

.attempt-grade-mark {
    display: flex;
    align-items: center;
    gap: 8px;
    color: var(--text-secondary);
    font-size: 11px;
}

.attempt-grade-mark i {
    color: var(--success);
    font-size: 16px;
}

.attempt-grade strong {
    color: var(--badge-success-text);
    font-family: "JetBrains Mono", monospace;
    font-size: 16px;
}

.attempt-grade strong span {
    color: var(--text-muted);
    font-size: 12px;
}

/* Back button */

.history-page-footer {
    display: flex;
    justify-content: flex-start;
    margin-top: 8px;
}

.history-back-button {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 9px;
    padding: 11px 17px;
    border: 1px solid var(--border-strong);
    border-radius: 9px;
    background: var(--button-secondary);
    color: var(--text-primary);
    font-size: 12px;
    font-weight: 700;
    text-decoration: none;
    transition: 0.2s ease;
}

.history-back-button:hover {
    border-color: var(--success);
    background: var(--badge-success-bg);
    color: var(--badge-success-text);
}

.history-back-button i {
    font-size: 15px;
}

/* Empty state */

.empty-history {
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    padding: 55px 20px;
    border: 1px dashed var(--border-strong);
    border-radius: 14px;
    background: var(--surface);
    text-align: center;
}

.empty-history-icon {
    width: 58px;
    height: 58px;
    display: flex;
    align-items: center;
    justify-content: center;
    margin-bottom: 15px;
    border-radius: 17px;
    background: var(--surface-alt);
    color: var(--success);
    font-size: 25px;
}

.empty-history h3 {
    margin: 0;
    color: var(--text-primary);
    font-size: 16px;
}

.empty-history p {
    margin: 7px 0 0;
    color: var(--text-muted);
    font-size: 12px;
}

/* Responsive */

@media (max-width: 600px) {
    .submission-history-page {
        padding: 20px 13px 40px;
    }

    .history-page-header h1 {
        font-size: 23px;
    }

    .history-assignment-card {
        flex-wrap: wrap;
        padding: 17px;
    }

    .history-count {
        flex-direction: row;
        gap: 7px;
        min-width: 0;
        width: 100%;
        justify-content: flex-start;
        padding: 12px 0 0;
        border-left: none;
        border-top: 1px solid rgba(255, 255, 255, 0.25);
    }

    .history-count strong {
        font-size: 18px;
    }

    .student-history-badge {
        display: none;
    }

    .timeline-entry {
        grid-template-columns: 32px minmax(0, 1fr);
        gap: 8px;
    }

    .timeline-marker {
        width: 30px;
        height: 30px;
        font-size: 10px;
    }

    .timeline-submission-card {
        padding: 15px;
    }

    .attempt-header {
        flex-direction: column;
    }

    .attempt-grade {
        align-items: flex-start;
        flex-direction: column;
    }
}
</style>