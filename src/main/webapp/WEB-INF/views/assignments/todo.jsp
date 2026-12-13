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

    java.util.Date today = calendar.getTime();

    calendar.add(java.util.Calendar.DAY_OF_MONTH, 7);
    java.util.Date sevenDaysLater = calendar.getTime();

    calendar.setTime(today);
    calendar.add(java.util.Calendar.DAY_OF_MONTH, -30);
    java.util.Date thirtyDaysAgo = calendar.getTime();

    request.setAttribute("today", today);
    request.setAttribute("sevenDaysLater", sevenDaysLater);
    request.setAttribute("thirtyDaysAgo", thirtyDaysAgo);
%>

<c:set var="contextPath" value="${pageContext.request.contextPath}" />

<div class="todo-page">

    <div class="todo-header">
        <div>
            <h2>To-do</h2>
            <p>Assignments waiting for your submission.</p>
        </div>
        <div class="todo-total">
            <i class="bi bi-list-task"></i>
            <span>${fn:length(assignments)} assignments</span>
        </div>
    </div>

    <!-- Due within seven days -->
    <section class="todo-section">
        <div class="todo-section-header">
            <div>
                <h3>Due Soon</h3>
                <p>Assignments due within the next seven days.</p>
            </div>
            <span class="todo-section-icon soon-icon">
                <i class="bi bi-clock-history"></i>
            </span>
        </div>

        <div class="todo-card-list">
            <c:set var="soonCount" value="0" />

            <c:forEach var="assignment" items="${assignments}">
                <c:if test="${not empty assignment.dueDate}">
                    <fmt:parseDate value="${assignment.dueDate}"
                                   pattern="yyyy-MM-dd"
                                   var="parsedDueDate" />

                    <c:if test="${parsedDueDate.time ge today.time
                                  and parsedDueDate.time le sevenDaysLater.time}">
                        <c:set var="soonCount" value="${soonCount + 1}" />

                        <a href="${contextPath}/assignments?id=${assignment.assignmentId}"
                           class="todo-card">
                            <div class="todo-card-main">
                                <div class="todo-card-icon soon-icon">
                                    <i class="bi bi-file-earmark-text"></i>
                                </div>

                                <div class="todo-card-content">
                                    <h4><c:out value="${assignment.title}" /></h4>

                                    <p class="todo-card-description">
                                        <c:out value="${assignment.description}" />
                                    </p>

                                    <div class="todo-card-meta">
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

                            <i class="bi bi-chevron-right todo-card-arrow"></i>
                        </a>
                    </c:if>
                </c:if>
            </c:forEach>

            <c:if test="${soonCount eq 0}">
                <div class="todo-empty">
                    <i class="bi bi-check2-circle"></i>
                    <p>No assignments due within the next seven days.</p>
                </div>
            </c:if>
        </div>
    </section>

    <!-- Other unsubmitted assignments -->
    <section class="todo-section">
        <div class="todo-section-header">
            <div>
                <h3>Other Assignments</h3>
                <p>Your remaining unsubmitted assignments.</p>
            </div>
            <span class="todo-section-icon other-icon">
                <i class="bi bi-journal-text"></i>
            </span>
        </div>

        <div class="todo-card-list">
            <c:set var="otherCount" value="0" />

            <c:forEach var="assignment" items="${assignments}">
                <c:choose>
                    <c:when test="${empty assignment.dueDate}">
                        <c:set var="showOther" value="true" />
                    </c:when>
                    <c:otherwise>
                        <fmt:parseDate value="${assignment.dueDate}"
                                       pattern="yyyy-MM-dd"
                                       var="parsedDueDate" />

                        <c:set var="showOther"
                               value="${parsedDueDate.time gt sevenDaysLater.time
                                        or parsedDueDate.time lt thirtyDaysAgo.time}" />
                    </c:otherwise>
                </c:choose>

                <c:if test="${showOther}">
                    <c:set var="otherCount" value="${otherCount + 1}" />

                    <a href="${contextPath}/assignments?id=${assignment.assignmentId}"
                       class="todo-card">
                        <div class="todo-card-main">
                            <div class="todo-card-icon other-icon">
                                <i class="bi bi-file-earmark-text"></i>
                            </div>

                            <div class="todo-card-content">
                                <h4><c:out value="${assignment.title}" /></h4>

                                <p class="todo-card-description">
                                    <c:out value="${assignment.description}" />
                                </p>

                                <div class="todo-card-meta">
                                    <span>
                                        <i class="bi bi-calendar-event"></i>
                                        <c:choose>
                                            <c:when test="${empty assignment.dueDate}">
                                                No due date
                                            </c:when>
                                            <c:otherwise>
                                                Due: <c:out value="${assignment.dueDate}" />
                                            </c:otherwise>
                                        </c:choose>
                                    </span>

                                    <span>
                                        <i class="bi bi-award"></i>
                                        <c:out value="${assignment.maxScore}" /> points
                                    </span>
                                </div>
                            </div>
                        </div>

                        <i class="bi bi-chevron-right todo-card-arrow"></i>
                    </a>
                </c:if>
            </c:forEach>

            <c:if test="${otherCount eq 0}">
                <div class="todo-empty">
                    <i class="bi bi-inbox"></i>
                    <p>No other unsubmitted assignments.</p>
                </div>
            </c:if>
        </div>
    </section>

    <!-- Missed assignments within the last thirty days -->
    <section class="todo-section">
        <div class="todo-section-header">
            <div>
                <h3>Missed Assignments</h3>
                <p>Assignments whose due dates were within the last thirty days.</p>
            </div>
            <span class="todo-section-icon missed-icon">
                <i class="bi bi-exclamation-circle"></i>
            </span>
        </div>

        <div class="todo-card-list">
            <c:set var="missedCount" value="0" />

            <c:forEach var="assignment" items="${assignments}">
                <c:if test="${not empty assignment.dueDate}">
                    <fmt:parseDate value="${assignment.dueDate}"
                                   pattern="yyyy-MM-dd"
                                   var="parsedDueDate" />

                    <c:if test="${parsedDueDate.time lt today.time
                                  and parsedDueDate.time ge thirtyDaysAgo.time}">
                        <c:set var="missedCount" value="${missedCount + 1}" />

                        <a href="${contextPath}/assignments?id=${assignment.assignmentId}"
                           class="todo-card missed-card">
                            <div class="todo-card-main">
                                <div class="todo-card-icon missed-icon">
                                    <i class="bi bi-file-earmark-x"></i>
                                </div>

                                <div class="todo-card-content">
                                    <h4><c:out value="${assignment.title}" /></h4>

                                    <p class="todo-card-description">
                                        <c:out value="${assignment.description}" />
                                    </p>

                                    <div class="todo-card-meta">
                                        <span class="missed-date">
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

                            <i class="bi bi-chevron-right todo-card-arrow"></i>
                        </a>
                    </c:if>
                </c:if>
            </c:forEach>

            <c:if test="${missedCount eq 0}">
                <div class="todo-empty">
                    <i class="bi bi-emoji-smile"></i>
                    <p>You have no recently missed assignments.</p>
                </div>
            </c:if>
        </div>
    </section>

    <c:if test="${empty assignments}">
        <div class="todo-empty todo-empty-main">
            <i class="bi bi-check2-circle"></i>
            <h3>You're all caught up!</h3>
            <p>You don't have any unsubmitted assignments right now.</p>
        </div>
    </c:if>

