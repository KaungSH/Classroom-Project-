<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<c:set var="contextPath" value="${pageContext.request.contextPath}" />

<div class="delete-page">

    <div class="delete-card">

        <!-- Warning icon -->
        <div class="delete-icon">
            <i class="bi bi-trash3"></i>
        </div>

        <!-- Heading -->
        <div class="delete-heading">
            <span class="delete-eyebrow">Confirmation required</span>

            <h1>Move ${item} to Trash?</h1>

            <p>
                You are about to move this
                <strong><c:out value="${fn:toLowerCase(item)}" /></strong>
                to the classroom trash.
            </p>
        </div>

        <!-- Warning message -->
        <div class="delete-warning">
            <i class="bi bi-info-circle"></i>

            <div>
                <strong>This item will be moved to Trash</strong>
                <span>
                    It will no longer appear in the classroom.
                    You may be able to restore it later from the trash.
                </span>
            </div>
        </div>

        <!-- Actions -->
        <div class="delete-actions">

            <a href="${contextPath}/classrooms?id=${classroomId}"
               class="delete-cancel-button">
                <i class="bi bi-arrow-left"></i>
                Cancel
            </a>

            <form method="post"
                  action="${contextPath}/${link}/delete"
                  class="delete-confirm-form">

                <input type="hidden"
                       name="id"
                       value="<c:out value='${id}' />" />

                <button type="submit" class="delete-confirm-button">
                    <i class="bi bi-trash3"></i>
                    Move to Trash
                </button>

            </form>

        </div>

    </div>

</div>

<style>
.delete-page {
    width: 100%;
    min-height: 55vh;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 35px 18px;
    color: var(--text-main);
}

.delete-card {
    width: 100%;
    max-width: 510px;
    padding: 35px;
    border: 1px solid var(--border);
    border-radius: 20px;
    background: var(--surface);
    box-shadow: 0 12px 35px rgba(0, 0, 0, .07);
    text-align: center;
}

/* Warning icon */

.delete-icon {
    width: 68px;
    height: 68px;
    display: flex;
    align-items: center;
    justify-content: center;
    margin: 0 auto 22px;
    border: 1px solid rgba(224, 91, 91, .2);
    border-radius: 20px;
    background: rgba(224, 91, 91, .1);
    color: #e05b5b;
    font-size: 1.8rem;
}

/* Heading */

.delete-heading {
    margin-bottom: 24px;
}

.delete-eyebrow {
    display: inline-block;
    margin-bottom: 9px;
    color: #e05b5b;
    font-size: .73rem;
    font-weight: 800;
    letter-spacing: 1.2px;
    text-transform: uppercase;
}

.delete-heading h1 {
    margin: 0;
    color: var(--text-main);
    font-size: clamp(1.45rem, 4vw, 1.8rem);
    font-weight: 800;
    letter-spacing: -.6px;
}

.delete-heading p {
    max-width: 390px;
    margin: 12px auto 0;
    color: var(--text-muted);
    font-size: .9rem;
    line-height: 1.65;
}

.delete-heading p strong {
    color: var(--text-main);
    font-weight: 750;
}

/* Warning message */

.delete-warning {
    display: flex;
    align-items: flex-start;
    gap: 12px;
    padding: 15px;
    margin-bottom: 26px;
    border: 1px solid rgba(224, 91, 91, .2);
    border-radius: 12px;
    background: rgba(224, 91, 91, .06);
    color: #e05b5b;
    text-align: left;
}

.delete-warning > i {
    flex-shrink: 0;
    margin-top: 2px;
    font-size: 1.1rem;
}

.delete-warning div {
    display: flex;
    flex-direction: column;
    gap: 4px;
}

.delete-warning strong {
    font-size: .84rem;
    font-weight: 750;
}

.delete-warning span {
    color: var(--text-muted);
    font-size: .8rem;
    line-height: 1.5;
}

/* Actions */

.delete-actions {
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 11px;
}

.delete-confirm-form {
    margin: 0;
}

.delete-cancel-button,
.delete-confirm-button {
    min-height: 43px;
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 8px;
    padding: 10px 17px;
    border-radius: 10px;
    font: inherit;
    font-size: .85rem;
    font-weight: 700;
    text-decoration: none;
    cursor: pointer;
    transition: background .18s ease,
                border-color .18s ease,
                color .18s ease,
                transform .18s ease;
}

.delete-cancel-button {
    border: 1px solid var(--border);
    background: var(--surface-soft);
    color: var(--text-main);
}

.delete-cancel-button:hover {
    border-color: var(--accent);
    background: var(--surface);
    color: var(--text-main);
    transform: translateY(-1px);
}

.delete-confirm-button {
    border: 1px solid #d94f4f;
    background: #d94f4f;
    color: #fff;
}

.delete-confirm-button:hover {
    border-color: #c83e3e;
    background: #c83e3e;
    color: #fff;
    transform: translateY(-1px);
}

/* Responsive */

@media (max-width: 520px) {
    .delete-page {
        min-height: 45vh;
        padding: 20px 10px;
    }

    .delete-card {
        padding: 27px 19px;
        border-radius: 16px;
    }

    .delete-icon {
        width: 59px;
        height: 59px;
        margin-bottom: 18px;
        font-size: 1.55rem;
    }

    .delete-actions {
        flex-direction: column-reverse;
        align-items: stretch;
    }

    .delete-cancel-button,
    .delete-confirm-button {
        width: 100%;
    }
}
</style>