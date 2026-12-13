<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<link rel="icon" type="image/x-icon" href="${pageContext.request.contextPath}/favicon.ico?v=1" />

<c:if test="${not empty settings.profileImgPath}">
    <c:url var="profileImageUrl" value="/uploaded_images/${settings.profileImgPath}" />
</c:if>

<c:if test="${not empty settings.backgroundPath}">
    <c:url var="backgroundImageUrl" value="/uploaded_images/${settings.backgroundPath}" />
</c:if>

<div class="settings-page">

    <div class="settings-page-header">
        <div>
            <h1 class="settings-page-title">Settings</h1>
            <p class="settings-page-subtitle">
                Manage your profile and personalize your Аудитория experience.
            </p>
        </div>
    </div>

    <form:form
        modelAttribute="settings"
        method="post"
        action="${pageContext.request.contextPath}/users/settings"
        enctype="multipart/form-data"
        cssClass="settings-form">

        <form:hidden path="userId" />
        <form:hidden path="profileImgPath" />
        <form:hidden path="backgroundPath" />

        <input type="hidden"
               id="removeBackground"
               name="removeBackground"
               value="false"
               disabled>

        <!-- Profile settings -->
        <section class="settings-card">

            <div class="settings-card-header">
                <div class="settings-section-icon">
                    <i class="bi bi-person-circle"></i>
                </div>

                <div>
                    <h2 class="settings-card-title">Profile</h2>
                    <p class="settings-card-description">
                        Customize how other people see you in your classrooms.
                    </p>
                </div>
            </div>

            <div class="settings-card-body">

                <div class="settings-profile-section">

                    <div class="settings-avatar-wrapper">
                        <c:choose>
                            <c:when test="${not empty profileImageUrl}">
                                <img
                                    id="profileImagePreview"
                                    src="<c:out value='${profileImageUrl}'/>"
                                    class="settings-profile-image"
                                    alt="Profile picture">
                            </c:when>

                            <c:otherwise>
                                <div id="profileImageFallback" class="settings-profile-fallback">
                                    <c:out value="${fn:toUpperCase(fn:substring(settings.username, 0, 1))}" />
                                </div>

                                <img
                                    id="profileImagePreview"
                                    src=""
                                    class="settings-profile-image"
                                    alt="Profile picture"
                                    style="display: none;">
                            </c:otherwise>
                        </c:choose>
                    </div>

                    <div class="settings-profile-upload">
                        <h3 class="settings-field-heading">Profile picture</h3>
                        <p class="settings-help-text">
                            Choose a picture that represents you. JPG, PNG, or other image formats are accepted.
                        </p>

                        <label for="coverImgPart" class="settings-upload-button">
                            <i class="bi bi-upload"></i>
                            Choose image
                        </label>

                        <input
                            type="file"
                            id="coverImgPart"
                            name="coverImgPart"
                            accept="image/*"
                            class="settings-file-input">

                        <span id="profileFileName" class="settings-file-name">
                            No new image selected
                        </span>
                    </div>

                </div>

                <div class="settings-divider"></div>

                <div class="settings-field">
                    <label for="username" class="settings-label">Username</label>

                    <form:input
                        path="username"
                        id="username"
                        cssClass="settings-input"
                        maxlength="50"
                        placeholder="Enter your username" />

                    <form:errors path="username" cssClass="settings-error" />

                    <p class="settings-help-text">
                        Your username can be up to 50 characters long.
                    </p>
                </div>

                <div class="settings-divider"></div>

                <div class="settings-security-row">
                    <div>
                        <h3 class="settings-field-heading">Password</h3>
                        <p class="settings-help-text">
                            Update your account password to keep your profile secure.
                        </p>
                    </div>

                    <a href="${pageContext.request.contextPath}/password/old"
                       class="settings-secondary-button">
                        <i class="bi bi-key"></i>
                        Change password
                    </a>
                </div>

            </div>
        </section>

        <!-- Appearance settings -->
        <section class="settings-card">

            <div class="settings-card-header">
                <div class="settings-section-icon">
                    <i class="bi bi-palette"></i>
                </div>

                <div>
                    <h2 class="settings-card-title">Appearance</h2>
                    <p class="settings-card-description">
                        Choose how Аудитория looks when you use it.
                    </p>
                </div>
            </div>

            <div class="settings-card-body">

                <div class="settings-option-row">
                    <div class="settings-option-info">
                        <div class="settings-option-title">
                            <i class="bi bi-sun"></i>
                            Light mode
                        </div>

                        <p class="settings-help-text">
                            Use a brighter interface with light backgrounds and surfaces.
                        </p>
                    </div>

                    <label class="settings-switch" for="isLightmode">
                        <input
                            type="checkbox"
                            id="isLightmode"
                            name="isLightmode"
                            value="true"
                            <c:if test="${settings.isLightmode}">checked="checked"</c:if>>

                        <span class="settings-switch-slider"></span>
                    </label>

                    <input type="hidden" name="_isLightmode" value="on">
                </div>

                <div class="settings-theme-preview">

                    <button
                        type="button"
                        class="settings-theme-option"
                        data-theme-choice="light"
                        aria-label="Select light mode">

                        <div class="theme-preview-light">
                            <div class="theme-preview-sidebar"></div>
                            <div class="theme-preview-content">
                                <div></div>
                                <div></div>
                            </div>
                        </div>

                        <span>Light</span>
                    </button>

                    <button
                        type="button"
                        class="settings-theme-option"
                        data-theme-choice="dark"
                        aria-label="Select dark mode">

                        <div class="theme-preview-dark">
                            <div class="theme-preview-sidebar"></div>
                            <div class="theme-preview-content">
                                <div></div>
                                <div></div>
                            </div>
                        </div>

                        <span>Dark</span>
                    </button>

                </div>

                <p class="settings-help-text settings-theme-note">
                    Your preference will be applied after saving your settings.
                </p>

            </div>
        </section>

        <!-- Background settings -->
        <section class="settings-card">

            <div class="settings-card-header">
                <div class="settings-section-icon">
                    <i class="bi bi-image"></i>
                </div>

                <div>
                    <h2 class="settings-card-title">Background</h2>
                    <p class="settings-card-description">
                        Give your workspace a personal touch with a custom background.
                    </p>
                </div>
            </div>

            <div class="settings-card-body">

                <div class="settings-background-preview-wrapper">

                    <c:choose>
                        <c:when test="${not empty backgroundImageUrl}">
                            <img
                                id="backgroundImagePreview"
                                src="<c:out value='${backgroundImageUrl}'/>"
                                class="settings-background-preview"
                                alt="Current background">
                        </c:when>

                        <c:otherwise>
                            <div id="backgroundImagePlaceholder" class="settings-background-placeholder">
                                <i class="bi bi-image"></i>
                                <span>No custom background selected</span>
                            </div>

                            <img
                                id="backgroundImagePreview"
                                src=""
                                class="settings-background-preview"
                                alt="Background preview"
                                style="display: none;">
                        </c:otherwise>
                    </c:choose>

                </div>

                <div class="settings-background-upload-controls">

                    <div class="settings-background-buttons">

                        <label for="backgroundPart" class="settings-upload-button">
                            <i class="bi bi-upload"></i>
                            Choose background
                        </label>

                        <button type="button"
                                id="removeBackgroundBtn"
                                class="settings-remove-background-button">
                            <i class="bi bi-trash3"></i>
                            Remove background
                        </button>

                    </div>

                    <input
                        type="file"
                        id="backgroundPart"
                        name="backgroundPart"
                        accept="image/*"
                        class="settings-file-input">

                    <span id="backgroundFileName" class="settings-file-name">
                        No new image selected
                    </span>

                </div>

            </div>
        </section>

        <!-- Bottom actions -->
        <div class="settings-actions">

            <!-- Logout: left side -->
            <a href="${pageContext.request.contextPath}/logout"
               class="settings-logout-button">
                <i class="bi bi-box-arrow-right"></i>
                Log out
            </a>

            <!-- Cancel and Save: right side -->
            <div class="settings-action-right">

                <a href="${pageContext.request.contextPath}/home"
                   class="settings-cancel-button">
                    Cancel
                </a>

                <button type="submit" class="settings-save-button">
                    <i class="bi bi-check2"></i>
                    Save changes
                </button>

            </div>

        </div>

    </form:form>
