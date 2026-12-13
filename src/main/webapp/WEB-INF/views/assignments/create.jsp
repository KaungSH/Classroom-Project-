<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<c:set var="contextPath" value="${pageContext.request.contextPath}" />

<div class="assignment-create-page">

    <div class="assignment-create-header">

        <a href="${contextPath}/classrooms?id=${classroomId}"
           class="assignment-back-link">

            <span class="assignment-back-arrow">&#8592;</span>
            Back to classroom

        </a>

        <h2>Create assignment</h2>
        <p>Give your students instructions, a deadline, and reference materials.</p>

    </div>

    <div class="assignment-create-card">

        <form:form
            action="${contextPath}/assignments/create"
            method="POST"
            modelAttribute="assignment"
            enctype="multipart/form-data"
            id="assignmentForm">

            <input type="hidden" name="classroomId" value="${classroomId}" />

            <!-- Title -->
            <div class="assignment-form-group">

                <label for="assignmentTitle">Title</label>

                <form:input
                    path="title"
                    id="assignmentTitle"
                    cssClass="assignment-form-control"
                    placeholder="Give your assignment a title"
                    maxlength="75" />

                <form:errors
                    path="title"
                    cssClass="assignment-field-error" />

            </div>

            <!-- Description -->
            <div class="assignment-form-group">

                <label for="assignmentDescription">Instructions</label>

                <form:textarea
                    path="description"
                    id="assignmentDescription"
                    cssClass="assignment-form-control assignment-description-input"
                    placeholder="Explain what students need to do..."
                    rows="8" />

                <form:errors
                    path="description"
                    cssClass="assignment-field-error" />

            </div>

            <!-- Maximum score -->
            <div class="assignment-form-group">

                <label for="assignmentMaxScore">Maximum score</label>

                <form:input
                    path="maxScore"
                    type="number"
                    id="assignmentMaxScore"
                    cssClass="assignment-form-control"
                    placeholder="e.g. 100"
                    min="1"
                    max="10000"
                    step="0.01" />

                <form:errors
                    path="maxScore"
                    cssClass="assignment-field-error" />

                <p class="assignment-field-hint">
                    Enter the maximum number of points students can earn.
                </p>

            </div>

            <!-- Due date -->
            <div class="assignment-form-group">

                <label for="assignmentDueDate">Due date</label>

                <form:input
                    path="dueDate"
                    type="date"
                    id="assignmentDueDate"
                    cssClass="assignment-form-control" />

                <form:errors
                    path="dueDate"
                    cssClass="assignment-field-error" />

            </div>

            <!-- Late submissions -->
            <div class="assignment-form-group">

                <div class="assignment-late-submission-option">

                    <div class="assignment-late-submission-info">

                        <span class="assignment-late-submission-title">
                            Allow late submissions
                        </span>

                        <span class="assignment-late-submission-description">
                            Students will be able to submit their work after the due date.
                        </span>

                    </div>

                    <form:checkbox
                        path="allowLateSub"
                        id="allowLateSub"
                        cssClass="assignment-late-submission-checkbox" />

                </div>

            </div>

            <!-- Attachments -->
            <div class="assignment-form-group">

                <div class="assignment-attachment-heading">

                    <label>Reference attachments</label>

                    <span class="assignment-attachment-count" id="attachmentCount">
                        0 / 5 files
                    </span>

                </div>

                <div class="assignment-upload-area" id="uploadArea">

                    <input
                        type="file"
                        id="attachmentInput"
                        name="attachments"
                        multiple
                        hidden />

                    <div class="assignment-upload-icon">&#128206;</div>

                    <p class="assignment-upload-title">
                        Add reference materials
                    </p>

                    <p class="assignment-upload-description">
                        Upload documents, images, or other files to help students complete the assignment.
                    </p>

                    <button
                        type="button"
                        class="assignment-upload-button"
                        id="chooseFilesButton">

                        Choose files

                    </button>

                    <p class="assignment-upload-limit">
                        Maximum 5 attachments per assignment
                    </p>

                </div>

                <div class="assignment-attachment-list" id="attachmentList"></div>

                <p class="assignment-field-error" id="attachmentError" hidden></p>

            </div>

            <!-- Form actions -->
            <div class="assignment-form-actions">

                <a href="${contextPath}/classrooms?id=${classroomId}"
                   class="assignment-cancel-button">

                    Cancel

                </a>

                <button type="submit" class="assignment-submit-button">
                    Create assignment
                </button>

            </div>

        </form:form>

    </div>

