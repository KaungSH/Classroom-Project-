<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<c:set var="contextPath" value="${pageContext.request.contextPath}" />

<div class="assignment-view-page">

    <div class="assignment-view-header">

        <a href="${contextPath}/classrooms?id=${assignment.classroomId}"
           class="assignment-back-link">

            <span class="assignment-back-arrow">&#8592;</span>
            Back to classroom

        </a>

    </div>

    <!-- Assignment details -->
    <div class="assignment-view-card">

        <div class="assignment-view-title-area">

            <div class="assignment-view-title">

                <h2>
                    <c:out value="${assignment.title}" />
                </h2>

                <p class="assignment-view-meta">

                    Created by

                    <strong>
                        <c:out value="${assignment.username}" />
                    </strong>

                    <span class="assignment-meta-dot">&#8226;</span>

                    <c:out value="${assignment.createdAtFormatted}" />

                </p>

            </div>

            <div class="assignment-view-top-right">
                <c:if test="${currentMembershipId eq assignment.membershipId}">
                    <div class="assignment-owner-label">
                        Your assignment
                    </div>
                </c:if>

                <c:choose>
                    <c:when test="${assignment.isAdded}">
                        <button type="button"
                                class="assignment-unadd-button"
                                id="openAddUnaddModal"
                                data-action-mode="unadd"
                                data-target-url="${contextPath}/assignments/unadd?id=${assignment.assignmentId}">
                            <span>&#8722;</span>
                            Unadd Assignment
                        </button>
                    </c:when>

                    <c:otherwise>
                        <button type="button"
                                class="assignment-add-button"
                                id="openAddUnaddModal"
                                data-action-mode="add"
                                data-target-url="${contextPath}/assignments/add?id=${assignment.assignmentId}">
                            <span>+</span>
                            Add Assignment
                        </button>
                    </c:otherwise>
                </c:choose>
            </div>

        </div>

        <!-- Assignment information -->
        <div class="assignment-information">

            <div class="assignment-information-item">

                <span class="assignment-information-icon">&#128197;</span>

                <div>
                    <span class="assignment-information-label">Due date</span>

                    <strong>
                        <c:out value="${assignment.dueDate}" />
                    </strong>
                </div>

            </div>

            <div class="assignment-information-item">

                <span class="assignment-information-icon">&#127919;</span>

                <div>
                    <span class="assignment-information-label">Maximum score</span>

                    <strong>
                        <c:out value="${assignment.maxScore}" />
                        points
                    </strong>
                </div>

            </div>

            <div class="assignment-information-item">

                <span class="assignment-information-icon">&#128221;</span>

                <div>
                    <span class="assignment-information-label">Late submissions</span>

                    <strong>
                        <c:choose>
                            <c:when test="${assignment.allowLateSub}">
                                Allowed
                            </c:when>
                            <c:otherwise>
                                Not allowed
                            </c:otherwise>
                        </c:choose>
                    </strong>
                </div>

            </div>

        </div>

        <!-- Assignment description -->
        <div class="assignment-view-content">
            <c:choose>
                <c:when test="${not empty assignment.description}">
                    <c:out value="${assignment.description}" />
                </c:when>
                <c:otherwise>
                    <span class="assignment-no-description">
                        No additional instructions were provided.
                    </span>
                </c:otherwise>
            </c:choose>
        </div>

        <!-- Assignment attachments -->
        <c:if test="${not empty attachments}">

            <div class="assignment-view-attachments">

                <h4>
                    <span>&#128206;</span>
                    Reference attachments

                    <span class="assignment-view-attachment-count">
                        (${fn:length(attachments)})
                    </span>
                </h4>

                <div class="assignment-view-attachment-list">

                    <c:forEach var="attachment" items="${attachments}">

                        <a href="${contextPath}/files/download?attachmentId=${attachment.attachmentId}"
                           class="assignment-view-attachment"
                           title="Download ${fn:escapeXml(attachment.filename)}">

                            <span class="assignment-view-file-icon">&#128196;</span>

                            <span class="assignment-view-file-name">
                                <c:out value="${attachment.filename}" />
                            </span>

                            <span class="assignment-view-file-open">
                                &#8599;
                            </span>

                        </a>

                    </c:forEach>

                </div>

            </div>

        </c:if>

    </div>

    <!-- Count only comments visible to the current member. -->
    <c:set var="visibleCommentCount" value="0" />

    <c:forEach var="publicComment" items="${comments}">
        <c:if test="${not publicComment.isPrivate}">
            <c:set var="visibleCommentCount"
                   value="${visibleCommentCount + 1}" />
        </c:if>
    </c:forEach>

    <c:forEach var="privateComment" items="${privateComments}">
        <c:if test="${currentMembershipId eq assignment.membershipId
            or currentMembershipId eq privateComment.membershipId}">
            <c:set var="visibleCommentCount"
                   value="${visibleCommentCount + 1}" />
        </c:if>
    </c:forEach>

    <!-- Comments -->
    <div class="assignment-comments-section">

        <div class="assignment-comments-header">

            <div>
                <h3>Comments</h3>

                <p>
                    <c:out value="${visibleCommentCount}" />
                    comments in this discussion
                </p>
            </div>

            <button type="button"
                    class="assignment-comment-create-button"
                    id="openCreateComment">

                <span>+</span>
                Add comment

            </button>

        </div>

        <div class="assignment-comment-list">

            <c:forEach var="comment" items="${comments}">
                <c:if test="${not comment.isPrivate}">

                    <c:if test="${not empty comment.profileImgPath}">
                        <c:url var="commentProfileImageUrl"
                               value="/uploaded_images/${comment.profileImgPath}" />
                    </c:if>

                    <div class="assignment-comment-card">

                        <div class="assignment-comment-top">

                            <div class="assignment-comment-author">

                                <div class="assignment-comment-avatar">

                                    <span class="assignment-comment-avatar-fallback">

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

                                <div class="assignment-comment-author-info">

                                    <strong>

                                        <c:out value="${comment.username}" />

                                        <c:if test="${currentMembershipId eq comment.membershipId}">
                                            <span class="assignment-comment-you-label">(You)</span>
                                        </c:if>

                                    </strong>

                                    <span>

                                        <c:out value="${comment.createdAtFormatted}" />

                                        <c:if test="${not empty comment.editedAt}">
                                            <span class="assignment-comment-edited">
                                                (edited <c:out value="${comment.editedAtFormatted}" />)
                                            </span>
                                        </c:if>

                                    </span>

                                </div>

                            </div>

                            <div class="assignment-comment-actions">

                                <c:if test="${comment.isPrivate}">
                                    <span class="assignment-private-tag">
                                        <span>&#128274;</span>
                                        Private
                                    </span>
                                </c:if>

                                <c:if test="${currentMembershipId eq comment.membershipId}">

                                    <div class="assignment-comment-menu">

                                        <button type="button"
                                                class="assignment-comment-menu-button"
                                                aria-label="Comment options">

                                            &#8942;

                                        </button>

                                        <div class="assignment-comment-menu-dropdown">

                                            <button type="button"
                                                    class="comment-edit-trigger"
                                                    data-comment-id="${comment.commentId}"
                                                    data-content="${fn:escapeXml(comment.content)}"
                                                    data-private="${comment.isPrivate}">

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

                        <div class="assignment-comment-content">
                            <c:out value="${comment.content}" />
                        </div>

                    </div>

                </c:if>
            </c:forEach>

            <!-- Private comments visible to their creator or assignment creator -->
            <c:forEach var="comment" items="${privateComments}">
                <c:if test="${currentMembershipId eq assignment.membershipId
                    or currentMembershipId eq comment.membershipId}">

                    <c:if test="${not empty comment.profileImgPath}">
                        <c:url var="commentProfileImageUrl"
                               value="/uploaded_images/${comment.profileImgPath}" />
                    </c:if>

                    <div class="assignment-comment-card assignment-private-comment-card">

                        <div class="assignment-comment-top">

                            <div class="assignment-comment-author">

                                <div class="assignment-comment-avatar">

                                    <span class="assignment-comment-avatar-fallback">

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

                                <div class="assignment-comment-author-info">

                                    <strong>

                                        <c:out value="${comment.username}" />

                                        <c:if test="${currentMembershipId eq comment.membershipId}">
                                            <span class="assignment-comment-you-label">(You)</span>
                                        </c:if>

                                    </strong>

                                    <span>

                                        <c:out value="${comment.createdAtFormatted}" />

                                        <c:if test="${not empty comment.editedAt}">
                                            <span class="assignment-comment-edited">
                                                (edited <c:out value="${comment.editedAtFormatted}" />)
                                            </span>
                                        </c:if>

                                    </span>

                                </div>

                            </div>

                            <div class="assignment-comment-actions">

                                <c:if test="${comment.isPrivate}">
                                    <span class="assignment-private-tag">
                                        <span>&#128274;</span>
                                        Private
                                    </span>
                                </c:if>

                                <c:if test="${currentMembershipId eq comment.membershipId}">

                                    <div class="assignment-comment-menu">

                                        <button type="button"
                                                class="assignment-comment-menu-button"
                                                aria-label="Comment options">

                                            &#8942;

                                        </button>

                                        <div class="assignment-comment-menu-dropdown">

                                            <button type="button"
                                                    class="comment-edit-trigger"
                                                    data-comment-id="${comment.commentId}"
                                                    data-content="${fn:escapeXml(comment.content)}"
                                                    data-private="${comment.isPrivate}">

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

                        <div class="assignment-comment-content">
                            <c:out value="${comment.content}" />
                        </div>

                    </div>

                </c:if>
            </c:forEach>

            <c:if test="${visibleCommentCount == 0}">

                <div class="assignment-comments-empty">

                    <div class="assignment-empty-icon">&#128172;</div>

                    <h4>No comments yet</h4>

                    <p>Be the first to join the discussion.</p>

                </div>

            </c:if>

        </div>

    </div>

    <!-- Submissions -->
    <div class="assignment-submissions-section"
         data-assignment-due-date="<c:out value='${assignment.dueDate}' />">

        <div class="assignment-submissions-header">

            <div>
                <h3>Submissions</h3>

                <p>
                    <c:out value="${fn:length(submission)}" />
                    submissions received
                </p>
            </div>

            <span class="assignment-submissions-icon">&#128196;</span>

        </div>

        <div class="assignment-submission-list">

            <c:choose>

                <c:when test="${not empty submission}">

                    <c:forEach var="item" items="${submission}">

                        <a href="${contextPath}/submissions/teacher?id=${item.submissionId}"
                           class="assignment-submission-card"
                           data-submitted-at="<c:out value='${item.submittedAt}' />"
                           data-submitted-formatted="<c:out value='${item.submittedAtFormatted}' />">

                            <div class="assignment-submission-student">

                                <div class="assignment-submission-avatar">

                                    <span class="assignment-submission-avatar-fallback">

                                        <c:choose>
                                            <c:when test="${not empty item.username}">
                                                <c:out value="${fn:toUpperCase(fn:substring(item.username, 0, 1))}" />
                                            </c:when>
                                            <c:otherwise>?</c:otherwise>
                                        </c:choose>

                                    </span>

                                    <c:if test="${not empty item.profileImgPath}">

                                        <c:url var="studentProfileImageUrl"
                                               value="/uploaded_images/${item.profileImgPath}" />

                                        <img
                                            src="${studentProfileImageUrl}"
                                            alt="${fn:escapeXml(item.username)}"
                                            onerror="this.style.display='none';"
                                        />

                                    </c:if>

                                </div>

                                <div class="assignment-submission-student-info">

                                    <div class="assignment-submission-name-row">
                                        <strong>
                                            <c:out value="${item.username}" />
                                        </strong>

                                        <span class="assignment-status-late js-late-badge"
                                              style="display: none;">
                                            &#9200; Late submission
                                        </span>
                                    </div>

                                    <span>
                                        Submitted
                                        <c:out value="${item.submittedAtFormatted}" />
                                    </span>

                                </div>

                            </div>

                            <div class="assignment-submission-result">

                                <div class="assignment-submission-status">

                                    <c:choose>

                                        <c:when test="${item.isGraded}">
                                            <span class="assignment-status-graded">
                                                &#10003; Graded
                                            </span>
                                        </c:when>

                                        <c:otherwise>
                                            <span class="assignment-status-pending">
                                                &#9203; Not graded
                                            </span>
                                        </c:otherwise>

                                    </c:choose>

                                </div>

                                <c:if test="${item.isGraded}">

                                    <div class="assignment-submission-marks">

                                        <strong>
                                            <c:out value="${item.marks}" />
                                        </strong>

                                        <span>
                                            /
                                            <c:out value="${item.maxScore}" />
                                            points
                                        </span>

                                    </div>

                                    <c:if test="${not empty item.gradedBy}">

                                        <div class="assignment-graded-by">

                                            <c:if test="${not empty item.gradedByProfileImgPath}">

                                                <c:url var="graderProfileImageUrl"
                                                       value="/uploaded_images/${item.gradedByProfileImgPath}" />

                                            </c:if>

                                            <div class="assignment-grader-avatar">

                                                <span class="assignment-grader-avatar-fallback">

                                                    <c:choose>
                                                        <c:when test="${not empty item.gradedByUsername}">
                                                            <c:out value="${fn:toUpperCase(fn:substring(item.gradedByUsername, 0, 1))}" />
                                                        </c:when>
                                                        <c:otherwise>?</c:otherwise>
                                                    </c:choose>

                                                </span>

                                                <c:if test="${not empty item.gradedByProfileImgPath}">
                                                    <img
                                                        src="${graderProfileImageUrl}"
                                                        alt="${fn:escapeXml(item.gradedByUsername)}"
                                                        onerror="this.style.display='none';"
                                                    />
                                                </c:if>

                                            </div>

                                            <span>
                                                Graded by
                                                <strong>
                                                    <c:out value="${item.gradedByUsername}" />
                                                </strong>
                                            </span>

                                        </div>

                                    </c:if>

                                </c:if>

                            </div>

                            <span class="assignment-submission-open">
                                &#8594;
                            </span>

                        </a>

                    </c:forEach>

                </c:when>

                <c:otherwise>

                    <div class="assignment-submissions-empty">

                        <div class="assignment-empty-icon">&#128221;</div>

                        <h4>No submissions yet</h4>

                        <p>
                            Student submissions will appear here once they submit their work.
                        </p>

                    </div>

                </c:otherwise>

            </c:choose>

        </div>

    </div>

