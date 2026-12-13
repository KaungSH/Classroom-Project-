<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<c:set var="contextPath" value="${pageContext.request.contextPath}" />
<c:set var="maxScore" value="${submission.maxScore}" />

<div class="submission-grade-page">

    <div class="grade-page-header">
        <div class="grade-header-content">
            <div class="grade-header-icon">
                <i class="bi bi-journal-check"></i>
            </div>
            <div>
                <div class="grade-eyebrow">SUBMISSION REVIEW</div>
                <h1>Grade Submission</h1>
                <p>Review the student's work and provide a mark and feedback.</p>
            </div>
        </div>

        <a href="${contextPath}/submissions/history?id=${submission.submissionId}"
           class="history-button">
            <i class="bi bi-clock-history"></i>
            <span>See Submission History</span>
        </a>
    </div>

    <section class="student-submission-card">
        <div class="student-info">
            <div class="student-avatar">
                <c:choose>
                    <c:when test="${not empty submission.profileImgPath}">
                        <c:set var="studentImage" value="${submission.profileImgPath}" />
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
                        <span><c:out value="${fn:substring(submission.username, 0, 1)}" /></span>
                    </c:otherwise>
                </c:choose>
            </div>

            <div class="student-details">
                <span class="student-label">SUBMITTED BY</span>
                <h2><c:out value="${submission.username}" /></h2>
                <span class="submitted-date">
                    <i class="bi bi-calendar3"></i>
                    <c:out value="${submission.submittedAtFormatted}" />
                </span>
            </div>
        </div>

        <div class="submission-status">
            <c:choose>
                <c:when test="${submission.isGraded}">
                    <span class="status-badge graded">
                        <i class="bi bi-check-circle-fill"></i>
                        Graded
                    </span>
                </c:when>
                <c:otherwise>
                    <span class="status-badge pending">
                        <i class="bi bi-hourglass-split"></i>
                        Awaiting Grade
                    </span>
                </c:otherwise>
            </c:choose>
        </div>
    </section>

    <section class="submission-content-card">
        <div class="section-heading">
            <div class="section-heading-icon">
                <i class="bi bi-file-earmark-text"></i>
            </div>
            <div>
                <h2>Student's Submission</h2>
                <p>Review the submitted title and content below.</p>
            </div>
        </div>

        <div class="submission-title">
            <span class="content-label">SUBMISSION TITLE</span>
            <h3><c:out value="${submission.title}" /></h3>
        </div>

        <div class="submission-body">
            <span class="content-label">SUBMISSION CONTENT</span>
            <div class="submission-text"><c:out value="${submission.content}" /></div>
        </div>
    </section>

    <section class="submission-attachments-card">
        <div class="section-heading">
            <div class="section-heading-icon">
                <i class="bi bi-paperclip"></i>
            </div>
            <div>
                <h2>Attachments</h2>
                <p>Files included with this submission.</p>
            </div>
        </div>

        <c:choose>
            <c:when test="${not empty attachments}">
                <div class="attachment-list">
                    <c:forEach var="attachment" items="${attachments}">
                        <div class="attachment-item">
                            <div class="attachment-file-icon">
                                <i class="bi bi-file-earmark-arrow-down"></i>
                            </div>

                            <div class="attachment-details">
                                <span class="attachment-name">
                                    <c:out value="${attachment.filename}" />
                                </span>
                                <span class="attachment-description">Submission attachment</span>
                            </div>

                            <a href="${contextPath}/files/download?attachmentId=${attachment.attachmentId}"
                               class="attachment-download"
                               title="Download attachment">
                                <i class="bi bi-download"></i>
                                <span>Download</span>
                            </a>
                        </div>
                    </c:forEach>
                </div>
            </c:when>

            <c:otherwise>
                <div class="no-attachments">
                    <i class="bi bi-folder2-open"></i>
                    <span>No attachments were submitted.</span>
                </div>
            </c:otherwise>
        </c:choose>
    </section>

    <section class="grading-card">
        <div class="section-heading">
            <div class="section-heading-icon grading-icon">
                <i class="bi bi-award"></i>
            </div>
            <div>
                <h2>Grading</h2>
                <p>Assign a mark and leave feedback for the student.</p>
            </div>
        </div>

        <form method="post"
              action="${contextPath}/submissions/teacher"
              id="gradingForm">

            <input type="hidden"
                   name="submissionId"
                   value="<c:out value='${submission.submissionId}' />">

            <input type="hidden"
                   name="assignmentId"
                   value="<c:out value='${submission.assignmentId}' />">

            <div class="grading-form-grid">

                <div class="marks-section">
                    <label for="marksInput" class="form-label">
                        Mark <span class="required-indicator">*</span>
                    </label>

                    <div class="marks-input-wrapper">
                        <button type="button"
                                class="marks-adjust-button"
                                id="decreaseMarks"
                                aria-label="Decrease mark">
                            <i class="bi bi-dash-lg"></i>
                        </button>

                        <div class="marks-value-container">
                            <input type="number"
                                   id="marksInput"
                                   name="marks"
                                   class="marks-input"
                                   value="<c:out value='${submission.marks}' />"
                                   min="0"
                                   max="${maxScore}"
                                   step="0.01"
                                   placeholder="0"
                                   required>

                            <span class="marks-divider">/</span>
                            <span class="marks-maximum"><c:out value="${maxScore}" /></span>
                        </div>

                        <button type="button"
                                class="marks-adjust-button"
                                id="increaseMarks"
                                aria-label="Increase mark">
                            <i class="bi bi-plus-lg"></i>
                        </button>
                    </div>

                    <div class="marks-help">
                        <i class="bi bi-info-circle"></i>
                        Enter a mark between 0 and
                        <strong><c:out value="${maxScore}" /></strong>.
                    </div>

                    <div class="marks-error" id="marksError">
                        <c:out value="${marksError}" />
                    </div>
                </div>

                <div class="feedback-section">
                    <label for="feedbackInput" class="form-label">
                        Feedback <span class="optional-label">OPTIONAL</span>
                    </label>

                    <textarea id="feedbackInput"
                              name="feedback"
                              class="feedback-input"
                              rows="6"
                              placeholder="Write feedback to help the student understand their performance..."><c:out value="${submission.feedback}" /></textarea>

                    <div class="feedback-help">
                        Your feedback will be visible to the student.
                    </div>
                </div>

            </div>

            <div class="grading-form-footer">
                <div class="grading-footer-note">
                    <i class="bi bi-shield-check"></i>
                    Your grading changes will be saved when submitted.
                </div>

                <button type="submit" class="submit-grade-button">
                    <i class="bi bi-check2-circle"></i>
                    <span>Save Grade</span>
                </button>
            </div>
        </form>
    </section>

