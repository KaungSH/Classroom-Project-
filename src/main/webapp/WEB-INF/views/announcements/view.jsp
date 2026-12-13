<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<c:set var="contextPath" value="${pageContext.request.contextPath}" />

<%-- Count only comments visible to the current user. --%>
<c:set var="visibleCommentCount" value="0" />

<c:forEach var="comment" items="${comments}">
    <c:if test="${not comment.isPrivate}">
        <c:set var="visibleCommentCount"
               value="${visibleCommentCount + 1}" />
    </c:if>
</c:forEach>

<c:forEach var="comment" items="${privateComments}">
    <c:if test="${currentMembershipId eq announcement.membershipId
        or currentMembershipId eq comment.membershipId}">
        <c:set var="visibleCommentCount"
               value="${visibleCommentCount + 1}" />
    </c:if>
</c:forEach>


<div class="announcement-view-page">

    <div class="announcement-view-header">
        <a href="${contextPath}/classrooms?id=${announcement.classroomId}"
           class="announcement-back-link">
            <span class="announcement-back-arrow">&#8592;</span>
            Back to classroom
        </a>
    </div>

    <div class="announcement-view-card">

        <div class="announcement-view-title-area">

            <div class="announcement-view-title">
                <h2><c:out value="${announcement.title}" /></h2>

                <p class="announcement-view-meta">
                    Posted by
                    <strong><c:out value="${announcement.username}" /></strong>
                    <span class="announcement-meta-dot">&#8226;</span>
                    <c:out value="${announcement.createdAtFormatted}" />
                </p>
            </div>

            <c:if test="${currentMembershipId eq announcement.membershipId}">
                <div class="announcement-owner-label">
                    Your announcement
                </div>
            </c:if>

        </div>

        <div class="announcement-view-content">
            <c:out value="${announcement.content}" />
        </div>

        <c:if test="${not empty attachments}">
            <div class="announcement-view-attachments">

                <h4>
                    <span>&#128206;</span>
                    Attachments
                    <span class="announcement-view-attachment-count">
                        (${fn:length(attachments)})
                    </span>
                </h4>

                <div class="announcement-view-attachment-list">
                    <c:forEach var="attachment" items="${attachments}">
                        <a href="${contextPath}/files/download?attachmentId=${attachment.attachmentId}"
                           class="announcement-view-attachment"
                           title="Download ${fn:escapeXml(attachment.filename)}">

                            <span class="announcement-view-file-icon">&#128196;</span>

                            <span class="announcement-view-file-name">
                                <c:out value="${attachment.filename}" />
                            </span>

                            <span class="announcement-view-file-open">
                                &#8599;
                            </span>
                        </a>
                    </c:forEach>
                </div>

            </div>
        </c:if>

    </div>


    <!-- Comments -->
    <div class="announcement-comments-section">

        <div class="announcement-comments-header">

            <div>
                <h3>Comments</h3>
                <p>
                    <c:out value="${visibleCommentCount}" />
                    comments visible to you
                </p>
            </div>

            <button type="button"
                    class="announcement-comment-create-button"
                    id="openCreateComment">
                <span>+</span>
                Add comment
            </button>

        </div>


        <div class="announcement-comment-list">

            <%-- PUBLIC COMMENTS --%>
            <c:forEach var="comment" items="${comments}">

                <c:if test="${not comment.isPrivate}">

                    <c:if test="${not empty comment.profileImgPath}">
                        <c:url var="commentProfileImageUrl"
                               value="/uploaded_images/${comment.profileImgPath}" />
                    </c:if>

                    <div class="announcement-comment-card">

                        <div class="announcement-comment-top">

                            <div class="announcement-comment-author">

                                <div class="announcement-comment-avatar">

                                    <span class="announcement-comment-avatar-fallback">
                                        <c:choose>
                                            <c:when test="${not empty comment.username}">
                                                <c:out value="${fn:toUpperCase(fn:substring(comment.username, 0, 1))}" />
                                            </c:when>
                                            <c:otherwise>?</c:otherwise>
                                        </c:choose>
                                    </span>

                                    <c:if test="${not empty comment.profileImgPath}">
                                        <img
                                            src="${commentProfileImageUrl}"
                                            alt="${fn:escapeXml(comment.username)}"
                                            onerror="this.style.display='none';"
                                        />
                                    </c:if>

                                </div>

                                <div class="announcement-comment-author-info">

                                    <strong>
                                        <c:out value="${comment.username}" />

                                        <c:if test="${currentMembershipId eq comment.membershipId}">
                                            <span class="announcement-comment-you-label">(You)</span>
                                        </c:if>
                                    </strong>

                                    <span>
                                        <c:out value="${comment.createdAtFormatted}" />

                                        <c:if test="${not empty comment.editedAt}">
                                            <span class="announcement-comment-edited">
                                                (edited <c:out value="${comment.editedAtFormatted}" />)
                                            </span>
                                        </c:if>
                                    </span>

                                </div>

                            </div>

                            <div class="announcement-comment-actions">

                                <c:if test="${currentMembershipId eq comment.membershipId}">

                                    <div class="announcement-comment-menu">

                                        <button type="button"
                                                class="announcement-comment-menu-button"
                                                aria-label="Comment options">
                                            &#8942;
                                        </button>

                                        <div class="announcement-comment-menu-dropdown">

                                            <button type="button"
                                                    class="comment-edit-trigger"
                                                    data-comment-id="${comment.commentId}"
                                                    data-content="${fn:escapeXml(comment.content)}"
                                                    data-private="false">
                                                &#9998; Edit
                                            </button>

                                            <button type="button"
                                                    class="comment-delete-trigger danger-action"
                                                    data-comment-id="${comment.commentId}">
                                                &#128465; Delete
                                            </button>

                                        </div>

                                    </div>

                                </c:if>

                            </div>

                        </div>

                        <div class="announcement-comment-content">
                            <c:out value="${comment.content}" />
                        </div>

                    </div>

                </c:if>

            </c:forEach>


            <%-- PRIVATE COMMENTS --%>
            <%--
                A private comment is visible only when:
                1. The current user created the announcement, OR
                2. The current user created the comment.
            --%>
            <c:forEach var="comment" items="${privateComments}">

                <c:if test="${currentMembershipId eq announcement.membershipId
                    or currentMembershipId eq comment.membershipId}">

                    <c:if test="${not empty comment.profileImgPath}">
                        <c:url var="privateCommentProfileImageUrl"
                               value="/uploaded_images/${comment.profileImgPath}" />
                    </c:if>

                    <div class="announcement-comment-card announcement-private-comment-card">

                        <div class="announcement-comment-top">

                            <div class="announcement-comment-author">

                                <div class="announcement-comment-avatar">

                                    <span class="announcement-comment-avatar-fallback">
                                        <c:choose>
                                            <c:when test="${not empty comment.username}">
                                                <c:out value="${fn:toUpperCase(fn:substring(comment.username, 0, 1))}" />
                                            </c:when>
                                            <c:otherwise>?</c:otherwise>
                                        </c:choose>
                                    </span>

                                    <c:if test="${not empty comment.profileImgPath}">
                                        <img
                                            src="${privateCommentProfileImageUrl}"
                                            alt="${fn:escapeXml(comment.username)}"
                                            onerror="this.style.display='none';"
                                        />
                                    </c:if>

                                </div>

                                <div class="announcement-comment-author-info">

                                    <strong>
                                        <c:out value="${comment.username}" />

                                        <c:if test="${currentMembershipId eq comment.membershipId}">
                                            <span class="announcement-comment-you-label">(You)</span>
                                        </c:if>
                                    </strong>

                                    <span>
                                        <c:out value="${comment.createdAtFormatted}" />

                                        <c:if test="${not empty comment.editedAt}">
                                            <span class="announcement-comment-edited">
                                                (edited <c:out value="${comment.editedAtFormatted}" />)
                                            </span>
                                        </c:if>
                                    </span>

                                </div>

                            </div>

                            <div class="announcement-comment-actions">

                                <span class="announcement-private-tag">
                                    <span>&#128274;</span>
                                    Private
                                </span>

                                <c:if test="${currentMembershipId eq comment.membershipId}">

                                    <div class="announcement-comment-menu">

                                        <button type="button"
                                                class="announcement-comment-menu-button"
                                                aria-label="Comment options">
                                            &#8942;
                                        </button>

                                        <div class="announcement-comment-menu-dropdown">

                                            <button type="button"
                                                    class="comment-edit-trigger"
                                                    data-comment-id="${comment.commentId}"
                                                    data-content="${fn:escapeXml(comment.content)}"
                                                    data-private="true">
                                                &#9998; Edit
                                            </button>

                                            <button type="button"
                                                    class="comment-delete-trigger danger-action"
                                                    data-comment-id="${comment.commentId}">
                                                &#128465; Delete
                                            </button>

                                        </div>

                                    </div>

                                </c:if>

                            </div>

                        </div>

                        <div class="announcement-comment-content">
                            <c:out value="${comment.content}" />
                        </div>

                    </div>

                </c:if>

            </c:forEach>


            <c:if test="${visibleCommentCount eq 0}">
                <div class="announcement-comments-empty">
                    <div class="announcement-empty-icon">&#128172;</div>
                    <h4>No comments yet</h4>
                    <p>Be the first to join the discussion.</p>
                </div>
            </c:if>

        </div>

    </div>