</div>

<style>
    .settings-page {
        width: 100%;
        max-width: 1000px;
        margin: 0 auto;
    }

    .settings-page-header {
        margin-bottom: 28px;
    }

    .settings-page-title {
        margin: 0;
        color: var(--text-main);
        font-size: 1.8rem;
        font-weight: 750;
        letter-spacing: -0.04em;
    }

    .settings-page-subtitle {
        margin: 7px 0 0;
        color: var(--text-muted);
        font-size: 0.94rem;
    }

    .settings-form {
        display: flex;
        flex-direction: column;
        gap: 22px;
    }

    .settings-card {
        overflow: hidden;
        border: 1px solid var(--border);
        border-radius: 16px;
        background: var(--surface);
    }

    .settings-card-header {
        display: flex;
        align-items: center;
        gap: 14px;
        padding: 22px 24px;
        border-bottom: 1px solid var(--border);
    }

    .settings-section-icon {
        display: flex;
        flex-shrink: 0;
        align-items: center;
        justify-content: center;
        width: 42px;
        height: 42px;
        border-radius: 12px;
        background: var(--surface-soft);
        color: var(--accent);
        font-size: 1.2rem;
    }

    .settings-card-title {
        margin: 0;
        color: var(--text-main);
        font-size: 1.05rem;
        font-weight: 700;
    }

    .settings-card-description {
        margin: 4px 0 0;
        color: var(--text-muted);
        font-size: 0.84rem;
    }

    .settings-card-body {
        padding: 24px;
    }

    .settings-profile-section {
        display: flex;
        align-items: center;
        gap: 24px;
    }

    .settings-avatar-wrapper {
        display: flex;
        flex-shrink: 0;
        align-items: center;
        justify-content: center;
        width: 92px;
        height: 92px;
        overflow: hidden;
        border: 1px solid var(--border);
        border-radius: 50%;
        background: var(--surface-soft);
    }

    .settings-profile-image {
        width: 100%;
        height: 100%;
        object-fit: cover;
    }

    .settings-profile-fallback {
        display: flex;
        align-items: center;
        justify-content: center;
        width: 100%;
        height: 100%;
        color: var(--text-main);
        font-size: 2rem;
        font-weight: 700;
    }

    .settings-profile-upload {
        min-width: 0;
    }

    .settings-field-heading {
        margin: 0;
        color: var(--text-main);
        font-size: 0.94rem;
        font-weight: 650;
    }

    .settings-help-text {
        margin: 6px 0 0;
        color: var(--text-muted);
        font-size: 0.82rem;
        line-height: 1.55;
    }

    .settings-upload-button,
    .settings-secondary-button {
        display: inline-flex;
        align-items: center;
        gap: 8px;
        padding: 9px 14px;
        border: 1px solid var(--border);
        border-radius: 9px;
        background: var(--surface-soft);
        color: var(--text-main);
        font-family: inherit;
        font-size: 0.84rem;
        font-weight: 600;
        text-decoration: none;
        white-space: nowrap;
        flex-shrink: 0;
        cursor: pointer;
        transition: background 0.2s, border-color 0.2s, color 0.2s;
    }

    .settings-upload-button {
        margin-top: 12px;
    }

    .settings-upload-button:hover,
    .settings-secondary-button:hover {
        border-color: var(--accent);
        background: var(--surface);
        color: var(--text-main);
    }

    .settings-file-input {
        display: none;
    }

    .settings-file-name {
        display: block;
        margin-top: 7px;
        color: var(--text-muted);
        font-size: 0.76rem;
        overflow-wrap: anywhere;
    }

    .settings-divider {
        height: 1px;
        margin: 24px 0;
        background: var(--border);
    }

    .settings-field {
        max-width: 520px;
    }

    .settings-security-row {
        display: flex;
        align-items: center;
        justify-content: space-between;
        gap: 20px;
    }

    .settings-label {
        display: block;
        margin-bottom: 8px;
        color: var(--text-main);
        font-size: 0.88rem;
        font-weight: 650;
    }

    .settings-input {
        display: block;
        width: 100%;
        padding: 11px 13px;
        border: 1px solid var(--border);
        border-radius: 9px;
        outline: none;
        background: var(--page-bg);
        color: var(--text-main);
        font-family: inherit;
        font-size: 0.9rem;
        transition: border-color 0.2s, box-shadow 0.2s;
    }

    .settings-input:focus {
        border-color: var(--accent);
        box-shadow: 0 0 0 3px rgba(166, 227, 161, 0.16);
    }

    .settings-error {
        display: block;
        margin-top: 6px;
        color: #dc6b6b;
        font-size: 0.8rem;
    }

    .settings-option-row {
        display: flex;
        align-items: center;
        justify-content: space-between;
        gap: 20px;
    }

    .settings-option-title {
        display: flex;
        align-items: center;
        gap: 9px;
        color: var(--text-main);
        font-size: 0.92rem;
        font-weight: 650;
    }

    .settings-option-title i {
        color: var(--accent);
        font-size: 1.05rem;
    }

    .settings-switch {
        position: relative;
        display: inline-block;
        flex-shrink: 0;
        width: 48px;
        height: 27px;
        cursor: pointer;
    }

    .settings-switch input {
        position: absolute;
        width: 100%;
        height: 100%;
        margin: 0;
        opacity: 0;
        cursor: pointer;
        z-index: 2;
    }

    .settings-switch-slider {
        position: absolute;
        inset: 0;
        border-radius: 30px;
        background: var(--border);
        transition: 0.2s;
        pointer-events: none;
    }

    .settings-switch-slider::before {
        position: absolute;
        bottom: 4px;
        left: 4px;
        width: 19px;
        height: 19px;
        border-radius: 50%;
        background: #fff;
        content: "";
        transition: 0.2s;
    }

    .settings-switch input:checked + .settings-switch-slider {
        background: var(--accent);
    }

    .settings-switch input:checked + .settings-switch-slider::before {
        transform: translateX(21px);
    }

    .settings-switch input:focus-visible + .settings-switch-slider {
        outline: 3px solid rgba(166, 227, 161, 0.35);
        outline-offset: 3px;
    }

    .settings-theme-preview {
        display: flex;
        flex-wrap: wrap;
        gap: 16px;
        margin-top: 22px;
    }

    .settings-theme-option {
        width: 145px;
        padding: 8px;
        border: 1px solid var(--border);
        border-radius: 11px;
        background: transparent;
        color: var(--text-muted);
        font-family: inherit;
        font-size: 0.78rem;
        font-weight: 600;
        text-align: center;
        cursor: pointer;
        transition: border-color 0.2s, box-shadow 0.2s;
    }

    .settings-theme-option:hover {
        border-color: var(--accent);
    }

    .settings-theme-option.selected {
        border-color: var(--accent);
        color: var(--text-main);
        box-shadow: 0 0 0 2px rgba(166, 227, 161, 0.12);
    }

    .theme-preview-light,
    .theme-preview-dark {
        display: flex;
        height: 72px;
        gap: 5px;
        padding: 7px;
        margin-bottom: 7px;
        overflow: hidden;
        border-radius: 6px;
    }

    .theme-preview-light {
        background: #f3f5f8;
    }

    .theme-preview-dark {
        background: #171c28;
    }

    .theme-preview-sidebar {
        width: 27%;
        border-radius: 3px;
    }

    .theme-preview-light .theme-preview-sidebar {
        background: #dfe4eb;
    }

    .theme-preview-dark .theme-preview-sidebar {
        background: #252d3d;
    }

    .theme-preview-content {
        display: flex;
        flex: 1;
        flex-direction: column;
        gap: 5px;
        padding: 4px;
    }

    .theme-preview-content div {
        height: 20px;
        border-radius: 3px;
    }

    .theme-preview-light .theme-preview-content div {
        background: #fff;
    }

    .theme-preview-dark .theme-preview-content div {
        background: #30394b;
    }

    .settings-theme-note {
        margin-top: 12px;
    }

    .settings-background-preview-wrapper {
        width: 100%;
        height: 190px;
        overflow: hidden;
        border: 1px solid var(--border);
        border-radius: 12px;
        background: var(--surface-soft);
    }

    .settings-background-preview {
        width: 100%;
        height: 100%;
        object-fit: cover;
    }

    .settings-background-placeholder {
        display: flex;
        flex-direction: column;
        align-items: center;
        justify-content: center;
        width: 100%;
        height: 100%;
        gap: 9px;
        color: var(--text-muted);
        font-size: 0.85rem;
    }

    .settings-background-placeholder i {
        font-size: 2rem;
    }

    .settings-background-upload {
        display: flex;
        align-items: center;
        justify-content: space-between;
        flex-wrap: wrap;
        gap: 18px;
        margin-top: 18px;
    }

    .settings-background-upload-controls {
        min-width: 0;
    }

    .settings-background-buttons {
        display: flex;
        flex-wrap: wrap;
        align-items: center;
        gap: 10px;
    }

    .settings-background-buttons .settings-upload-button {
        margin-top: 12px;
    }

    .settings-remove-background-button {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        gap: 8px;
        margin-top: 12px;
        padding: 9px 14px;
        border: 1px solid rgba(220, 107, 107, 0.45);
        border-radius: 9px;
        background: transparent;
        color: #dc6b6b;
        font-family: inherit;
        font-size: 0.84rem;
        font-weight: 600;
        cursor: pointer;
        transition: background 0.2s, border-color 0.2s;
    }

    .settings-remove-background-button:hover {
        border-color: #dc6b6b;
        background: rgba(220, 107, 107, 0.10);
    }

    /* Bottom action buttons */
    .settings-actions {
        display: flex;
        align-items: center;
        justify-content: space-between;
        gap: 16px;
        padding: 4px 0 20px;
    }

    .settings-action-right {
        display: flex;
        align-items: center;
        justify-content: flex-end;
        gap: 12px;
    }

    .settings-logout-button,
    .settings-cancel-button,
    .settings-save-button {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        gap: 8px;
        min-height: 42px;
        padding: 10px 18px;
        border-radius: 9px;
        font-family: inherit;
        font-size: 0.86rem;
        font-weight: 650;
        text-decoration: none;
        cursor: pointer;
        transition: 0.2s;
    }

    .settings-logout-button {
        border: 1px solid rgba(220, 107, 107, 0.45);
        background: transparent;
        color: #dc6b6b;
    }

    .settings-logout-button:hover {
        border-color: #dc6b6b;
        background: rgba(220, 107, 107, 0.10);
        color: #dc6b6b;
    }

    .settings-cancel-button {
        border: 1px solid var(--border);
        background: var(--surface);
        color: var(--text-main);
    }

    .settings-cancel-button:hover {
        background: var(--surface-soft);
        color: var(--text-main);
    }

    .settings-save-button {
        border: 1px solid var(--accent);
        background: var(--accent);
        color: #20283a;
    }

    .settings-save-button:hover {
        filter: brightness(0.95);
    }

    @media (max-width: 600px) {
        .settings-page-title {
            font-size: 1.55rem;
        }

        .settings-card-header,
        .settings-card-body {
            padding: 18px;
        }

        .settings-profile-section {
            align-items: flex-start;
            gap: 16px;
        }

        .settings-security-row {
            flex-direction: column;
            align-items: flex-start;
        }

        .settings-avatar-wrapper {
            width: 72px;
            height: 72px;
        }

        .settings-background-preview-wrapper {
            height: 145px;
        }

        .settings-actions {
            align-items: stretch;
            flex-direction: column;
        }

        .settings-logout-button {
            width: 100%;
        }

        .settings-action-right {
            width: 100%;
        }

        .settings-cancel-button,
        .settings-save-button {
            flex: 1;
        }
    }

    @media (max-width: 380px) {
        .settings-profile-section {
            flex-direction: column;
        }
    }
