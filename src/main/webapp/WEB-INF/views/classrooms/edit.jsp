<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<c:set var="contextPath" value="${pageContext.request.contextPath}" />

<c:if test="${not empty classroom.classroomBannerPath}">
    <c:set var="bannerPath" value="${classroom.classroomBannerPath}" />
    <c:choose>
        <c:when test="${fn:startsWith(bannerPath, '/uploaded_images/')}">
            <c:set var="bannerUrl" value="${contextPath}${bannerPath}" />
        </c:when>
        <c:when test="${fn:startsWith(bannerPath, 'uploaded_images/')}">
            <c:set var="bannerUrl" value="${contextPath}/${bannerPath}" />
        </c:when>
        <c:otherwise>
            <c:set var="bannerUrl" value="${contextPath}/uploaded_images/${bannerPath}" />
        </c:otherwise>
    </c:choose>
</c:if>

<style>
    .edit-classroom-page {
        width: 100%;
        max-width: 1050px;
        margin: 0 auto;
        color: var(--text-main);
    }

    .edit-classroom-heading {
        margin-bottom: 25px;
    }

    .edit-classroom-heading-top {
        display: flex;
        align-items: flex-start;
        justify-content: space-between;
        gap: 15px;
    }

    .edit-classroom-heading h2 {
        margin: 0 0 8px;
        font-size: 1.65rem;
        font-weight: 750;
        letter-spacing: -0.04em;
        color: var(--text-main);
    }

    .edit-classroom-heading p {
        margin: 0;
        color: var(--text-muted);
        font-size: 0.92rem;
    }

    .edit-classroom-heading-actions {
        display: flex;
        flex-wrap: wrap;
        gap: 9px;
    }

    .edit-classroom-secondary-button,
    .edit-classroom-archive-button {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        gap: 8px;
        min-height: 39px;
        padding: 9px 13px;
        border-radius: 9px;
        font-family: inherit;
        font-size: 0.82rem;
        font-weight: 650;
        cursor: pointer;
        transition: background 0.2s, border-color 0.2s;
    }

    .edit-classroom-secondary-button {
        border: 1px solid var(--border);
        background: var(--surface);
        color: var(--text-main);
    }

    .edit-classroom-secondary-button:hover {
        border-color: var(--accent);
        background: var(--surface-soft);
        color: var(--text-main);
    }

    .edit-classroom-archive-button {
        border: 1px solid rgba(220, 107, 107, 0.45);
        background: transparent;
        color: #dc6b6b;
    }

    .edit-classroom-archive-button:hover {
        border-color: #dc6b6b;
        background: rgba(220, 107, 107, 0.10);
    }

    .edit-classroom-card {
        margin-bottom: 22px;
        padding: 28px;
        border: 1px solid var(--border);
        border-radius: 16px;
        background: var(--surface);
    }

    .edit-classroom-section-heading {
        display: flex;
        align-items: center;
        gap: 12px;
        margin-bottom: 22px;
    }

    .edit-classroom-section-icon {
        width: 40px;
        height: 40px;
        display: flex;
        align-items: center;
        justify-content: center;
        flex-shrink: 0;
        border-radius: 11px;
        background: rgba(166, 227, 161, 0.17);
        color: var(--accent);
        font-size: 1.15rem;
    }

    .edit-classroom-section-heading h3 {
        margin: 0 0 3px;
        font-size: 1rem;
        font-weight: 700;
        color: var(--text-main);
    }

    .edit-classroom-section-heading p {
        margin: 0;
        color: var(--text-muted);
        font-size: 0.82rem;
    }

    .edit-classroom-field {
        margin-bottom: 21px;
    }

    .edit-classroom-field:last-child {
        margin-bottom: 0;
    }

    .edit-classroom-field label {
        display: block;
        margin-bottom: 8px;
        color: var(--text-main);
        font-size: 0.88rem;
        font-weight: 650;
    }

    .edit-classroom-required {
        color: #dc6b6b;
    }

    .edit-classroom-input,
    .edit-classroom-textarea {
        display: block;
        width: 100%;
        padding: 11px 13px;
        border: 1px solid var(--border);
        border-radius: 9px;
        background: var(--surface-soft);
        color: var(--text-main);
        font-family: inherit;
        font-size: 0.9rem;
        outline: none;
        transition: border-color 0.2s, box-shadow 0.2s;
    }

    .edit-classroom-input {
        min-height: 44px;
    }

    .edit-classroom-textarea {
        min-height: 125px;
        resize: vertical;
        line-height: 1.6;
    }

    .edit-classroom-input:focus,
    .edit-classroom-textarea:focus {
        border-color: var(--accent);
        box-shadow: 0 0 0 3px rgba(166, 227, 161, 0.15);
    }

    .edit-classroom-input::placeholder,
    .edit-classroom-textarea::placeholder {
        color: var(--text-muted);
        opacity: 0.7;
    }

    .edit-classroom-field-error {
        display: block;
        margin-top: 6px;
        color: #dc6b6b;
        font-size: 0.8rem;
    }

    .edit-classroom-hint {
        display: block;
        margin-top: 7px;
        color: var(--text-muted);
        font-size: 0.79rem;
        line-height: 1.5;
    }

    /* Banner */

    .edit-classroom-banner-preview {
        position: relative;
        width: 100%;
        height: 210px;
        overflow: hidden;
        border: 1px dashed var(--border);
        border-radius: 12px;
        background: var(--surface-soft);
        display: flex;
        align-items: center;
        justify-content: center;
        margin-bottom: 15px;
    }

    .edit-classroom-banner-preview img {
        display: none;
        width: 100%;
        height: 100%;
        object-fit: cover;
    }

    .edit-classroom-banner-placeholder {
        display: none;
        flex-direction: column;
        align-items: center;
        justify-content: center;
        gap: 9px;
        color: var(--text-muted);
        text-align: center;
        padding: 20px;
    }

    .edit-classroom-banner-placeholder i {
        font-size: 2.2rem;
        opacity: 0.7;
    }

    .edit-classroom-banner-placeholder strong {
        color: var(--text-main);
        font-size: 0.9rem;
        font-weight: 650;
    }

    .edit-classroom-banner-placeholder span {
        font-size: 0.78rem;
    }

    .edit-classroom-banner-controls {
        display: flex;
        flex-wrap: wrap;
        align-items: center;
        gap: 10px;
    }

    .edit-classroom-file-input {
        display: none;
    }

    .edit-classroom-upload-button,
    .edit-classroom-remove-banner {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        gap: 8px;
        padding: 9px 14px;
        border-radius: 9px;
        font-family: inherit;
        font-size: 0.84rem;
        font-weight: 650;
        cursor: pointer;
        transition: background 0.2s, border-color 0.2s;
    }

    .edit-classroom-upload-button {
        border: 1px solid var(--border);
        background: var(--surface-soft);
        color: var(--text-main);
    }

    .edit-classroom-upload-button:hover {
        border-color: var(--accent);
        background: rgba(166, 227, 161, 0.12);
    }

    .edit-classroom-remove-banner {
        border: 1px solid rgba(220, 107, 107, 0.45);
        background: transparent;
        color: #dc6b6b;
    }

    .edit-classroom-remove-banner:hover {
        border-color: #dc6b6b;
        background: rgba(220, 107, 107, 0.10);
    }

    .edit-classroom-file-name {
        flex-basis: 100%;
        color: var(--text-muted);
        font-size: 0.8rem;
        overflow-wrap: anywhere;
    }

    /* Mark visibility */

    .edit-classroom-visibility-options {
        display: grid;
        grid-template-columns: repeat(2, minmax(0, 1fr));
        gap: 12px;
    }

    .edit-classroom-visibility-option {
        position: relative;
        display: flex;
        align-items: flex-start;
        gap: 11px;
        padding: 15px;
        border: 1px solid var(--border);
        border-radius: 11px;
        background: var(--surface-soft);
        cursor: pointer;
        transition: border-color 0.2s, background 0.2s;
    }

    .edit-classroom-visibility-option:hover {
        border-color: var(--accent);
    }

    .edit-classroom-visibility-option:has(input:checked) {
        border-color: var(--accent);
        background: rgba(166, 227, 161, 0.10);
    }

    .edit-classroom-visibility-option input {
        width: 16px;
        height: 16px;
        margin-top: 2px;
        flex-shrink: 0;
        accent-color: var(--accent);
        cursor: pointer;
    }

    .edit-classroom-visibility-option strong {
        display: block;
        margin-bottom: 4px;
        color: var(--text-main);
        font-size: 0.85rem;
        font-weight: 700;
    }

    .edit-classroom-visibility-option span {
        display: block;
        color: var(--text-muted);
        font-size: 0.77rem;
        line-height: 1.45;
    }

    /* Footer */

    .edit-classroom-actions {
        display: flex;
        align-items: center;
        justify-content: flex-end;
        gap: 11px;
        margin-top: 26px;
        margin-bottom: 12px;
    }

    .edit-classroom-cancel,
    .edit-classroom-submit {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        gap: 8px;
        min-height: 43px;
        padding: 10px 18px;
        border-radius: 9px;
        font-family: inherit;
        font-size: 0.88rem;
        font-weight: 700;
        text-decoration: none;
        cursor: pointer;
        transition: opacity 0.2s, background 0.2s;
    }

    .edit-classroom-cancel {
        border: 1px solid var(--border);
        background: var(--surface);
        color: var(--text-main);
    }

    .edit-classroom-cancel:hover {
        background: var(--surface-soft);
        color: var(--text-main);
    }

    .edit-classroom-submit {
        border: 1px solid var(--accent);
        background: var(--accent);
        color: #20283a;
    }

    .edit-classroom-submit:hover {
        opacity: 0.88;
    }

    /* Popups */

    .edit-classroom-modal-overlay {
        position: fixed;
        inset: 0;
        z-index: 10000;
        display: none;
        align-items: center;
        justify-content: center;
        padding: 20px;
        background: rgba(0, 0, 0, 0.58);
        backdrop-filter: blur(3px);
    }

    .edit-classroom-modal-overlay.open {
        display: flex;
    }

    .edit-classroom-modal {
        width: 100%;
        max-width: 450px;
        max-height: 90vh;
        overflow-y: auto;
        padding: 25px;
        border: 1px solid var(--border);
        border-radius: 16px;
        background: var(--surface);
        box-shadow: 0 18px 55px rgba(0, 0, 0, 0.25);
        animation: editClassroomModalIn 0.18s ease-out;
    }

    .edit-classroom-modal-sm {
        max-width: 410px;
    }

    @keyframes editClassroomModalIn {
        from {
            opacity: 0;
            transform: translateY(8px) scale(0.98);
        }
        to {
            opacity: 1;
            transform: translateY(0) scale(1);
        }
    }

    .edit-classroom-modal-header {
        display: flex;
        align-items: flex-start;
        justify-content: space-between;
        gap: 15px;
        margin-bottom: 20px;
    }

    .edit-classroom-modal-heading {
        display: flex;
        align-items: center;
        gap: 12px;
    }

    .edit-classroom-modal-icon {
        width: 42px;
        height: 42px;
        flex-shrink: 0;
        display: flex;
        align-items: center;
        justify-content: center;
        border-radius: 12px;
        background: var(--surface-soft);
        color: var(--accent);
        font-size: 1.2rem;
    }

    .edit-classroom-modal-icon.danger {
        background: rgba(220, 107, 107, 0.12);
        color: #dc6b6b;
    }

    .edit-classroom-modal-header h3 {
        margin: 0 0 4px;
        color: var(--text-main);
        font-size: 1.05rem;
        font-weight: 750;
    }

    .edit-classroom-modal-header p {
        margin: 0;
        color: var(--text-muted);
        font-size: 0.8rem;
        line-height: 1.45;
    }

    .edit-classroom-modal-close {
        width: 32px;
        height: 32px;
        flex-shrink: 0;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        border: 0;
        border-radius: 8px;
        background: transparent;
        color: var(--text-muted);
        font-size: 1.1rem;
        cursor: pointer;
    }

    .edit-classroom-modal-close:hover {
        background: var(--surface-soft);
        color: var(--text-main);
    }

    .edit-classroom-code-card {
        margin-bottom: 12px;
        padding: 15px;
        border: 1px solid var(--border);
        border-radius: 11px;
        background: var(--surface-soft);
    }

    .edit-classroom-code-label {
        display: block;
        margin-bottom: 8px;
        color: var(--text-muted);
        font-size: 0.78rem;
        font-weight: 650;
    }

    .edit-classroom-code-row {
        display: flex;
        align-items: center;
        justify-content: space-between;
        gap: 10px;
    }

    .edit-classroom-code-value {
        min-width: 0;
        overflow-wrap: anywhere;
        color: var(--text-main);
        font-size: 1.05rem;
        font-weight: 750;
        letter-spacing: 0.04em;
    }

    .edit-classroom-copy-button {
        width: 35px;
        height: 35px;
        flex-shrink: 0;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        border: 1px solid var(--border);
        border-radius: 8px;
        background: var(--surface);
        color: var(--text-muted);
        cursor: pointer;
    }

    .edit-classroom-copy-button:hover {
        border-color: var(--accent);
        color: var(--accent);
    }

    .edit-classroom-modal-note {
        margin: 15px 0 0;
        color: var(--text-muted);
        font-size: 0.8rem;
        line-height: 1.5;
    }

    .edit-classroom-warning {
        display: flex;
        gap: 11px;
        margin-bottom: 19px;
        padding: 13px;
        border: 1px solid rgba(220, 107, 107, 0.35);
        border-radius: 10px;
        background: rgba(220, 107, 107, 0.08);
        color: #dc6b6b;
        font-size: 0.82rem;
        line-height: 1.5;
    }

    .edit-classroom-warning i {
        flex-shrink: 0;
        margin-top: 2px;
        font-size: 1.05rem;
    }

    .edit-classroom-warning strong {
        display: block;
        margin-bottom: 3px;
    }

    .edit-classroom-password-field {
        margin-bottom: 20px;
    }

    .edit-classroom-password-field label {
        display: block;
        margin-bottom: 8px;
        color: var(--text-main);
        font-size: 0.85rem;
        font-weight: 650;
    }

    .edit-classroom-password-field input {
        width: 100%;
        min-height: 44px;
        padding: 10px 13px;
        border: 1px solid var(--border);
        border-radius: 9px;
        outline: none;
        background: var(--surface-soft);
        color: var(--text-main);
        font-family: inherit;
        font-size: 0.9rem;
    }

    .edit-classroom-password-field input:focus {
        border-color: var(--accent);
        box-shadow: 0 0 0 3px rgba(166, 227, 161, 0.15);
    }

    .edit-classroom-modal-actions {
        display: flex;
        align-items: center;
        justify-content: flex-end;
        gap: 9px;
        margin-top: 20px;
    }

    .edit-classroom-modal-actions-spread {
        justify-content: space-between;
    }

    .edit-classroom-modal-cancel,
    .edit-classroom-modal-confirm,
    .edit-classroom-reroll-trigger {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        gap: 7px;
        min-height: 39px;
        padding: 9px 14px;
        border-radius: 8px;
        font-family: inherit;
        font-size: 0.83rem;
        font-weight: 700;
        cursor: pointer;
    }

    .edit-classroom-reroll-trigger {
        border: 1px solid rgba(220, 107, 107, 0.35);
        background: rgba(220, 107, 107, 0.10);
        color: #dc6b6b;
        transition: background 0.15s ease, color 0.15s ease;
    }

    .edit-classroom-reroll-trigger:hover {
        background: #dc6b6b;
        color: #fff;
    }

    .edit-classroom-modal-cancel {
        border: 1px solid var(--border);
        background: var(--surface);
        color: var(--text-main);
    }

    .edit-classroom-modal-cancel:hover {
        background: var(--surface-soft);
    }

    .edit-classroom-modal-confirm {
        border: 1px solid #dc6b6b;
        background: #dc6b6b;
        color: #fff;
    }

    .edit-classroom-modal-confirm:hover {
        background: #c95757;
    }

    @media (max-width: 700px) {
        .edit-classroom-heading-top {
            flex-direction: column;
        }

        .edit-classroom-heading-actions {
            width: 100%;
        }

        .edit-classroom-card {
            padding: 19px;
        }

        .edit-classroom-visibility-options {
            grid-template-columns: 1fr;
        }

        .edit-classroom-banner-preview {
            height: 165px;
        }

        .edit-classroom-actions {
            flex-direction: column-reverse;
            align-items: stretch;
        }

        .edit-classroom-cancel,
        .edit-classroom-submit {
            width: 100%;
        }
    }

    @media (max-width: 430px) {
        .edit-classroom-heading-actions {
            flex-direction: column;
        }

        .edit-classroom-heading-actions button {
            width: 100%;
        }

        .edit-classroom-modal {
            padding: 20px;
        }

        .edit-classroom-modal-actions {
            flex-direction: column-reverse;
        }

        .edit-classroom-modal-actions button {
            width: 100%;
        }
    }