</div>

<style>
.submission-grade-page {
    width: 100%;
    max-width: 1100px;
    margin: 0 auto;
    padding: 28px 24px 55px;
    color: var(--text-primary);
}

/* Header */

.grade-page-header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 20px;
    margin-bottom: 28px;
}

.grade-header-content {
    display: flex;
    align-items: center;
    gap: 17px;
}

.grade-header-icon,
.section-heading-icon {
    display: flex;
    align-items: center;
    justify-content: center;
    flex-shrink: 0;
    border-radius: 13px;
    background: rgba(166, 227, 161, 0.15);
    color: #579b5c;
}

.grade-header-icon {
    width: 55px;
    height: 55px;
    font-size: 25px;
}

.grade-eyebrow {
    margin-bottom: 5px;
    color: #579b5c;
    font-family: "JetBrains Mono", monospace;
    font-size: 10px;
    font-weight: 700;
    letter-spacing: 1.7px;
}

.grade-page-header h1 {
    margin: 0;
    color: var(--text-primary);
    font-size: 27px;
    font-weight: 750;
}

.grade-page-header p {
    margin: 5px 0 0;
    color: var(--text-muted);
    font-size: 13px;
}

.history-button {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 9px;
    padding: 11px 16px;
    border: 1px solid var(--border-strong);
    border-radius: 10px;
    background: var(--surface-alt);
    color: var(--text-secondary);
    font-size: 13px;
    font-weight: 650;
    text-decoration: none;
    white-space: nowrap;
    transition: 0.2s ease;
}

.history-button:hover {
    border-color: var(--accent);
    background: var(--surface-hover);
    color: var(--text-primary);
}

/* Cards */

.student-submission-card,
.submission-content-card,
.submission-attachments-card,
.grading-card {
    margin-bottom: 20px;
    border: 1px solid var(--border);
    border-radius: 16px;
    background: var(--surface);
    box-shadow: var(--shadow-sm);
}