</div>

<style>
.todo-page {
    width: 100%;
    max-width: 1050px;
    margin: 0 auto;
    padding: 24px 20px 50px;
    color: var(--text-primary);
}

/* Header */

.todo-header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 16px;
    margin-bottom: 32px;
}

.todo-header h2 {
    margin: 0;
    color: var(--text-primary);
    font-size: 28px;
    font-weight: 750;
}

.todo-header p,
.todo-section-header p {
    margin: 7px 0 0;
    color: var(--text-muted);
    font-size: 14px;
}

.todo-total {
    display: flex;
    align-items: center;
    gap: 8px;
    padding: 10px 15px;
    border: 1px solid var(--border);
    border-radius: 12px;
    background: var(--badge-success-bg);
    color: var(--badge-success-text);
    font-size: 13px;
    font-weight: 650;
    white-space: nowrap;
}

/* Sections */

.todo-section {
    margin-bottom: 32px;
}

.todo-section-header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    margin-bottom: 15px;
}

.todo-section-header h3 {
    margin: 0;
    color: var(--text-primary);
    font-size: 19px;
    font-weight: 700;
}

.todo-section-icon {
    width: 40px;
    height: 40px;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 12px;
    font-size: 18px;
}

.soon-icon {
    color: var(--badge-success-text);
    background: var(--badge-success-bg);
}

