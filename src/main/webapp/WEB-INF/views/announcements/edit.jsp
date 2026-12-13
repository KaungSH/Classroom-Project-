<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<c:set var="contextPath" value="${pageContext.request.contextPath}" />

<div class="announcement-create-page">

    <div class="announcement-create-header">
        <a href="${contextPath}/classrooms?id=${announcement.classroomId}"
           class="announcement-back-link">
            <span class="announcement-back-arrow">&#8592;</span>
            Back to classroom
        </a>

        <h2>Edit announcement</h2>
        <p>Update your announcement and manage its attachments.</p>
    </div>

    <div class="announcement-create-card">

        <form:form
            action="${contextPath}/announcements/edit"
            method="POST"
            modelAttribute="announcement"
            enctype="multipart/form-data"
            id="announcementForm">

            <form:hidden path="announcementId" />
            <input type="hidden" name="classroomId" value="${announcement.classroomId}" />

            <div class="announcement-form-group">
                <label for="announcementTitle">Title</label>

                <form:input
                    path="title"
                    id="announcementTitle"
                    cssClass="announcement-form-control"
                    placeholder="Give your announcement a title"
                    maxlength="75" />

                <form:errors path="title" cssClass="announcement-field-error" />
            </div>

            <div class="announcement-form-group">
                <label for="announcementContent">Announcement</label>

                <form:textarea
                    path="content"
                    id="announcementContent"
                    cssClass="announcement-form-control announcement-content-input"
                    placeholder="Write your announcement here..."
                    rows="8" />

                <form:errors path="content" cssClass="announcement-field-error" />
            </div>

            <div class="announcement-form-group">

                <div class="announcement-attachment-heading">
                    <label>Attachments</label>

                    <span class="announcement-attachment-count" id="attachmentCount">
                        0 / 10 files
                    </span>
                </div>

                <div class="announcement-existing-list" id="existingAttachmentList">

                    <c:forEach var="attachment" items="${attachments}" varStatus="status">

                        <div class="announcement-attachment-item existing-attachment"
                             data-attachment-id="${attachment.attachmentId}">

                            <span class="announcement-attachment-icon">&#128206;</span>

                            <div class="announcement-attachment-info">
                                <p class="announcement-attachment-name"
                                   title="${attachment.filename}">
                                    <c:out value="${attachment.filename}" />
                                </p>

                                <p class="announcement-attachment-size">
                                    Existing attachment
                                </p>
                            </div>

                            <button type="button"
                                    class="announcement-remove-attachment remove-existing"
                                    title="Remove attachment"
                                    aria-label="Remove attachment">
                                &times;
                            </button>

                        </div>

                    </c:forEach>

                </div>

                <div id="removedAttachmentsContainer"></div>

                <div class="announcement-upload-area" id="uploadArea">

                    <input
                        type="file"
                        id="attachmentInput"
                        name="newattachments"
                        multiple
                        hidden />

                    <div class="announcement-upload-icon">&#128206;</div>

                    <p class="announcement-upload-title">
                        Add more attachments
                    </p>

                    <p class="announcement-upload-description">
                        Choose multiple files or drag and drop them here.
                    </p>

                    <button type="button"
                            class="announcement-upload-button"
                            id="chooseFilesButton">
                        Choose files
                    </button>

                    <p class="announcement-upload-limit">
                        Maximum 10 attachments in total
                    </p>

                </div>

                <div class="announcement-new-list" id="newAttachmentList"></div>

                <p class="announcement-field-error" id="attachmentError" hidden></p>

            </div>

            <div class="announcement-form-actions">

                <a href="${contextPath}/classrooms?id=${announcement.classroomId}"
                   class="announcement-cancel-button">
                    Cancel
                </a>

                <button type="submit" class="announcement-submit-button">
                    Save changes
                </button>

            </div>

        </form:form>

    </div>
</div>