.student-submission-card {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 20px;
    padding: 21px 23px;
}

.student-info {
    display: flex;
    align-items: center;
    gap: 15px;
    min-width: 0;
}

.student-avatar {
    display: flex;
    align-items: center;
    justify-content: center;
    flex-shrink: 0;
    width: 52px;
    height: 52px;
    overflow: hidden;
    border: 1px solid var(--border);
    border-radius: 50%;
    background: var(--surface-alt);
    color: #579b5c;
    font-size: 21px;
    font-weight: 750;
}

.student-avatar img {
    width: 100%;
    height: 100%;
    object-fit: cover;
}

.student-details {
    min-width: 0;
}

.student-label,
.content-label {
    display: block;
    color: var(--text-muted);
    font-family: "JetBrains Mono", monospace;
    font-size: 10px;
    font-weight: 700;
    letter-spacing: 1.1px;
}

.student-details h2 {
    margin: 4px 0;
    color: var(--text-primary);
    font-size: 17px;
    font-weight: 700;
}

.submitted-date {
    display: inline-flex;
    align-items: center;
    gap: 6px;
    color: var(--text-muted);
    font-size: 12px;
}

.submission-status {
    flex-shrink: 0;
}

.status-badge {
    display: inline-flex;
    align-items: center;
    gap: 7px;
    padding: 7px 12px;
    border-radius: 30px;
    font-size: 11px;
    font-weight: 700;
}

.status-badge.graded {
    background: var(--badge-success-bg);
    color: var(--badge-success-text);
}

.status-badge.pending {
    background: var(--badge-warning-bg);
    color: var(--badge-warning-text);
}

/* Section headings */

.submission-content-card,
.submission-attachments-card,
.grading-card {
    padding: 23px;
}

.section-heading {
    display: flex;
    align-items: center;
    gap: 13px;
    margin-bottom: 23px;
}

.section-heading-icon {
    width: 41px;
    height: 41px;
    font-size: 19px;
}

.section-heading h2 {
    margin: 0;
    color: var(--text-primary);
    font-size: 17px;
    font-weight: 700;
}

.section-heading p {
    margin: 4px 0 0;
    color: var(--text-muted);
    font-size: 12px;
}

/* Submission content */

.submission-title {
    margin-bottom: 23px;
}

.submission-title h3 {
    margin: 9px 0 0;
    color: var(--text-primary);
    font-size: 20px;
    font-weight: 700;
    overflow-wrap: anywhere;
}

.submission-body {
    padding: 18px;
    border: 1px solid var(--border);
    border-radius: 11px;
    background: var(--surface-alt);
}

.submission-text {
    margin-top: 12px;
    color: var(--text-secondary);
    font-size: 14px;
    line-height: 1.8;
    white-space: pre-wrap;
    overflow-wrap: anywhere;
}

/* Attachments */

.attachment-list {
    display: flex;
    flex-direction: column;
    gap: 10px;
}

.attachment-item {
    display: flex;
    align-items: center;
    gap: 13px;
    padding: 13px 15px;
    border: 1px solid var(--border);
    border-radius: 11px;
    background: var(--surface-alt);
    transition: border-color 0.2s ease;
}

.attachment-item:hover {
    border-color: var(--border-strong);
}

.attachment-file-icon {
    display: flex;
    align-items: center;
    justify-content: center;
    flex-shrink: 0;
    width: 40px;
    height: 40px;
    border-radius: 10px;
    background: rgba(166, 227, 161, 0.15);
    color: #579b5c;
    font-size: 19px;
}

.attachment-details {
    display: flex;
    flex: 1;
    flex-direction: column;
    gap: 4px;
    min-width: 0;
}

.attachment-name {
    color: var(--text-primary);
    font-size: 13px;
    font-weight: 650;
    overflow-wrap: anywhere;
}

.attachment-description {
    color: var(--text-muted);
    font-size: 11px;
}

.attachment-download {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 7px;
    padding: 9px 12px;
    border: 1px solid var(--border-strong);
    border-radius: 8px;
    background: var(--surface);
    color: var(--text-secondary);
    font-size: 12px;
    font-weight: 650;
    text-decoration: none;
    white-space: nowrap;
    transition: 0.2s ease;
}

