<!DOCTYPE html>
<html>
<head>
    <meta name="layout" content="main"/>
    <title>TaskFlow - Edit Task</title>
</head>

<body>

<div class="row justify-content-center">
    <div class="col-lg-9 col-xl-8">
        <div class="card shadow-sm border-0">
            <div class="card-body p-4 p-md-5">

                <div class="d-flex justify-content-between align-items-center mb-4">
                    <div class="d-flex align-items-center gap-3">
                        <div class="d-flex align-items-center justify-content-center rounded-3"
                             style="width:42px; height:42px; background:#ede9fe; color:#7c3aed;">
                            <i class="bi bi-pencil-square fs-4"></i>
                        </div>
                        <h4 class="fw-bold mb-0">Edit Task</h4>
                    </div>
                    <g:link controller="task" action="index" class="btn-close" aria-label="Close"></g:link>
                </div>

                <div class="alert d-flex align-items-center gap-2 py-2 mb-4"
                     style="background:#eff6ff; color:#1e40af; border:0;">
                    <i class="bi bi-clock"></i>
                    <span>
                        Created on
                        <g:formatDate date="${task.createdAt}" format="d MMM yyyy, HH:mm"/>
                    </span>
                </div>

                <form action="${createLink(controller: 'task', action: 'update', id: task.id)}"
                      method="post">
                    <g:render template="form"
                              model="[task: task, statuses: statuses, priorities: priorities]"/>

                    <div class="d-flex justify-content-end align-items-center gap-4">
                        <g:link controller="task" action="index" class="text-secondary text-decoration-none">
                            Cancel
                        </g:link>
                        <button type="submit"
                                class="btn btn-save-changes px-4 fw-semibold needs-valid-title">
                            Save Changes
                        </button>
                    </div>
                </form>

            </div>
        </div>
    </div>
</div>

</body>
</html>
