<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<%
    java.util.Calendar calendar = java.util.Calendar.getInstance();

    calendar.set(java.util.Calendar.HOUR_OF_DAY, 0);
    calendar.set(java.util.Calendar.MINUTE, 0);
    calendar.set(java.util.Calendar.SECOND, 0);
    calendar.set(java.util.Calendar.MILLISECOND, 0);

    request.setAttribute("today", calendar.getTime());
%>

<c:set var="contextPath" value="${pageContext.request.contextPath}" />

<div class="review-page">

    <div class="review-header">
        <div>
            <h2>To Review</h2>
            <p>Assignments waiting to be added and made available to students.</p>
        </div>

        <div class="review-total">
            <i class="bi bi-clipboard-check"></i>
            <span>${fn:length(assignments)} assignments</span>
        </div>
    </div>

    <!-- Past due dates -->
    <section class="review-section">
        <div class="review-section-header">
            <div>
                <h3>Past Due</h3>
                <p>Assignments whose due dates have already passed.</p>
            </div>

            <span class="review-section-icon past-icon">
                <i class="bi bi-calendar-x"></i>
            </span>
        </div>

        <div class="review-card-list">
            <c:set var="pastCount" value="0" />

            <c:forEach var="assignment" items="${assignments}">
                <c:if test="${not empty assignment.dueDate}">
                    <fmt:parseDate value="${assignment.dueDate}"
                                   pattern="yyyy-MM-dd"
                                   var="parsedDueDate" />

                    <c:if test="${parsedDueDate.time lt today.time}">
                        <c:set var="pastCount" value="${pastCount + 1}" />

                        <a href="${contextPath}/assignments/teacher?id=${assignment.assignmentId}"
                           class="review-card past-card">
                            <div class="review-card-main">
                                <div class="review-card-icon past-icon">
                                    <i class="bi bi-file-earmark-text"></i>
                                </div>

                                <div class="review-card-content">
                                    <h4><c:out value="${assignment.title}" /></h4>

                                    <p class="review-card-description">
                                        <c:out value="${assignment.description}" />
                                    </p>

                                    <div class="review-card-meta">
                                        <span class="past-date">
                                            <i class="bi bi-calendar-x"></i>
                                            Due: <c:out value="${assignment.dueDate}" />
                                        </span>

                                        <span>
                                            <i class="bi bi-award"></i>
                                            <c:out value="${assignment.maxScore}" /> points
                                        </span>
                                    </div>
                                </div>
                            </div>

                            <i class="bi bi-chevron-right review-card-arrow"></i>
                        </a>
                    </c:if>
                </c:if>
            </c:forEach>

            <c:if test="${pastCount eq 0}">
                <div class="review-empty">
                    <i class="bi bi-check2-circle"></i>
                    <p>No past-due assignments waiting for review.</p>
                </div>
            </c:if>
        </div>
    </section>

    <!-- Future due dates, including today -->
    <section class="review-section">
        <div class="review-section-header">
            <div>
                <h3>Upcoming</h3>
                <p>Assignments with due dates today or in the future.</p>
            </div>

            <span class="review-section-icon upcoming-icon">
                <i class="bi bi-calendar-event"></i>
            </span>
        </div>

        <div class="review-card-list">
            <c:set var="upcomingCount" value="0" />

            <c:forEach var="assignment" items="${assignments}">
                <c:if test="${not empty assignment.dueDate}">
                    <fmt:parseDate value="${assignment.dueDate}"
                                   pattern="yyyy-MM-dd"
                                   var="parsedDueDate" />

                    <c:if test="${parsedDueDate.time ge today.time}">
                        <c:set var="upcomingCount" value="${upcomingCount + 1}" />

                        <a href="${contextPath}/assignments/teacher?id=${assignment.assignmentId}"
                           class="review-card">
                            <div class="review-card-main">
                                <div class="review-card-icon upcoming-icon">
                                    <i class="bi bi-file-earmark-text"></i>
                                </div>

                                <div class="review-card-content">
                                    <h4><c:out value="${assignment.title}" /></h4>

                                    <p class="review-card-description">
                                        <c:out value="${assignment.description}" />
                                    </p>

                                    <div class="review-card-meta">
                                        <span>
                                            <i class="bi bi-calendar-event"></i>
                                            Due: <c:out value="${assignment.dueDate}" />
                                        </span>

                                        <span>
                                            <i class="bi bi-award"></i>
                                            <c:out value="${assignment.maxScore}" /> points
                                        </span>
                                    </div>
                                </div>
                            </div>

                            <i class="bi bi-chevron-right review-card-arrow"></i>
                        </a>
                    </c:if>
                </c:if>
            </c:forEach>

            <c:if test="${upcomingCount eq 0}">
                <div class="review-empty">
                    <i class="bi bi-inbox"></i>
                    <p>No upcoming assignments waiting for review.</p>
                </div>
            </c:if>
        </div>
    </section>

    <c:if test="${empty assignments}">
        <div class="review-empty review-empty-main">
            <i class="bi bi-check2-circle"></i>
            <h3>Nothing to review!</h3>
            <p>There are currently no assignments waiting to be added.</p>
        </div>
    </c:if>

</div>

