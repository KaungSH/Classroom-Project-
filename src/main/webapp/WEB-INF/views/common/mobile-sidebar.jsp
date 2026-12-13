<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<div class="offcanvas offcanvas-start app-mobile-sidebar"
     tabindex="-1"
     id="mobileSidebar"
     aria-labelledby="mobileSidebarLabel">

    <div class="offcanvas-header">

        <h5 class="offcanvas-title fw-bold" id="mobileSidebarLabel">
            Аудитория
        </h5>

        <button type="button"
                class="btn-close"
                data-bs-dismiss="offcanvas"
                aria-label="Close">
        </button>

    </div>

    <div class="offcanvas-body">

        <ul class="nav flex-column gap-2">

            <li class="nav-item">
                <a class="nav-link active" href="${pageContext.request.contextPath}/home">
                    <i class="bi bi-house-door me-2"></i>
                    Home
                </a>
            </li>

            <li class="nav-item">
                <a class="nav-link" href="#">
                    <i class="bi bi-calendar3 me-2"></i>
                    Calendar
                </a>
            </li>

            <li class="nav-item">
                <a class="nav-link" href="#">
                    <i class="bi bi-check2-square me-2"></i>
                    To-do
                </a>
            </li>

            <li class="nav-item">
                <a class="nav-link" href="#">
                    <i class="bi bi-archive me-2"></i>
                    Archived classes
                </a>
            </li>

            <li class="nav-item">
                <a class="nav-link" href="#">
                    <i class="bi bi-gear me-2"></i>
                    Settings
                </a>
            </li>

        </ul>

    </div>
</div>