</style>

<div class="edit-classroom-page">

    <div class="edit-classroom-heading">
        <div class="edit-classroom-heading-top">

            <div>
                <h2>Edit classroom</h2>
                <p>Update your classroom information and settings.</p>
            </div>

            <div class="edit-classroom-heading-actions">

                <button type="button"
                        class="edit-classroom-secondary-button"
                        id="openJoiningCodes">
                    <i class="bi bi-key"></i>
                    Joining codes
                </button>

                <button type="button"
                        class="edit-classroom-archive-button"
                        id="openArchiveModal">
                    <i class="bi bi-archive"></i>
                    Archive classroom
                </button>

            </div>
        </div>
    </div>

    <form:form
        modelAttribute="classroom"
        method="post"
        action="${contextPath}/classrooms/edit"
        enctype="multipart/form-data"
        id="editClassroomForm">

        <form:hidden path="classroomId" />

        <input type="hidden"
               name="removeBanner"
               id="removeBanner"
               value="false">

        <!-- Classroom information -->

        <div class="edit-classroom-card">

            <div class="edit-classroom-section-heading">
                <div class="edit-classroom-section-icon">
                    <i class="bi bi-mortarboard"></i>
                </div>

                <div>
                    <h3>Classroom information</h3>
                    <p>Edit your classroom's name, subject, and description.</p>
                </div>
            </div>

            <div class="edit-classroom-field">
                <label for="classroomName">
                    Classroom name <span class="edit-classroom-required">*</span>
                </label>

                <form:input
                    path="name"
                    id="classroomName"
                    cssClass="edit-classroom-input"
                    placeholder="Classroom name"
                    maxlength="45" />

                <form:errors
                    path="name"
                    cssClass="edit-classroom-field-error" />

                <span class="edit-classroom-hint">
                    Maximum 45 characters.
                </span>
            </div>

            <div class="edit-classroom-field">
                <label for="classroomSubject">
                    Subject <span class="edit-classroom-required">*</span>
                </label>

                <form:input
                    path="subject"
                    id="classroomSubject"
                    cssClass="edit-classroom-input"
                    placeholder="Classroom subject"
                    maxlength="45" />

                <form:errors
                    path="subject"
                    cssClass="edit-classroom-field-error" />

                <span class="edit-classroom-hint">
                    Specify the subject or field of study.
                </span>
            </div>

            <div class="edit-classroom-field">
                <label for="classroomDescription">
                    Description
                    <span style="color: var(--text-muted); font-weight: 400;">
                        (Optional)
                    </span>
                </label>

                <form:textarea
                    path="description"
                    id="classroomDescription"
                    cssClass="edit-classroom-textarea"
                    placeholder="Describe this classroom..." />

                <span class="edit-classroom-hint">
                    Provide course details, learning objectives, schedules, or other useful information.
                </span>
            </div>

        </div>

        <!-- Classroom banner -->

        <div class="edit-classroom-card">

            <div class="edit-classroom-section-heading">
                <div class="edit-classroom-section-icon">
                    <i class="bi bi-image"></i>
                </div>

                <div>
                    <h3>Classroom banner</h3>
                    <p>Replace your current banner or remove it entirely.</p>
                </div>
            </div>

            <div class="edit-classroom-banner-preview">

                <img id="classroomBannerPreview"
                     alt="Classroom banner preview"
                     <c:if test="${not empty bannerUrl}">
                         src="${bannerUrl}"
                         style="display: block;"
                     </c:if>>

                <div class="edit-classroom-banner-placeholder"
                     id="classroomBannerPlaceholder"
                     <c:if test="${empty bannerUrl}">
                         style="display: flex;"
                     </c:if>>

                    <i class="bi bi-card-image"></i>

                    <strong>No classroom banner</strong>

                    <span>Choose an image to personalize your classroom.</span>

                </div>

            </div>

            <div class="edit-classroom-banner-controls">

                <label for="bannerPart"
                       class="edit-classroom-upload-button">
                    <i class="bi bi-upload"></i>
                    Choose new banner
                </label>

                <button type="button"
                        id="removeClassroomBanner"
                        class="edit-classroom-remove-banner">
                    <i class="bi bi-trash3"></i>
                    Remove banner
                </button>

                <input type="file"
                       id="bannerPart"
                       name="bannerPart"
                       accept="image/*"
                       class="edit-classroom-file-input">

                <span class="edit-classroom-file-name"
                      id="bannerFileName">
                    <c:choose>
                        <c:when test="${not empty bannerUrl}">
                            Current classroom banner
                        </c:when>
                        <c:otherwise>
                            No image selected
                        </c:otherwise>
                    </c:choose>
                </span>

            </div>

            <span class="edit-classroom-hint">
                Choosing a new image will replace the existing banner when you save.
                Removing the banner will clear it when you save.
            </span>

        </div>

        <!-- Mark visibility -->

        <div class="edit-classroom-card">

            <div class="edit-classroom-section-heading">
                <div class="edit-classroom-section-icon">
                    <i class="bi bi-bar-chart"></i>
                </div>

                <div>
                    <h3>Mark visibility</h3>
                    <p>Choose how students can view their marks in this classroom.</p>
                </div>
            </div>

            <div class="edit-classroom-visibility-options">

                <label class="edit-classroom-visibility-option">
                    <input type="radio"
                           name="markVisibility"
                           value="ALLHIDDEN"
                           <c:if test="${classroom.markVisibility eq 'ALLHIDDEN'}">checked="checked"</c:if>>
                    <div>
                        <strong>All hidden</strong>
                        <span>
                            Students cannot see individual marks or their overall total.
                        </span>
                    </div>
                </label>

                <label class="edit-classroom-visibility-option">
                    <input type="radio"
                           name="markVisibility"
                           value="ALLSHOWN"
                           <c:if test="${classroom.markVisibility eq 'ALLSHOWN'}">checked="checked"</c:if>>
                    <div>
                        <strong>All shown</strong>
                        <span>
                            Students can see individual marks and their overall total.
                        </span>
                    </div>
                </label>

                <label class="edit-classroom-visibility-option">
                    <input type="radio"
                           name="markVisibility"
                           value="TOTALHIDDEN"
                           <c:if test="${classroom.markVisibility eq 'TOTALHIDDEN'}">checked="checked"</c:if>>
                    <div>
                        <strong>Total hidden</strong>
                        <span>
                            Students can see individual marks, but not their overall total.
                        </span>
                    </div>
                </label>

                <label class="edit-classroom-visibility-option">
                    <input type="radio"
                           name="markVisibility"
                           value="TOTALSHOWN"
                           <c:if test="${classroom.markVisibility eq 'TOTALSHOWN'}">checked="checked"</c:if>>
                    <div>
                        <strong>Total shown</strong>
                        <span>
                            Students can see their overall total, but not individual marks.
                        </span>
                    </div>
                </label>

            </div>

        </div>

        <!-- Save actions -->

        <div class="edit-classroom-actions">

            <a href="${contextPath}/classrooms?id=${classroom.classroomId}"
               class="edit-classroom-cancel">
                Cancel
            </a>

            <button type="submit"
                    class="edit-classroom-submit">
                <i class="bi bi-check-lg"></i>
                Save changes
            </button>

        </div>

    </form:form>

