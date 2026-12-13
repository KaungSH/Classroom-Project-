<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<c:set var="contextPath" value="${pageContext.request.contextPath}" />

<%
    java.time.LocalDate todayDate = java.time.LocalDate.now();
    request.setAttribute("todayDate", todayDate);
%>

<c:set var="isPastDueDate"
       value="${not empty assignment.dueDate and assignment.dueDate lt todayDate}" />
<c:set var="isLateSubNotAllowed"
       value="${empty assignment.allowLateSub or assignment.allowLateSub ne true}" />
<c:set var="isClosedByDueDate"
       value="${isPastDueDate and isLateSubNotAllowed}" />
<c:set var="isAssignmentAdded"
       value="${assignment.isAdded eq true}" />
<c:set var="isAssignmentClosedByState"
       value="${isAssignmentAdded or assignment.isOpen eq false or isClosedByDueDate}" />
<c:set var="isSubmissionGraded"
       value="${submission.isGraded eq true}" />
<c:set var="isEditLocked"
       value="${isAssignmentClosedByState or isSubmissionGraded}" />

<c:if test="${not empty assignment.profileImgPath}">
    <c:choose>
        <c:when test="${fn:startsWith(assignment.profileImgPath, '/uploaded_images/')}">
            <c:url var="assignmentAuthorImageUrl" value="${assignment.profileImgPath}" />
        </c:when>
        <c:when test="${fn:startsWith(assignment.profileImgPath, 'uploaded_images/')}">
            <c:url var="assignmentAuthorImageUrl" value="/${assignment.profileImgPath}" />
        </c:when>
        <c:otherwise>
            <c:url var="assignmentAuthorImageUrl" value="/uploaded_images/${assignment.profileImgPath}" />
        </c:otherwise>
    </c:choose>
</c:if>

