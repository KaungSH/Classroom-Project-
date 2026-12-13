<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<c:set var="contextPath" value="${pageContext.request.contextPath}" />

<style>
    .create-classroom-page {
        width: 100%;
        max-width: 1050px;
        margin: 0 auto;
        color: var(--text-main);
    }

    .create-classroom-heading {
        margin-bottom: 28px;
    }

    .create-classroom-heading h2 {
        margin: 0 0 8px;
        font-size: 1.65rem;
        font-weight: 750;
        letter-spacing: -0.04em;
        color: var(--text-main);
    }

    .create-classroom-heading p {
        margin: 0;
        color: var(--text-muted);
        font-size: 0.92rem;
    }

    .create-classroom-card {
        background: var(--surface);
        border: 1px solid var(--border);
        border-radius: 16px;
        padding: 28px;
        margin-bottom: 22px;
    }

    .create-classroom-section-heading {
        display: flex;
        align-items: center;
        gap: 12px;
        margin-bottom: 22px;
    }

    .create-classroom-section-icon {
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

    .create-classroom-section-heading h3 {
        margin: 0 0 3px;
        font-size: 1rem;
        font-weight: 700;
        color: var(--text-main);
    }

    .create-classroom-section-heading p {
        margin: 0;
        color: var(--text-muted);
        font-size: 0.82rem;
    }

    .create-classroom-field {
        margin-bottom: 21px;
    }

    .create-classroom-field:last-child {
        margin-bottom: 0;
    }

    .create-classroom-field label {
        display: block;
        margin-bottom: 8px;
        color: var(--text-main);
        font-size: 0.88rem;
        font-weight: 650;
    }

    .create-classroom-required {
        color: #dc6b6b;
    }

    .create-classroom-input,
    .create-classroom-select,
    .create-classroom-textarea {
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

    .create-classroom-input,
    .create-classroom-select {
        min-height: 44px;
    }

    .create-classroom-textarea {
        min-height: 125px;
        resize: vertical;
        line-height: 1.6;
    }

    .create-classroom-input::placeholder,
    .create-classroom-textarea::placeholder {
        color: var(--text-muted);
        opacity: 0.7;
    }

    .create-classroom-input:focus,
    .create-classroom-select:focus,
    .create-classroom-textarea:focus {
        border-color: var(--accent);
        box-shadow: 0 0 0 3px rgba(166, 227, 161, 0.15);
    }

    .create-classroom-field-error {
        display: block;
        margin-top: 6px;
        color: #dc6b6b;
        font-size: 0.8rem;
    }

    .create-classroom-hint {
        display: block;
        margin-top: 7px;
        color: var(--text-muted);
        font-size: 0.79rem;
        line-height: 1.5;
    }

    /* Banner */

    .create-classroom-banner-preview {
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

    .create-classroom-banner-preview img {
        display: none;
        width: 100%;
        height: 100%;
        object-fit: cover;
    }

    .create-classroom-banner-placeholder {
        display: flex;
        flex-direction: column;
        align-items: center;
        justify-content: center;
        gap: 9px;
        color: var(--text-muted);
        text-align: center;
        padding: 20px;
    }

    .create-classroom-banner-placeholder i {
        font-size: 2.2rem;
        opacity: 0.7;
    }

    .create-classroom-banner-placeholder strong {
        color: var(--text-main);
        font-size: 0.9rem;
        font-weight: 650;
    }

    .create-classroom-banner-placeholder span {
        font-size: 0.78rem;
    }

    .create-classroom-banner-controls {
        display: flex;
        flex-wrap: wrap;
        align-items: center;
        gap: 10px;
    }

    .create-classroom-file-input {
        display: none;
    }

    .create-classroom-upload-button,
    .create-classroom-remove-banner {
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

    .create-classroom-upload-button {
        border: 1px solid var(--border);
        background: var(--surface-soft);
        color: var(--text-main);
    }

    .create-classroom-upload-button:hover {
        border-color: var(--accent);
        background: rgba(166, 227, 161, 0.12);
    }

    .create-classroom-remove-banner {
        border: 1px solid rgba(220, 107, 107, 0.45);
        background: transparent;
        color: #dc6b6b;
    }

    .create-classroom-remove-banner:hover {
        border-color: #dc6b6b;
        background: rgba(220, 107, 107, 0.10);
    }

    .create-classroom-file-name {
        flex-basis: 100%;
        color: var(--text-muted);
        font-size: 0.8rem;
        overflow-wrap: anywhere;
    }

    /* Mark visibility */

    .create-classroom-visibility-options {
        display: grid;
        grid-template-columns: repeat(2, minmax(0, 1fr));
        gap: 12px;
    }

    .create-classroom-visibility-option {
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

    .create-classroom-visibility-option:hover {
        border-color: var(--accent);
    }

    .create-classroom-visibility-option:has(input:checked) {
        border-color: var(--accent);
        background: rgba(166, 227, 161, 0.10);
    }

    .create-classroom-visibility-option input {
        width: 16px;
        height: 16px;
        margin-top: 2px;
        flex-shrink: 0;
        accent-color: var(--accent);
        cursor: pointer;
    }

    .create-classroom-visibility-option strong {
        display: block;
        margin-bottom: 4px;
        color: var(--text-main);
        font-size: 0.85rem;
        font-weight: 700;
    }

    .create-classroom-visibility-option span {
        display: block;
        color: var(--text-muted);
        font-size: 0.77rem;
        line-height: 1.45;
    }

    /* Footer actions */

    .create-classroom-actions {
        display: flex;
        align-items: center;
        justify-content: flex-end;
        gap: 11px;
        margin-top: 26px;
        margin-bottom: 12px;
    }

    .create-classroom-cancel,
    .create-classroom-submit {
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

    .create-classroom-cancel {
        border: 1px solid var(--border);
        background: var(--surface);
        color: var(--text-main);
    }

    .create-classroom-cancel:hover {
        background: var(--surface-soft);
        color: var(--text-main);
    }

    .create-classroom-submit {
        border: 1px solid var(--accent);
        background: var(--accent);
        color: #20283a;
    }

    .create-classroom-submit:hover {
        opacity: 0.88;
    }

    @media (max-width: 650px) {
        .create-classroom-card {
            padding: 19px;
        }

        .create-classroom-visibility-options {
            grid-template-columns: 1fr;
        }

        .create-classroom-banner-preview {
            height: 165px;
        }

        .create-classroom-actions {
            flex-direction: column-reverse;
            align-items: stretch;
        }

        .create-classroom-cancel,
        .create-classroom-submit {
            width: 100%;
        }
    }
</style>

<div class="create-classroom-page">

    <div class="create-classroom-heading">
        <h2>Create a classroom</h2>
        <p>Set up a new classroom and invite teachers and students to join.</p>
    </div>

    <form:form
        modelAttribute="classroom"
        method="post"
        action="${contextPath}/classrooms/create"
        enctype="multipart/form-data">

        <!-- Classroom information -->

        <div class="create-classroom-card">

            <div class="create-classroom-section-heading">
                <div class="create-classroom-section-icon">
                    <i class="bi bi-mortarboard"></i>
                </div>

                <div>
                    <h3>Classroom information</h3>
                    <p>Give your classroom a name and describe what it is about.</p>
                </div>
            </div>

            <div class="create-classroom-field">
                <label for="classroomName">
                    Classroom name <span class="create-classroom-required">*</span>
                </label>

                <form:input
                    path="name"
                    id="classroomName"
                    cssClass="create-classroom-input"
                    placeholder="e.g. Introduction to Java Programming"
                    maxlength="45" />

                <form:errors
                    path="name"
                    cssClass="create-classroom-field-error" />

                <span class="create-classroom-hint">
                    Maximum 45 characters.
                </span>
            </div>

            <div class="create-classroom-field">
                <label for="classroomSubject">
                    Subject <span class="create-classroom-required">*</span>
                </label>

                <form:input
                    path="subject"
                    id="classroomSubject"
                    cssClass="create-classroom-input"
                    placeholder="e.g. Computer Science"
                    maxlength="45" />

                <form:errors
                    path="subject"
                    cssClass="create-classroom-field-error" />

                <span class="create-classroom-hint">
                    Specify the subject or field of study.
                </span>
            </div>

            <div class="create-classroom-field">
                <label for="classroomDescription">
                    Description
                    <span style="color: var(--text-muted); font-weight: 400;">
                        (Optional)
                    </span>
                </label>

                <form:textarea
                    path="description"
                    id="classroomDescription"
                    cssClass="create-classroom-textarea"
                    placeholder="Tell students and teachers what this classroom is about..." />

                <span class="create-classroom-hint">
                    You can provide course details, learning objectives, schedules, or other useful information.
                </span>
            </div>

        </div>

        <!-- Classroom banner -->

        <div class="create-classroom-card">

            <div class="create-classroom-section-heading">
                <div class="create-classroom-section-icon">
                    <i class="bi bi-image"></i>
                </div>

                <div>
                    <h3>Classroom banner</h3>
                    <p>Give your classroom its own visual identity.</p>
                </div>
            </div>

            <div class="create-classroom-banner-preview">

                <img id="classroomBannerPreview" alt="Classroom banner preview">

                <div
                    class="create-classroom-banner-placeholder"
                    id="classroomBannerPlaceholder">

                    <i class="bi bi-card-image"></i>

                    <strong>Your banner preview will appear here</strong>

                    <span>Choose an image to personalize your classroom.</span>

                </div>

            </div>

            <div class="create-classroom-banner-controls">

                <label
                    for="bannerPart"
                    class="create-classroom-upload-button">

                    <i class="bi bi-upload"></i>
                    Choose banner

                </label>

                <button
                    type="button"
                    id="removeClassroomBanner"
                    class="create-classroom-remove-banner">

                    <i class="bi bi-trash3"></i>
                    Remove banner

                </button>

                <input
                    type="file"
                    id="bannerPart"
                    name="bannerPart"
                    accept="image/*"
                    class="create-classroom-file-input">

                <span
                    class="create-classroom-file-name"
                    id="bannerFileName">

                    No image selected

                </span>

            </div>

            <span class="create-classroom-hint">
                Choose an image from your device. The banner is optional.
            </span>

        </div>

        <!-- Mark visibility -->

        <div class="create-classroom-card">

            <div class="create-classroom-section-heading">
                <div class="create-classroom-section-icon">
                    <i class="bi bi-bar-chart"></i>
                </div>

                <div>
                    <h3>Mark visibility</h3>
                    <p>Choose how students can view their marks in this classroom.</p>
                </div>
            </div>

            <div class="create-classroom-visibility-options">

                <label class="create-classroom-visibility-option">

                    <input
                        type="radio"
                        name="markVisibility"
                        value="ALLHIDDEN"
                        checked>

                    <div>
                        <strong>All hidden</strong>
                        <span>
                            Students cannot see individual marks or their overall total.
                        </span>
                    </div>

                </label>

                <label class="create-classroom-visibility-option">

                    <input
                        type="radio"
                        name="markVisibility"
                        value="ALLSHOWN">

                    <div>
                        <strong>All shown</strong>
                        <span>
                            Students can see individual marks and their overall total.
                        </span>
                    </div>

                </label>

                <label class="create-classroom-visibility-option">

                    <input
                        type="radio"
                        name="markVisibility"
                        value="TOTALHIDDEN">

                    <div>
                        <strong>Total hidden</strong>
                        <span>
                            Students can see individual marks, but not their overall total.
                        </span>
                    </div>

                </label>

                <label class="create-classroom-visibility-option">

                    <input
                        type="radio"
                        name="markVisibility"
                        value="TOTALSHOWN">

                    <div>
                        <strong>Total shown</strong>
                        <span>
                            Students can see their overall total, but not individual marks.
                        </span>
                    </div>

                </label>

            </div>

            <span class="create-classroom-hint">
                You can change this setting later.
            </span>

        </div>

        <!-- Actions -->

        <div class="create-classroom-actions">

            <a
                href="${contextPath}/home"
                class="create-classroom-cancel">

                Cancel

            </a>

            <button
                type="submit"
                class="create-classroom-submit">

                <i class="bi bi-plus-lg"></i>
                Create classroom

            </button>

        </div>

    </form:form>

</div>

<script>
document.addEventListener("DOMContentLoaded", function () {

    const bannerInput = document.getElementById("bannerPart");
    const bannerPreview = document.getElementById("classroomBannerPreview");
    const bannerPlaceholder = document.getElementById("classroomBannerPlaceholder");
    const bannerFileName = document.getElementById("bannerFileName");
    const removeBannerButton = document.getElementById("removeClassroomBanner");

    let currentBannerUrl = null;

    function clearBannerPreview() {

        if (currentBannerUrl) {
            URL.revokeObjectURL(currentBannerUrl);
            currentBannerUrl = null;
        }

        bannerPreview.removeAttribute("src");
        bannerPreview.style.display = "none";

        bannerPlaceholder.style.display = "flex";

        bannerInput.value = "";

        bannerFileName.textContent = "No image selected";
    }

    bannerInput.addEventListener("change", function () {

        const file = bannerInput.files[0];

        if (!file) {
            return;
        }

        if (!file.type.startsWith("image/")) {
            alert("Please select a valid image file.");
            clearBannerPreview();
            return;
        }

        if (currentBannerUrl) {
            URL.revokeObjectURL(currentBannerUrl);
        }

        currentBannerUrl = URL.createObjectURL(file);

        bannerPreview.src = currentBannerUrl;
        bannerPreview.style.display = "block";

        bannerPlaceholder.style.display = "none";

        bannerFileName.textContent = file.name;
    });

    removeBannerButton.addEventListener("click", function () {
        clearBannerPreview();
    });

});
</script>