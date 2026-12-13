<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<c:set var="contextPath" value="${pageContext.request.contextPath}" />

<div class="trash-page">

    <div class="trash-header">
        <div>
            <h2>Trash</h2>
            <p>Deleted assignments and announcements from your classrooms.</p>
        </div>
    </div>

    <div class="trash-tabs">
        <button type="button"
                class="trash-tab active"
                data-tab="assignments">
            Assignments
            <span class="trash-count">${fn:length(assignments)}</span>
        </button>

        <button type="button"
                class="trash-tab"
                data-tab="announcements">
            Announcements
            <span class="trash-count">${fn:length(announcements)}</span>
        </button>
    </div>

    <!-- ASSIGNMENTS -->
    <section class="trash-panel active" id="assignments-panel">

        <c:choose>
            <c:when test="${not empty assignments}">
                <div class="trash-list">

                    <c:forEach var="assignment" items="${assignments}">
                        <article class="trash-card">

                            <div class="trash-card-main">
                                <div class="trash-card-heading">
                                    <h3>
                                        <c:out value="${assignment.title}" />
                                    </h3>
                                    <span class="trash-type assignment-type">
                                        Assignment
                                    </span>
                                </div>

                                <c:if test="${not empty assignment.description}">
                                    <p class="trash-description">
                                        <c:out value="${assignment.description}" />
                                    </p>
                                </c:if>

                                <div class="trash-meta">
                                    <span>
                                        <i class="bi bi-book"></i>
                                        <c:out value="${assignment.classroomName}" />
                                    </span>

                                    <span>
                                        <i class="bi bi-calendar-event"></i>
                                        Due:
                                        <c:out value="${assignment.dueDate}" />
                                    </span>

                                    <span>
                                        <i class="bi bi-award"></i>
                                        Max score:
                                        <c:out value="${assignment.maxScore}" />
                                    </span>
                                </div>

                                <div class="trash-deletion-info">
                                    <span>
                                        <i class="bi bi-trash"></i>
                                        Deleted:
                                        <c:choose>
                                            <c:when test="${not empty assignment.deletedAt}">
                                                <c:out value="${assignment.deletedAt}" />
                                            </c:when>
                                            <c:otherwise>Unknown date</c:otherwise>
                                        </c:choose>
                                    </span>

                                </div>
                            </div>

                            <div class="trash-card-actions">

                                <form action="${contextPath}/assignments/recover"
                                      method="post"
                                      class="trash-action-form"
                                      data-confirm-title="Recover assignment?"
                                      data-confirm-message="This assignment will be restored to its classroom."
                                      data-confirm-button="Recover"
                                      data-confirm-type="recover">

                                    <input type="hidden"
                                           name="id"
                                           value="${assignment.assignmentId}" />

                                    <button type="submit" class="trash-btn recover-btn">
                                        <i class="bi bi-arrow-counterclockwise"></i>
                                        Recover
                                    </button>
                                </form>

                                <form action="${contextPath}/assignments/permdelete"
                                      method="post"
                                      class="trash-action-form"
                                      data-confirm-title="Delete permanently?"
                                      data-confirm-message="This assignment will be permanently deleted. This action cannot be undone."
                                      data-confirm-button="Delete permanently"
                                      data-confirm-type="delete">

                                    <input type="hidden"
                                           name="id"
                                           value="${assignment.assignmentId}" />

                                    <button type="submit" class="trash-btn delete-btn">
                                        <i class="bi bi-trash3"></i>
                                        Delete permanently
                                    </button>
                                </form>

                            </div>
                        </article>
                    </c:forEach>

                </div>
            </c:when>

            <c:otherwise>
                <div class="trash-empty">
                    <i class="bi bi-trash3"></i>
                    <h3>No deleted assignments</h3>
                    <p>Assignments you delete will appear here.</p>
                </div>
            </c:otherwise>
        </c:choose>

    </section>

    <!-- ANNOUNCEMENTS -->
    <section class="trash-panel" id="announcements-panel">

        <c:choose>
            <c:when test="${not empty announcements}">
                <div class="trash-list">

                    <c:forEach var="announcement" items="${announcements}">
                        <article class="trash-card">

                            <div class="trash-card-main">
                                <div class="trash-card-heading">
                                    <h3>
                                        <c:out value="${announcement.title}" />
                                    </h3>
                                    <span class="trash-type announcement-type">
                                        Announcement
                                    </span>
                                </div>

                                <p class="trash-description announcement-content">
                                    <c:out value="${announcement.content}" />
                                </p>

                                <div class="trash-meta">
                                    <span>
                                        <i class="bi bi-book"></i>
                                        <c:out value="${announcement.classroomName}" />
                                    </span>

                                    <c:if test="${not empty announcement.username}">
                                        <span>
                                            <i class="bi bi-person"></i>
                                            Posted by:
                                            <c:out value="${announcement.username}" />
                                        </span>
                                    </c:if>
                                </div>

                                <div class="trash-deletion-info">
                                    <span>
                                        <i class="bi bi-trash"></i>
                                        Deleted:
                                        <c:choose>
                                            <c:when test="${not empty announcement.deletedAt}">
                                                <c:out value="${announcement.deletedAt}" />
                                            </c:when>
                                            <c:otherwise>Unknown date</c:otherwise>
                                        </c:choose>
                                    </span>

                                </div>
                            </div>

                            <div class="trash-card-actions">

                                <form action="${contextPath}/announcements/recover"
                                      method="post"
                                      class="trash-action-form"
                                      data-confirm-title="Recover announcement?"
                                      data-confirm-message="This announcement will be restored to its classroom."
                                      data-confirm-button="Recover"
                                      data-confirm-type="recover">

                                    <input type="hidden"
                                           name="id"
                                           value="${announcement.announcementId}" />

                                    <button type="submit" class="trash-btn recover-btn">
                                        <i class="bi bi-arrow-counterclockwise"></i>
                                        Recover
                                    </button>
                                </form>

                                <form action="${contextPath}/announcements/permdelete"
                                      method="post"
                                      class="trash-action-form"
                                      data-confirm-title="Delete permanently?"
                                      data-confirm-message="This announcement will be permanently deleted. This action cannot be undone."
                                      data-confirm-button="Delete permanently"
                                      data-confirm-type="delete">

                                    <input type="hidden"
                                           name="id"
                                           value="${announcement.announcementId}" />

                                    <button type="submit" class="trash-btn delete-btn">
                                        <i class="bi bi-trash3"></i>
                                        Delete permanently
                                    </button>
                                </form>

                            </div>
                        </article>
                    </c:forEach>

                </div>
            </c:when>

            <c:otherwise>
                <div class="trash-empty">
                    <i class="bi bi-trash3"></i>
                    <h3>No deleted announcements</h3>
                    <p>Announcements you delete will appear here.</p>
                </div>
            </c:otherwise>
        </c:choose>

    </section>