<div class="assignment-view-page">

    <!-- Assignment details -->
    <section class="assignment-view-card assignment-details-card">

        <div class="assignment-view-header">
            <div class="assignment-view-icon">
                <i class="bi bi-file-earmark-text"></i>
            </div>

            <div class="assignment-view-heading">
                <span class="assignment-view-label">Assignment</span>
                <h1><c:out value="${assignment.title}" /></h1>
            </div>
        </div>

        <div class="assignment-view-author">
            <div class="assignment-author-avatar">
                <c:if test="${not empty assignment.username}">
                    <c:out value="${fn:toUpperCase(fn:substring(assignment.username, 0, 1))}" />
                </c:if>
                <c:if test="${empty assignment.username}">?</c:if>

                <c:if test="${not empty assignmentAuthorImageUrl}">
                    <img src="<c:out value='${assignmentAuthorImageUrl}' />"
                         alt="Teacher profile"
                         onerror="this.style.display='none';" />
                </c:if>
            </div>

            <div class="assignment-author-info">
                <strong><c:out value="${assignment.username}" /></strong>
                <span>
                    <i class="bi bi-clock"></i>
                    <c:out value="${assignment.createdAtFormatted}" />
                </span>
            </div>
        </div>

        <div class="assignment-view-divider"></div>

        <div class="assignment-description">
            <h3>Description</h3>

            <c:choose>
                <c:when test="${not empty assignment.description}">
                    <div class="assignment-description-content">
                        <c:out value="${assignment.description}" />
                    </div>
                </c:when>
                <c:otherwise>
                    <p class="assignment-muted">No description provided.</p>
                </c:otherwise>
            </c:choose>
        </div>

        <div class="assignment-information-grid">

            <div class="assignment-information-item">
                <div class="assignment-information-icon">
                    <i class="bi bi-award"></i>
                </div>
                <div>
                    <span>Maximum score</span>
                    <strong><c:out value="${assignment.maxScore}" /> points</strong>
                </div>
            </div>

            <div class="assignment-information-item">
                <div class="assignment-information-icon">
                    <i class="bi bi-calendar-event"></i>
                </div>
                <div>
                    <span>Due date</span>
                    <strong><c:out value="${assignment.dueDate}" /></strong>
                </div>
            </div>

            <div class="assignment-information-item">
                <div class="assignment-information-icon">
                    <i class="bi bi-clock-history"></i>
                </div>
                <div>
                    <span>Late submissions</span>
                    <strong>
                        <c:choose>
                            <c:when test="${assignment.allowLateSub eq true}">
                                Allowed
                            </c:when>
                            <c:otherwise>
                                Not allowed
                            </c:otherwise>
                        </c:choose>
                    </strong>
                </div>
            </div>

            <div class="assignment-information-item">
                <div class="assignment-information-icon">
                    <i class="bi bi-check2-circle"></i>
                </div>
                <div>
                    <span>Assignment status</span>
                    <strong>
                        <c:choose>
                            <c:when test="${isAssignmentAdded}">
                                Added
                            </c:when>
                            <c:when test="${assignment.isOpen eq false}">
                                Closed
                            </c:when>
                            <c:when test="${isClosedByDueDate}">
                                Past due
                            </c:when>
                            <c:otherwise>
                                Open
                            </c:otherwise>
                        </c:choose>
                    </strong>
                </div>
            </div>

        </div>
    </section>


    <!-- Assignment attachments -->
    <section class="assignment-view-card">

        <div class="assignment-section-heading">
            <div>
                <h2>
                    <i class="bi bi-paperclip"></i>
                    Assignment attachments
                </h2>
                <p>Files provided by your teacher</p>
            </div>

            <span class="assignment-section-count">
                <c:out value="${fn:length(attachments)}" />
            </span>
        </div>

        <c:choose>
            <c:when test="${not empty attachments}">

                <div class="assignment-attachment-list">

                    <c:forEach var="attachment" items="${attachments}">

                        <a href="${contextPath}/files/download?attachmentId=${attachment.attachmentId}"
                           class="assignment-attachment-card"
                           title="Download ${fn:escapeXml(attachment.filename)}">

                            <div class="assignment-attachment-icon">
                                <i class="bi bi-file-earmark-arrow-down"></i>
                            </div>

                            <div class="assignment-attachment-info">
                                <strong>
                                    <c:out value="${attachment.filename}" />
                                </strong>
                                <span>Click to download</span>
                            </div>

                            <i class="bi bi-download assignment-attachment-download"></i>

                        </a>

                    </c:forEach>

                </div>

            </c:when>

            <c:otherwise>

                <div class="assignment-empty-state">
                    <i class="bi bi-folder2-open"></i>
                    <strong>No attachments</strong>
                    <span>Your teacher did not attach any files.</span>
                </div>

            </c:otherwise>
        </c:choose>

    </section>


    <!-- Edit student submission form (locked if assignment is added, closed, past due without late sub, OR submission is graded) -->
    <section class="assignment-view-card submission-create-card ${isEditLocked ? 'submission-disabled' : ''}"
             aria-disabled="${isEditLocked}">

        <div class="assignment-section-heading">
            <div>
                <h2>
                    <i class="bi bi-pencil-square"></i>
                    Edit your submission
                </h2>
                <p>
                    <c:choose>
                        <c:when test="${isAssignmentClosedByState and isSubmissionGraded}">
                            This assignment is no longer accepting changes and your submission has already been graded; editing is disabled.
                        </c:when>
                        <c:when test="${isAssignmentAdded}">
                            This assignment has already been added; editing submissions is disabled.
                        </c:when>
                        <c:when test="${assignment.isOpen eq false}">
                            This assignment is closed; editing submissions is disabled.
                        </c:when>
                        <c:when test="${isClosedByDueDate}">
                            The due date has passed and late submissions are not allowed; editing submissions is disabled.
                        </c:when>
                        <c:when test="${isSubmissionGraded}">
                            This submission has already been graded; editing is disabled.
                        </c:when>
                        <c:otherwise>
                            Update your submission details, download or remove existing files, and attach new files
                        </c:otherwise>
                    </c:choose>
                </p>
            </div>

            <c:if test="${isEditLocked}">
                <span class="submission-locked-badge">
                    <i class="bi bi-lock-fill"></i>
                    <c:choose>
                        <c:when test="${isSubmissionGraded}">Graded</c:when>
                        <c:when test="${isAssignmentAdded}">Added</c:when>
                        <c:when test="${assignment.isOpen eq false}">Closed</c:when>
                        <c:otherwise>Past due</c:otherwise>
                    </c:choose>
                </span>
            </c:if>
        </div>

        <c:if test="${isEditLocked}">
            <div class="submission-locked-banner">
                <i class="bi bi-info-circle-fill"></i>
                <span>
                    <c:choose>
                        <c:when test="${isAssignmentAdded and isSubmissionGraded}">
                            This assignment is marked as <strong>Added</strong> and your submission is <strong>Graded</strong>, so you can no longer edit your submission.
                        </c:when>
                        <c:when test="${assignment.isOpen eq false and isSubmissionGraded}">
                            This assignment is <strong>Closed</strong> and your submission is <strong>Graded</strong>, so you can no longer edit your submission.
                        </c:when>
                        <c:when test="${isClosedByDueDate and isSubmissionGraded}">
                            The due date has passed with late submissions <strong>Not allowed</strong> and your submission is <strong>Graded</strong>, so you can no longer edit your submission.
                        </c:when>
                        <c:when test="${isAssignmentAdded}">
                            This assignment is marked as <strong>Added</strong>, so you can no longer edit your submission.
                        </c:when>
                        <c:when test="${assignment.isOpen eq false}">
                            This assignment is <strong>Closed</strong>, so you can no longer edit your submission.
                        </c:when>
                        <c:when test="${isClosedByDueDate}">
                            The due date has passed and late submissions are <strong>Not allowed</strong>, so you can no longer edit your submission.
                        </c:when>
                        <c:otherwise>
                            Your submission has already been <strong>Graded</strong>, so you can no longer edit your submission.
                        </c:otherwise>
                    </c:choose>
                </span>
            </div>
        </c:if>

        <c:if test="${isSubmissionGraded}">
            <div class="submission-feedback-box">
                <div class="submission-feedback-header">
                    <div>
                        <h4>
                            <i class="bi bi-chat-square-quote"></i>
                            Teacher feedback
                        </h4>
                        <c:if test="${not empty submission.gradedByUsername}">
                            <span class="submission-feedback-grader">
                                Graded by <strong><c:out value="${submission.gradedByUsername}" /></strong>
                            </span>
                        </c:if>
                    </div>

                    <c:if test="${not empty submission.marks}">
                        <div class="submission-feedback-score">
                            <strong><c:out value="${submission.marks}" /></strong>
                            <span>
                                / <c:out value="${not empty submission.maxScore ? submission.maxScore : assignment.maxScore}" /> pts
                            </span>
                        </div>
                    </c:if>
                </div>

                <div class="submission-feedback-body">
                    <c:choose>
                        <c:when test="${not empty submission.feedback}">
                            <c:out value="${submission.feedback}" />
                        </c:when>
                        <c:otherwise>
                            <span class="assignment-muted">No written feedback was provided.</span>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </c:if>

        <form id="submissionForm"
              action="${contextPath}/submissions/edit"
              method="post"
              enctype="multipart/form-data">

            <input type="hidden"
                   name="assignmentId"
                   value="<c:out value='${assignment.assignmentId}' />" />

            <input type="hidden"
                   name="submissionId"
                   value="<c:out value='${submission.submissionId}' />" />

            <div id="removedAttachmentsContainer"></div>

            <fieldset class="submission-fieldset" <c:if test="${isEditLocked}">disabled="disabled"</c:if>>

                <div class="submission-form-group">
                    <label for="submissionTitle">Submission title</label>

                    <input type="text"
                           id="submissionTitle"
                           name="title"
                           class="submission-form-control"
                           maxlength="75"
                           placeholder="Give your submission a title"
                           value="<c:out value='${submission.title}' />"
                           <c:if test="${not isEditLocked}">required</c:if> />
                </div>

                <div class="submission-form-group">
                    <label for="submissionContent">Your work / description</label>

                    <textarea id="submissionContent"
                              name="content"
                              class="submission-form-control submission-textarea"
                              rows="6"
                              placeholder="Write your answer or provide details about your work..."><c:out value="${submission.content}" /></textarea>
                </div>

                <!-- Existing submission attachments (downloadable + removable) -->
                <div class="submission-form-group">
                    <div class="submission-attachment-heading">
                        <label>Your attached files</label>
                        <span><c:out value="${fn:length(subAttachments)}" /> attached</span>
                    </div>

                    <c:choose>
                        <c:when test="${not empty subAttachments}">
                            <div class="submission-existing-list" id="existingSubmissionFiles">
                                <c:forEach var="subAttach" items="${subAttachments}">
                                    <div class="submission-existing-item existing-file-item"
                                         data-attachment-id="<c:out value='${subAttach.attachmentId}' />">

                                        <a href="${contextPath}/files/download?attachmentId=${subAttach.attachmentId}"
                                           class="submission-existing-download"
                                           title="Download ${fn:escapeXml(subAttach.filename)}">
                                            <div class="assignment-attachment-icon">
                                                <i class="bi bi-file-earmark-arrow-down"></i>
                                            </div>
                                            <div class="assignment-attachment-info">
                                                <strong><c:out value="${subAttach.filename}" /></strong>
                                                <span>Click to download</span>
                                            </div>
                                            <i class="bi bi-download assignment-attachment-download"></i>
                                        </a>

                                        <c:if test="${not isEditLocked}">
                                            <button type="button"
                                                    class="submission-existing-remove js-remove-existing-file"
                                                    title="Remove attachment"
                                                    aria-label="Remove attachment">
                                                <i class="bi bi-trash"></i>
                                            </button>
                                        </c:if>

                                    </div>
                                </c:forEach>
                            </div>
                        </c:when>

                        <c:otherwise>
                            <div class="submission-empty-attachments">
                                <span>No files currently attached to this submission.</span>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>

                <!-- Add new attachments -->
                <div class="submission-form-group">

                    <div class="submission-attachment-heading">
                        <label for="newattachments">Add new files</label>
                        <span id="submissionAttachmentCount">0 / 10 files</span>
                    </div>

                    <div class="submission-upload-area" id="submissionUploadArea">

                        <input type="file"
                               id="newattachments"
                               name="newattachments"
                               multiple
                               hidden />

                        <div class="submission-upload-content">
                            <div class="submission-upload-icon">
                                <i class="bi bi-cloud-arrow-up"></i>
                            </div>

                            <strong>Choose files or drag them here</strong>
                            <span>Total attachments (existing + new) cannot exceed 10 files.</span>

                            <button type="button"
                                    class="submission-browse-button"
                                    id="submissionBrowseButton">
                                Browse files
                            </button>
                        </div>

                    </div>

                    <div class="submission-selected-files"
                         id="submissionSelectedFiles"></div>

                </div>

                <div class="submission-form-footer">

                    <div class="submission-form-note">
                        <i class="bi bi-info-circle"></i>
                        <span>
                            <c:choose>
                                <c:when test="${isAssignmentAdded}">
                                    Editing is closed because this assignment has been added.
                                </c:when>
                                <c:when test="${assignment.isOpen eq false}">
                                    Editing is closed because this assignment is closed.
                                </c:when>
                                <c:when test="${isClosedByDueDate}">
                                    Editing is closed because the due date has passed and late submissions are not allowed.
                                </c:when>
                                <c:when test="${isSubmissionGraded}">
                                    Editing is closed because this submission has already been graded.
                                </c:when>
                                <c:when test="${assignment.allowLateSub eq true}">
                                    Late submissions are allowed.
                                </c:when>
                                <c:otherwise>
                                    Make sure to submit before the due date.
                                </c:otherwise>
                            </c:choose>
                        </span>
                    </div>

                    <button type="submit" class="submission-submit-button">
                        <i class="bi bi-check2"></i>
                        Save changes
                    </button>

                </div>

            </fieldset>

        </form>

    </section>


    <!-- Comments -->
    <section class="assignment-view-card assignment-comments-card">

        <div class="assignment-section-heading">
            <div>
                <h2>
                    <i class="bi bi-chat-left-text"></i>
                    Comments
                </h2>
                <p>Discuss this assignment with your classroom</p>
            </div>
        </div>


        <!-- Create comment -->
        <form action="${contextPath}/assignments/comments"
              method="post"
              class="assignment-comment-create-form"
              id="assignmentCommentForm">

            <input type="hidden"
                   name="assignmentId"
                   value="${assignment.assignmentId}" />

            <div class="assignment-comment-create-avatar">
                <i class="bi bi-person"></i>
            </div>

            <div class="assignment-comment-create-content">

                <textarea name="content"
                          rows="2"
                          maxlength="2000"
                          placeholder="Write a comment..."
                          required></textarea>

                <div class="assignment-comment-create-footer">

                    <label class="assignment-private-toggle">
                        <input type="checkbox"
                               name="isPrivate"
                               value="true"
                               id="newCommentPrivate" />

                        <input type="hidden"
                               name="isPrivate"
                               value="false"
                               id="newCommentPublicValue" />

                        <i class="bi bi-lock"></i>
                        Private comment
                    </label>

                    <button type="submit">
                        <i class="bi bi-send"></i>
                        Comment
                    </button>

                </div>

            </div>

        </form>


        <!-- Determine which comments this member is allowed to see. -->
        <c:set var="visiblePublicCommentCount" value="0" />
        <c:forEach var="publicComment" items="${comments}">
            <c:if test="${not publicComment.isPrivate}">
                <c:set var="visiblePublicCommentCount"
                       value="${visiblePublicCommentCount + 1}" />
            </c:if>
        </c:forEach>

        <c:set var="visiblePrivateCommentCount" value="0" />
        <c:forEach var="privateComment" items="${privateComments}">
            <c:if test="${currentMembershipId eq assignment.membershipId
                or currentMembershipId eq privateComment.membershipId}">
                <c:set var="visiblePrivateCommentCount"
                       value="${visiblePrivateCommentCount + 1}" />
            </c:if>
        </c:forEach>

        <!-- Public and permitted private comments -->
        <div class="assignment-comment-list">

            <c:choose>
                <c:when test="${visiblePublicCommentCount gt 0}">

                    <c:forEach var="comment" items="${comments}">
                        <c:if test="${not comment.isPrivate}">

                        <c:set var="commentAuthorImageUrl" value="" />
                        <c:if test="${not empty comment.profileImgPath}">
                            <c:choose>
                                <c:when test="${fn:startsWith(comment.profileImgPath, '/uploaded_images/')}">
                                    <c:url var="commentAuthorImageUrl" value="${comment.profileImgPath}" />
                                </c:when>
                                <c:when test="${fn:startsWith(comment.profileImgPath, 'uploaded_images/')}">
                                    <c:url var="commentAuthorImageUrl" value="/${comment.profileImgPath}" />
                                </c:when>
                                <c:otherwise>
                                    <c:url var="commentAuthorImageUrl" value="/uploaded_images/${comment.profileImgPath}" />
                                </c:otherwise>
                            </c:choose>
                        </c:if>

                        <article class="assignment-comment">

                            <div class="assignment-comment-avatar">

                                <span class="assignment-comment-avatar-fallback">
                                    <c:if test="${not empty comment.username}">
                                        <c:out value="${fn:toUpperCase(fn:substring(comment.username, 0, 1))}" />
                                    </c:if>
                                    <c:if test="${empty comment.username}">?</c:if>
                                </span>

                                <c:if test="${not empty commentAuthorImageUrl}">
                                    <img src="<c:out value='${commentAuthorImageUrl}' />"
                                         alt="${fn:escapeXml(comment.username)}"
                                         onerror="this.style.display='none';" />
                                </c:if>

                            </div>

                            <div class="assignment-comment-body">

                                <div class="assignment-comment-header">

                                    <div class="assignment-comment-author">
                                        <strong>
                                            <c:out value="${comment.username}" />
                                        </strong>

                                        <c:if test="${comment.membershipId eq currentMembershipId}">
                                            <span class="assignment-comment-you">You</span>
                                        </c:if>

                                        <span class="assignment-comment-date">
                                            <c:out value="${comment.createdAtFormatted}" />
                                        </span>

                                        <c:if test="${not empty comment.editedAt}">
                                            <span class="assignment-comment-edited">
                                                Edited
                                            </span>
                                        </c:if>
                                    </div>

                                    <c:if test="${comment.membershipId eq currentMembershipId}">

                                        <div class="assignment-comment-actions">

                                            <button type="button"
                                                    class="assignment-comment-action-button"
                                                    title="Edit comment"
                                                    onclick="toggleAssignmentCommentEdit('${comment.commentId}')">
                                                <i class="bi bi-pencil"></i>
                                            </button>

                                            <form action="${contextPath}/assignments/comments/delete"
                                                  method="post"
                                                  onsubmit="return confirm('Delete this comment?');">

                                                <input type="hidden"
                                                       name="commentId"
                                                       value="${comment.commentId}" />

                                                <button type="submit"
                                                        class="assignment-comment-action-button assignment-comment-delete"
                                                        title="Delete comment">
                                                    <i class="bi bi-trash"></i>
                                                </button>

                                            </form>

                                        </div>

                                    </c:if>

                                </div>

                                <div class="assignment-comment-text"
                                     id="assignmentCommentText-${comment.commentId}">
                                    <c:out value="${comment.content}" />
                                </div>

                                <c:if test="${comment.membershipId eq currentMembershipId}">

                                    <form action="${contextPath}/assignments/comments/edit"
                                          method="post"
                                          class="assignment-comment-edit-form"
                                          id="assignmentCommentEdit-${comment.commentId}"
                                          style="display:none;">

                                        <input type="hidden"
                                               name="commentId"
                                               value="${comment.commentId}" />

                                        <textarea name="content"
                                                  rows="3"
                                                  maxlength="2000"
                                                  required><c:out value="${comment.content}" /></textarea>

                                        <div class="assignment-comment-edit-footer">

                                            <label class="assignment-private-toggle">
                                                <input type="checkbox"
                                                       name="isPrivate"
                                                       value="true"
                                                       <c:if test="${comment.isPrivate eq true}">checked</c:if> />
                                                <input type="hidden"
                                                       name="isPrivate"
                                                       value="false"
                                                       <c:if test="${comment.isPrivate eq true}">disabled</c:if> />
                                                <i class="bi bi-lock"></i>
                                                Private comment
                                            </label>

                                            <div>
                                                <button type="button"
                                                        class="assignment-comment-cancel"
                                                        onclick="toggleAssignmentCommentEdit('${comment.commentId}')">
                                                    Cancel
                                                </button>

                                                <button type="submit"
                                                        class="assignment-comment-save">
                                                    Save changes
                                                </button>
                                            </div>

                                        </div>

                                    </form>

                                </c:if>

                            </div>

                        </article>
                        </c:if>
                    </c:forEach>

                </c:when>

                <c:otherwise>
                    <c:if test="${visiblePrivateCommentCount eq 0}">
                        <div class="assignment-comment-empty">
                            <i class="bi bi-chat-square-text"></i>
                            <strong>No comments yet</strong>
                            <span>Start the discussion with your classroom.</span>
                        </div>
                    </c:if>
                </c:otherwise>
            </c:choose>


            <!-- Private comments -->
            <c:if test="${visiblePrivateCommentCount gt 0}">

                <div class="assignment-private-comments-heading">
                    <i class="bi bi-lock-fill"></i>
                    Private comments
                </div>

                <c:forEach var="comment" items="${privateComments}">
                    <c:if test="${currentMembershipId eq assignment.membershipId
                        or currentMembershipId eq comment.membershipId}">

                    <c:set var="privateCommentAuthorImageUrl" value="" />
                    <c:if test="${not empty comment.profileImgPath}">
                        <c:choose>
                            <c:when test="${fn:startsWith(comment.profileImgPath, '/uploaded_images/')}">
                                <c:url var="privateCommentAuthorImageUrl" value="${comment.profileImgPath}" />
                            </c:when>
                            <c:when test="${fn:startsWith(comment.profileImgPath, 'uploaded_images/')}">
                                <c:url var="privateCommentAuthorImageUrl" value="/${comment.profileImgPath}" />
                            </c:when>
                            <c:otherwise>
                                <c:url var="privateCommentAuthorImageUrl" value="/uploaded_images/${comment.profileImgPath}" />
                            </c:otherwise>
                        </c:choose>
                    </c:if>

                    <article class="assignment-comment assignment-private-comment">

                        <div class="assignment-comment-avatar">

                            <span class="assignment-comment-avatar-fallback">
                                <c:if test="${not empty comment.username}">
                                    <c:out value="${fn:toUpperCase(fn:substring(comment.username, 0, 1))}" />
                                </c:if>
                                <c:if test="${empty comment.username}">?</c:if>
                            </span>

                            <c:if test="${not empty privateCommentAuthorImageUrl}">
                                <img src="<c:out value='${privateCommentAuthorImageUrl}' />"
                                     alt="${fn:escapeXml(comment.username)}"
                                     onerror="this.style.display='none';" />
                            </c:if>

                        </div>

                        <div class="assignment-comment-body">

                            <div class="assignment-comment-header">

                                <div class="assignment-comment-author">
                                    <strong>
                                        <c:out value="${comment.username}" />
                                    </strong>

                                    <c:if test="${comment.membershipId eq currentMembershipId}">
                                        <span class="assignment-comment-you">You</span>
                                    </c:if>

                                    <span class="assignment-comment-private-label">
                                        <i class="bi bi-lock-fill"></i>
                                        Private
                                    </span>

                                    <span class="assignment-comment-date">
                                        <c:out value="${comment.createdAtFormatted}" />
                                    </span>

                                    <c:if test="${not empty comment.editedAt}">
                                        <span class="assignment-comment-edited">Edited</span>
                                    </c:if>
                                </div>

                                <c:if test="${comment.membershipId eq currentMembershipId}">

                                    <div class="assignment-comment-actions">

                                        <button type="button"
                                                class="assignment-comment-action-button"
                                                title="Edit comment"
                                                onclick="toggleAssignmentCommentEdit('${comment.commentId}')">
                                            <i class="bi bi-pencil"></i>
                                        </button>

                                        <form action="${contextPath}/assignments/comments/delete"
                                              method="post"
                                              onsubmit="return confirm('Delete this comment?');">

                                            <input type="hidden"
                                                   name="commentId"
                                                   value="${comment.commentId}" />

                                            <button type="submit"
                                                    class="assignment-comment-action-button assignment-comment-delete"
                                                    title="Delete comment">
                                                <i class="bi bi-trash"></i>
                                            </button>

                                        </form>

                                    </div>

                                </c:if>

                            </div>

                            <div class="assignment-comment-text"
                                 id="assignmentCommentText-${comment.commentId}">
                                <c:out value="${comment.content}" />
                            </div>

                            <c:if test="${comment.membershipId eq currentMembershipId}">

                                <form action="${contextPath}/assignments/comments/edit"
                                      method="post"
                                      class="assignment-comment-edit-form"
                                      id="assignmentCommentEdit-${comment.commentId}"
                                      style="display:none;">

                                    <input type="hidden"
                                           name="commentId"
                                           value="${comment.commentId}" />

                                    <textarea name="content"
                                              rows="3"
                                              maxlength="2000"
                                              required><c:out value="${comment.content}" /></textarea>

                                    <div class="assignment-comment-edit-footer">

                                        <label class="assignment-private-toggle">
                                            <input type="checkbox"
                                                   name="isPrivate"
                                                   value="true"
                                                   checked />
                                            <input type="hidden"
                                                   name="isPrivate"
                                                   value="false"
                                                   disabled />
                                            <i class="bi bi-lock"></i>
                                            Private comment
                                        </label>

                                        <div>
                                            <button type="button"
                                                    class="assignment-comment-cancel"
                                                    onclick="toggleAssignmentCommentEdit('${comment.commentId}')">
                                                Cancel
                                            </button>

                                            <button type="submit"
                                                    class="assignment-comment-save">
                                                Save changes
                                            </button>
                                        </div>

                                    </div>

                                </form>

                            </c:if>

                        </div>

                    </article>
                    </c:if>
                </c:forEach>

            </c:if>

        </div>

    </section>