.attachment-download:hover {
    border-color: var(--accent);
    background: var(--surface-hover);
    color: var(--text-primary);
}

.no-attachments {
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 10px;
    padding: 28px 15px;
    border: 1px dashed var(--border-strong);
    border-radius: 11px;
    color: var(--text-muted);
    font-size: 13px;
}

.no-attachments i {
    font-size: 19px;
}

/* Grading form */

.grading-card {
    border-color: var(--border-strong);
    background: var(--surface);
}

.grading-form-grid {
    display: grid;
    grid-template-columns: minmax(220px, 0.8fr) minmax(0, 1.5fr);
    gap: 28px;
}

.grading-card .form-label {
    display: flex;
    align-items: center;
    gap: 7px;
    margin-bottom: 11px;
    color: var(--text-primary);
    font-size: 13px;
    font-weight: 700;
}

.required-indicator {
    color: var(--danger);
}

.optional-label {
    color: var(--text-muted);
    font-family: "JetBrains Mono", monospace;
    font-size: 9px;
    font-weight: 600;
    letter-spacing: 0.6px;
}

.marks-input-wrapper {
    display: flex;
    align-items: center;
    gap: 8px;
    min-height: 54px;
    padding: 5px;
    border: 1px solid var(--input-border);
    border-radius: 11px;
    background: var(--input-bg);
}

.marks-adjust-button {
    display: flex;
    align-items: center;
    justify-content: center;
    flex-shrink: 0;
    width: 38px;
    height: 38px;
    border: 1px solid var(--border-strong);
    border-radius: 8px;
    background: var(--surface);
    color: var(--text-secondary);
    font-size: 15px;
    cursor: pointer;
    transition: 0.2s ease;
}

.marks-adjust-button:hover:not(:disabled) {
    border-color: var(--accent);
    background: var(--surface-hover);
    color: #579b5c;
}

.marks-adjust-button:disabled {
    opacity: 0.35;
    cursor: not-allowed;
}

.marks-value-container {
    display: flex;
    flex: 1;
    align-items: center;
    justify-content: center;
    gap: 8px;
    min-width: 0;
}

.marks-input {
    width: 65px;
    min-width: 0;
    padding: 4px 0;
    border: none;
    outline: none;
    background: transparent;
    color: #579b5c;
    font-family: "JetBrains Mono", monospace;
    font-size: 22px;
    font-weight: 750;
    text-align: center;
    appearance: textfield;
    -moz-appearance: textfield;
}

.marks-input::-webkit-inner-spin-button,
.marks-input::-webkit-outer-spin-button {
    -webkit-appearance: none;
    margin: 0;
}

.marks-input:focus {
    color: #3e8245;
}

.marks-divider {
    color: var(--text-muted);
    font-size: 19px;
}

.marks-maximum {
    color: var(--text-secondary);
    font-family: "JetBrains Mono", monospace;
    font-size: 17px;
    font-weight: 650;
}

.marks-help,
.feedback-help {
    margin-top: 10px;
    color: var(--text-muted);
    font-size: 11px;
    line-height: 1.5;
}

.marks-help i {
    margin-right: 4px;
}

.marks-help strong {
    color: var(--text-secondary);
}

.marks-error {
    min-height: 17px;
    margin-top: 7px;
    color: var(--danger);
    font-size: 11px;
}

.feedback-input {
    width: 100%;
    min-height: 140px;
    padding: 13px 14px;
    resize: vertical;
    border: 1px solid var(--input-border);
    border-radius: 10px;
    outline: none;
    background: var(--input-bg);
    color: var(--text-primary);
    font-family: inherit;
    font-size: 13px;
    line-height: 1.7;
    transition: border-color 0.2s ease, box-shadow 0.2s ease;
}

.feedback-input::placeholder {
    color: var(--text-placeholder);
}

.feedback-input:focus {
    border-color: var(--focus);
    box-shadow: 0 0 0 3px var(--focus-ring);
}

/* Footer */

.grading-form-footer {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 15px;
    margin-top: 25px;
    padding-top: 20px;
    border-top: 1px solid var(--border);
}

.grading-footer-note {
    display: flex;
    align-items: center;
    gap: 8px;
    color: var(--text-muted);
    font-size: 11px;
}

