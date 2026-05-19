package pl.krzxs.taskflow

class TaskRestController {

    TaskService taskService

    static responseFormats = ['json']
    static allowedMethods = [
            index : "GET",
            show  : "GET",
            save  : "POST",
            update: "PUT",
            delete: "DELETE"

    ]

    def index() {
        respond taskService.findTasks(params), status: 200
    }

    def show(Long id) {
        def task = taskService.findTaskById(id)
        if (!task) {
            render status: 404
            return
        }
        respond task, status: 200
    }

    def save() {
        def json = request.JSON
        if (!json) {
            render status: 400
            return
        }

        def task = taskService.createTask(json)
        if (task.hasErrors()) {
            respond task.errors, status: 422
            return
        }

        respond task, status: 201
    }

    def update(Long id) {
        if (!id) {
            render status: 400
            return
        }

        def json = request.JSON
        def task = taskService.updateTask(id, json)
        if (!task) {
            render status: 404
            return
        }

        if (task.hasErrors()) {
            respond task.errors, status: 422
            return
        }

        respond task, status: 200
    }

    def delete(Long id) {
        if (!id) {
            render status: 400
            return
        }

        def deleted = taskService.deleteTask(id)
        if (!deleted) {
            render(status: 404, contentType: 'application/json', text: "${Task.class.getName()}")
            return
        }

        render status: 204
    }
}