</div>


<style>
.assignment-view-page {
    width: 100%;
    max-width: 1050px;
    margin: 0 auto;
    padding: 10px 0 40px;
    color: var(--text-primary);
}

.assignment-view-card {
    background: var(--surface);
    border: 1px solid var(--border);
    border-radius: 18px;
    padding: 26px;
    margin-bottom: 22px;
    box-shadow: var(--shadow-lg);
}

.assignment-view-header {
    display: flex;
    align-items: center;
    gap: 17px;
    margin-bottom: 20px;
}

.assignment-view-icon {
    width: 58px;
    height: 58px;
    flex-shrink: 0;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 16px;
    background: rgba(166, 227, 161, .16);
    color: #76bd70;
    font-size: 26px;
}

.assignment-view-label {
    display: block;
    color: var(--text-muted);
    font-size: 12px;
    font-weight: 700;
    text-transform: uppercase;
    letter-spacing: .08em;
    margin-bottom: 4px;
}

.assignment-view-heading h1 {
    font-size: clamp(22px, 3vw, 30px);
    font-weight: 750;
    line-height: 1.25;
    margin: 0;
    overflow-wrap: anywhere;
}

.assignment-view-author {
    display: flex;
    align-items: center;
    gap: 12px;
}

.assignment-author-avatar,
.assignment-comment-avatar {
    position: relative;
    width: 42px;
    height: 42px;
    flex-shrink: 0;
    display: flex;
    align-items: center;
    justify-content: center;
    overflow: hidden;
    border-radius: 50%;
    background: rgba(166, 227, 161, .2);
    color: var(--text-primary);
    font-weight: 750;
}