.grading-footer-note i {
    color: #579b5c;
    font-size: 15px;
}

.submit-grade-button {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 9px;
    padding: 12px 20px;
    border: none;
    border-radius: 9px;
    background: var(--button-success);
    color: var(--button-success-text);
    font-size: 13px;
    font-weight: 750;
    cursor: pointer;
    transition: 0.2s ease;
}

.submit-grade-button:hover {
    background: var(--button-success-hover);
    transform: translateY(-1px);
}

.submit-grade-button i {
    font-size: 16px;
}

/* Responsive */

@media (max-width: 720px) {
    .submission-grade-page {
        padding: 20px 14px 40px;
    }

    .grade-page-header {
        align-items: flex-start;
        flex-direction: column;
    }

    .history-button {
        align-self: flex-start;
    }

    .grading-form-grid {
        grid-template-columns: 1fr;
        gap: 22px;
    }
}

@media (max-width: 480px) {
    .grade-page-header h1 {
        font-size: 23px;
    }

    .student-submission-card {
        align-items: flex-start;
        flex-direction: column;
    }

    .submission-content-card,
    .submission-attachments-card,
    .grading-card {
        padding: 17px;
    }

    .attachment-item {
        flex-wrap: wrap;
    }

    .attachment-download {
        margin-left: auto;
    }

    .grading-form-footer {
        align-items: stretch;
        flex-direction: column;
    }

    .submit-grade-button {
        width: 100%;
    }
}
</style>

<script>
document.addEventListener("DOMContentLoaded", function () {

    const marksInput = document.getElementById("marksInput");
    const decreaseButton = document.getElementById("decreaseMarks");
    const increaseButton = document.getElementById("increaseMarks");
    const marksError = document.getElementById("marksError");
    const gradingForm = document.getElementById("gradingForm");

    if (!marksInput || !decreaseButton || !increaseButton || !gradingForm) {
        return;
    }

    const minMarks = 0;
    const maxMarks = Number(marksInput.max);
    const step = Number(marksInput.step) || 1;

    function getCurrentValue() {
        const value = Number(marksInput.value);
        return Number.isFinite(value) ? value : minMarks;
    }

    function updateButtons() {
        const value = getCurrentValue();

        decreaseButton.disabled =
            marksInput.value.trim() === "" || value <= minMarks;

        increaseButton.disabled =
            marksInput.value.trim() === "" || value >= maxMarks;
    }

    function clampMarks(showError) {
        let value = getCurrentValue();

        if (marksInput.value.trim() === "") {
            updateButtons();
            return;
        }

        let message = "";

        if (value < minMarks) {
            value = minMarks;
            message = "Marks cannot be less than 0.";
        } else if (value > maxMarks) {
            value = maxMarks;
            message = "Marks cannot exceed the maximum score.";
        }

        marksInput.value = Number(value.toFixed(2));

        if (showError && message) {
            marksError.textContent = message;
        } else if (!message) {
            marksError.textContent = "";
        }

        updateButtons();
    }

    decreaseButton.addEventListener("click", function () {
        const value = Math.max(minMarks, getCurrentValue() - step);

        marksInput.value = Number(value.toFixed(2));
        marksError.textContent = "";
        updateButtons();
    });

    increaseButton.addEventListener("click", function () {
        const value = Math.min(maxMarks, getCurrentValue() + step);

        marksInput.value = Number(value.toFixed(2));
        marksError.textContent = "";
        updateButtons();
    });

    marksInput.addEventListener("input", function () {
        clampMarks(true);
    });

    marksInput.addEventListener("change", function () {
        if (marksInput.value.trim() === "") {
            marksInput.value = minMarks;
        }

        clampMarks(true);
    });

    gradingForm.addEventListener("submit", function (event) {
        if (marksInput.value.trim() === "") {
            event.preventDefault();
            marksError.textContent = "Please submit a mark.";
            marksInput.focus();
            return;
        }

        clampMarks(true);

        const value = Number(marksInput.value);

        if (!Number.isFinite(value) ||
            value < minMarks ||
            value > maxMarks) {

            event.preventDefault();
            marksError.textContent = "Please enter a valid mark.";
            marksInput.focus();
        }
    });

    if (marksInput.value.trim() !== "") {
        clampMarks(false);
    } else {
        updateButtons();
    }
});
</script>