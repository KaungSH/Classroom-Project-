<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:set var="contextPath" value="${pageContext.request.contextPath}" />

<div class="archive-page">

    <div class="archive-header">
        <div>
            <h2>Archived classrooms</h2>
            <p>View and revisit classrooms that have been archived.</p>
        </div>
    </div>

    <!-- Tabs -->
    <div class="archive-tabs">

        <button type="button"
                class="archive-tab active"
                data-tab="teaching">
            Teaching Archived
            <span class="archive-tab-count">${teaching.size()}</span>
        </button>

        <button type="button"
                class="archive-tab"
                data-tab="enrolled">
            Enrolled Archived
            <span class="archive-tab-count">${enrolled.size()}</span>
        </button>

    </div>

    <!-- Teaching archived classrooms -->
    <div class="archive-content active" id="teachingContent">

        <c:choose>
            <c:when test="${not empty teaching}">

                <div class="archive-classroom-list">

                    <c:forEach var="classroom" items="${teaching}">

                        <a href="${contextPath}/classrooms/archived/view?id=${classroom.classroomId}"
                           class="archive-classroom-card">

                            <div class="archive-classroom-icon">
                                <span>A</span>
                            </div>

                            <div class="archive-classroom-info">

                                <h3><c:out value="${classroom.name}" /></h3>

                                <c:if test="${not empty classroom.description}">
                                    <p><c:out value="${classroom.description}" /></p>
                                </c:if>

                                <span class="archive-classroom-label">
                                    Teaching classroom
                                </span>

                            </div>

                            <span class="archive-card-arrow">&#8594;</span>

                        </a>

                    </c:forEach>

                </div>

            </c:when>

            <c:otherwise>

                <div class="archive-empty-state">
                    <div class="archive-empty-icon">&#128193;</div>
                    <h3>No archived teaching classrooms</h3>
                    <p>Classrooms you teach that have been archived will appear here.</p>
                </div>

            </c:otherwise>
        </c:choose>

    </div>

    <!-- Enrolled archived classrooms -->
    <div class="archive-content" id="enrolledContent">

        <c:choose>
            <c:when test="${not empty enrolled}">

                <div class="archive-classroom-list">

                    <c:forEach var="classroom" items="${enrolled}">

                        <a href="${contextPath}/classrooms/archived/view?id=${classroom.classroomId}"
                           class="archive-classroom-card">

                            <div class="archive-classroom-icon">
                                <span>A</span>
                            </div>

                            <div class="archive-classroom-info">

                                <h3><c:out value="${classroom.name}" /></h3>

                                <c:if test="${not empty classroom.description}">
                                    <p><c:out value="${classroom.description}" /></p>
                                </c:if>

                                <span class="archive-classroom-label">
                                    Enrolled classroom
                                </span>

                            </div>

                            <span class="archive-card-arrow">&#8594;</span>

                        </a>

                    </c:forEach>

                </div>

            </c:when>

            <c:otherwise>

                <div class="archive-empty-state">
                    <div class="archive-empty-icon">&#128193;</div>
                    <h3>No archived enrolled classrooms</h3>
                    <p>Archived classrooms you have joined will appear here.</p>
                </div>

            </c:otherwise>
        </c:choose>

    </div>

</div>