.assignment-author-avatar img,
.assignment-comment-avatar img {
    position: absolute;
    inset: 0;
    width: 100%;
    height: 100%;
    object-fit: cover;
}

.assignment-author-info {
    display: flex;
    flex-direction: column;
    gap: 3px;
}

.assignment-author-info strong {
    font-size: 14px;
}

.assignment-author-info span {
    color: var(--text-muted);
    font-size: 12px;
}

.assignment-author-info i {
    margin-right: 4px;
}

.assignment-view-divider {
    height: 1px;
    background: var(--border);
    margin: 22px 0;
}

.assignment-description h3 {
    font-size: 15px;
    font-weight: 750;
    margin: 0 0 12px;
}

.assignment-description-content {
    color: var(--text-primary);
    line-height: 1.75;
    white-space: pre-wrap;
    overflow-wrap: anywhere;
}

.assignment-muted {
    color: var(--text-muted);
    margin: 0;
}

.assignment-information-grid {
    display: grid;
    grid-template-columns: repeat(2, minmax(0, 1fr));
    gap: 12px;
    margin-top: 24px;
}

.assignment-information-item {
    display: flex;
    align-items: center;
    gap: 12px;
    padding: 15px;
    background: var(--page-bg);
    border: 1px solid var(--border);
    border-radius: 13px;
    min-width: 0;
}

