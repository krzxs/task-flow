package pl.krzxs.taskflow

class TaskController {

    TaskService taskService

    static defaultAction = "index"

    def index() {
        params.order = params.order ?: 'asc'
        def tasks = taskService.findTasks(params)
        def byStatus = tasks.groupBy { it.status }
        TaskStatus.values().each { st -> if (!byStatus.containsKey(st)) byStatus[st] = [] }

        [
                tasksByStatus: byStatus,
                statuses     : TaskStatus.values(),
                priorities   : TaskPriority.values(),
                filteredCount: tasks.size(),
                totalCount   : Task.count(),
                params       : params
        ]
    }

    def create() {
        [
                task      : new Task(),
                statuses  : TaskStatus.values(),
                priorities: TaskPriority.values()
        ]
    }

    def save() {
        def task = taskService.createTask(params)
        if (task.hasErrors()) {
            flash.error = "Could not create task"
            render view: "create", model: [
                    task      : task,
                    statuses  : TaskStatus.values(),
                    priorities: TaskPriority.values()
            ]
            return
        }
        flash.message = "Task created"
        redirect action: "index"
    }

    def edit(Long id) {
        def task = taskService.findTaskById(id)
        if (!task) {
            flash.error = "Task not found"
            redirect action: "index"
            return
        }
        [
                task      : task,
                statuses  : TaskStatus.values(),
                priorities: TaskPriority.values()
        ]
    }

    def update(Long id) {
        def task = taskService.updateTask(id, params)
        if (!task) {
            flash.error = "Task not found"
            redirect action: "index"
            return
        }
        if (task.hasErrors()) {
            flash.error = "Could not save changes"
            render view: "edit", model: [
                    task      : task,
                    statuses  : TaskStatus.values(),
                    priorities: TaskPriority.values()
            ]
            return
        }
        flash.message = "Task updated"
        redirect action: "index"
    }

    def delete(Long id) {
        def ok = taskService.deleteTask(id)
        flash.message = ok ? "Task deleted" : "Task not found"
        redirect action: "index"
    }
}