<style>
    .announcement-create-page {
        width: 100%;
        max-width: 850px;
        margin: 0 auto;
        padding: 25px 20px 45px;
        color: var(--text-primary);
    }

    .announcement-create-header {
        margin-bottom: 22px;
    }

    .announcement-back-link {
        display: inline-flex;
        align-items: center;
        gap: 8px;
        margin-bottom: 18px;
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

    .announcement-create-header h2 {
        margin: 0 0 7px;
        color: var(--text-primary);
        font-size: 25px;
        font-weight: 700;
    }

    .announcement-create-header p {
        margin: 0;
        color: var(--text-muted);
        font-size: 14px;
    }

    .announcement-create-card {
        padding: 28px;
        border: 1px solid var(--border);
        border-radius: 16px;
        background: var(--surface);
        box-shadow: var(--shadow-lg);
    }

    .announcement-form-group {
        margin-bottom: 25px;
    }

    .announcement-form-group > label,
    .announcement-attachment-heading > label {
        display: block;
        margin-bottom: 9px;
        color: var(--text-primary);
        font-size: 14px;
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
        font-size: 14px;
        transition: border-color 0.2s, box-shadow 0.2s;
    }

    .announcement-form-control:focus {
        border-color: #8bcf91;
        box-shadow: 0 0 0 3px rgba(139, 207, 145, 0.15);
    }

    .announcement-form-control::placeholder {
        color: var(--text-muted);
        opacity: 0.8;
    }

    .announcement-content-input {
        min-height: 180px;
        resize: vertical;
        line-height: 1.6;
    }

    .announcement-field-error {
        display: block;
        margin-top: 7px;
        color: var(--danger);
        font-size: 12px;
    }

    .announcement-attachment-heading {
        display: flex;
        align-items: center;
        justify-content: space-between;
        gap: 10px;
    }

    .announcement-attachment-heading > label {
        margin-bottom: 9px;
    }

    .announcement-attachment-count {
        color: var(--text-muted);
        font-size: 12px;
    }

    .announcement-existing-list,
    .announcement-new-list {
        display: flex;
        flex-direction: column;
        gap: 8px;
    }

    .announcement-existing-list {
        margin-bottom: 12px;
    }

    .announcement-new-list {
        margin-top: 12px;
    }

    .announcement-attachment-item {
        display: flex;
        align-items: center;
        gap: 12px;
        padding: 11px 13px;
        border: 1px solid var(--border);
        border-radius: 9px;
        background: var(--page-bg);
    }

    .announcement-attachment-icon {
        flex-shrink: 0;
        font-size: 20px;
    }

    .announcement-attachment-info {
        flex: 1;
        min-width: 0;
    }

    .announcement-attachment-name {
        overflow: hidden;
        margin: 0 0 3px;
        color: var(--text-primary);
        font-size: 13px;
        font-weight: 600;
        text-overflow: ellipsis;
        white-space: nowrap;
    }

    .announcement-attachment-size {
        margin: 0;
        color: var(--text-muted);
        font-size: 11px;
    }

    .announcement-remove-attachment {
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

    .announcement-remove-attachment:hover {
        background: rgba(224, 107, 107, 0.1);
        color: var(--danger);
    }

    .announcement-attachment-item.removed {
        display: none;
    }

    .announcement-upload-area {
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

    .announcement-upload-area.drag-over {
        border-color: #8bcf91;
        background: rgba(139, 207, 145, 0.09);
    }

    .announcement-upload-icon {
        margin-bottom: 9px;
        font-size: 27px;
    }

    .announcement-upload-title {
        margin: 0 0 5px;
        color: var(--text-primary);
        font-size: 14px;
        font-weight: 650;
    }

    .announcement-upload-description {
        margin: 0 0 15px;
        color: var(--text-muted);
        font-size: 12px;
    }

    .announcement-upload-button {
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

    .announcement-upload-button:hover {
        border-color: #8bcf91;
        background: rgba(139, 207, 145, 0.08);
    }

    .announcement-upload-limit {
        margin: 12px 0 0;
        color: var(--text-muted);
        font-size: 11px;
    }

    .announcement-form-actions {
        display: flex;
        justify-content: flex-end;
        align-items: center;
        gap: 10px;
        padding-top: 20px;
        border-top: 1px solid var(--border);
    }

    .announcement-cancel-button,
    .announcement-submit-button {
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

    .announcement-cancel-button {
        border: 1px solid var(--border);
        background: var(--surface);
        color: var(--text-primary);
    }

    .announcement-cancel-button:hover {
        background: var(--page-bg);
    }

    .announcement-submit-button {
        border: none;
        background: #A6E3A1;
        color: #17251a;
    }

    .announcement-submit-button:hover {
        background: #91d68b;
        transform: translateY(-1px);
    }

    @media (max-width: 600px) {
        .announcement-create-page {
            padding: 18px 12px 30px;
        }

        .announcement-create-card {
            padding: 19px 15px;
        }

        .announcement-create-header h2 {
            font-size: 22px;
        }

        .announcement-form-actions {
            flex-direction: column-reverse;
            align-items: stretch;
        }

        .announcement-cancel-button,
        .announcement-submit-button {
            width: 100%;
            box-sizing: border-box;
        }
    }
</style>

<script>
    (function () {
        const form = document.getElementById("announcementForm");
        const input = document.getElementById("attachmentInput");
        const chooseButton = document.getElementById("chooseFilesButton");
        const uploadArea = document.getElementById("uploadArea");

        const existingList = document.getElementById("existingAttachmentList");
        const newList = document.getElementById("newAttachmentList");
        const removedContainer = document.getElementById("removedAttachmentsContainer");

        const attachmentCount = document.getElementById("attachmentCount");
        const attachmentError = document.getElementById("attachmentError");

        const MAX_ATTACHMENTS = 10;

        let selectedFiles = [];

        function getRemainingExistingCount() {
            return existingList.querySelectorAll(
                ".existing-attachment:not(.removed)"
            ).length;
        }

        function getTotalCount() {
            return getRemainingExistingCount() + selectedFiles.length;
        }

        function updateCount() {
            attachmentCount.textContent =
                getTotalCount() + " / " + MAX_ATTACHMENTS + " files";
        }

        function showError(message) {
            attachmentError.textContent = message;
            attachmentError.hidden = false;
        }

        function clearError() {
            attachmentError.textContent = "";
            attachmentError.hidden = true;
        }

        function formatFileSize(bytes) {
            if (bytes < 1024) {
                return bytes + " B";
            }

            if (bytes < 1024 * 1024) {
                return (bytes / 1024).toFixed(1) + " KB";
            }

            return (bytes / (1024 * 1024)).toFixed(1) + " MB";
        }

        function updateInputFiles() {
            const dataTransfer = new DataTransfer();

            selectedFiles.forEach(function (file) {
                dataTransfer.items.add(file);
            });

            input.files = dataTransfer.files;
        }

        function renderNewAttachments() {
            newList.innerHTML = "";

            selectedFiles.forEach(function (file, index) {
                const item = document.createElement("div");
                item.className = "announcement-attachment-item";

                const icon = document.createElement("span");
                icon.className = "announcement-attachment-icon";
                icon.textContent = "📄";

                const info = document.createElement("div");
                info.className = "announcement-attachment-info";

                const name = document.createElement("p");
                name.className = "announcement-attachment-name";
                name.textContent = file.name;
                name.title = file.name;

                const size = document.createElement("p");
                size.className = "announcement-attachment-size";
                size.textContent = formatFileSize(file.size) + " · New attachment";

                info.appendChild(name);
                info.appendChild(size);

                const removeButton = document.createElement("button");
                removeButton.type = "button";
                removeButton.className = "announcement-remove-attachment";
                removeButton.textContent = "×";
                removeButton.title = "Remove attachment";

                removeButton.addEventListener("click", function () {
                    selectedFiles.splice(index, 1);

                    updateInputFiles();
                    renderNewAttachments();
                    updateCount();
                    clearError();
                });

                item.appendChild(icon);
                item.appendChild(info);
                item.appendChild(removeButton);

                newList.appendChild(item);
            });
        }

        function addFiles(files) {
            clearError();

            const incomingFiles = Array.from(files);
            const availableSlots = MAX_ATTACHMENTS - getTotalCount();

            if (availableSlots <= 0) {
                showError("You already have the maximum of 10 attachments.");
                return;
            }

            if (incomingFiles.length > availableSlots) {
                showError(
                    "You can only add " + availableSlots +
                    " more file(s). The maximum is 10 attachments."
                );
            }

            const filesToAdd = incomingFiles.slice(0, availableSlots);

            filesToAdd.forEach(function (file) {
                selectedFiles.push(file);
            });

            updateInputFiles();
            renderNewAttachments();
            updateCount();
        }

        existingList.addEventListener("click", function (event) {
            const button = event.target.closest(".remove-existing");

            if (!button) {
                return;
            }

            const item = button.closest(".existing-attachment");
            const attachmentId = item.dataset.attachmentId;

            if (!attachmentId) {
                return;
            }

            const hiddenInput = document.createElement("input");
            hiddenInput.type = "hidden";
            hiddenInput.name = "removedattachements";
            hiddenInput.value = attachmentId;

            removedContainer.appendChild(hiddenInput);

            item.classList.add("removed");

            updateCount();
            clearError();
        });

        chooseButton.addEventListener("click", function () {
            input.click();
        });

        input.addEventListener("change", function () {
            const pickedFiles = input.files;

            // Reset the picker first so re-selecting the same file still fires change,
            // while preserving files synced into input.files by updateInputFiles().
            input.value = "";
            addFiles(pickedFiles);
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

            if (getTotalCount() > MAX_ATTACHMENTS) {
                event.preventDefault();
                showError("You can have a maximum of 10 attachments.");
            }
        });

        updateCount();
    })();
</script>