.assignment-information-icon {
    width: 38px;
    height: 38px;
    flex-shrink: 0;
    display: flex;
    align-items: center;
    justify-content: center;
    background: rgba(166, 227, 161, .16);
    color: #76bd70;
    border-radius: 11px;
    font-size: 17px;
}

.assignment-information-item > div:last-child {
    display: flex;
    flex-direction: column;
    gap: 3px;
    min-width: 0;
}

.assignment-information-item span {
    color: var(--text-muted);
    font-size: 11px;
}

.assignment-information-item strong {
    font-size: 13px;
    overflow-wrap: anywhere;
}

.assignment-section-heading {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 15px;
    margin-bottom: 22px;
}

.assignment-section-heading h2 {
    display: flex;
    align-items: center;
    gap: 9px;
    font-size: 18px;
    font-weight: 750;
    margin: 0 0 5px;
}

.assignment-section-heading h2 i {
    color: #76bd70;
}

.assignment-section-heading p {
    color: var(--text-muted);
    font-size: 13px;
    margin: 0;
}

.assignment-section-count {
    min-width: 30px;
    height: 30px;
    padding: 0 9px;
    display: inline-flex;
    align-items: center;
    justify-content: center;
    border-radius: 20px;
    background: var(--page-bg);
    border: 1px solid var(--border);
    color: var(--text-muted);
    font-size: 12px;
    font-weight: 700;
}

/* Locked / graded / closed state */

.submission-fieldset {
    border: 0;
    padding: 0;
    margin: 0;
    min-width: 0;
}

.submission-create-card.submission-disabled {
    opacity: 0.62;
    background: var(--page-bg);
    filter: grayscale(0.55);
}

.submission-create-card.submission-disabled .submission-form-control,
.submission-create-card.submission-disabled .submission-upload-area,
.submission-create-card.submission-disabled .submission-browse-button,
.submission-create-card.submission-disabled .submission-submit-button,
.submission-create-card.submission-disabled .submission-existing-remove {
    cursor: not-allowed;
    pointer-events: none;
}

.submission-locked-badge {
    display: inline-flex;
    align-items: center;
    gap: 6px;
    padding: 6px 11px;
    border-radius: 20px;
    border: 1px solid var(--border);
    background: var(--surface);
    color: var(--text-muted);
    font-size: 12px;
    font-weight: 700;
    white-space: nowrap;
    flex-shrink: 0;
}

.submission-locked-banner {
    display: flex;
    align-items: center;
    gap: 10px;
    padding: 12px 14px;
    margin-bottom: 20px;
    border: 1px solid var(--border);
    border-radius: 11px;
    background: var(--surface);
    color: var(--text-muted);
    font-size: 12.5px;
    line-height: 1.5;
}

.submission-locked-banner i {
    color: var(--text-muted);
    font-size: 15px;
    flex-shrink: 0;
}

/* Feedback display box when graded */

.submission-feedback-box {
    padding: 16px 18px;
    margin-bottom: 22px;
    border: 1px solid rgba(118, 189, 112, 0.35);
    border-radius: 13px;
    background: var(--surface);
    filter: none;
    opacity: 1;
}