</div>


<!-- Add / Unadd assignment confirmation modal -->
<div class="assignment-modal-overlay" id="addUnaddModal">

    <div class="assignment-modal">

        <div class="assignment-modal-header">

            <div>
                <h3 id="addUnaddModalTitle">Add Assignment?</h3>
                <p id="addUnaddModalSubtitle">Please review this warning before continuing.</p>
            </div>

            <button type="button"
                    class="assignment-modal-close"
                    data-close-modal="addUnaddModal">

                &times;

            </button>

        </div>

        <div class="assignment-modal-body">

            <div class="assignment-delete-warning" id="addUnaddWarningBox">

                <span class="assignment-delete-warning-icon">&#9888;</span>

                <p id="addUnaddWarningText">
                    Students won't be able to submit or add assignments that are added, and the submission marks will be added to the classroom marks.
                </p>

            </div>

        </div>

        <div class="assignment-modal-actions">

            <button type="button"
                    class="assignment-modal-cancel"
                    data-close-modal="addUnaddModal">

                Cancel

            </button>

            <a href="#"
               class="assignment-modal-confirm"
               id="confirmAddUnaddLink">

                OK

            </a>

        </div>

    </div>

</div>


<!-- Create comment modal -->
<div class="assignment-modal-overlay" id="createCommentModal">

    <div class="assignment-modal">

        <div class="assignment-modal-header">

            <div>
                <h3>Add a comment</h3>
                <p>Share your thoughts on this assignment.</p>
            </div>

            <button type="button"
                    class="assignment-modal-close"
                    data-close-modal="createCommentModal">

                &times;

            </button>

        </div>

        <form action="${contextPath}/assignments/comments"
              method="POST"
              id="createCommentForm">

            <input type="hidden"
                   name="assignmentId"
                   value="${assignment.assignmentId}" />

            <div class="assignment-modal-body">

                <label for="newCommentContent">Your comment</label>

                <textarea id="newCommentContent"
                          name="content"
                          class="assignment-form-control assignment-comment-textarea"
                          placeholder="Write something..."
                          required></textarea>

                <label class="assignment-private-checkbox">

                    <input type="checkbox"
                           name="isPrivate"
                           value="true" />

                    <span>
                        <strong>Private comment</strong>

                        <small>
                            Only you and the assignment creator can see this comment.
                        </small>
                    </span>

                </label>

                <input type="hidden" name="isPrivate" value="false" />

            </div>

            <div class="assignment-modal-actions">

                <button type="button"
                        class="assignment-modal-cancel"
                        data-close-modal="createCommentModal">

                    Cancel

                </button>

                <button type="submit"
                        class="assignment-modal-confirm">

                    Post comment

                </button>

            </div>

        </form>

    </div>

