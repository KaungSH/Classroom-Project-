<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<style>
    .error-page {
        min-height: 70vh;
        display: flex;
        align-items: center;
        justify-content: center;
        padding: 40px 20px;
    }

    .error-container {
        width: 100%;
        max-width: 620px;
        text-align: center;
        padding: 50px 35px;
        border-radius: 20px;
        background: #293448;
        border: 1px solid rgba(255, 255, 255, 0.08);
        box-shadow: 0 18px 45px rgba(0, 0, 0, 0.18);
    }

    .error-icon {
        width: 88px;
        height: 88px;
        display: flex;
        align-items: center;
        justify-content: center;
        margin: 0 auto 25px;
        border-radius: 24px;
        background: rgba(255, 110, 110, 0.12);
        color: #ff8585;
        font-size: 42px;
    }

    .error-code {
        margin: 0;
        color: #A6E3A1;
        font-family: 'JetBrains Mono', monospace;
        font-size: 14px;
        font-weight: 600;
        letter-spacing: 4px;
        text-transform: uppercase;
    }

    .error-title {
        margin: 15px 0 12px;
        color: #f1f5f9;
        font-size: clamp(27px, 5vw, 36px);
        font-weight: 700;
        letter-spacing: -1px;
    }

    .error-description {
        max-width: 450px;
        margin: 0 auto;
        color: #aab7c7;
        font-size: 15px;
        line-height: 1.8;
    }

    .error-message {
        margin: 25px 0;
        padding: 14px 18px;
        border: 1px solid rgba(255, 133, 133, 0.18);
        border-radius: 10px;
        background: rgba(255, 133, 133, 0.07);
        color: #ffaaaa;
        font-size: 14px;
        line-height: 1.6;
        overflow-wrap: anywhere;
    }

    .error-actions {
        display: flex;
        justify-content: center;
        gap: 12px;
        margin-top: 30px;
        flex-wrap: wrap;
    }

    .error-home-btn {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        gap: 9px;
        padding: 12px 23px;
        border-radius: 10px;
        background: #A6E3A1;
        color: #17263d;
        font-size: 14px;
        font-weight: 700;
        text-decoration: none;
        transition: all 0.2s ease;
    }

    .error-home-btn:hover {
        background: #b9f0b4;
        color: #17263d;
        transform: translateY(-2px);
    }

    .error-back-btn {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        padding: 12px 23px;
        border: 1px solid rgba(255, 255, 255, 0.16);
        border-radius: 10px;
        color: #c5d0dd;
        font-size: 14px;
        font-weight: 600;
        text-decoration: none;
        transition: all 0.2s ease;
    }

    .error-back-btn:hover {
        border-color: #A6E3A1;
        color: #A6E3A1;
    }

    .error-footer {
        margin-top: 35px;
        color: #718096;
        font-family: 'JetBrains Mono', monospace;
        font-size: 11px;
        letter-spacing: 1px;
    }

    @media (max-width: 576px) {
        .error-container {
            padding: 40px 22px;
        }

        .error-actions {
            flex-direction: column;
        }

        .error-home-btn,
        .error-back-btn {
            width: 100%;
        }
    }
</style>

<div class="error-page">
    <div class="error-container">

        <div class="error-icon">
            <i class="bi bi-shield-lock-fill"></i>
        </div>

        <p class="error-code">ERROR 403</p>

        <h1 class="error-title">Access Forbidden</h1>

        <p class="error-description">
            Sorry, you don't have permission to access this resource.
            It may require a different account role or additional privileges.
        </p>

        <c:if test="${not empty errorMessage}">
            <div class="error-message">
                <c:out value="${errorMessage}" />
            </div>
        </c:if>

        <div class="error-actions">
            <a href="${pageContext.request.contextPath}/home"
               class="error-home-btn">
                <i class="bi bi-house-door-fill"></i>
                Back to Home
            </a>

            <a href="javascript:history.back()"
               class="error-back-btn">
                Go Back
            </a>
        </div>

        <div class="error-footer">
            АУДИТОРИЯ &bull; ACCESS CONTROL
        </div>

    </div>
</div>