.submission-feedback-header {
    display: flex;
    align-items: flex-start;
    justify-content: space-between;
    gap: 12px;
    padding-bottom: 10px;
    margin-bottom: 10px;
    border-bottom: 1px solid var(--border);
}

.submission-feedback-header h4 {
    display: flex;
    align-items: center;
    gap: 7px;
    margin: 0 0 3px;
    font-size: 14px;
    font-weight: 750;
    color: var(--text-primary);
}

.submission-feedback-header h4 i {
    color: #76bd70;
}

.submission-feedback-grader {
    display: block;
    font-size: 11.5px;
    color: var(--text-muted);
}

.submission-feedback-score {
    display: inline-flex;
    align-items: baseline;
    gap: 4px;
    padding: 5px 10px;
    border-radius: 9px;
    background: rgba(166, 227, 161, .16);
    color: var(--text-primary);
    white-space: nowrap;
    flex-shrink: 0;
}

.submission-feedback-score strong {
    font-size: 15px;
    font-weight: 750;
    color: #76bd70;
}

.submission-feedback-score span {
    font-size: 11px;
    color: var(--text-muted);
}

.submission-feedback-body {
    font-size: 13px;
    line-height: 1.65;
    color: var(--text-primary);
    white-space: pre-wrap;
    overflow-wrap: anywhere;
}

/* Existing submission attachments */

.submission-existing-list {
    display: grid;
    grid-template-columns: repeat(2, minmax(0, 1fr));
    gap: 11px;
}

.submission-existing-item {
    display: flex;
    align-items: stretch;
    gap: 8px;
    min-width: 0;
}

.submission-existing-download {
    flex: 1;
    min-width: 0;
    display: flex;
    align-items: center;
    gap: 12px;
    padding: 13px;
    border: 1px solid var(--border);
    border-radius: 13px;
    background: var(--page-bg);
    color: var(--text-primary);
    text-decoration: none;
    transition: border-color .2s, transform .2s;
}

.submission-existing-download:hover {
    border-color: #91d68b;
    transform: translateY(-2px);
    color: var(--text-primary);
}

.submission-existing-remove {
    width: 44px;
    flex-shrink: 0;
    display: inline-flex;
    align-items: center;
    justify-content: center;
    border: 1px solid rgba(220, 53, 69, 0.28);
    border-radius: 13px;
    background: var(--page-bg);
    color: var(--danger);
    font-size: 15px;
    cursor: pointer;
    transition: background .2s, border-color .2s;
}

.submission-existing-remove:hover {
    background: rgba(220, 53, 69, .1);
    border-color: var(--danger);
}

.submission-empty-attachments {
    padding: 14px 16px;
    border: 1px dashed var(--border);
    border-radius: 12px;
    background: var(--page-bg);
    color: var(--text-muted);
    font-size: 12px;
}

.assignment-attachment-list {
    display: grid;
    grid-template-columns: repeat(2, minmax(0, 1fr));
    gap: 11px;
}

.assignment-attachment-card {
    min-width: 0;
    display: flex;
    align-items: center;
    gap: 12px;
    padding: 13px;
    border: 1px solid var(--border);
    border-radius: 13px;
    background: var(--page-bg);
    color: var(--text-primary);
    text-decoration: none;
    transition: border-color .2s, transform .2s;
}

.assignment-attachment-card:hover {
    border-color: #91d68b;
    transform: translateY(-2px);
    color: var(--text-primary);
}

.assignment-attachment-icon {
    width: 40px;
    height: 40px;
    flex-shrink: 0;
    display: flex;
    align-items: center;
    justify-content: center;
    background: rgba(166, 227, 161, .17);
    color: #76bd70;
    border-radius: 11px;
    font-size: 19px;
}

.assignment-attachment-info {
    display: flex;
    flex-direction: column;
    gap: 4px;
    min-width: 0;
    flex: 1;
}

.assignment-attachment-info strong {
    font-size: 13px;
    overflow-wrap: anywhere;
}

.assignment-attachment-info span {
    color: var(--text-muted);
    font-size: 11px;
}

.assignment-attachment-download {
    color: var(--text-muted);
    flex-shrink: 0;
}

.assignment-empty-state,
.assignment-comment-empty {
    min-height: 150px;
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    gap: 7px;
    color: var(--text-muted);
    text-align: center;
}

.assignment-empty-state > i,
.assignment-comment-empty > i {
    font-size: 28px;
    opacity: .7;
    margin-bottom: 3px;
}

.assignment-empty-state strong,
.assignment-comment-empty strong {
    color: var(--text-primary);
    font-size: 14px;
}

.assignment-empty-state span,
.assignment-comment-empty span {
    font-size: 12px;
}

.submission-form-group {
    margin-bottom: 20px;
}

.submission-form-group > label,
.submission-attachment-heading label {
    display: block;
    color: var(--text-primary);
    font-size: 13px;
    font-weight: 700;
    margin-bottom: 9px;
}

.submission-form-control {
    width: 100%;
    padding: 12px 14px;
    color: var(--text-primary);
    background: var(--page-bg);
    border: 1px solid var(--border);
    border-radius: 11px;
    outline: none;
    font: inherit;
    font-size: 13px;
    transition: border-color .2s, box-shadow .2s;
}

.submission-form-control:focus,
.assignment-comment-create-content textarea:focus,
.assignment-comment-edit-form textarea:focus {
    border-color: #91d68b;
    box-shadow: 0 0 0 3px rgba(166, 227, 161, .13);
}

.submission-textarea {
    resize: vertical;
    min-height: 130px;
    line-height: 1.6;
}

.submission-form-control::placeholder,
.assignment-comment-create-content textarea::placeholder {
    color: var(--text-muted);
    opacity: .75;
}

.submission-attachment-heading {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 10px;
}

.submission-attachment-heading span {
    color: var(--text-muted);
    font-size: 11px;
}

.submission-upload-area {
    border: 1.5px dashed var(--border);
    border-radius: 14px;
    background: var(--page-bg);
    padding: 26px 15px;
    text-align: center;
    transition: border-color .2s, background .2s;
}

.submission-upload-area.drag-over {
    border-color: #91d68b;
    background: rgba(166, 227, 161, .1);
}

.submission-upload-content {
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 7px;
}

.submission-upload-icon {
    width: 48px;
    height: 48px;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 14px;
    background: rgba(166, 227, 161, .16);
    color: #76bd70;
    font-size: 23px;
    margin-bottom: 3px;
}

.submission-upload-content strong {
    font-size: 13px;
}

.submission-upload-content span {
    color: var(--text-muted);
    font-size: 11px;
}

.submission-browse-button {
    margin-top: 8px;
    padding: 8px 15px;
    border: 1px solid var(--border);
    border-radius: 9px;
    color: var(--text-primary);
    background: var(--surface);
    font-size: 12px;
    font-weight: 700;
    cursor: pointer;
}

.submission-browse-button:hover {
    border-color: #91d68b;
}

.submission-selected-files {
    display: flex;
    flex-direction: column;
    gap: 8px;
    margin-top: 12px;
}