.other-icon {
    color: var(--link);
    background: var(--surface-hover);
}

.missed-icon {
    color: var(--badge-danger-text);
    background: var(--badge-danger-bg);
}

/* Assignment cards */

.todo-card-list {
    display: flex;
    flex-direction: column;
    gap: 11px;
}

.todo-card {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 16px;
    padding: 17px 19px;
    border: 1px solid var(--border);
    border-radius: 15px;
    background: var(--surface);
    color: var(--text-primary);
    text-decoration: none;
    box-shadow: var(--shadow-sm);
    transition: border-color 0.2s ease, background 0.2s ease,
                transform 0.2s ease, box-shadow 0.2s ease;
}

.todo-card:hover {
    border-color: var(--border-strong);
    background: var(--surface-hover);
    color: var(--text-primary);
    text-decoration: none;
    transform: translateY(-2px);
    box-shadow: var(--shadow-md);
}

.missed-card {
    border-left: 3px solid var(--danger);
}

.todo-card-main {
    display: flex;
    align-items: center;
    gap: 15px;
    min-width: 0;
}

.todo-card-icon {
    width: 43px;
    height: 43px;
    flex-shrink: 0;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 12px;
    font-size: 19px;
}

.todo-card-content {
    min-width: 0;
}

.todo-card-content h4 {
    margin: 0;
    color: var(--text-primary);
    font-size: 15px;
    font-weight: 700;
    overflow-wrap: anywhere;
}

.todo-card-description {
    margin: 6px 0 9px;
    color: var(--text-secondary);
    font-size: 13px;
    line-height: 1.5;
    display: -webkit-box;
    -webkit-line-clamp: 2;
    -webkit-box-orient: vertical;
    overflow: hidden;
}

.todo-card-meta {
    display: flex;
    flex-wrap: wrap;
    gap: 8px 18px;
    color: var(--text-muted);
    font-size: 12px;
}

.todo-card-meta span {
    display: inline-flex;
    align-items: center;
    gap: 6px;
}

.todo-card-meta i {
    font-size: 13px;
}

.todo-card-meta .missed-date {
    color: var(--badge-danger-text);
}

.todo-card-arrow {
    flex-shrink: 0;
    color: var(--text-muted);
    font-size: 17px;
    transition: transform 0.2s ease;
}

.todo-card:hover .todo-card-arrow {
    color: var(--success);
    transform: translateX(3px);
}

/* Empty states */

.todo-empty {
    padding: 25px 18px;
    border: 1px dashed var(--border-strong);
    border-radius: 14px;
    background: var(--surface-alt);
    color: var(--text-secondary);
    text-align: center;
}

.todo-empty > i {
    display: block;
    margin-bottom: 9px;
    color: var(--success);
    font-size: 25px;
}

.todo-empty p {
    margin: 0;
    font-size: 13px;
}

.todo-empty-main {
    padding: 45px 20px;
    margin-top: 25px;
}

.todo-empty-main h3 {
    margin: 0 0 8px;
    color: var(--text-primary);
    font-size: 20px;
}

.todo-empty-main p {
    color: var(--text-muted);
}

/* Responsive */

@media (max-width: 600px) {
    .todo-page {
        padding: 18px 12px 35px;
    }

    .todo-header {
        align-items: flex-start;
    }

    .todo-header h2 {
        font-size: 24px;
    }

    .todo-total {
        padding: 8px 10px;
        font-size: 11px;
    }

    .todo-card {
        padding: 14px;
    }

    .todo-card-main {
        gap: 11px;
    }

    .todo-card-icon {
        width: 37px;
        height: 37px;
    }
}
</style>