</div>

<!-- Joining codes popup -->

<div class="edit-classroom-modal-overlay"
     id="joiningCodesModal"
     aria-hidden="true">

    <div class="edit-classroom-modal"
         role="dialog"
         aria-modal="true"
         aria-labelledby="joiningCodesTitle">

        <div class="edit-classroom-modal-header">

            <div class="edit-classroom-modal-heading">
                <div class="edit-classroom-modal-icon">
                    <i class="bi bi-key"></i>
                </div>

                <div>
                    <h3 id="joiningCodesTitle">Classroom joining codes</h3>
                    <p>Share the appropriate code with people joining your classroom.</p>
                </div>
            </div>

            <button type="button"
                    class="edit-classroom-modal-close"
                    id="closeCodesModalBtn"
                    aria-label="Close">
                <i class="bi bi-x-lg"></i>
            </button>

        </div>

        <div class="edit-classroom-code-card">

            <span class="edit-classroom-code-label">Student joining code</span>

            <div class="edit-classroom-code-row">
                <strong class="edit-classroom-code-value"
                        id="studentCodeValue">
                    <c:out value="${classroom.studentCode}" />
                </strong>

                <button type="button"
                        class="edit-classroom-copy-button"
                        data-copy-target="studentCodeValue"
                        title="Copy student code">
                    <i class="bi bi-copy"></i>
                </button>
            </div>

        </div>

        <div class="edit-classroom-code-card">

            <span class="edit-classroom-code-label">Teacher joining code</span>

            <div class="edit-classroom-code-row">
                <strong class="edit-classroom-code-value"
                        id="teacherCodeValue">
                    <c:out value="${classroom.teacherCode}" />
                </strong>

                <button type="button"
                        class="edit-classroom-copy-button"
                        data-copy-target="teacherCodeValue"
                        title="Copy teacher code">
                    <i class="bi bi-copy"></i>
                </button>
            </div>

        </div>

        <p class="edit-classroom-modal-note">
            Keep the teacher code private. Anyone with the teacher code may be able to join with a teacher role.
        </p>

        <div class="edit-classroom-modal-actions edit-classroom-modal-actions-spread">
            <button type="button"
                    class="edit-classroom-reroll-trigger"
                    id="openRerollModalBtn">
                <i class="bi bi-arrow-repeat"></i>
                Reroll Codes
            </button>

            <button type="button"
                    class="edit-classroom-modal-cancel"
                    id="doneCodesModalBtn">
                Done
            </button>
        </div>

    </div>