</div>


<!-- CONFIRMATION POPUP -->
<div class="trash-modal-overlay" id="trashConfirmModal" aria-hidden="true">

    <div class="trash-modal" role="dialog" aria-modal="true"
         aria-labelledby="trashModalTitle">

        <div class="trash-modal-icon" id="trashModalIcon">
            <i class="bi bi-arrow-counterclockwise"></i>
        </div>

        <div class="trash-modal-content">
            <h3 id="trashModalTitle">Are you sure?</h3>
            <p id="trashModalMessage">Please confirm this action.</p>
        </div>

        <div class="trash-modal-actions">
            <button type="button" class="trash-modal-cancel" id="trashModalCancel">
                Cancel
            </button>

            <button type="button" class="trash-modal-confirm" id="trashModalConfirm">
                Confirm
            </button>
        </div>

    </div>
</div>


<style>
/* PAGE */
.trash-page {
    width: 100%;
    color: var(--text-main);
}

.trash-header {
    margin-bottom: 24px;
}

.trash-header h2 {
    font-size: 1.65rem;
    font-weight: 700;
    margin: 0 0 6px;
    color: var(--text-main);
}

.trash-header p {
    color: var(--text-muted);
    font-size: .92rem;
    margin: 0;
}

/* TABS */
.trash-tabs {
    display: flex;
    gap: 8px;
    border-bottom: 1px solid var(--border);
    margin-bottom: 22px;
}

.trash-tab {
    display: inline-flex;
    align-items: center;
    gap: 9px;
    padding: 11px 15px;
    border: none;
    border-bottom: 2px solid transparent;
    background: transparent;
    color: var(--text-muted);
    font-size: .92rem;
    font-weight: 600;
    cursor: pointer;
    transition: color .2s, border-color .2s;
    margin-bottom: -1px;
}

.trash-tab:hover {
    color: var(--text-main);
}

.trash-tab.active {
    color: var(--accent);
    border-bottom-color: var(--accent);
}

.trash-count {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    min-width: 21px;
    height: 21px;
    padding: 0 6px;
    border-radius: 20px;
    background: var(--surface-soft);
    color: var(--text-muted);
    font-size: .72rem;
    font-weight: 700;
}

/* PANELS */
.trash-panel {
    display: none;
}

.trash-panel.active {
    display: block;
}

/* CARD LIST */
.trash-list {
    display: flex;
    flex-direction: column;
    gap: 14px;
}