</div>


<!-- Create comment modal -->
<div class="announcement-modal-overlay" id="createCommentModal">

    <div class="announcement-modal">

        <div class="announcement-modal-header">
            <div>
                <h3>Add a comment</h3>
                <p>Share your thoughts on this announcement.</p>
            </div>

            <button type="button"
                    class="announcement-modal-close"
                    data-close-modal="createCommentModal">
                &times;
            </button>
        </div>

        <form action="${contextPath}/announcements/comments"
              method="POST"
              id="createCommentForm">

            <input type="hidden"
                   name="announcementId"
                   value="${announcement.announcementId}" />

            <div class="announcement-modal-body">

                <label for="newCommentContent">Your comment</label>

                <textarea id="newCommentContent"
                          name="content"
                          class="announcement-form-control announcement-comment-textarea"
                          placeholder="Write something..."
                          required></textarea>

                <label class="announcement-private-checkbox">
                    <input type="checkbox"
                           name="isPrivate"
                           value="true" />

                    <span>
                        <strong>Private comment</strong>
                        <small>
                            Only you and the announcement creator can see this comment.
                        </small>
                    </span>
                </label>

                <input type="hidden" name="isPrivate" value="false" />

            </div>

            <div class="announcement-modal-actions">
                <button type="button"
                        class="announcement-modal-cancel"
                        data-close-modal="createCommentModal">
                    Cancel
                </button>

                <button type="submit"
                        class="announcement-modal-confirm">
                    Post comment
                </button>
            </div>

        </form>

    </div>