</div>

<!-- Reroll codes password confirmation popup -->

<div class="edit-classroom-modal-overlay"
     id="rerollPasswordModal"
     aria-hidden="true">

    <div class="edit-classroom-modal edit-classroom-modal-sm"
         role="dialog"
         aria-modal="true"
         aria-labelledby="rerollModalTitle">

        <div class="edit-classroom-modal-header">

            <div class="edit-classroom-modal-heading">
                <div class="edit-classroom-modal-icon danger">
                    <i class="bi bi-arrow-repeat"></i>
                </div>

                <div>
                    <h3 id="rerollModalTitle">Confirm Password to Reroll</h3>
                    <p>Existing student and teacher join codes will immediately stop working.</p>
                </div>
            </div>

            <button type="button"
                    class="edit-classroom-modal-close"
                    id="closeRerollModalBtn"
                    aria-label="Close">
                <i class="bi bi-x-lg"></i>
            </button>

        </div>

        <form method="post"
              action="${contextPath}/classrooms/reroll"
              id="rerollCodesForm">

            <input type="hidden"
                   name="classroomId"
                   value="<c:out value='${classroom.classroomId}' />">

            <div class="edit-classroom-password-field">

                <label for="rerollAccountPassword">
                    Account Password
                </label>

                <input type="password"
                       name="password"
                       id="rerollAccountPassword"
                       placeholder="Enter your password"
                       autocomplete="current-password"
                       required>

                <span class="edit-classroom-hint">
                    Your password is required to reroll both join codes.
                </span>

            </div>

            <div class="edit-classroom-modal-actions">

                <button type="button"
                        class="edit-classroom-modal-cancel"
                        id="cancelRerollBtn">
                    Back
                </button>

                <button type="submit"
                        class="edit-classroom-modal-confirm">
                    <i class="bi bi-arrow-repeat"></i>
                    Reroll Codes
                </button>

            </div>

        </form>

    </div>

