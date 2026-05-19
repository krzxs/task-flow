<%@ page import="pl.krzxs.taskflow.TaskStatus; pl.krzxs.taskflow.TaskPriority; java.time.LocalDateTime; java.time.ZoneId" %>
<!DOCTYPE html>
<html>
<head>
    <meta name="layout" content="main"/>
    <title>TaskFlow</title>
</head>

<body>

<div class="d-flex justify-content-between align-items-center mb-3">
    <small class="text-muted">Showing ${filteredCount} of ${totalCount} tasks</small>
    <g:link controller="task" action="create"
            class="btn btn-primary d-inline-flex align-items-center gap-2 px-3">
        <i class="bi bi-plus-lg"></i>
        <span class="fw-semibold">Add Task</span>
    </g:link>
</div>

<g:form controller="task" action="index" method="get" class="tf-filters mb-4">
    <div class="row g-2 align-items-center">
        <div class="col-12 col-md-4 ">
            <div class="form-floating">
                <input type="text" name="search" class="form-control"
                       placeholder="Search tasks..." value="${params.search}"
                       onchange="this.form.submit()"/>
                <label for="search">Search tasks...</label>
            </div>
        </div>

        <div class="col-6 col-md-2 form-floating">
            <g:select name="status" class="form-select"
                      from="${statuses}"
                      optionKey="${{ it.name() }}"
                      optionValue="${{ it.toString() }}"
                      noSelection="${['': '']}"
                      value="${params.status}"
                      onchange="this.form.submit()"/>
            <label for="status">Status</label>
        </div>

        <div class="col-6 col-md-2 form-floating">
            <g:select name="priority" class="form-select"
                      from="${priorities}"
                      optionKey="${{ it.name() }}"
                      optionValue="${{ it.toString() }}"
                      noSelection="${['': '']}"
                      value="${params.priority}"
                      onchange="this.form.submit()"/>
            <label for="priority">Priority</label>
        </div>

        <div class="col-10 col-md-3 form-floating">
            <g:select name="sort" class="form-select"
                      from="${[
                              [k: 'createdAt', v: 'Created Date'],
                              [k: 'dueDate', v: 'Due Date'],
                              [k: 'title', v: 'Title']
                      ]}"
                      optionKey="k" optionValue="v"
                      value="${params.sort ?: 'createdAt'}"
                      onchange="this.form.submit()"/>
            <label for="sort">Sort by</label>
        </div>

        <div class="col-2 col-md-1 align-self-stretch">
            <button type="submit" name="order"
                    value="${params.order == 'asc' ? 'desc' : 'asc'}"
                    class="btn btn-outline-secondary w-100 h-100"
                    title="Toggle direction">
                <i class="bi ${params.order == 'asc' ? 'bi-arrow-up' : 'bi-arrow-down'}"></i>
            </button>
        </div>
    </div>
</g:form>

