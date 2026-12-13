<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:set var="contextPath" value="${pageContext.request.contextPath}" />

<div class="assignment-calendar">

    <!-- Header -->
    <div class="calendar-header">
        <div>
            <h2>Assignment Calendar</h2>
            <p>Keep track of your assignments and upcoming deadlines.</p>
        </div>

        <div class="calendar-header-icon">
            <i class="bi bi-calendar-week"></i>
        </div>
    </div>

    <!-- Calendar navigation -->
    <div class="calendar-toolbar">
        <div class="calendar-navigation">
            <button type="button" class="calendar-nav-button" id="previousWeek"
                    aria-label="Previous week">
                <i class="bi bi-chevron-left"></i>
            </button>

            <button type="button" class="calendar-nav-button" id="nextWeek"
                    aria-label="Next week">
                <i class="bi bi-chevron-right"></i>
            </button>

            <button type="button" class="calendar-today-button" id="todayButton">
                Today
            </button>
        </div>

        <h3 id="calendarWeekTitle"></h3>
    </div>

    <!-- Legend -->
    <div class="calendar-legend">
        <div class="calendar-legend-item">
            <span class="legend-dot student-dot"></span>
            <span>Student assignments</span>
        </div>

        <div class="calendar-legend-item">
            <span class="legend-dot teacher-dot"></span>
            <span>Teaching assignments</span>
        </div>
    </div>

    <!-- Seven-day calendar -->
    <div class="calendar-week">
        <div class="calendar-week-header">
            <div class="calendar-time-column">DAY</div>
            <div class="calendar-events-column">ASSIGNMENTS</div>
        </div>

        <div id="calendarDays"></div>
    </div>

    <!-- Unscheduled assignments -->
    <section class="calendar-unscheduled-section" id="unscheduledSection"
             style="display: none;">

        <div class="calendar-unscheduled-header">
            <div>
                <h3>No Due Date</h3>
                <p>Assignments that do not have a scheduled deadline.</p>
            </div>

            <span class="unscheduled-icon">
                <i class="bi bi-calendar-minus"></i>
            </span>
        </div>

        <div id="unscheduledAssignments" class="calendar-unscheduled-list"></div>
    </section>

    <!-- Empty state -->
    <div class="calendar-empty-main" id="calendarEmptyMain"
         style="display: none;">
        <i class="bi bi-calendar-check"></i>
        <h3>No assignments yet</h3>
        <p>There are currently no assignments associated with your classrooms.</p>
    </div>

</div>

<!-- Student assignments -->
<div id="studentAssignmentData" style="display: none;">
    <c:forEach var="assignment" items="${assignmentsStudent}">
        <div class="calendar-assignment-data"
             data-id="<c:out value='${assignment.assignmentId}'/>"
             data-title="<c:out value='${assignment.title}'/>"
             data-date="<c:out value='${assignment.dueDate}'/>"
             data-type="student">
        </div>
    </c:forEach>
</div>

<!-- Teacher assignments -->
<div id="teacherAssignmentData" style="display: none;">
    <c:forEach var="assignment" items="${assignmentsTeacher}">
        <div class="calendar-assignment-data"
             data-id="<c:out value='${assignment.assignmentId}'/>"
             data-title="<c:out value='${assignment.title}'/>"
             data-date="<c:out value='${assignment.dueDate}'/>"
             data-type="teacher">
        </div>
    </c:forEach>
</div>

<style>
.assignment-calendar {
    width: 100%;
    max-width: 1100px;
    margin: 0 auto;
    padding: 24px 20px 50px;
    color: var(--text-primary, #252b36);
}

/* Header */

.calendar-header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 16px;
    margin-bottom: 27px;
}