</div>


<!-- Edit comment modal -->
<div class="announcement-modal-overlay" id="editCommentModal">

    <div class="announcement-modal">

        <div class="announcement-modal-header">
            <div>
                <h3>Edit comment</h3>
                <p>Update your comment.</p>
            </div>

            <button type="button"
                    class="announcement-modal-close"
                    data-close-modal="editCommentModal">
                &times;
            </button>
        </div>

        <form action="${contextPath}/announcements/comments/edit"
              method="POST"
              id="editCommentForm">

            <input type="hidden"
                   name="commentId"
                   id="editCommentId" />

            <div class="announcement-modal-body">

                <label for="editCommentContent">Your comment</label>

                <textarea id="editCommentContent"
                          name="content"
                          class="announcement-form-control announcement-comment-textarea"
                          required></textarea>

                <label class="announcement-private-checkbox">
                    <input type="checkbox"
                           name="isPrivate"
                           value="true"
                           id="editCommentPrivate" />

                    <span>
                        <strong>Private comment</strong>
                        <small>
                            Only you and the announcement creator can see this comment.
                        </small>
                    </span>
                </label>

                <input type="hidden" name="isPrivate" value="false" />

            </div>

            <div class="announcement-modal-actions">

                <button type="button"
                        class="announcement-modal-cancel"
                        data-close-modal="editCommentModal">
                    Cancel
                </button>

                <button type="submit"
                        class="announcement-modal-confirm">
                    Save changes
                </button>

            </div>

        </form>

    </div>

