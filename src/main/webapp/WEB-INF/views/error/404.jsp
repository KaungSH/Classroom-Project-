<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:set var="contextPath" value="${pageContext.request.contextPath}" />

<style>
    .error-page {
        min-height: 65vh;
        display: flex;
        align-items: center;
        justify-content: center;
        padding: 35px 20px;
        color: var(--text-main);
    }

    .error-container {
        width: 100%;
        max-width: 540px;
        text-align: center;
    }

    .error-illustration {
        position: relative;
        width: 180px;
        height: 150px;
        margin: 0 auto 25px;
        display: flex;
        align-items: center;
        justify-content: center;
    }

    .error-number {
        font-size: 6.5rem;
        font-weight: 850;
        letter-spacing: -0.1em;
        line-height: 1;
        color: var(--accent);
        opacity: 0.9;
    }

    .error-decoration {
        position: absolute;
        width: 13px;
        height: 13px;
        border-radius: 50%;
        background: var(--accent);
        opacity: 0.65;
    }

    .error-decoration.one {
        top: 12px;
        right: 10px;
    }

    .error-decoration.two {
        bottom: 18px;
        left: 3px;
        width: 9px;
        height: 9px;
    }

    .error-decoration.three {
        top: 35px;
        left: 10px;
        width: 7px;
        height: 7px;
    }

    .error-code {
        display: inline-flex;
        align-items: center;
        gap: 7px;
        padding: 6px 12px;
        margin-bottom: 15px;
        border: 1px solid rgba(220, 107, 107, 0.3);
        border-radius: 30px;
        background: rgba(220, 107, 107, 0.08);
        color: #dc7777;
        font-size: 0.76rem;
        font-weight: 750;
        letter-spacing: 0.08em;
        text-transform: uppercase;
    }

    .error-container h1 {
        margin: 0 0 12px;
        color: var(--text-main);
        font-size: 1.75rem;
        font-weight: 800;
        letter-spacing: -0.045em;
    }

    .error-description {
        margin: 0 auto 18px;
        max-width: 420px;
        color: var(--text-muted);
        font-size: 0.92rem;
        line-height: 1.7;
    }

    .error-message {
        display: inline-block;
        max-width: 100%;
        margin-bottom: 25px;
        padding: 11px 16px;
        border: 1px solid var(--border);
        border-radius: 9px;
        background: var(--surface-soft);
        color: var(--text-muted);
        font-size: 0.85rem;
        overflow-wrap: anywhere;
    }

    .error-home-button {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        gap: 9px;
        min-height: 44px;
        padding: 11px 20px;
        border: 1px solid var(--accent);
        border-radius: 9px;
        background: var(--accent);
        color: #20283a;
        font-family: inherit;
        font-size: 0.88rem;
        font-weight: 750;
        text-decoration: none;
        transition: opacity 0.2s, transform 0.2s;
    }

    .error-home-button:hover {
        color: #20283a;
        opacity: 0.88;
        transform: translateY(-2px);
    }

    .error-secondary-text {
        margin-top: 24px;
        color: var(--text-muted);
        font-size: 0.79rem;
    }

    @media (max-width: 500px) {
        .error-number {
            font-size: 5.5rem;
        }

        .error-container h1 {
            font-size: 1.45rem;
        }
    }
</style>

<div class="error-page">

    <div class="error-container">

        <div class="error-illustration">

            <span class="error-decoration one"></span>
            <span class="error-decoration two"></span>
            <span class="error-decoration three"></span>

            <div class="error-number">404</div>

        </div>

        <div class="error-code">
            <i class="bi bi-exclamation-circle"></i>
            Page not found
        </div>

        <h1>We couldn't find that.</h1>

        <p class="error-description">
            The resource you're looking for doesn't exist, may have been
            removed, or might no longer be available.
        </p>

        <c:if test="${not empty errorMessage}">
            <div class="error-message">
                <i class="bi bi-info-circle me-1"></i>
                <c:out value="${errorMessage}" />
            </div>
        </c:if>

        <div>
            <a href="${contextPath}/home" class="error-home-button">
                <i class="bi bi-house-door"></i>
                Back to home
            </a>
        </div>

        <p class="error-secondary-text">
            Аудитория · Your classroom, all in one place.
        </p>

    </div>

</div>