.trash-card {
    display: flex;
    justify-content: space-between;
    align-items: flex-start;
    gap: 22px;
    padding: 19px 21px;
    background: var(--surface);
    border: 1px solid var(--border);
    border-radius: 13px;
    transition: border-color .2s, transform .2s;
}

.trash-card:hover {
    border-color: var(--accent);
}

.trash-card-main {
    min-width: 0;
    flex: 1;
}

.trash-card-heading {
    display: flex;
    align-items: center;
    flex-wrap: wrap;
    gap: 10px;
    margin-bottom: 9px;
}

.trash-card-heading h3 {
    margin: 0;
    color: var(--text-main);
    font-size: 1.02rem;
    font-weight: 650;
    overflow-wrap: anywhere;
}

.trash-type {
    display: inline-flex;
    align-items: center;
    padding: 4px 9px;
    border-radius: 20px;
    font-size: .7rem;
    font-weight: 650;
    white-space: nowrap;
}

.assignment-type {
    background: rgba(100, 149, 237, .12);
    color: #6d9ce8;
}

.announcement-type {
    background: rgba(166, 227, 161, .13);
    color: var(--accent);
}

.trash-description {
    margin: 0 0 13px;
    color: var(--text-muted);
    font-size: .88rem;
    line-height: 1.55;
    overflow-wrap: anywhere;
    white-space: pre-wrap;
}

.announcement-content {
    max-height: 100px;
    overflow: hidden;
}

.trash-meta {
    display: flex;
    flex-wrap: wrap;
    gap: 9px 18px;
    margin-top: 10px;
}

.trash-meta span,
.trash-deletion-info span {
    display: inline-flex;
    align-items: center;
    gap: 6px;
    color: var(--text-muted);
    font-size: .78rem;
}

.trash-meta i,
.trash-deletion-info i {
    font-size: .85rem;
}

.trash-deletion-info {
    display: flex;
    flex-wrap: wrap;
    gap: 8px 18px;
    margin-top: 13px;
    padding-top: 11px;
    border-top: 1px solid var(--border);
}

/* ACTIONS */
.trash-card-actions {
    display: flex;
    flex-direction: column;
    gap: 8px;
    flex-shrink: 0;
    min-width: 155px;
}

.trash-action-form {
    margin: 0;
}

.trash-btn {
    display: inline-flex;
    justify-content: center;
    align-items: center;
    gap: 7px;
    width: 100%;
    padding: 9px 12px;
    border-radius: 8px;
    font-size: .8rem;
    font-weight: 650;
    cursor: pointer;
    transition: background .2s, border-color .2s, color .2s;
}

.recover-btn {
    background: rgba(166, 227, 161, .12);
    border: 1px solid rgba(166, 227, 161, .35);
    color: var(--accent);
}

.recover-btn:hover {
    background: rgba(166, 227, 161, .22);
}

.delete-btn {
    background: transparent;
    border: 1px solid var(--border);
    color: #dc7777;
}

.delete-btn:hover {
    background: rgba(220, 119, 119, .1);
    border-color: #dc7777;
}

/* EMPTY STATE */
.trash-empty {
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    text-align: center;
    padding: 55px 20px;
    border: 1px dashed var(--border);
    border-radius: 13px;
    background: var(--surface);
}

.trash-empty > i {
    font-size: 2.1rem;
    color: var(--text-muted);
    opacity: .65;
    margin-bottom: 13px;
}

.trash-empty h3 {
    margin: 0 0 6px;
    font-size: 1rem;
    color: var(--text-main);
}

.trash-empty p {
    margin: 0;
    color: var(--text-muted);
    font-size: .85rem;
}

/* CONFIRMATION MODAL */
.trash-modal-overlay {
    position: fixed;
    inset: 0;
    z-index: 9999;
    display: flex;
    justify-content: center;
    align-items: center;
    padding: 18px;
    background: rgba(0, 0, 0, .42);
    opacity: 0;
    visibility: hidden;
    transition: opacity .18s ease, visibility .18s ease;
}

.trash-modal-overlay.show {
    opacity: 1;
    visibility: visible;
}

.trash-modal {
    width: 100%;
    max-width: 360px;
    padding: 23px;
    border: 1px solid var(--border);
    border-radius: 14px;
    background: var(--surface);
    box-shadow: 0 14px 45px rgba(0, 0, 0, .2);
    transform: translateY(8px) scale(.98);
    transition: transform .18s ease;
}

.trash-modal-overlay.show .trash-modal {
    transform: translateY(0) scale(1);
}

.trash-modal-icon {
    display: flex;
    align-items: center;
    justify-content: center;
    width: 39px;
    height: 39px;
    margin-bottom: 14px;
    border-radius: 11px;
    background: rgba(166, 227, 161, .14);
    color: var(--accent);
    font-size: 1.15rem;
}