<style>

    .archive-page {
        width: 100%;
        max-width: 1050px;
        margin: 0 auto;
        padding: 25px 20px 45px;
        color: var(--text-primary);
    }

    .archive-header {
        display: flex;
        align-items: center;
        justify-content: space-between;
        margin-bottom: 25px;
    }

    .archive-header h2 {
        margin: 0 0 7px;
        color: var(--text-primary);
        font-size: 25px;
        font-weight: 700;
    }

    .archive-header p {
        margin: 0;
        color: var(--text-muted);
        font-size: 14px;
    }

    /* Tabs */

    .archive-tabs {
        display: flex;
        gap: 8px;
        margin-bottom: 22px;
        padding-bottom: 10px;
        border-bottom: 1px solid var(--border);
    }

    .archive-tab {
        display: inline-flex;
        align-items: center;
        gap: 9px;
        padding: 11px 16px;
        border: none;
        border-radius: 8px 8px 0 0;
        border-bottom: 2px solid transparent;
        background: transparent;
        color: var(--text-muted);
        font-family: inherit;
        font-size: 13px;
        font-weight: 650;
        cursor: pointer;
        transition: color 0.2s, background 0.2s, border-color 0.2s;
    }

    .archive-tab:hover {
        background: var(--page-bg);
        color: var(--text-primary);
    }

    .archive-tab.active {
        border-bottom-color: #A6E3A1;
        color: var(--text-primary);
    }

    .archive-tab-count {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        min-width: 21px;
        height: 21px;
        padding: 0 5px;
        box-sizing: border-box;
        border-radius: 20px;
        background: var(--page-bg);
        color: var(--text-muted);
        font-size: 11px;
    }

    .archive-tab.active .archive-tab-count {
        background: rgba(166, 227, 161, 0.15);
        color: #8bcf91;
    }

    /* Tab contents */

    .archive-content {
        display: none;
    }

    .archive-content.active {
        display: block;
    }

    /* Classroom cards */

    .archive-classroom-list {
        display: flex;
        flex-direction: column;
        gap: 12px;
    }

    .archive-classroom-card {
        display: flex;
        align-items: center;
        gap: 16px;
        padding: 17px 19px;
        border: 1px solid var(--border);
        border-radius: 12px;
        background: var(--surface);
        color: inherit;
        text-decoration: none;
        transition: border-color 0.2s, transform 0.2s, box-shadow 0.2s;
    }

    .archive-classroom-card:hover {
        border-color: #8bcf91;
        transform: translateY(-2px);
        box-shadow: var(--shadow-lg);
    }

    .archive-classroom-icon {
        display: flex;
        flex-shrink: 0;
        align-items: center;
        justify-content: center;
        width: 48px;
        height: 48px;
        border-radius: 11px;
        background: linear-gradient(135deg, #263b55, #344d64);
        color: #A6E3A1;
        font-family: "JetBrains Mono", monospace;
        font-size: 22px;
        font-weight: 700;
    }

    .archive-classroom-info {
        flex: 1;
        min-width: 0;
    }

    .archive-classroom-info h3 {
        overflow: hidden;
        margin: 0 0 5px;
        color: var(--text-primary);
        font-size: 15px;
        font-weight: 650;
        text-overflow: ellipsis;
        white-space: nowrap;
    }

    .archive-classroom-info p {
        overflow: hidden;
        margin: 0 0 7px;
        color: var(--text-muted);
        font-size: 12px;
        line-height: 1.5;
        text-overflow: ellipsis;
        white-space: nowrap;
    }

    .archive-classroom-label {
        display: inline-block;
        color: var(--text-muted);
        font-size: 11px;
    }

    .archive-card-arrow {
        flex-shrink: 0;
        color: var(--text-muted);
        font-size: 21px;
        transition: color 0.2s, transform 0.2s;
    }

    .archive-classroom-card:hover .archive-card-arrow {
        color: #8bcf91;
        transform: translateX(3px);
    }

    /* Empty state */

    .archive-empty-state {
        display: flex;
        flex-direction: column;
        align-items: center;
        justify-content: center;
        min-height: 260px;
        padding: 30px 20px;
        border: 1px dashed var(--border);
        border-radius: 13px;
        background: var(--surface);
        text-align: center;
    }

    .archive-empty-icon {
        margin-bottom: 13px;
        font-size: 35px;
        opacity: 0.75;
    }

    .archive-empty-state h3 {
        margin: 0 0 8px;
        color: var(--text-primary);
        font-size: 16px;
        font-weight: 650;
    }

    .archive-empty-state p {
        max-width: 350px;
        margin: 0;
        color: var(--text-muted);
        font-size: 13px;
        line-height: 1.6;
    }

    @media (max-width: 600px) {

        .archive-page {
            padding: 18px 12px 30px;
        }

        .archive-header h2 {
            font-size: 22px;
        }

        .archive-tabs {
            gap: 2px;
        }

        .archive-tab {
            flex: 1;
            justify-content: center;
            gap: 6px;
            padding: 10px 7px;
            font-size: 11px;
        }

        .archive-classroom-card {
            gap: 12px;
            padding: 13px;
        }

        .archive-classroom-icon {
            width: 42px;
            height: 42px;
        }

    }

</style>

<script>

    (function () {

        const tabs = document.querySelectorAll(".archive-tab");
        const contents = document.querySelectorAll(".archive-content");

        tabs.forEach(function (tab) {

            tab.addEventListener("click", function () {

                const selectedTab = tab.dataset.tab;

                tabs.forEach(function (item) {
                    item.classList.remove("active");
                });

                contents.forEach(function (content) {
                    content.classList.remove("active");
                });

                tab.classList.add("active");

                document.getElementById(selectedTab + "Content")
                    .classList.add("active");

            });

        });

    })();

</script>