</div>


<!-- Edit comment modal -->
<div class="assignment-modal-overlay" id="editCommentModal">

    <div class="assignment-modal">

        <div class="assignment-modal-header">

            <div>
                <h3>Edit comment</h3>
                <p>Update your comment.</p>
            </div>

            <button type="button"
                    class="assignment-modal-close"
                    data-close-modal="editCommentModal">

                &times;

            </button>

        </div>

        <form action="${contextPath}/assignments/comments/edit"
              method="POST"
              id="editCommentForm">

            <input type="hidden"
                   name="commentId"
                   id="editCommentId" />

            <div class="assignment-modal-body">

                <label for="editCommentContent">Your comment</label>

                <textarea id="editCommentContent"
                          name="content"
                          class="assignment-form-control assignment-comment-textarea"
                          required></textarea>

                <label class="assignment-private-checkbox">

                    <input type="checkbox"
                           name="isPrivate"
                           value="true"
                           id="editCommentPrivate" />

                    <span>
                        <strong>Private comment</strong>

                        <small>
                            Only you and the assignment creator can see this comment.
                        </small>
                    </span>

                </label>

                <input type="hidden" name="isPrivate" value="false" />

            </div>

            <div class="assignment-modal-actions">

                <button type="button"
                        class="assignment-modal-cancel"
                        data-close-modal="editCommentModal">

                    Cancel

                </button>

                <button type="submit"
                        class="assignment-modal-confirm">

                    Save changes

                </button>

            </div>

        </form>

    </div>