.trash-modal-icon.delete {
    background: rgba(220, 119, 119, .13);
    color: #dc7777;
}

.trash-modal-content h3 {
    margin: 0 0 7px;
    color: var(--text-main);
    font-size: 1.05rem;
    font-weight: 700;
}

.trash-modal-content p {
    margin: 0;
    color: var(--text-muted);
    font-size: .86rem;
    line-height: 1.5;
}

.trash-modal-actions {
    display: flex;
    justify-content: flex-end;
    gap: 9px;
    margin-top: 22px;
}

.trash-modal-actions button {
    padding: 8px 13px;
    border-radius: 8px;
    font-size: .82rem;
    font-weight: 650;
    cursor: pointer;
    transition: background .2s;
}

.trash-modal-cancel {
    background: var(--surface-soft);
    border: 1px solid var(--border);
    color: var(--text-main);
}

.trash-modal-cancel:hover {
    background: var(--border);
}

.trash-modal-confirm {
    background: var(--accent);
    border: 1px solid var(--accent);
    color: #1e2a24;
}

.trash-modal-confirm.delete {
    background: #c85e5e;
    border-color: #c85e5e;
    color: white;
}

.trash-modal-confirm:hover {
    filter: brightness(.94);
}

/* RESPONSIVE */
@media (max-width: 700px) {
    .trash-card {
        flex-direction: column;
        gap: 16px;
    }

    .trash-card-actions {
        flex-direction: row;
        width: 100%;
    }

    .trash-action-form {
        flex: 1;
    }

    .trash-btn {
        height: 100%;
        font-size: .75rem;
        padding: 9px 7px;
    }
}

@media (max-width: 430px) {
    .trash-card-actions {
        flex-direction: column;
    }

    .trash-tabs {
        gap: 0;
    }

    .trash-tab {
        padding: 10px 9px;
        font-size: .83rem;
    }
}
</style>


<script>
document.addEventListener("DOMContentLoaded", function () {

    /* TAB SWITCHING */
    const tabs = document.querySelectorAll(".trash-tab");
    const panels = document.querySelectorAll(".trash-panel");

    tabs.forEach(function (tab) {
        tab.addEventListener("click", function () {

            const target = tab.dataset.tab;

            tabs.forEach(function (item) {
                item.classList.remove("active");
            });

            panels.forEach(function (panel) {
                panel.classList.remove("active");
            });

            tab.classList.add("active");

            const targetPanel = document.getElementById(target + "-panel");

            if (targetPanel) {
                targetPanel.classList.add("active");
            }
        });
    });


    /* CONFIRMATION POPUP */
    const modal = document.getElementById("trashConfirmModal");
    const modalTitle = document.getElementById("trashModalTitle");
    const modalMessage = document.getElementById("trashModalMessage");
    const modalIcon = document.getElementById("trashModalIcon");
    const modalConfirm = document.getElementById("trashModalConfirm");
    const modalCancel = document.getElementById("trashModalCancel");

    let pendingForm = null;

    function closeModal() {
        modal.classList.remove("show");
        modal.setAttribute("aria-hidden", "true");
        pendingForm = null;
    }

    document.querySelectorAll(".trash-action-form").forEach(function (form) {

        form.addEventListener("submit", function (event) {

            event.preventDefault();

            pendingForm = form;

            const title = form.dataset.confirmTitle;
            const message = form.dataset.confirmMessage;
            const buttonText = form.dataset.confirmButton;
            const type = form.dataset.confirmType;

            modalTitle.textContent = title;
            modalMessage.textContent = message;
            modalConfirm.textContent = buttonText;

            if (type === "delete") {
                modalIcon.classList.add("delete");
                modalIcon.innerHTML = '<i class="bi bi-exclamation-triangle"></i>';
                modalConfirm.classList.add("delete");
            } else {
                modalIcon.classList.remove("delete");
                modalIcon.innerHTML = '<i class="bi bi-arrow-counterclockwise"></i>';
                modalConfirm.classList.remove("delete");
            }

            modal.classList.add("show");
            modal.setAttribute("aria-hidden", "false");
            modalCancel.focus();
        });

    });

    modalConfirm.addEventListener("click", function () {

        if (pendingForm) {
            const form = pendingForm;
            closeModal();
            form.submit();
        }

    });

    modalCancel.addEventListener("click", closeModal);

    modal.addEventListener("click", function (event) {
        if (event.target === modal) {
            closeModal();
        }
    });

    document.addEventListener("keydown", function (event) {
        if (event.key === "Escape" && modal.classList.contains("show")) {
            closeModal();
        }
    });

});
</script>