</div>

<!-- Archive classroom popup -->

<div class="edit-classroom-modal-overlay"
     id="archiveClassroomModal"
     aria-hidden="true">

    <div class="edit-classroom-modal"
         role="dialog"
         aria-modal="true"
         aria-labelledby="archiveClassroomTitle">

        <div class="edit-classroom-modal-header">

            <div class="edit-classroom-modal-heading">
                <div class="edit-classroom-modal-icon danger">
                    <i class="bi bi-archive"></i>
                </div>

                <div>
                    <h3 id="archiveClassroomTitle">Archive classroom</h3>
                    <p>This action will change the classroom's status.</p>
                </div>
            </div>

            <button type="button"
                    class="edit-classroom-modal-close"
                    data-close-modal="archiveClassroomModal"
                    aria-label="Close">
                <i class="bi bi-x-lg"></i>
            </button>

        </div>

        <div class="edit-classroom-warning">
            <i class="bi bi-exclamation-triangle-fill"></i>

            <div>
                <strong>This is a serious action.</strong>
                Archiving this classroom will make it unavailable for normal classroom activities.
                Make sure you really want to proceed before continuing.
            </div>
        </div>

        <form method="post"
              action="${contextPath}/classrooms/archive"
              id="archiveClassroomForm">

            <input type="hidden"
                   name="id"
                   value="${classroom.classroomId}">

            <div class="edit-classroom-password-field">

                <label for="archivePassword">
                    Confirm your password
                </label>

                <input type="password"
                       name="password"
                       id="archivePassword"
                       placeholder="Enter your account password"
                       autocomplete="current-password"
                       required>

                <span class="edit-classroom-hint">
                    Your password is required to confirm this action.
                </span>

            </div>

            <div class="edit-classroom-modal-actions">

                <button type="button"
                        class="edit-classroom-modal-cancel"
                        data-close-modal="archiveClassroomModal">
                    Cancel
                </button>

                <button type="submit"
                        class="edit-classroom-modal-confirm">
                    <i class="bi bi-archive"></i>
                    Archive classroom
                </button>

            </div>

        </form>

    </div>