.submission-file-item {
    display: flex;
    align-items: center;
    gap: 10px;
    padding: 10px 12px;
    border: 1px solid var(--border);
    border-radius: 10px;
    background: var(--page-bg);
}

.submission-file-item > i {
    color: #76bd70;
    font-size: 17px;
    flex-shrink: 0;
}

.submission-file-name {
    flex: 1;
    min-width: 0;
    font-size: 12px;
    overflow-wrap: anywhere;
}

.submission-file-size {
    color: var(--text-muted);
    font-size: 10px;
    white-space: nowrap;
}

.submission-file-remove {
    width: 28px;
    height: 28px;
    display: flex;
    align-items: center;
    justify-content: center;
    flex-shrink: 0;
    border: 0;
    border-radius: 8px;
    background: transparent;
    color: var(--danger);
    cursor: pointer;
}

.submission-file-remove:hover {
    background: rgba(220, 53, 69, .1);
}

.submission-form-footer {
    display: flex;
    align-items: center;
    justify-content: space-between;
    flex-wrap: wrap;
    gap: 15px;
    margin-top: 24px;
    padding-top: 18px;
    border-top: 1px solid var(--border);
}

.submission-form-note {
    display: flex;
    align-items: center;
    gap: 7px;
    color: var(--text-muted);
    font-size: 11px;
}

.submission-form-note i {
    color: #76bd70;
}

.submission-submit-button {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 8px;
    padding: 11px 19px;
    border: 0;
    border-radius: 10px;
    background: #A6E3A1;
    color: #17251a;
    font-size: 13px;
    font-weight: 750;
    cursor: pointer;
    transition: background .2s, transform .2s;
}

.submission-submit-button:hover {
    background: #91d68b;
    transform: translateY(-1px);
}

.assignment-comment-create-form {
    display: flex;
    align-items: flex-start;
    gap: 12px;
    padding-bottom: 22px;
    border-bottom: 1px solid var(--border);
}

.assignment-comment-create-avatar {
    width: 40px;
    height: 40px;
    flex-shrink: 0;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 50%;
    background: rgba(166, 227, 161, .18);
    color: #76bd70;
    font-size: 18px;
}

.assignment-comment-create-content {
    flex: 1;
    min-width: 0;
}

.assignment-comment-create-content textarea,
.assignment-comment-edit-form textarea {
    width: 100%;
    padding: 12px 13px;
    color: var(--text-primary);
    background: var(--page-bg);
    border: 1px solid var(--border);
    border-radius: 11px;
    outline: none;
    resize: vertical;
    font: inherit;
    font-size: 13px;
    line-height: 1.5;
}

.assignment-comment-create-footer,
.assignment-comment-edit-footer {
    display: flex;
    align-items: center;
    justify-content: space-between;
    flex-wrap: wrap;
    gap: 12px;
    margin-top: 10px;
}

.assignment-private-toggle {
    display: inline-flex;
    align-items: center;
    gap: 7px;
    color: var(--text-muted);
    font-size: 11px;
    cursor: pointer;
}

.assignment-private-toggle input {
    accent-color: #76bd70;
}

.assignment-private-toggle i {
    font-size: 12px;
}

.assignment-comment-create-footer > button,
.assignment-comment-save {
    display: inline-flex;
    align-items: center;
    gap: 7px;
    padding: 8px 14px;
    border: 0;
    border-radius: 9px;
    background: #A6E3A1;
    color: #17251a;
    font-size: 12px;
    font-weight: 750;
    cursor: pointer;
}

.assignment-comment-create-footer > button:hover,
.assignment-comment-save:hover {
    background: #91d68b;
}

.assignment-comment-list {
    display: flex;
    flex-direction: column;
    gap: 20px;
    padding-top: 20px;
}

.assignment-comment {
    display: flex;
    align-items: flex-start;
    gap: 12px;
}

.assignment-comment-avatar {
    width: 38px;
    height: 38px;
}

.assignment-comment-avatar-fallback {
    font-size: 13px;
    font-weight: 750;
}

.assignment-comment-body {
    flex: 1;
    min-width: 0;
}

.assignment-comment-header {
    display: flex;
    align-items: flex-start;
    justify-content: space-between;
    gap: 12px;
    margin-bottom: 7px;
}

.assignment-comment-author {
    display: flex;
    align-items: center;
    flex-wrap: wrap;
    gap: 7px;
}

.assignment-comment-author strong {
    font-size: 13px;
}

.assignment-comment-you {
    padding: 2px 7px;
    border-radius: 10px;
    background: rgba(166, 227, 161, .18);
    color: #76bd70;
    font-size: 10px;
    font-weight: 750;
}

.assignment-comment-date,
.assignment-comment-edited {
    color: var(--text-muted);
    font-size: 10px;
}

.assignment-comment-private-label {
    display: inline-flex;
    align-items: center;
    gap: 4px;
    color: #c49a55;
    font-size: 10px;
}

.assignment-comment-text {
    color: var(--text-primary);
    font-size: 13px;
    line-height: 1.65;
    white-space: pre-wrap;
    overflow-wrap: anywhere;
}

.assignment-comment-actions {
    display: flex;
    align-items: center;
    gap: 4px;
    flex-shrink: 0;
}

.assignment-comment-actions form {
    margin: 0;
}

.assignment-comment-action-button {
    width: 29px;
    height: 29px;
    display: inline-flex;
    align-items: center;
    justify-content: center;
    border: 0;
    border-radius: 8px;
    background: transparent;
    color: var(--text-muted);
    cursor: pointer;
}

.assignment-comment-action-button:hover {
    background: var(--page-bg);
    color: var(--text-primary);
}

.assignment-comment-action-button.assignment-comment-delete:hover {
    color: var(--danger);
}

.assignment-comment-edit-form {
    margin-top: 10px;
}

.assignment-comment-edit-footer > div {
    display: flex;
    align-items: center;
    gap: 8px;
}

.assignment-comment-cancel {
    padding: 8px 12px;
    border: 1px solid var(--border);
    border-radius: 9px;
    color: var(--text-muted);
    background: transparent;
    font-size: 11px;
    cursor: pointer;
}

.assignment-private-comments-heading {
    display: flex;
    align-items: center;
    gap: 8px;
    padding-top: 17px;
    border-top: 1px solid var(--border);
    color: #c49a55;
    font-size: 12px;
    font-weight: 750;
}

.assignment-private-comment {
    padding: 13px;
    border: 1px solid rgba(196, 154, 85, 0.45);
    border-left: 3px solid #c49a55;
    border-radius: 12px;
    background: rgba(196, 154, 85, 0.075);
}

@media (max-width: 650px) {
    .assignment-view-card {
        padding: 18px;
        border-radius: 15px;
    }

    .assignment-information-grid,
    .submission-existing-list,
    .assignment-attachment-list {
        grid-template-columns: 1fr;
    }

    .assignment-comment-header {
        flex-direction: column;
        gap: 7px;
    }

    .assignment-comment-actions {
        align-self: flex-end;
    }

    .submission-form-footer {
        align-items: stretch;
        flex-direction: column;
    }

    .submission-submit-button {
        width: 100%;
    }
}
</style>