</style>

<script>
    document.addEventListener("DOMContentLoaded", function () {

        const removeBackgroundBtn = document.getElementById("removeBackgroundBtn");
        const removeBackgroundInput = document.getElementById("removeBackground");

        const profileInput = document.getElementById("coverImgPart");
        const profilePreview = document.getElementById("profileImagePreview");
        const profileFallback = document.getElementById("profileImageFallback");
        const profileFileName = document.getElementById("profileFileName");

        const backgroundInput = document.getElementById("backgroundPart");
        const backgroundPreview = document.getElementById("backgroundImagePreview");
        const backgroundPlaceholder = document.getElementById("backgroundImagePlaceholder");
        const backgroundFileName = document.getElementById("backgroundFileName");

        const lightModeCheckbox = document.getElementById("isLightmode");
        const themeOptions = document.querySelectorAll("[data-theme-choice]");

        function updateThemeSelection() {
            const selectedTheme = lightModeCheckbox.checked ? "light" : "dark";

            themeOptions.forEach(function (option) {
                const isSelected = option.dataset.themeChoice === selectedTheme;

                option.classList.toggle("selected", isSelected);
                option.setAttribute("aria-pressed", isSelected ? "true" : "false");
            });
        }

        function updateBackgroundRemovalState(shouldRemove) {
            if (!removeBackgroundInput) {
                return;
            }

            if (shouldRemove === null) {
                removeBackgroundInput.disabled = true;
                return;
            }

            removeBackgroundInput.disabled = false;
            removeBackgroundInput.value = shouldRemove ? "true" : "false";
        }

        // Initialize based on whether a background preview currently exists.
        const hasInitialBackground =
            backgroundPreview &&
            backgroundPreview.style.display !== "none" &&
            backgroundPreview.getAttribute("src") !== "";

        updateBackgroundRemovalState(hasInitialBackground ? false : null);

        if (removeBackgroundBtn) {
            removeBackgroundBtn.addEventListener("click", function () {

                // Hide the current preview.
                if (backgroundPreview) {
                    backgroundPreview.style.display = "none";
                    backgroundPreview.removeAttribute("src");
                }

                // Show the placeholder.
                if (backgroundPlaceholder) {
                    backgroundPlaceholder.style.display = "flex";
                }

                // Clear any newly selected background file.
                if (backgroundInput) {
                    backgroundInput.value = "";
                }

                // Reset the filename.
                if (backgroundFileName) {
                    backgroundFileName.textContent = "No new image selected";
                }

                // Explicitly request background removal.
                updateBackgroundRemovalState(true);
            });
        }

        if (lightModeCheckbox) {
            lightModeCheckbox.addEventListener("change", updateThemeSelection);

            themeOptions.forEach(function (option) {
                option.addEventListener("click", function () {
                    lightModeCheckbox.checked = option.dataset.themeChoice === "light";
                    lightModeCheckbox.dispatchEvent(new Event("change"));
                });
            });

            updateThemeSelection();
        }

        if (profileInput) {
            profileInput.addEventListener("change", function () {
                const file = this.files[0];

                if (!file) {
                    profileFileName.textContent = "No new image selected";
                    return;
                }

                profileFileName.textContent = file.name;

                if (file.type.startsWith("image/")) {
                    const reader = new FileReader();

                    reader.onload = function (event) {
                        profilePreview.src = event.target.result;
                        profilePreview.style.display = "block";

                        if (profileFallback) {
                            profileFallback.style.display = "none";
                        }
                    };

                    reader.readAsDataURL(file);
                }
            });
        }

        if (backgroundInput) {
            backgroundInput.addEventListener("change", function () {
                const file = this.files[0];

                if (!file) {
                    backgroundFileName.textContent = "No new image selected";
                    return;
                }

                backgroundFileName.textContent = file.name;
                updateBackgroundRemovalState(false);

                if (file.type.startsWith("image/")) {
                    const reader = new FileReader();

                    reader.onload = function (event) {
                        backgroundPreview.src = event.target.result;
                        backgroundPreview.style.display = "block";

                        if (backgroundPlaceholder) {
                            backgroundPlaceholder.style.display = "none";
                        }
                    };

                    reader.readAsDataURL(file);
                }
            });
        }

    });
</script>