</div>


<!-- Delete comment confirmation modal -->
<div class="assignment-modal-overlay" id="deleteCommentModal">

    <div class="assignment-modal assignment-delete-modal">

        <div class="assignment-modal-header">

            <div>
                <h3>Delete comment?</h3>
                <p>This action cannot be undone.</p>
            </div>

            <button type="button"
                    class="assignment-modal-close"
                    data-close-modal="deleteCommentModal">

                &times;

            </button>

        </div>

        <div class="assignment-modal-body">

            <div class="assignment-delete-warning">

                <span class="assignment-delete-warning-icon">&#9888;</span>

                <p>
                    Are you sure you want to permanently delete this comment?
                    Once deleted, it cannot be recovered.
                </p>

            </div>

        </div>

        <form action="${contextPath}/assignments/comments/delete"
              method="POST"
              id="deleteCommentForm">

            <input type="hidden"
                   name="commentId"
                   id="deleteCommentId" />

            <div class="assignment-modal-actions">

                <button type="button"
                        class="assignment-modal-cancel"
                        data-close-modal="deleteCommentModal">

                    Cancel

                </button>

                <button type="submit"
                        class="assignment-modal-delete">

                    Delete permanently

                </button>

            </div>

        </form>

    </div>

</div>


<style>

    /* Main page */

    .assignment-view-page {
        width: 100%;
        max-width: 900px;
        margin: 0 auto;
        padding: 25px 20px 45px;
        color: var(--text-primary);
    }

    .assignment-view-header {
        margin-bottom: 18px;
    }

    .assignment-back-link {
        display: inline-flex;
        align-items: center;
        gap: 8px;
        color: var(--text-muted);
        text-decoration: none;
        font-size: 14px;
        transition: color 0.2s;
    }

    .assignment-back-link:hover {
        color: #8bcf91;
    }

    .assignment-back-arrow {
        font-size: 19px;
    }

    .assignment-view-card {
        padding: 27px;
        border: 1px solid var(--border);
        border-radius: 15px;
        background: var(--surface);
        box-shadow: var(--shadow-lg);
    }

    .assignment-view-title-area {
        display: flex;
        justify-content: space-between;
        align-items: flex-start;
        gap: 15px;
        padding-bottom: 20px;
        border-bottom: 1px solid var(--border);
    }

    .assignment-view-title {
        min-width: 0;
        flex: 1;
    }

    .assignment-view-title h2 {
        margin: 0 0 10px;
        color: var(--text-primary);
        font-size: 25px;
        font-weight: 700;
        overflow-wrap: anywhere;
    }

    .assignment-view-meta {
        display: flex;
        flex-wrap: wrap;
        align-items: center;
        gap: 7px;
        margin: 0;
        color: var(--text-muted);
        font-size: 12px;
    }

    .assignment-view-meta strong {
        color: var(--text-primary);
    }

    .assignment-meta-dot {
        opacity: 0.6;
    }

    .assignment-view-top-right {
        display: flex;
        align-items: center;
        gap: 10px;
        flex-shrink: 0;
    }

    .assignment-owner-label {
        flex-shrink: 0;
        padding: 6px 10px;
        border-radius: 20px;
        background: rgba(139, 207, 145, 0.13);
        color: #76bd7e;
        font-size: 11px;
        font-weight: 650;
    }

    .assignment-add-button,
    .assignment-unadd-button {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        gap: 7px;
        min-height: 38px;
        padding: 0 15px;
        border-radius: 8px;
        font-family: inherit;
        font-size: 12px;
        font-weight: 650;
        text-decoration: none;
        cursor: pointer;
        white-space: nowrap;
        transition: background 0.2s, transform 0.2s;
    }

    .assignment-add-button {
        border: none;
        background: #A6E3A1;
        color: #17251a;
    }

    .assignment-add-button:hover {
        background: #91d68b;
        transform: translateY(-1px);
    }

    .assignment-unadd-button {
        border: 1px solid rgba(224, 107, 107, 0.35);
        background: rgba(224, 107, 107, 0.08);
        color: var(--danger);
    }

    .assignment-unadd-button:hover {
        background: rgba(224, 107, 107, 0.15);
        transform: translateY(-1px);
    }

    .assignment-add-button span,
    .assignment-unadd-button span {
        font-size: 17px;
    }

    /* Assignment information */

    .assignment-information {
        display: grid;
        grid-template-columns: repeat(3, minmax(0, 1fr));
        gap: 12px;
        padding: 20px 0;
        border-bottom: 1px solid var(--border);
    }

    .assignment-information-item {
        display: flex;
        align-items: center;
        gap: 10px;
        min-width: 0;
        padding: 12px;
        border: 1px solid var(--border);
        border-radius: 10px;
        background: var(--page-bg);
    }

    .assignment-information-icon {
        flex-shrink: 0;
        font-size: 21px;
    }

    .assignment-information-item > div {
        display: flex;
        flex-direction: column;
        gap: 5px;
        min-width: 0;
    }

    .assignment-information-label {
        color: var(--text-muted);
        font-size: 11px;
    }

    .assignment-information-item strong {
        color: var(--text-primary);
        font-size: 12px;
        overflow-wrap: anywhere;
    }

    .assignment-view-content {
        padding: 23px 0;
        color: var(--text-primary);
        font-size: 14px;
        line-height: 1.8;
        overflow-wrap: anywhere;
        white-space: pre-wrap;
    }

    .assignment-no-description {
        color: var(--text-muted);
        font-style: italic;
    }

    /* Attachments */

    .assignment-view-attachments {
        padding-top: 19px;
        border-top: 1px solid var(--border);
    }

    .assignment-view-attachments h4 {
        display: flex;
        align-items: center;
        gap: 8px;
        margin: 0 0 13px;
        color: var(--text-primary);
        font-size: 14px;
    }

    .assignment-view-attachment-count {
        color: var(--text-muted);
        font-size: 12px;
        font-weight: 400;
    }

    .assignment-view-attachment-list {
        display: flex;
        flex-direction: column;
        gap: 8px;
    }

    .assignment-view-attachment {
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

    .assignment-view-attachment:hover {
        border-color: #8bcf91;
        background: rgba(139, 207, 145, 0.06);
    }

    .assignment-view-file-icon {
        flex-shrink: 0;
        font-size: 20px;
    }

    .assignment-view-file-name {
        flex: 1;
        min-width: 0;
        overflow: hidden;
        font-size: 13px;
        font-weight: 600;
        text-overflow: ellipsis;
        white-space: nowrap;
    }

    .assignment-view-file-open {
        color: var(--text-muted);
        font-size: 17px;
    }

    /* Comments */

    .assignment-comments-section {
        margin-top: 30px;
    }

    .assignment-comments-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        gap: 15px;
        margin-bottom: 17px;
    }

    .assignment-comments-header h3,
    .assignment-submissions-header h3 {
        margin: 0 0 5px;
        color: var(--text-primary);
        font-size: 20px;
        font-weight: 700;
    }

    .assignment-comments-header p,
    .assignment-submissions-header p {
        margin: 0;
        color: var(--text-muted);
        font-size: 12px;
    }

    .assignment-comment-create-button {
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

    .assignment-comment-create-button:hover {
        background: #91d68b;
        transform: translateY(-1px);
    }

    .assignment-comment-create-button span {
        font-size: 17px;
    }

    .assignment-comment-list {
        display: flex;
        flex-direction: column;
        gap: 11px;
    }

    .assignment-comment-card {
        padding: 17px 19px;
        border: 1px solid var(--border);
        border-radius: 12px;
        background: var(--surface);
        transition: border-color 0.2s;
    }

    .assignment-comment-card:hover {
        border-color: rgba(139, 207, 145, 0.45);
    }

    .assignment-comment-top {
        display: flex;
        justify-content: space-between;
        align-items: flex-start;
        gap: 12px;
    }

    .assignment-comment-author {
        display: flex;
        align-items: center;
        gap: 10px;
        min-width: 0;
    }

    .assignment-comment-avatar,
    .assignment-submission-avatar,
    .assignment-grader-avatar {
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

    .assignment-comment-avatar-fallback,
    .assignment-submission-avatar-fallback,
    .assignment-grader-avatar-fallback {
        display: flex;
        align-items: center;
        justify-content: center;
        width: 100%;
        height: 100%;
    }

    .assignment-comment-avatar img,
    .assignment-submission-avatar img,
    .assignment-grader-avatar img {
        position: absolute;
        inset: 0;
        z-index: 1;
        display: block;
        width: 100%;
        height: 100%;
        object-fit: cover;
        border-radius: 50%;
    }

    .assignment-comment-author-info {
        display: flex;
        flex-direction: column;
        gap: 4px;
        min-width: 0;
    }

    .assignment-comment-author-info strong {
        color: var(--text-primary);
        font-size: 13px;
        overflow-wrap: anywhere;
    }

    .assignment-comment-you-label {
        color: var(--text-muted);
        font-size: 11px;
        font-weight: 400;
    }

    .assignment-comment-author-info > span {
        color: var(--text-muted);
        font-size: 11px;
    }

    .assignment-comment-edited {
        font-style: italic;
    }

    .assignment-comment-actions {
        display: flex;
        align-items: center;
        gap: 9px;
    }

    .assignment-private-tag {
        display: inline-flex;
        align-items: center;
        gap: 4px;
        padding: 5px 8px;
        border: 1px solid rgba(224, 170, 90, 0.25);
        border-radius: 20px;
        background: rgba(224, 170, 90, 0.10);
        color: #d9a85e;
        font-size: 10px;
        font-weight: 650;
        white-space: nowrap;
    }

    .assignment-comment-menu {
        position: relative;
    }

    .assignment-comment-menu-button {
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

    .assignment-comment-menu-button:hover {
        background: var(--page-bg);
        color: var(--text-primary);
    }

    .assignment-comment-menu-dropdown {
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

    .assignment-comment-menu.open .assignment-comment-menu-dropdown {
        display: block;
    }

    .assignment-comment-menu-dropdown button {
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

    .assignment-comment-menu-dropdown button:hover {
        background: var(--page-bg);
    }

    .assignment-comment-menu-dropdown .danger-action {
        color: var(--danger);
    }

    .assignment-comment-content {
        margin-top: 13px;
        padding-left: 48px;
        color: var(--text-primary);
        font-size: 13px;
        line-height: 1.7;
        overflow-wrap: anywhere;
        white-space: pre-wrap;
    }

    .assignment-comments-empty,
    .assignment-submissions-empty {
        padding: 45px 15px;
        border: 1px dashed var(--border);
        border-radius: 12px;
        background: var(--surface);
        text-align: center;
    }

    .assignment-empty-icon {
        margin-bottom: 12px;
        font-size: 30px;
    }

    .assignment-comments-empty h4,
    .assignment-submissions-empty h4 {
        margin: 0 0 6px;
        color: var(--text-primary);
        font-size: 15px;
    }

    .assignment-comments-empty p,
    .assignment-submissions-empty p {
        margin: 0;
        color: var(--text-muted);
        font-size: 12px;
    }

    /* Submissions */

    .assignment-submissions-section {
        margin-top: 35px;
    }

    .assignment-submissions-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        gap: 15px;
        margin-bottom: 17px;
    }

    .assignment-submissions-icon {
        font-size: 25px;
    }

    .assignment-submission-list {
        display: flex;
        flex-direction: column;
        gap: 10px;
    }

    .assignment-submission-card {
        display: flex;
        align-items: center;
        gap: 15px;
        padding: 15px 17px;
        border: 1px solid var(--border);
        border-radius: 12px;
        background: var(--surface);
        color: var(--text-primary);
        text-decoration: none;
        transition: border-color 0.2s, background 0.2s, transform 0.2s;
    }

    .assignment-submission-card:hover {
        border-color: rgba(139, 207, 145, 0.6);
        background: rgba(139, 207, 145, 0.035);
        transform: translateY(-1px);
    }

    .assignment-submission-card.is-late-submission {
        border-color: rgba(224, 107, 107, 0.35);
    }

    .assignment-submission-student {
        display: flex;
        align-items: center;
        gap: 11px;
        flex: 1;
        min-width: 0;
    }

    .assignment-submission-student-info {
        display: flex;
        flex-direction: column;
        gap: 5px;
        min-width: 0;
    }

    .assignment-submission-name-row {
        display: flex;
        align-items: center;
        flex-wrap: wrap;
        gap: 8px;
    }

    .assignment-submission-student-info strong {
        color: var(--text-primary);
        font-size: 13px;
        overflow-wrap: anywhere;
    }

    .assignment-submission-student-info > span {
        color: var(--text-muted);
        font-size: 11px;
    }

    .assignment-status-late {
        display: inline-flex;
        align-items: center;
        gap: 4px;
        padding: 3px 8px;
        border-radius: 20px;
        border: 1px solid rgba(224, 107, 107, 0.35);
        background: rgba(224, 107, 107, 0.12);
        color: #e06b6b;
        font-size: 10px;
        font-weight: 700;
        white-space: nowrap;
    }

    .assignment-submission-result {
        display: flex;
        flex-direction: column;
        align-items: flex-end;
        gap: 7px;
        flex-shrink: 0;
    }

    .assignment-submission-status {
        display: flex;
        justify-content: flex-end;
    }

    .assignment-status-graded,
    .assignment-status-pending {
        display: inline-flex;
        align-items: center;
        gap: 5px;
        padding: 5px 9px;
        border-radius: 20px;
        font-size: 10px;
        font-weight: 650;
        white-space: nowrap;
    }

    .assignment-status-graded {
        background: rgba(139, 207, 145, 0.13);
        color: #76bd7e;
    }

    .assignment-status-pending {
        background: rgba(224, 170, 90, 0.12);
        color: #d9a85e;
    }

    .assignment-submission-marks {
        display: flex;
        align-items: baseline;
        gap: 4px;
    }

    .assignment-submission-marks strong {
        color: var(--text-primary);
        font-size: 15px;
        font-weight: 750;
    }

    .assignment-submission-marks span {
        color: var(--text-muted);
        font-size: 10px;
    }

    .assignment-graded-by {
        display: flex;
        align-items: center;
        gap: 6px;
    }

    .assignment-grader-avatar {
        width: 22px;
        height: 22px;
        font-size: 9px;
    }

    .assignment-graded-by > span {
        color: var(--text-muted);
        font-size: 10px;
        white-space: nowrap;
    }

    .assignment-graded-by strong {
        color: var(--text-primary);
        font-weight: 650;
    }

    .assignment-submission-open {
        flex-shrink: 0;
        color: var(--text-muted);
        font-size: 19px;
        transition: color 0.2s, transform 0.2s;
    }

    .assignment-submission-card:hover .assignment-submission-open {
        color: #76bd7e;
        transform: translateX(3px);
    }

    /* Modals */

    .assignment-modal-overlay {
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

    .assignment-modal-overlay.active {
        display: flex;
    }

    .assignment-modal {
        width: 100%;
        max-width: 480px;
        max-height: 90vh;
        overflow-y: auto;
        border: 1px solid var(--border);
        border-radius: 15px;
        background: var(--surface);
        color: var(--text-primary);
        box-shadow: var(--shadow-lg);
        animation: assignmentModalIn 0.18s ease-out;
    }

    @keyframes assignmentModalIn {
        from {
            opacity: 0;
            transform: translateY(9px);
        }

        to {
            opacity: 1;
            transform: translateY(0);
        }
    }

    .assignment-modal-header {
        display: flex;
        justify-content: space-between;
        align-items: flex-start;
        gap: 15px;
        padding: 21px 22px;
        border-bottom: 1px solid var(--border);
    }

    .assignment-modal-header h3 {
        margin: 0 0 6px;
        color: var(--text-primary);
        font-size: 18px;
    }

    .assignment-modal-header p {
        margin: 0;
        color: var(--text-muted);
        font-size: 12px;
    }

    .assignment-modal-close {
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

    .assignment-modal-close:hover {
        background: var(--page-bg);
        color: var(--text-primary);
    }

    .assignment-modal-body {
        padding: 21px 22px;
    }

    .assignment-modal-body > label:not(.assignment-private-checkbox) {
        display: block;
        margin-bottom: 9px;
        color: var(--text-primary);
        font-size: 13px;
        font-weight: 650;
    }

    .assignment-form-control {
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

    .assignment-form-control:focus {
        border-color: #8bcf91;
        box-shadow: 0 0 0 3px rgba(139, 207, 145, 0.15);
    }

    .assignment-form-control::placeholder {
        color: var(--text-muted);
    }

    .assignment-comment-textarea {
        min-height: 125px;
        resize: vertical;
        line-height: 1.6;
    }

    .assignment-private-checkbox {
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

    .assignment-private-checkbox input {
        width: 16px;
        height: 16px;
        margin: 2px 0 0;
        accent-color: #8bcf91;
        cursor: pointer;
    }

    .assignment-private-checkbox span {
        display: flex;
        flex-direction: column;
        gap: 4px;
    }

    .assignment-private-checkbox strong {
        color: var(--text-primary);
        font-size: 12px;
    }

    .assignment-private-checkbox small {
        color: var(--text-muted);
        font-size: 11px;
        line-height: 1.5;
    }

    .assignment-modal-actions {
        display: flex;
        justify-content: flex-end;
        gap: 9px;
        padding: 16px 22px;
        border-top: 1px solid var(--border);
    }

    .assignment-modal-cancel,
    .assignment-modal-confirm,
    .assignment-modal-delete {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        min-height: 38px;
        padding: 0 15px;
        border-radius: 8px;
        font-family: inherit;
        font-size: 12px;
        font-weight: 650;
        text-decoration: none;
        cursor: pointer;
        transition: background 0.2s;
    }

    .assignment-modal-cancel {
        border: 1px solid var(--border);
        background: var(--surface);
        color: var(--text-primary);
    }

    .assignment-modal-cancel:hover {
        background: var(--page-bg);
    }

    .assignment-modal-confirm {
        border: none;
        background: #A6E3A1;
        color: #17251a;
    }

    .assignment-modal-confirm:hover {
        background: #91d68b;
        color: #17251a;
    }

    .assignment-delete-warning {
        display: flex;
        align-items: flex-start;
        gap: 12px;
        padding: 14px;
        border: 1px solid rgba(224, 107, 107, 0.25);
        border-radius: 9px;
        background: rgba(224, 107, 107, 0.07);
    }

    .assignment-delete-warning-icon {
        flex-shrink: 0;
        color: var(--danger);
        font-size: 20px;
    }

    .assignment-delete-warning p {
        margin: 0;
        color: var(--text-primary);
        font-size: 12px;
        line-height: 1.6;
    }

    .assignment-modal-delete {
        border: none;
        background: #d85d5d;
        color: white;
    }

    .assignment-modal-delete:hover {
        background: #c64c4c;
    }

    /* Responsive */

    @media (max-width: 700px) {

        .assignment-information {
            grid-template-columns: 1fr;
        }

        .assignment-submission-card {
            align-items: flex-start;
        }

    }

    @media (max-width: 600px) {

        .assignment-view-page {
            padding: 18px 12px 30px;
        }

        .assignment-view-card {
            padding: 19px 15px;
        }

        .assignment-view-title-area {
            flex-direction: column;
        }

        .assignment-view-top-right {
            flex-wrap: wrap;
        }

        .assignment-view-title h2 {
            font-size: 21px;
        }

        .assignment-comments-header {
            align-items: flex-start;
        }

        .assignment-comment-create-button {
            flex-shrink: 0;
        }

        .assignment-comment-card {
            padding: 14px;
        }

        .assignment-comment-content {
            padding-left: 0;
        }

        .assignment-private-tag {
            font-size: 9px;
        }

        .assignment-submission-card {
            flex-wrap: wrap;
            gap: 10px;
        }

        .assignment-submission-student {
            flex-basis: 100%;
        }

        .assignment-submission-result {
            align-items: flex-start;
            margin-left: 49px;
        }

        .assignment-submission-open {
            margin-left: auto;
        }

        .assignment-modal-header,
        .assignment-modal-body {
            padding: 17px;
        }

        .assignment-modal-actions {
            padding: 13px 17px;
        }

    }


    .assignment-private-comment-card {
        border: 1px solid rgba(224, 170, 90, 0.42);
        border-left: 3px solid #d9a85e;
        background: rgba(224, 170, 90, 0.075);
    }

</style>


<script>

    (function () {

        const addUnaddModal = document.getElementById("addUnaddModal");
        const openAddUnaddButton = document.getElementById("openAddUnaddModal");
        const addUnaddModalTitle = document.getElementById("addUnaddModalTitle");
        const addUnaddWarningText = document.getElementById("addUnaddWarningText");
        const confirmAddUnaddLink = document.getElementById("confirmAddUnaddLink");

        const createModal = document.getElementById("createCommentModal");
        const editModal = document.getElementById("editCommentModal");
        const deleteModal = document.getElementById("deleteCommentModal");

        const editCommentId = document.getElementById("editCommentId");
        const editCommentContent = document.getElementById("editCommentContent");
        const editCommentPrivate = document.getElementById("editCommentPrivate");

        const deleteCommentId = document.getElementById("deleteCommentId");

        function openModal(modal) {
            if (!modal) {
                return;
            }
            modal.classList.add("active");
            document.body.style.overflow = "hidden";
        }

        function closeModal(modal) {
            if (!modal) {
                return;
            }
            modal.classList.remove("active");

            if (!document.querySelector(".assignment-modal-overlay.active")) {
                document.body.style.overflow = "";
            }
        }

        if (openAddUnaddButton && addUnaddModal && confirmAddUnaddLink) {
            openAddUnaddButton.addEventListener("click", function () {
                const mode = openAddUnaddButton.dataset.actionMode;
                const targetUrl = openAddUnaddButton.dataset.targetUrl || "#";

                confirmAddUnaddLink.setAttribute("href", targetUrl);

                if (mode === "unadd") {
                    addUnaddModalTitle.textContent = "Unadd Assignment?";
                    addUnaddWarningText.textContent =
                        "Unadding this assignment will reverse adding it: student submissions will open back up, and auto-generated submissions along with their marks will no longer be counted in the classroom marks.";
                    confirmAddUnaddLink.className = "assignment-modal-delete";
                } else {
                    addUnaddModalTitle.textContent = "Add Assignment?";
                    addUnaddWarningText.textContent =
                        "Students won't be able to submit or add assignments that are added, and the submission marks will be added to the classroom marks.";
                    confirmAddUnaddLink.className = "assignment-modal-confirm";
                }

                openModal(addUnaddModal);
            });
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

        document.querySelectorAll(".assignment-modal-overlay").forEach(function (modal) {

            modal.addEventListener("click", function (event) {

                if (event.target === modal) {
                    closeModal(modal);
                }

            });

        });

        document.addEventListener("keydown", function (event) {

            if (event.key === "Escape") {

                document.querySelectorAll(".assignment-modal-overlay.active")
                    .forEach(function (modal) {
                        closeModal(modal);
                    });

                document.querySelectorAll(".assignment-comment-menu.open")
                    .forEach(function (menu) {
                        menu.classList.remove("open");
                    });

            }

        });

        // Comment dropdown menus
        document.querySelectorAll(".assignment-comment-menu-button")
            .forEach(function (button) {

                button.addEventListener("click", function (event) {

                    event.stopPropagation();

                    const currentMenu = button.closest(".assignment-comment-menu");

                    document.querySelectorAll(".assignment-comment-menu.open")
                        .forEach(function (menu) {

                            if (menu !== currentMenu) {
                                menu.classList.remove("open");
                            }

                        });

                    currentMenu.classList.toggle("open");

                });

            });

        document.addEventListener("click", function () {

            document.querySelectorAll(".assignment-comment-menu.open")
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

        // Compare assignment dueDate against submission submittedAt
        const submissionsSection = document.querySelector(".assignment-submissions-section");
        const rawDueDate = submissionsSection ? submissionsSection.dataset.assignmentDueDate : "";

        function parseDueDateCutoff(value) {
            if (!value) {
                return null;
            }

            const str = String(value).trim();
            if (!str) {
                return null;
            }

            // Date-only (e.g. 2026-12-08) -> end of due date
            const dateOnlyMatch = /^(\d{4})-(\d{2})-(\d{2})$/.exec(str);
            if (dateOnlyMatch) {
                return new Date(
                    Number(dateOnlyMatch[1]),
                    Number(dateOnlyMatch[2]) - 1,
                    Number(dateOnlyMatch[3]),
                    23, 59, 59, 999
                );
            }

            const normalized = str.includes("T") ? str : str.replace(" ", "T");
            const parsed = Date.parse(normalized);
            if (!Number.isNaN(parsed)) {
                return new Date(parsed);
            }

            const fallback = Date.parse(str);
            return Number.isNaN(fallback) ? null : new Date(fallback);
        }

        function parseSubmittedDate(value) {
            if (!value) {
                return null;
            }

            const str = String(value).trim();
            if (!str) {
                return null;
            }

            // ISO / LocalDateTime string (e.g. 2026-12-08T14:30:00 or 2026-12-08 14:30:00)
            const normalized = str.includes("T") ? str : str.replace(" ", "T");
            const isoParsed = Date.parse(normalized);
            if (!Number.isNaN(isoParsed)) {
                return new Date(isoParsed);
            }

            // Formatted fallback (e.g. "Dec 8, 2026 at 2:30 PM")
            const cleanedFormatted = str.replace(/\s+at\s+/i, " ");
            const fmtParsed = Date.parse(cleanedFormatted);
            return Number.isNaN(fmtParsed) ? null : new Date(fmtParsed);
        }

        const dueCutoff = parseDueDateCutoff(rawDueDate);

        document.querySelectorAll(".assignment-submission-card").forEach(function (card) {
            const badge = card.querySelector(".js-late-badge");
            if (!badge) {
                return;
            }

            const submittedDate = parseSubmittedDate(
                card.dataset.submittedAt || card.dataset.submittedFormatted
            );

            if (dueCutoff && submittedDate && submittedDate.getTime() > dueCutoff.getTime()) {
                badge.style.display = "inline-flex";
                card.classList.add("is-late-submission");
            } else {
                badge.style.display = "none";
                card.classList.remove("is-late-submission");
            }
        });

    })();

</script>