</div>

<style>

    .assignment-create-page {
        width: 100%;
        max-width: 850px;
        margin: 0 auto;
        padding: 25px 20px 45px;
        color: var(--text-primary);
    }

    .assignment-create-header {
        margin-bottom: 22px;
    }

    .assignment-back-link {
        display: inline-flex;
        align-items: center;
        gap: 8px;
        margin-bottom: 18px;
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

    .assignment-create-header h2 {
        margin: 0 0 7px;
        color: var(--text-primary);
        font-size: 25px;
        font-weight: 700;
    }

    .assignment-create-header p {
        margin: 0;
        color: var(--text-muted);
        font-size: 14px;
    }

    .assignment-create-card {
        padding: 28px;
        border: 1px solid var(--border);
        border-radius: 16px;
        background: var(--surface);
        box-shadow: var(--shadow-lg);
    }

    .assignment-form-group {
        margin-bottom: 25px;
    }

    .assignment-form-group > label,
    .assignment-attachment-heading > label {
        display: block;
        margin-bottom: 9px;
        color: var(--text-primary);
        font-size: 14px;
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
        font-size: 14px;
        transition: border-color 0.2s, box-shadow 0.2s;
    }

    .assignment-form-control:focus {
        border-color: #8bcf91;
        box-shadow: 0 0 0 3px rgba(139, 207, 145, 0.15);
    }

    .assignment-form-control::placeholder {
        color: var(--text-muted);
        opacity: 0.8;
    }

    .assignment-description-input {
        min-height: 180px;
        resize: vertical;
        line-height: 1.6;
    }

    .assignment-field-error {
        display: block;
        margin-top: 7px;
        color: var(--danger);
        font-size: 12px;
    }

    .assignment-field-hint {
        margin: 7px 0 0;
        color: var(--text-muted);
        font-size: 11px;
    }

    /* Late submission option */

    .assignment-late-submission-option {
        display: flex;
        align-items: center;
        justify-content: space-between;
        gap: 15px;
        padding: 15px 16px;
        border: 1px solid var(--border);
        border-radius: 10px;
        background: var(--page-bg);
    }

    .assignment-late-submission-info {
        display: flex;
        flex-direction: column;
        gap: 5px;
    }

    .assignment-late-submission-title {
        color: var(--text-primary);
        font-size: 13px;
        font-weight: 650;
    }

    .assignment-late-submission-description {
        color: var(--text-muted);
        font-size: 12px;
        line-height: 1.5;
    }

    .assignment-late-submission-checkbox {
        flex-shrink: 0;
        width: 18px;
        height: 18px;
        margin: 0;
        accent-color: #8bcf91;
        cursor: pointer;
    }

    /* Attachments */

    .assignment-attachment-heading {
        display: flex;
        align-items: center;
        justify-content: space-between;
        gap: 10px;
    }

    .assignment-attachment-heading > label {
        margin-bottom: 9px;
    }

    .assignment-attachment-count {
        color: var(--text-muted);
        font-size: 12px;
    }

    .assignment-upload-area {
        display: flex;
        flex-direction: column;
        align-items: center;
        justify-content: center;
        padding: 28px 15px;
        border: 1.5px dashed var(--border);
        border-radius: 12px;
        background: var(--page-bg);
        text-align: center;
        transition: border-color 0.2s, background 0.2s;
    }

    .assignment-upload-area.drag-over {
        border-color: #8bcf91;
        background: rgba(139, 207, 145, 0.09);
    }

    .assignment-upload-icon {
        margin-bottom: 9px;
        font-size: 27px;
    }

    .assignment-upload-title {
        margin: 0 0 5px;
        color: var(--text-primary);
        font-size: 14px;
        font-weight: 650;
    }

    .assignment-upload-description {
        max-width: 420px;
        margin: 0 0 15px;
        color: var(--text-muted);
        font-size: 12px;
        line-height: 1.5;
    }

    .assignment-upload-button {
        padding: 9px 18px;
        border: 1px solid var(--border);
        border-radius: 8px;
        background: var(--surface);
        color: var(--text-primary);
        font-size: 13px;
        font-weight: 600;
        cursor: pointer;
        transition: background 0.2s, border-color 0.2s;
    }

    .assignment-upload-button:hover {
        border-color: #8bcf91;
        background: rgba(139, 207, 145, 0.08);
    }

    .assignment-upload-limit {
        margin: 12px 0 0;
        color: var(--text-muted);
        font-size: 11px;
    }

    .assignment-attachment-list {
        display: flex;
        flex-direction: column;
        gap: 8px;
        margin-top: 12px;
    }

    .assignment-attachment-item {
        display: flex;
        align-items: center;
        gap: 12px;
        padding: 11px 13px;
        border: 1px solid var(--border);
        border-radius: 9px;
        background: var(--page-bg);
    }

    .assignment-attachment-icon {
        flex-shrink: 0;
        font-size: 20px;
    }

    .assignment-attachment-info {
        flex: 1;
        min-width: 0;
    }

    .assignment-attachment-name {
        overflow: hidden;
        margin: 0 0 3px;
        color: var(--text-primary);
        font-size: 13px;
        font-weight: 600;
        text-overflow: ellipsis;
        white-space: nowrap;
    }

    .assignment-attachment-size {
        margin: 0;
        color: var(--text-muted);
        font-size: 11px;
    }

    .assignment-remove-attachment {
        flex-shrink: 0;
        width: 30px;
        height: 30px;
        border: none;
        border-radius: 7px;
        background: transparent;
        color: var(--text-muted);
        font-size: 19px;
        cursor: pointer;
        transition: color 0.2s, background 0.2s;
    }

    .assignment-remove-attachment:hover {
        background: rgba(224, 107, 107, 0.1);
        color: var(--danger);
    }

    /* Form actions */

    .assignment-form-actions {
        display: flex;
        justify-content: flex-end;
        align-items: center;
        gap: 10px;
        padding-top: 20px;
        border-top: 1px solid var(--border);
    }

    .assignment-cancel-button,
    .assignment-submit-button {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        min-height: 40px;
        padding: 0 18px;
        border-radius: 8px;
        font-family: inherit;
        font-size: 13px;
        font-weight: 650;
        text-decoration: none;
        cursor: pointer;
        transition: background 0.2s, transform 0.2s;
    }

    .assignment-cancel-button {
        border: 1px solid var(--border);
        background: var(--surface);
        color: var(--text-primary);
    }

    .assignment-cancel-button:hover {
        background: var(--page-bg);
    }

    .assignment-submit-button {
        border: none;
        background: #A6E3A1;
        color: #17251a;
    }

    .assignment-submit-button:hover {
        background: #91d68b;
        transform: translateY(-1px);
    }

    @media (max-width: 600px) {

        .assignment-create-page {
            padding: 18px 12px 30px;
        }

        .assignment-create-card {
            padding: 19px 15px;
        }

        .assignment-create-header h2 {
            font-size: 22px;
        }

        .assignment-form-actions {
            flex-direction: column-reverse;
            align-items: stretch;
        }

        .assignment-cancel-button,
        .assignment-submit-button {
            width: 100%;
            box-sizing: border-box;
        }

    }

</style>

<script>

    (function () {

        const input = document.getElementById("attachmentInput");
        const chooseButton = document.getElementById("chooseFilesButton");
        const uploadArea = document.getElementById("uploadArea");
        const attachmentList = document.getElementById("attachmentList");
        const attachmentCount = document.getElementById("attachmentCount");
        const attachmentError = document.getElementById("attachmentError");
        const form = document.getElementById("assignmentForm");

        const MAX_ATTACHMENTS = 5;

        let selectedFiles = [];

        function formatFileSize(bytes) {

            if (bytes < 1024) {
                return bytes + " B";
            }

            if (bytes < 1024 * 1024) {
                return (bytes / 1024).toFixed(1) + " KB";
            }

            return (bytes / (1024 * 1024)).toFixed(1) + " MB";

        }

        function showError(message) {

            attachmentError.textContent = message;
            attachmentError.hidden = false;

        }

        function clearError() {

            attachmentError.textContent = "";
            attachmentError.hidden = true;

        }

        function updateInputFiles() {

            const dataTransfer = new DataTransfer();

            selectedFiles.forEach(function (file) {
                dataTransfer.items.add(file);
            });

            input.files = dataTransfer.files;

        }

        function renderAttachments() {

            attachmentList.innerHTML = "";

            attachmentCount.textContent =
                selectedFiles.length + " / " + MAX_ATTACHMENTS + " files";

            selectedFiles.forEach(function (file, index) {

                const item = document.createElement("div");
                item.className = "assignment-attachment-item";

                const icon = document.createElement("span");
                icon.className = "assignment-attachment-icon";
                icon.textContent = "📄";

                const info = document.createElement("div");
                info.className = "assignment-attachment-info";

                const name = document.createElement("p");
                name.className = "assignment-attachment-name";
                name.textContent = file.name;
                name.title = file.name;

                const size = document.createElement("p");
                size.className = "assignment-attachment-size";
                size.textContent = formatFileSize(file.size);

                info.appendChild(name);
                info.appendChild(size);

                const removeButton = document.createElement("button");
                removeButton.type = "button";
                removeButton.className = "assignment-remove-attachment";
                removeButton.textContent = "×";
                removeButton.title = "Remove attachment";
                removeButton.setAttribute("aria-label", "Remove " + file.name);

                removeButton.addEventListener("click", function () {

                    selectedFiles.splice(index, 1);

                    updateInputFiles();
                    renderAttachments();
                    clearError();

                });

                item.appendChild(icon);
                item.appendChild(info);
                item.appendChild(removeButton);

                attachmentList.appendChild(item);

            });

        }

        function addFiles(files) {

            clearError();

            const incomingFiles = Array.from(files);
            const availableSlots = MAX_ATTACHMENTS - selectedFiles.length;

            if (availableSlots <= 0) {

                showError("You can attach a maximum of 5 files.");
                return;

            }

            if (incomingFiles.length > availableSlots) {

                showError(
                    "You can only add " + availableSlots +
                    " more file(s). The maximum is 5 attachments."
                );

            }

            const filesToAdd = incomingFiles.slice(0, availableSlots);

            filesToAdd.forEach(function (file) {
                selectedFiles.push(file);
            });

            updateInputFiles();
            renderAttachments();

        }

        chooseButton.addEventListener("click", function () {
            input.click();
        });

        input.addEventListener("change", function () {

            addFiles(input.files);

        });

        uploadArea.addEventListener("dragover", function (event) {

            event.preventDefault();
            uploadArea.classList.add("drag-over");

        });

        uploadArea.addEventListener("dragleave", function () {

            uploadArea.classList.remove("drag-over");

        });

        uploadArea.addEventListener("drop", function (event) {

            event.preventDefault();
            uploadArea.classList.remove("drag-over");

            if (event.dataTransfer && event.dataTransfer.files) {
                addFiles(event.dataTransfer.files);
            }

        });

        form.addEventListener("submit", function (event) {

            clearError();

            if (selectedFiles.length > MAX_ATTACHMENTS) {

                event.preventDefault();
                showError("You can attach a maximum of 5 files.");

            }

        });

        renderAttachments();

    })();

</script>