</div>


<!-- Delete comment confirmation modal -->
<div class="announcement-modal-overlay" id="deleteCommentModal">

    <div class="announcement-modal announcement-delete-modal">

        <div class="announcement-modal-header">
            <div>
                <h3>Delete comment?</h3>
                <p>This action cannot be undone.</p>
            </div>

            <button type="button"
                    class="announcement-modal-close"
                    data-close-modal="deleteCommentModal">
                &times;
            </button>
        </div>

        <div class="announcement-modal-body">

            <div class="announcement-delete-warning">
                <span class="announcement-delete-warning-icon">&#9888;</span>

                <p>
                    Are you sure you want to permanently delete this comment?
                    Once deleted, it cannot be recovered.
                </p>
            </div>

        </div>

        <form action="${contextPath}/announcements/comments/delete"
              method="POST"
              id="deleteCommentForm">

            <input type="hidden"
                   name="commentId"
                   id="deleteCommentId" />

            <div class="announcement-modal-actions">

                <button type="button"
                        class="announcement-modal-cancel"
                        data-close-modal="deleteCommentModal">
                    Cancel
                </button>

                <button type="submit"
                        class="announcement-modal-delete">
                    Delete permanently
                </button>

            </div>

        </form>

    </div>

</div>


<style>

    .announcement-view-page {
        width: 100%;
        max-width: 900px;
        margin: 0 auto;
        padding: 25px 20px 45px;
        color: var(--text-primary);
    }

    .announcement-view-header {
        margin-bottom: 18px;
    }

    .announcement-back-link {
        display: inline-flex;
        align-items: center;
        gap: 8px;
        color: var(--text-muted);
        text-decoration: none;
        font-size: 14px;
        transition: color 0.2s;
    }

    .announcement-back-link:hover {
        color: #8bcf91;
    }

    .announcement-back-arrow {
        font-size: 19px;
    }

    .announcement-view-card {
        padding: 27px;
        border: 1px solid var(--border);
        border-radius: 15px;
        background: var(--surface);
        box-shadow: var(--shadow-lg);
    }

    .announcement-view-title-area {
        display: flex;
        justify-content: space-between;
        align-items: flex-start;
        gap: 15px;
        padding-bottom: 20px;
        border-bottom: 1px solid var(--border);
    }

    .announcement-view-title {
        min-width: 0;
    }

    .announcement-view-title h2 {
        margin: 0 0 10px;
        color: var(--text-primary);
        font-size: 25px;
        font-weight: 700;
        overflow-wrap: anywhere;
    }

    .announcement-view-meta {
        display: flex;
        flex-wrap: wrap;
        align-items: center;
        gap: 7px;
        margin: 0;
        color: var(--text-muted);
        font-size: 12px;
    }

    .announcement-view-meta strong {
        color: var(--text-primary);
    }

    .announcement-meta-dot {
        opacity: 0.6;
    }

    .announcement-owner-label {
        flex-shrink: 0;
        padding: 6px 10px;
        border-radius: 20px;
        background: rgba(139, 207, 145, 0.13);
        color: #76bd7e;
        font-size: 11px;
        font-weight: 650;
    }

    .announcement-view-content {
        padding: 23px 0;
        color: var(--text-primary);
        font-size: 14px;
        line-height: 1.8;
        overflow-wrap: anywhere;
        white-space: pre-wrap;
    }

    .announcement-view-attachments {
        padding-top: 19px;
        border-top: 1px solid var(--border);
    }

    .announcement-view-attachments h4 {
        display: flex;
        align-items: center;
        gap: 8px;
        margin: 0 0 13px;
        color: var(--text-primary);
        font-size: 14px;
    }

    .announcement-view-attachment-count {
        color: var(--text-muted);
        font-size: 12px;
        font-weight: 400;
    }

    .announcement-view-attachment-list {
        display: flex;
        flex-direction: column;
        gap: 8px;
    }

    .announcement-view-attachment {
        display: flex;
        align-items: center;
        gap: 12px;
        padding: 11px 13px;
        border: 1px solid var(--border);
        border-radius: 9px;
        background: var(--page-bg);
        color: var(--text-primary);
        text-decoration: none;
        transition: border-color 0.2s, background 0.2s;
    }

    .announcement-view-attachment:hover {
        border-color: #8bcf91;
        background: rgba(139, 207, 145, 0.06);
    }

    .announcement-view-file-icon {
        flex-shrink: 0;
        font-size: 20px;
    }

    .announcement-view-file-name {
        flex: 1;
        min-width: 0;
        overflow: hidden;
        font-size: 13px;
        font-weight: 600;
        text-overflow: ellipsis;
        white-space: nowrap;
    }

    .announcement-view-file-open {
        color: var(--text-muted);
        font-size: 17px;
    }


    /* Comments */

    .announcement-comments-section {
        margin-top: 30px;
    }

    .announcement-comments-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        gap: 15px;
        margin-bottom: 17px;
    }

    .announcement-comments-header h3 {
        margin: 0 0 5px;
        color: var(--text-primary);
        font-size: 20px;
        font-weight: 700;
    }

    .announcement-comments-header p {
        margin: 0;
        color: var(--text-muted);
        font-size: 12px;
    }

    .announcement-comment-create-button {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        gap: 7px;
        min-height: 38px;
        padding: 0 14px;
        border: none;
        border-radius: 8px;
        background: #A6E3A1;
        color: #17251a;
        font-family: inherit;
        font-size: 12px;
        font-weight: 650;
        cursor: pointer;
        transition: background 0.2s, transform 0.2s;
    }

    .announcement-comment-create-button:hover {
        background: #91d68b;
        transform: translateY(-1px);
    }

    .announcement-comment-create-button span {
        font-size: 17px;
    }

    .announcement-comment-list {
        display: flex;
        flex-direction: column;
        gap: 11px;
    }

    .announcement-comment-card {
        padding: 17px 19px;
        border: 1px solid var(--border);
        border-radius: 12px;
        background: var(--surface);
        transition: border-color 0.2s;
    }

    .announcement-comment-card:hover {
        border-color: rgba(139, 207, 145, 0.45);
    }

    /* Private comments have a different visual appearance. */
    .announcement-private-comment-card {
        border: 1px solid rgba(224, 170, 90, 0.42);
        border-left: 3px solid #d9a85e;
        background: rgba(224, 170, 90, 0.075);
    }

    .announcement-private-comment-card:hover {
        border-color: rgba(224, 170, 90, 0.65);
    }

    .announcement-comment-top {
        display: flex;
        justify-content: space-between;
        align-items: flex-start;
        gap: 12px;
    }

    .announcement-comment-author {
        display: flex;
        align-items: center;
        gap: 10px;
        min-width: 0;
    }

    .announcement-comment-avatar {
        position: relative;
        display: flex;
        flex-shrink: 0;
        align-items: center;
        justify-content: center;
        width: 38px;
        height: 38px;
        overflow: hidden;
        border-radius: 50%;
        background: rgba(139, 207, 145, 0.15);
        color: #76bd7e;
        font-size: 14px;
        font-weight: 700;
        text-transform: uppercase;
    }

    .announcement-comment-avatar-fallback {
        display: flex;
        align-items: center;
        justify-content: center;
        width: 100%;
        height: 100%;
    }

    .announcement-comment-avatar img {
        position: absolute;
        inset: 0;
        z-index: 1;
        display: block;
        width: 100%;
        height: 100%;
        object-fit: cover;
        border-radius: 50%;
    }

    .announcement-comment-author-info {
        display: flex;
        flex-direction: column;
        gap: 4px;
        min-width: 0;
    }

    .announcement-comment-author-info strong {
        color: var(--text-primary);
        font-size: 13px;
        overflow-wrap: anywhere;
    }

    .announcement-comment-you-label {
        color: var(--text-muted);
        font-size: 11px;
        font-weight: 400;
    }

    .announcement-comment-author-info > span {
        color: var(--text-muted);
        font-size: 11px;
    }

    .announcement-comment-edited {
        font-style: italic;
    }

    .announcement-comment-actions {
        display: flex;
        align-items: center;
        gap: 9px;
    }

    .announcement-private-tag {
        display: inline-flex;
        align-items: center;
        gap: 4px;
        padding: 5px 8px;
        border: 1px solid rgba(224, 170, 90, 0.35);
        border-radius: 20px;
        background: rgba(224, 170, 90, 0.12);
        color: #d9a85e;
        font-size: 10px;
        font-weight: 650;
        white-space: nowrap;
    }

    .announcement-comment-menu {
        position: relative;
    }

    .announcement-comment-menu-button {
        display: flex;
        align-items: center;
        justify-content: center;
        width: 30px;
        height: 30px;
        border: none;
        border-radius: 7px;
        background: transparent;
        color: var(--text-muted);
        font-size: 21px;
        cursor: pointer;
    }

    .announcement-comment-menu-button:hover {
        background: var(--page-bg);
        color: var(--text-primary);
    }

    .announcement-comment-menu-dropdown {
        display: none;
        position: absolute;
        top: 34px;
        right: 0;
        z-index: 10;
        min-width: 135px;
        padding: 5px;
        border: 1px solid var(--border);
        border-radius: 9px;
        background: var(--surface);
        box-shadow: var(--shadow-lg);
    }

    .announcement-comment-menu.open .announcement-comment-menu-dropdown {
        display: block;
    }

    .announcement-comment-menu-dropdown button {
        display: block;
        width: 100%;
        padding: 9px 10px;
        border: none;
        border-radius: 6px;
        background: transparent;
        color: var(--text-primary);
        text-align: left;
        font-family: inherit;
        font-size: 12px;
        cursor: pointer;
    }

    .announcement-comment-menu-dropdown button:hover {
        background: var(--page-bg);
    }

    .announcement-comment-menu-dropdown .danger-action {
        color: var(--danger);
    }

    .announcement-comment-content {
        margin-top: 13px;
        padding-left: 48px;
        color: var(--text-primary);
        font-size: 13px;
        line-height: 1.7;
        overflow-wrap: anywhere;
        white-space: pre-wrap;
    }

    .announcement-comments-empty {
        padding: 45px 15px;
        border: 1px dashed var(--border);
        border-radius: 12px;
        background: var(--surface);
        text-align: center;
    }

    .announcement-empty-icon {
        margin-bottom: 12px;
        font-size: 30px;
    }

    .announcement-comments-empty h4 {
        margin: 0 0 6px;
        color: var(--text-primary);
        font-size: 15px;
    }

    .announcement-comments-empty p {
        margin: 0;
        color: var(--text-muted);
        font-size: 12px;
    }


    /* Modals */

    .announcement-modal-overlay {
        display: none;
        position: fixed;
        inset: 0;
        z-index: 10000;
        align-items: center;
        justify-content: center;
        padding: 15px;
        background: rgba(0, 0, 0, 0.55);
        backdrop-filter: blur(3px);
    }

    .announcement-modal-overlay.active {
        display: flex;
    }

    .announcement-modal {
        width: 100%;
        max-width: 480px;
        max-height: 90vh;
        overflow-y: auto;
        border: 1px solid var(--border);
        border-radius: 15px;
        background: var(--surface);
        color: var(--text-primary);
        box-shadow: var(--shadow-lg);
        animation: announcementModalIn 0.18s ease-out;
    }

    @keyframes announcementModalIn {
        from {
            opacity: 0;
            transform: translateY(9px);
        }

        to {
            opacity: 1;
            transform: translateY(0);
        }
    }

    .announcement-modal-header {
        display: flex;
        justify-content: space-between;
        align-items: flex-start;
        gap: 15px;
        padding: 21px 22px;
        border-bottom: 1px solid var(--border);
    }

    .announcement-modal-header h3 {
        margin: 0 0 6px;
        color: var(--text-primary);
        font-size: 18px;
    }

    .announcement-modal-header p {
        margin: 0;
        color: var(--text-muted);
        font-size: 12px;
    }

    .announcement-modal-close {
        display: flex;
        align-items: center;
        justify-content: center;
        flex-shrink: 0;
        width: 30px;
        height: 30px;
        border: none;
        border-radius: 7px;
        background: transparent;
        color: var(--text-muted);
        font-size: 23px;
        cursor: pointer;
    }

    .announcement-modal-close:hover {
        background: var(--page-bg);
        color: var(--text-primary);
    }

    .announcement-modal-body {
        padding: 21px 22px;
    }

    .announcement-modal-body > label:not(.announcement-private-checkbox) {
        display: block;
        margin-bottom: 9px;
        color: var(--text-primary);
        font-size: 13px;
        font-weight: 650;
    }

    .announcement-form-control {
        display: block;
        width: 100%;
        box-sizing: border-box;
        padding: 12px 14px;
        border: 1px solid var(--border);
        border-radius: 9px;
        outline: none;
        background: var(--page-bg);
        color: var(--text-primary);
        font-family: inherit;
        font-size: 13px;
        transition: border-color 0.2s, box-shadow 0.2s;
    }

    .announcement-form-control:focus {
        border-color: #8bcf91;
        box-shadow: 0 0 0 3px rgba(139, 207, 145, 0.15);
    }

    .announcement-form-control::placeholder {
        color: var(--text-muted);
    }

    .announcement-comment-textarea {
        min-height: 125px;
        resize: vertical;
        line-height: 1.6;
    }

    .announcement-private-checkbox {
        display: flex;
        align-items: flex-start;
        gap: 10px;
        margin-top: 18px;
        padding: 13px;
        border: 1px solid var(--border);
        border-radius: 9px;
        background: var(--page-bg);
        cursor: pointer;
    }

    .announcement-private-checkbox input {
        width: 16px;
        height: 16px;
        margin: 2px 0 0;
        accent-color: #8bcf91;
        cursor: pointer;
    }

    .announcement-private-checkbox span {
        display: flex;
        flex-direction: column;
        gap: 4px;
    }

    .announcement-private-checkbox strong {
        color: var(--text-primary);
        font-size: 12px;
    }

    .announcement-private-checkbox small {
        color: var(--text-muted);
        font-size: 11px;
        line-height: 1.5;
    }

    .announcement-modal-actions {
        display: flex;
        justify-content: flex-end;
        gap: 9px;
        padding: 16px 22px;
        border-top: 1px solid var(--border);
    }

    .announcement-modal-cancel,
    .announcement-modal-confirm,
    .announcement-modal-delete {
        min-height: 38px;
        padding: 0 15px;
        border-radius: 8px;
        font-family: inherit;
        font-size: 12px;
        font-weight: 650;
        cursor: pointer;
        transition: background 0.2s;
    }

    .announcement-modal-cancel {
        border: 1px solid var(--border);
        background: var(--surface);
        color: var(--text-primary);
    }

    .announcement-modal-cancel:hover {
        background: var(--page-bg);
    }

    .announcement-modal-confirm {
        border: none;
        background: #A6E3A1;
        color: #17251a;
    }

    .announcement-modal-confirm:hover {
        background: #91d68b;
    }

    .announcement-delete-warning {
        display: flex;
        align-items: flex-start;
        gap: 12px;
        padding: 14px;
        border: 1px solid rgba(224, 107, 107, 0.25);
        border-radius: 9px;
        background: rgba(224, 107, 107, 0.07);
    }

    .announcement-delete-warning-icon {
        flex-shrink: 0;
        color: var(--danger);
        font-size: 20px;
    }

    .announcement-delete-warning p {
        margin: 0;
        color: var(--text-primary);
        font-size: 12px;
        line-height: 1.6;
    }

    .announcement-modal-delete {
        border: none;
        background: #d85d5d;
        color: white;
    }

    .announcement-modal-delete:hover {
        background: #c64c4c;
    }


    @media (max-width: 600px) {

        .announcement-view-page {
            padding: 18px 12px 30px;
        }

        .announcement-view-card {
            padding: 19px 15px;
        }

        .announcement-view-title-area {
            flex-direction: column;
        }

        .announcement-view-title h2 {
            font-size: 21px;
        }

        .announcement-comments-header {
            align-items: flex-start;
        }

        .announcement-comment-create-button {
            flex-shrink: 0;
        }

        .announcement-comment-card {
            padding: 14px;
        }

        .announcement-comment-content {
            padding-left: 0;
        }

        .announcement-private-tag {
            font-size: 9px;
        }

        .announcement-modal-header,
        .announcement-modal-body {
            padding: 17px;
        }

        .announcement-modal-actions {
            padding: 13px 17px;
        }

    }