<script>
(function () {

    const isEditLocked = ${isEditLocked};
    const fileInput = document.getElementById("newattachments");
    const uploadArea = document.getElementById("submissionUploadArea");
    const browseButton = document.getElementById("submissionBrowseButton");
    const selectedFilesContainer = document.getElementById("submissionSelectedFiles");
    const attachmentCount = document.getElementById("submissionAttachmentCount");
    const submissionForm = document.getElementById("submissionForm");
    const removedContainer = document.getElementById("removedAttachmentsContainer");

    const MAX_ATTACHMENTS = 10;
    let selectedFiles = [];
    let removedAttachmentIds = [];

    function getActiveExistingCount() {
        const existingItems = document.querySelectorAll("#existingSubmissionFiles .existing-file-item");
        let active = 0;
        existingItems.forEach(function (el) {
            if (!el.classList.contains("is-marked-removed")) {
                active++;
            }
        });
        return active;
    }

    function updateAttachmentCounter() {
        if (!attachmentCount) {
            return;
        }
        const total = getActiveExistingCount() + selectedFiles.length;
        attachmentCount.textContent = total + " / " + MAX_ATTACHMENTS + " files";
    }

    // Remove existing submission file -> appends hidden input name="removedattachements"
    document.querySelectorAll(".js-remove-existing-file").forEach(function (btn) {
        btn.addEventListener("click", function () {
            if (isEditLocked) {
                return;
            }
            const item = btn.closest(".existing-file-item");
            if (!item) {
                return;
            }
            const attachId = item.dataset.attachmentId;
            if (!attachId) {
                return;
            }

            if (!removedAttachmentIds.includes(attachId)) {
                removedAttachmentIds.push(attachId);
                if (removedContainer) {
                    const hidden = document.createElement("input");
                    hidden.type = "hidden";
                    hidden.name = "removedattachements";
                    hidden.value = attachId;
                    removedContainer.appendChild(hidden);
                }
            }

            item.style.display = "none";
            item.classList.add("is-marked-removed");
            updateAttachmentCounter();
        });
    });

    if (!isEditLocked && fileInput && uploadArea && browseButton) {

        function formatFileSize(bytes) {
            if (bytes < 1024) {
                return bytes + " B";
            }
            if (bytes < 1024 * 1024) {
                return (bytes / 1024).toFixed(1) + " KB";
            }
            return (bytes / (1024 * 1024)).toFixed(1) + " MB";
        }

        function updateFileInput() {
            const transfer = new DataTransfer();
            selectedFiles.forEach(function (file) {
                transfer.items.add(file);
            });
            fileInput.files = transfer.files;
            updateAttachmentCounter();
        }

        function renderSelectedFiles() {
            selectedFilesContainer.innerHTML = "";

            selectedFiles.forEach(function (file, index) {
                const item = document.createElement("div");
                item.className = "submission-file-item";

                const icon = document.createElement("i");
                icon.className = "bi bi-file-earmark";

                const name = document.createElement("span");
                name.className = "submission-file-name";
                name.textContent = file.name;

                const size = document.createElement("span");
                size.className = "submission-file-size";
                size.textContent = formatFileSize(file.size);

                const remove = document.createElement("button");
                remove.type = "button";
                remove.className = "submission-file-remove";
                remove.title = "Remove file";
                remove.innerHTML = '<i class="bi bi-x-lg"></i>';

                remove.addEventListener("click", function () {
                    selectedFiles.splice(index, 1);
                    updateFileInput();
                    renderSelectedFiles();
                });

                item.appendChild(icon);
                item.appendChild(name);
                item.appendChild(size);
                item.appendChild(remove);

                selectedFilesContainer.appendChild(item);
            });

            updateFileInput();
        }

        function addFiles(files) {
            const incomingFiles = Array.from(files);

            incomingFiles.forEach(function (file) {
                const alreadyExists = selectedFiles.some(function (existing) {
                    return existing.name === file.name &&
                           existing.size === file.size &&
                           existing.lastModified === file.lastModified;
                });

                if (alreadyExists) {
                    return;
                }

                const currentTotal = getActiveExistingCount() + selectedFiles.length;
                if (currentTotal >= MAX_ATTACHMENTS) {
                    alert("You can have a maximum of 10 files attached.");
                    return;
                }

                selectedFiles.push(file);
            });

            renderSelectedFiles();
        }

        browseButton.addEventListener("click", function () {
            fileInput.click();
        });

        fileInput.addEventListener("change", function () {
            addFiles(fileInput.files);
        });

        uploadArea.addEventListener("dragover", function (event) {
            event.preventDefault();
            uploadArea.classList.add("drag-over");
        });

        uploadArea.addEventListener("dragleave", function (event) {
            if (!uploadArea.contains(event.relatedTarget)) {
                uploadArea.classList.remove("drag-over");
            }
        });

        uploadArea.addEventListener("drop", function (event) {
            event.preventDefault();
            uploadArea.classList.remove("drag-over");

            if (event.dataTransfer && event.dataTransfer.files) {
                addFiles(event.dataTransfer.files);
            }
        });

        if (submissionForm) {
            submissionForm.addEventListener("submit", function (event) {
                const total = getActiveExistingCount() + selectedFiles.length;
                if (total > MAX_ATTACHMENTS) {
                    event.preventDefault();
                    alert("You can have a maximum of 10 files attached.");
                    return;
                }

                if (!document.getElementById("submissionTitle").value.trim()) {
                    event.preventDefault();
                    alert("Please enter a submission title.");
                }
            });
        }

        renderSelectedFiles();
    } else {
        updateAttachmentCounter();
        if (submissionForm) {
            submissionForm.addEventListener("submit", function (event) {
                event.preventDefault();
            });
        }
    }

    /* Private comment checkbox: prevent duplicate isPrivate parameters */
    const newPrivateCheckbox = document.getElementById("newCommentPrivate");
    const newPublicValue = document.getElementById("newCommentPublicValue");

    if (newPrivateCheckbox && newPublicValue) {
        newPrivateCheckbox.addEventListener("change", function () {
            newPublicValue.disabled = newPrivateCheckbox.checked;
        });

        const commentForm = document.getElementById("assignmentCommentForm");
        if (commentForm) {
            commentForm.addEventListener("submit", function () {
                newPublicValue.disabled = newPrivateCheckbox.checked;
            });
        }
    }

})();

function toggleAssignmentCommentEdit(commentId) {
    const text = document.getElementById("assignmentCommentText-" + commentId);
    const form = document.getElementById("assignmentCommentEdit-" + commentId);

    if (!text || !form) {
        return;
    }

    const isEditing = form.style.display !== "none";
    form.style.display = isEditing ? "none" : "block";
    text.style.display = isEditing ? "block" : "none";
}
</script>