</div>

<script>
document.addEventListener("DOMContentLoaded", function () {

    /* Banner preview */

    const bannerInput = document.getElementById("bannerPart");
    const bannerPreview = document.getElementById("classroomBannerPreview");
    const bannerPlaceholder = document.getElementById("classroomBannerPlaceholder");
    const bannerFileName = document.getElementById("bannerFileName");
    const removeBannerButton = document.getElementById("removeClassroomBanner");
    const removeBannerInput = document.getElementById("removeBanner");

    let currentBannerUrl = null;

    function showBannerPlaceholder() {
        bannerPreview.removeAttribute("src");
        bannerPreview.style.display = "none";
        bannerPlaceholder.style.display = "flex";
    }

    function showBannerPreview(source) {
        bannerPreview.src = source;
        bannerPreview.style.display = "block";
        bannerPlaceholder.style.display = "none";
    }

    function releasePreviewUrl() {
        if (currentBannerUrl) {
            URL.revokeObjectURL(currentBannerUrl);
            currentBannerUrl = null;
        }
    }

    bannerInput.addEventListener("change", function () {

        const file = bannerInput.files[0];

        if (!file) {
            return;
        }

        if (!file.type.startsWith("image/")) {
            alert("Please select a valid image file.");

            bannerInput.value = "";
            return;
        }

        releasePreviewUrl();

        currentBannerUrl = URL.createObjectURL(file);

        showBannerPreview(currentBannerUrl);

        bannerFileName.textContent = file.name;

        // A newly selected image replaces the removal action.
        removeBannerInput.value = "false";
    });

    removeBannerButton.addEventListener("click", function () {

        // Clear the newly selected file, if any.
        bannerInput.value = "";

        // Release the temporary preview URL.
        releasePreviewUrl();

        // Remove the current banner from the preview.
        showBannerPlaceholder();

        bannerFileName.textContent = "Banner will be removed";

        // Tell the controller to remove the existing banner.
        removeBannerInput.value = "true";
    });

    /* Modal handling */

    const joiningCodesModal = document.getElementById("joiningCodesModal");
    const rerollPasswordModal = document.getElementById("rerollPasswordModal");
    const rerollPasswordInput = document.getElementById("rerollAccountPassword");

    function syncBodyScroll() {
        const anotherModalOpen =
            document.querySelector(".edit-classroom-modal-overlay.open");

        document.body.style.overflow = anotherModalOpen ? "hidden" : "";
    }

    function openModal(modalId) {
        const modal = document.getElementById(modalId);

        if (!modal) {
            return;
        }

        modal.classList.add("open");
        modal.setAttribute("aria-hidden", "false");
        syncBodyScroll();
    }

    function closeModal(modalId) {
        const modal = document.getElementById(modalId);

        if (!modal) {
            return;
        }

        modal.classList.remove("open");
        modal.setAttribute("aria-hidden", "true");
        syncBodyScroll();
    }

    function openCodesModal() {
        closeModal("rerollPasswordModal");
        openModal("joiningCodesModal");
    }

    function closeCodesModal() {
        closeModal("joiningCodesModal");
    }

    function openRerollModal() {
        closeCodesModal();
        openModal("rerollPasswordModal");

        if (rerollPasswordInput) {
            rerollPasswordInput.value = "";
            setTimeout(function () {
                rerollPasswordInput.focus();
            }, 30);
        }
    }

    function closeRerollModal(returnToCodes) {
        if (rerollPasswordInput) {
            rerollPasswordInput.value = "";
        }
        closeModal("rerollPasswordModal");

        if (returnToCodes) {
            openCodesModal();
        }
    }

    document.getElementById("openJoiningCodes").addEventListener("click", function () {
        openCodesModal();
    });

    document.getElementById("closeCodesModalBtn").addEventListener("click", function () {
        closeCodesModal();
    });

    document.getElementById("doneCodesModalBtn").addEventListener("click", function () {
        closeCodesModal();
    });

    document.getElementById("openRerollModalBtn").addEventListener("click", function () {
        openRerollModal();
    });

    document.getElementById("closeRerollModalBtn").addEventListener("click", function () {
        closeRerollModal(false);
    });

    document.getElementById("cancelRerollBtn").addEventListener("click", function () {
        closeRerollModal(true);
    });

    document.getElementById("openArchiveModal").addEventListener("click", function () {
        openModal("archiveClassroomModal");
    });

    document.querySelectorAll("[data-close-modal]").forEach(function (button) {
        button.addEventListener("click", function () {
            closeModal(button.dataset.closeModal);
        });
    });

    document.querySelectorAll(".edit-classroom-modal-overlay").forEach(function (overlay) {
        overlay.addEventListener("click", function (event) {
            if (event.target === overlay) {
                if (overlay.id === "rerollPasswordModal") {
                    closeRerollModal(false);
                } else {
                    closeModal(overlay.id);
                }
            }
        });
    });

    document.addEventListener("keydown", function (event) {
        if (event.key === "Escape") {
            if (rerollPasswordModal && rerollPasswordModal.classList.contains("open")) {
                closeRerollModal(true);
            } else if (joiningCodesModal && joiningCodesModal.classList.contains("open")) {
                closeCodesModal();
            } else {
                document.querySelectorAll(".edit-classroom-modal-overlay.open").forEach(function (modal) {
                    closeModal(modal.id);
                });
            }
        }
    });

    /* Copy joining codes */

    document.querySelectorAll("[data-copy-target]").forEach(function (button) {

        button.addEventListener("click", async function () {

            const target = document.getElementById(button.dataset.copyTarget);

            if (!target) {
                return;
            }

            const code = target.textContent.trim();

            if (!code) {
                return;
            }

            try {
                await navigator.clipboard.writeText(code);

                button.innerHTML = '<i class="bi bi-check-lg"></i>';

                setTimeout(function () {
                    button.innerHTML = '<i class="bi bi-copy"></i>';
                }, 1200);

            } catch (error) {
                window.prompt("Copy this joining code:", code);
            }

        });

    });

});
</script>