</style>


<script>
    (function () {

        const createModal = document.getElementById("createCommentModal");
        const editModal = document.getElementById("editCommentModal");
        const deleteModal = document.getElementById("deleteCommentModal");

        const editCommentId = document.getElementById("editCommentId");
        const editCommentContent = document.getElementById("editCommentContent");
        const editCommentPrivate = document.getElementById("editCommentPrivate");

        const deleteCommentId = document.getElementById("deleteCommentId");

        function openModal(modal) {
            modal.classList.add("active");
            document.body.style.overflow = "hidden";
        }

        function closeModal(modal) {
            modal.classList.remove("active");

            if (!document.querySelector(".announcement-modal-overlay.active")) {
                document.body.style.overflow = "";
            }
        }

        document.getElementById("openCreateComment").addEventListener("click", function () {
            openModal(createModal);
            document.getElementById("newCommentContent").focus();
        });

        document.querySelectorAll("[data-close-modal]").forEach(function (button) {
            button.addEventListener("click", function () {
                const modal = document.getElementById(button.dataset.closeModal);
                closeModal(modal);
            });
        });

        document.querySelectorAll(".announcement-modal-overlay").forEach(function (modal) {
            modal.addEventListener("click", function (event) {
                if (event.target === modal) {
                    closeModal(modal);
                }
            });
        });

        document.addEventListener("keydown", function (event) {
            if (event.key === "Escape") {
                document.querySelectorAll(".announcement-modal-overlay.active")
                    .forEach(function (modal) {
                        closeModal(modal);
                    });

                document.querySelectorAll(".announcement-comment-menu.open")
                    .forEach(function (menu) {
                        menu.classList.remove("open");
                    });
            }
        });

        // Comment dropdown menus
        document.querySelectorAll(".announcement-comment-menu-button")
            .forEach(function (button) {

                button.addEventListener("click", function (event) {
                    event.stopPropagation();

                    const currentMenu = button.closest(".announcement-comment-menu");

                    document.querySelectorAll(".announcement-comment-menu.open")
                        .forEach(function (menu) {
                            if (menu !== currentMenu) {
                                menu.classList.remove("open");
                            }
                        });

                    currentMenu.classList.toggle("open");
                });
            });

        document.addEventListener("click", function () {
            document.querySelectorAll(".announcement-comment-menu.open")
                .forEach(function (menu) {
                    menu.classList.remove("open");
                });
        });

        // Edit comment
        document.querySelectorAll(".comment-edit-trigger")
            .forEach(function (button) {

                button.addEventListener("click", function () {
                    editCommentId.value = button.dataset.commentId;
                    editCommentContent.value = button.dataset.content || "";
                    editCommentPrivate.checked = button.dataset.private === "true";

                    openModal(editModal);
                    editCommentContent.focus();
                });
            });

        // Delete comment
        document.querySelectorAll(".comment-delete-trigger")
            .forEach(function (button) {

                button.addEventListener("click", function () {
                    deleteCommentId.value = button.dataset.commentId;
                    openModal(deleteModal);
                });
            });

        // Ensure the checkbox sends false when unchecked.
        function setupPrivateCheckbox(formId) {
            const form = document.getElementById(formId);

            const checkbox = form.querySelector(
                'input[type="checkbox"][name="isPrivate"]'
            );

            const hiddenInput = form.querySelector(
                'input[type="hidden"][name="isPrivate"]'
            );

            form.addEventListener("submit", function () {
                hiddenInput.disabled = checkbox.checked;
            });
        }

        setupPrivateCheckbox("createCommentForm");
        setupPrivateCheckbox("editCommentForm");

    })();
</script>