<div class="kanban-board">
    <%
        def columns = [
                [status: TaskStatus.TODO, css: 'todo', icon: 'bi-circle'],
                [status: TaskStatus.IN_PROGRESS, css: 'inprogress', icon: 'bi-clock'],
                [status: TaskStatus.COMPLETED, css: 'completed', icon: 'bi-check-circle'],
                [status: TaskStatus.CANCELLED, css: 'cancelled', icon: 'bi-x-circle']
        ]
    %>

    <g:each in="${columns}" var="col">
        <%
            def colTasks = tasksByStatus[col.status] ?: []
        %>
        <div class="kanban-col ${col.css}">
            <div class="d-flex justify-content-between align-items-center mb-3">
                <div class="kanban-col-title">
                    <i class="bi ${col.icon}"></i>
                    <span>${col.status.toString()}</span>
                </div>
                <span class="col-count">${colTasks.size()}</span>
            </div>

            <g:if test="${colTasks}">
                <g:each in="${colTasks}" var="task">
                    <div class="task-card">
                        <div class="d-flex justify-content-between align-items-start gap-2">
                            <div class="task-card-title flex-grow-1">${task.title}</div>

                            <div class="task-card-actions d-flex gap-1 flex-shrink-0">
                                <g:link controller="task" action="edit" id="${task.id}" title="Edit">
                                    <i class="bi bi-pencil-square"></i>
                                </g:link>
                                <button type="button"
                                        class="task-delete-btn"
                                        title="Delete"
                                        data-task-title="${task.title}"
                                        data-delete-url="${createLink(controller: 'task', action: 'delete', id: task.id)}">
                                    <i class="bi bi-trash"></i>
                                </button>
                            </div>
                        </div>

                        <g:if test="${task.description}">
                            <div class="task-card-desc">${task.description}</div>
                        </g:if>

                        <div class="d-flex align-items-center gap-3 flex-wrap mt-2">
                            <span class="priority-dot ${task.priority.name()}">
                                ${task.priority.toString()}
                            </span>

                            <g:if test="${task.dueDate}">
                                <%
                                    def dueLocalDateTime = task.dueDate.toInstant()
                                            .atZone(ZoneId.systemDefault()).toLocalDateTime()
                                    def today = LocalDateTime.now()
                                    def isOverdue = dueLocalDateTime.isBefore(today) &&
                                            task.status != TaskStatus.COMPLETED &&
                                            task.status != TaskStatus.CANCELLED
                                %>
                                <g:if test="${isOverdue}">
                                    <span class="due-date overdue d-inline-flex align-items-center gap-1">
                                        <i class="bi bi-slash-circle"></i> Overdue
                                    </span>
                                </g:if>
                                <g:else>
                                    <span class="due-date d-inline-flex align-items-center gap-1">
                                        <i class="bi bi-calendar3"></i>
                                        <g:formatDate date="${task.dueDate}" format="d MMM yyyy, HH:mm"/>
                                    </span>
                                </g:else>
                            </g:if>

                            <g:if test="${task.completedAt}">
                                <span class="completed-date d-inline-flex align-items-center gap-1">
                                    <i class="bi bi-check-circle"></i>
                                    Completed <g:formatDate date="${task.completedAt}" format="d MMM yyyy, HH:mm"/>
                                </span>
                            </g:if>
                        </div>
                    </div>
                </g:each>
            </g:if>
            <g:else>
                <div class="empty-col">No tasks here</div>
            </g:else>
        </div>
    </g:each>
</div>

<form id="deleteTaskForm" method="post" class="d-none"></form>

<div class="modal fade" id="deleteTaskModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content border-0 shadow">
            <div class="modal-body p-4">
                <div class="d-flex align-items-center gap-3 mb-3">
                    <div class="d-flex align-items-center justify-content-center rounded-circle flex-shrink-0 delete-red-circle">
                        <i class="bi bi-exclamation-triangle fs-5"></i>
                    </div>
                    <h5 class="fw-bold mb-0">Delete Task</h5>
                </div>

                <p class="mb-1">
                    Are you sure you want to delete <strong id="deleteTaskTitle"></strong>?
                </p>

                <p class="text-danger mb-0">This action cannot be undone.</p>
            </div>

            <div class="modal-footer border-0 pt-0">
                <button type="button" class="btn btn-link text-dark text-decoration-none"
                        data-bs-dismiss="modal">Cancel</button>
                <button type="button" class="btn btn-danger px-4" id="confirmDeleteBtn">Delete</button>
            </div>
        </div>
    </div>
</div>

<script>
    document.addEventListener('DOMContentLoaded', function () {
        var modal = new bootstrap.Modal(document.getElementById('deleteTaskModal'));
        var titleEl = document.getElementById('deleteTaskTitle');
        var form = document.getElementById('deleteTaskForm');

        document.querySelectorAll('.task-delete-btn').forEach(function (btn) {
            btn.addEventListener('click', function () {
                titleEl.textContent = '"' + btn.dataset.taskTitle + '"';
                form.action = btn.dataset.deleteUrl;
                modal.show();
            });
        });

        document.getElementById('confirmDeleteBtn').addEventListener('click', function () {
            form.submit();
        });
    });
</script>

</body>
</html>