.calendar-header h2 {
    margin: 0;
    color: var(--text-primary, #252b36);
    font-size: 28px;
    font-weight: 750;
}

.calendar-header p {
    margin: 7px 0 0;
    color: var(--text-secondary, #667085);
    font-size: 14px;
}

.calendar-header-icon {
    width: 48px;
    height: 48px;
    display: flex;
    align-items: center;
    justify-content: center;
    border: 1px solid var(--border, #dce8dc);
    border-radius: 14px;
    background: var(--badge-success-bg, #eaf7e9);
    color: var(--badge-success-text, #347a3b);
    font-size: 22px;
}

/* Toolbar */

.calendar-toolbar {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 15px;
    margin-bottom: 20px;
}

.calendar-navigation {
    display: flex;
    align-items: center;
    gap: 8px;
}

.calendar-nav-button,
.calendar-today-button {
    height: 36px;
    border: 1px solid var(--border, #e2e8f0);
    border-radius: 9px;
    background: var(--surface, #ffffff);
    color: var(--text-primary, #252b36);
    cursor: pointer;
    transition: background 0.2s ease, border-color 0.2s ease,
                color 0.2s ease;
}

.calendar-nav-button {
    width: 36px;
    display: flex;
    align-items: center;
    justify-content: center;
}

.calendar-today-button {
    padding: 0 15px;
    font-size: 12px;
    font-weight: 650;
}

.calendar-nav-button:hover,
.calendar-today-button:hover {
    border-color: var(--border-strong, #b9c8b9);
    background: var(--surface-hover, #f3f7f3);
    color: var(--success, #438b4b);
}

.calendar-toolbar h3 {
    margin: 0;
    color: var(--text-primary, #252b36);
    font-size: 17px;
    font-weight: 700;
    text-align: right;
}

/* Legend */

.calendar-legend {
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    gap: 18px;
    margin-bottom: 15px;
}

.calendar-legend-item {
    display: flex;
    align-items: center;
    gap: 8px;
    color: var(--text-secondary, #667085);
    font-size: 12px;
}

.legend-dot {
    width: 9px;
    height: 9px;
    border-radius: 50%;
}

.student-dot {
    background: var(--success, #438b4b);
}

.teacher-dot {
    background: #568bc5;
}

/* Calendar */

.calendar-week {
    overflow: hidden;
    border: 1px solid var(--border, #e2e8f0);
    border-radius: 15px;
    background: var(--surface, #ffffff);
    box-shadow: var(--shadow-sm, 0 1px 3px rgba(0, 0, 0, 0.05));
}

.calendar-week-header {
    display: grid;
    grid-template-columns: 105px minmax(0, 1fr);
    border-bottom: 1px solid var(--border, #e2e8f0);
    background: var(--surface-alt, #f8fafc);
}

.calendar-time-column,
.calendar-events-column {
    padding: 13px 17px;
    color: var(--text-muted, #7b8493);
    font-size: 10px;
    font-weight: 750;
    letter-spacing: 0.9px;
}

.calendar-time-column {
    border-right: 1px solid var(--border, #e2e8f0);
}

.calendar-day-row {
    display: grid;
    grid-template-columns: 105px minmax(0, 1fr);
    min-height: 105px;
    border-bottom: 1px solid var(--border, #e2e8f0);
    transition: background 0.2s ease;
}

.calendar-day-row:last-child {
    border-bottom: none;
}

.calendar-day-row.today {
    background: var(--badge-success-bg, #f0f8ef);
}

.calendar-day-label {
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: flex-start;
    gap: 5px;
    padding: 17px 8px;
    border-right: 1px solid var(--border, #e2e8f0);
}

.calendar-day-name {
    color: var(--text-secondary, #667085);
    font-size: 11px;
    font-weight: 700;
    letter-spacing: 0.6px;
    text-transform: uppercase;
}

.calendar-day-number {
    width: 37px;
    height: 37px;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 50%;
    color: var(--text-primary, #252b36);
    font-size: 17px;
    font-weight: 650;
}

.calendar-day-row.today .calendar-day-number {
    background: var(--success, #438b4b);
    color: #ffffff;
}

.calendar-day-row.today .calendar-day-name {
    color: var(--success, #438b4b);
}

.calendar-day-events {
    display: flex;
    flex-direction: column;
    align-items: flex-start;
    gap: 7px;
    min-width: 0;
    padding: 13px 16px;
}

.calendar-no-events {
    padding: 9px 0;
    color: var(--text-muted, #8993a1);
    font-size: 12px;
    font-style: italic;
}

/* Assignment event cards */

.calendar-event {
    width: 100%;
    max-width: 650px;
    display: flex;
    align-items: center;
    gap: 10px;
    padding: 10px 12px;
    border: 1px solid transparent;
    border-radius: 9px;
    color: var(--text-primary, #252b36);
    text-decoration: none;
    transition: transform 0.15s ease, background 0.15s ease,
                border-color 0.15s ease;
}

.calendar-event:hover {
    color: var(--text-primary, #252b36);
    text-decoration: none;
    transform: translateX(3px);
}

.calendar-event.student-event {
    border-color: #c9e6c6;
    border-left: 3px solid var(--success, #438b4b);
    background: var(--badge-success-bg, #edf8ec);
}

.calendar-event.student-event:hover {
    border-color: var(--success, #438b4b);
    background: #e2f3e0;
}

.calendar-event.teacher-event {
    border-color: #c9dcef;
    border-left: 3px solid #568bc5;
    background: #eef5fc;
}

.calendar-event.teacher-event:hover {
    border-color: #568bc5;
    background: #e2effb;
}

.calendar-event-icon {
    flex-shrink: 0;
    font-size: 15px;
}

.student-event .calendar-event-icon {
    color: var(--success, #438b4b);
}

.teacher-event .calendar-event-icon {
    color: #477eb8;
}

.calendar-event-info {
    display: flex;
    flex-direction: column;
    gap: 3px;
    min-width: 0;
}

.calendar-event-title {
    overflow: hidden;
    color: var(--text-primary, #252b36);
    font-size: 13px;
    font-weight: 650;
    text-overflow: ellipsis;
    white-space: nowrap;
}

.calendar-event-type {
    color: var(--text-secondary, #667085);
    font-size: 10px;
}

/* Unscheduled assignments */

.calendar-unscheduled-section {
    margin-top: 30px;
}

.calendar-unscheduled-header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    margin-bottom: 14px;
}

.calendar-unscheduled-header h3 {
    margin: 0;
    color: var(--text-primary, #252b36);
    font-size: 18px;
    font-weight: 700;
}

.calendar-unscheduled-header p {
    margin: 6px 0 0;
    color: var(--text-secondary, #667085);
    font-size: 13px;
}

.unscheduled-icon {
    width: 39px;
    height: 39px;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 11px;
    background: var(--badge-success-bg, #eaf7e9);
    color: var(--badge-success-text, #347a3b);
    font-size: 18px;
}

.calendar-unscheduled-list {
    display: flex;
    flex-direction: column;
    gap: 9px;
}

.calendar-unscheduled-list .calendar-event {
    max-width: none;
}

/* Empty state */

.calendar-empty-main {
    padding: 50px 20px;
    margin-top: 25px;
    border: 1px dashed var(--border-strong, #cbd5e1);
    border-radius: 15px;
    background: var(--surface-alt, #f8fafc);
    color: var(--text-secondary, #667085);
    text-align: center;
}

.calendar-empty-main > i {
    display: block;
    margin-bottom: 12px;
    color: var(--success, #438b4b);
    font-size: 34px;
}

.calendar-empty-main h3 {
    margin: 0 0 8px;
    color: var(--text-primary, #252b36);
    font-size: 20px;
}

.calendar-empty-main p {
    margin: 0;
    font-size: 13px;
}

@media (max-width: 600px) {
    .assignment-calendar {
        padding: 18px 10px 35px;
    }

    .calendar-header h2 {
        font-size: 23px;
    }

    .calendar-header p {
        max-width: 250px;
        font-size: 12px;
    }

    .calendar-header-icon {
        width: 40px;
        height: 40px;
        font-size: 18px;
    }

    .calendar-toolbar {
        align-items: flex-start;
        flex-direction: column;
    }

    .calendar-toolbar h3 {
        font-size: 15px;
        text-align: left;
    }

    .calendar-week-header,
    .calendar-day-row {
        grid-template-columns: 65px minmax(0, 1fr);
    }

    .calendar-time-column,
    .calendar-events-column {
        padding: 11px 8px;
        font-size: 9px;
    }

    .calendar-day-label {
        padding: 14px 3px;
    }

    .calendar-day-name {
        font-size: 9px;
    }

    .calendar-day-number {
        width: 32px;
        height: 32px;
        font-size: 15px;
    }

    .calendar-day-events {
        padding: 10px 8px;
    }

    .calendar-event {
        padding: 9px 8px;
        gap: 7px;
    }

    .calendar-event-title {
        font-size: 11px;
    }

    .calendar-event-type {
        font-size: 9px;
    }

    .calendar-legend {
        gap: 12px;
    }

    .calendar-legend-item {
        font-size: 10px;
    }
}
</style>

<script>
(function () {
    const contextPath = '${contextPath}';

    const calendarDays = document.getElementById('calendarDays');
    const weekTitle = document.getElementById('calendarWeekTitle');

    const previousButton = document.getElementById('previousWeek');
    const nextButton = document.getElementById('nextWeek');
    const todayButton = document.getElementById('todayButton');

    const unscheduledSection = document.getElementById('unscheduledSection');
    const unscheduledAssignments = document.getElementById('unscheduledAssignments');
    const emptyMain = document.getElementById('calendarEmptyMain');

    const today = new Date();
    today.setHours(0, 0, 0, 0);

    let currentWeekStart = getSunday(today);

    const assignments = [];

    document.querySelectorAll('.calendar-assignment-data').forEach(function (element) {
        assignments.push({
            id: element.dataset.id,
            title: element.dataset.title,
            date: element.dataset.date,
            type: element.dataset.type
        });
    });

    function getSunday(date) {
        const result = new Date(date);
        result.setDate(result.getDate() - result.getDay());
        result.setHours(0, 0, 0, 0);
        return result;
    }

    function addDays(date, amount) {
        const result = new Date(date);
        result.setDate(result.getDate() + amount);
        return result;
    }

    function dateKey(date) {
        const year = date.getFullYear();
        const month = String(date.getMonth() + 1).padStart(2, '0');
        const day = String(date.getDate()).padStart(2, '0');

        return year + '-' + month + '-' + day;
    }

    function parseLocalDate(value) {
        if (!value) {
            return null;
        }

        const parts = value.split('-');

        if (parts.length !== 3) {
            return null;
        }

        const year = Number(parts[0]);
        const month = Number(parts[1]);
        const day = Number(parts[2]);

        if (!year || !month || !day) {
            return null;
        }

        const result = new Date(year, month - 1, day);
        result.setHours(0, 0, 0, 0);

        if (result.getFullYear() !== year ||
            result.getMonth() !== month - 1 ||
            result.getDate() !== day) {
            return null;
        }

        return result;
    }

    function formatWeekTitle(start, end) {
        const options = {
            month: 'short',
            day: 'numeric'
        };

        const startText = start.toLocaleDateString(undefined, options);
        const endText = end.toLocaleDateString(undefined, {
            month: 'short',
            day: 'numeric',
            year: 'numeric'
        });

        return startText + ' – ' + endText;
    }

    function createEvent(assignment) {
        const isStudent = assignment.type === 'student';

        const link = document.createElement('a');
        link.className = 'calendar-event ' +
            (isStudent ? 'student-event' : 'teacher-event');

        link.href = contextPath +
            (isStudent ? '/assignments?id=' : '/assignments/teacher?id=') +
            encodeURIComponent(assignment.id);

        const icon = document.createElement('i');
        icon.className = 'calendar-event-icon bi ' +
            (isStudent ? 'bi-journal-check' : 'bi-journal-text');

        const info = document.createElement('span');
        info.className = 'calendar-event-info';

        const title = document.createElement('span');
        title.className = 'calendar-event-title';
        title.textContent = assignment.title || 'Untitled assignment';

        const type = document.createElement('span');
        type.className = 'calendar-event-type';
        type.textContent = isStudent
            ? 'Student assignment'
            : 'Teaching assignment';

        info.appendChild(title);
        info.appendChild(type);

        link.appendChild(icon);
        link.appendChild(info);

        return link;
    }

    function renderCalendar() {
        calendarDays.innerHTML = '';
        unscheduledAssignments.innerHTML = '';

        const weekEnd = addDays(currentWeekStart, 6);

        weekTitle.textContent = formatWeekTitle(currentWeekStart, weekEnd);

        const datedAssignments = [];
        const undatedAssignments = [];

        assignments.forEach(function (assignment) {
            const parsedDate = parseLocalDate(assignment.date);

            if (parsedDate) {
                datedAssignments.push({
                    assignment: assignment,
                    date: parsedDate
                });
            } else {
                undatedAssignments.push(assignment);
            }
        });

        for (let i = 0; i < 7; i++) {
            const day = addDays(currentWeekStart, i);
            const dayKey = dateKey(day);
            const isToday = dayKey === dateKey(today);

            const row = document.createElement('div');
            row.className = 'calendar-day-row';

            if (isToday) {
                row.classList.add('today');
            }

            const dayLabel = document.createElement('div');
            dayLabel.className = 'calendar-day-label';

            const dayName = document.createElement('span');
            dayName.className = 'calendar-day-name';
            dayName.textContent = day.toLocaleDateString(undefined, {
                weekday: 'short'
            });

            const dayNumber = document.createElement('span');
            dayNumber.className = 'calendar-day-number';
            dayNumber.textContent = day.getDate();

            dayLabel.appendChild(dayName);
            dayLabel.appendChild(dayNumber);

            const eventContainer = document.createElement('div');
            eventContainer.className = 'calendar-day-events';

            const dayAssignments = datedAssignments.filter(function (item) {
                return dateKey(item.date) === dayKey;
            });

            if (dayAssignments.length === 0) {
                const empty = document.createElement('span');
                empty.className = 'calendar-no-events';
                empty.textContent = 'No assignments';
                eventContainer.appendChild(empty);
            } else {
                dayAssignments.sort(function (a, b) {
                    return a.assignment.title.localeCompare(
                        b.assignment.title
                    );
                });

                dayAssignments.forEach(function (item) {
                    eventContainer.appendChild(
                        createEvent(item.assignment)
                    );
                });
            }

            row.appendChild(dayLabel);
            row.appendChild(eventContainer);

            calendarDays.appendChild(row);
        }

        undatedAssignments.forEach(function (assignment) {
            unscheduledAssignments.appendChild(
                createEvent(assignment)
            );
        });

        unscheduledSection.style.display =
            undatedAssignments.length > 0 ? 'block' : 'none';

        emptyMain.style.display =
            assignments.length === 0 ? 'block' : 'none';
    }

    previousButton.addEventListener('click', function () {
        currentWeekStart = addDays(currentWeekStart, -7);
        renderCalendar();
    });

    nextButton.addEventListener('click', function () {
        currentWeekStart = addDays(currentWeekStart, 7);
        renderCalendar();
    });

    todayButton.addEventListener('click', function () {
        currentWeekStart = getSunday(today);
        renderCalendar();
    });

    renderCalendar();
})();
</script>