<style>
.review-page {
    width: 100%;
    max-width: 1050px;
    margin: 0 auto;
    padding: 24px 20px 50px;
    color: var(--text-primary, #252b36);
}

.review-header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 16px;
    margin-bottom: 32px;
}

.review-header h2 {
    margin: 0;
    color: var(--text-primary, #252b36);
    font-size: 28px;
    font-weight: 750;
}

.review-header p,
.review-section-header p {
    margin: 7px 0 0;
    color: var(--text-secondary, #667085);
    font-size: 14px;
}

.review-total {
    display: flex;
    align-items: center;
    gap: 8px;
    padding: 10px 15px;
    border: 1px solid var(--border, #e2e8f0);
    border-radius: 12px;
    background: var(--badge-success-bg, #eaf7e9);
    color: var(--badge-success-text, #347a3b);
    font-size: 13px;
    font-weight: 650;
    white-space: nowrap;
}

.review-section {
    margin-bottom: 32px;
}

.review-section-header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    margin-bottom: 15px;
}

.review-section-header h3 {
    margin: 0;
    color: var(--text-primary, #252b36);
    font-size: 19px;
    font-weight: 700;
}

.review-section-icon {
    width: 40px;
    height: 40px;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 12px;
    font-size: 18px;
}

.past-icon {
    color: var(--badge-danger-text, #b54747);
    background: var(--badge-danger-bg, #fceaea);
}

.upcoming-icon {
    color: var(--badge-success-text, #347a3b);
    background: var(--badge-success-bg, #eaf7e9);
}

.review-card-list {
    display: flex;
    flex-direction: column;
    gap: 11px;
}

.review-card {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 16px;
    padding: 17px 19px;
    border: 1px solid var(--border, #e2e8f0);
    border-radius: 15px;
    background: var(--surface, #ffffff);
    color: var(--text-primary, #252b36);
    text-decoration: none;
    box-shadow: var(--shadow-sm, 0 1px 3px rgba(0, 0, 0, 0.05));
    transition: border-color 0.2s ease, background 0.2s ease,
                transform 0.2s ease, box-shadow 0.2s ease;
}

.review-card:hover {
    border-color: var(--border-strong, #cbd5e1);
    background: var(--surface-hover, #f8fafc);
    color: var(--text-primary, #252b36);
    text-decoration: none;
    transform: translateY(-2px);
    box-shadow: var(--shadow-md, 0 4px 12px rgba(0, 0, 0, 0.08));
}

.past-card {
    border-left: 3px solid var(--danger, #d65b5b);
}

.review-card-main {
    display: flex;
    align-items: center;
    gap: 15px;
    min-width: 0;
}

.review-card-icon {
    width: 43px;
    height: 43px;
    flex-shrink: 0;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 12px;
    font-size: 19px;
}

.review-card-content {
    min-width: 0;
}

.review-card-content h4 {
    margin: 0;
    color: var(--text-primary, #252b36);
    font-size: 15px;
    font-weight: 700;
    overflow-wrap: anywhere;
}

.review-card-description {
    margin: 6px 0 9px;
    color: var(--text-secondary, #667085);
    font-size: 13px;
    line-height: 1.5;
    display: -webkit-box;
    -webkit-line-clamp: 2;
    -webkit-box-orient: vertical;
    overflow: hidden;
}

.review-card-meta {
    display: flex;
    flex-wrap: wrap;
    gap: 8px 18px;
    color: var(--text-muted, #7b8493);
    font-size: 12px;
}

.review-card-meta span {
    display: inline-flex;
    align-items: center;
    gap: 6px;
}

.review-card-meta i {
    font-size: 13px;
}

.review-card-meta .past-date {
    color: var(--danger, #d65b5b);
}

.review-card-arrow {
    flex-shrink: 0;
    color: var(--text-muted, #7b8493);
    font-size: 17px;
    transition: transform 0.2s ease;
}

.review-card:hover .review-card-arrow {
    color: var(--success, #438b4b);
    transform: translateX(3px);
}

.review-empty {
    padding: 25px 18px;
    border: 1px dashed var(--border-strong, #cbd5e1);
    border-radius: 14px;
    background: var(--surface-alt, #f8fafc);
    color: var(--text-secondary, #667085);
    text-align: center;
}

.review-empty > i {
    display: block;
    margin-bottom: 9px;
    color: var(--success, #438b4b);
    font-size: 25px;
}

.review-empty p {
    margin: 0;
    font-size: 13px;
}

.review-empty-main {
    padding: 45px 20px;
    margin-top: 25px;
}

.review-empty-main h3 {
    margin: 0 0 8px;
    color: var(--text-primary, #252b36);
    font-size: 20px;
}

.review-empty-main p {
    color: var(--text-secondary, #667085);
}

@media (max-width: 600px) {
    .review-page {
        padding: 18px 12px 35px;
    }

    .review-header {
        align-items: flex-start;
    }

    .review-header h2 {
        font-size: 24px;
    }

    .review-total {
        padding: 8px 10px;
        font-size: 11px;
    }

    .review-card {
        padding: 14px;
    }

    .review-card-main {
        gap: 11px;
    }

    .review-card-icon {
        width: 37px;
        height: 37px;
    }
}
</style>