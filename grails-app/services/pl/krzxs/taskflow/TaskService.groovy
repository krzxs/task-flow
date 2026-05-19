package pl.krzxs.taskflow

import grails.gorm.transactions.Transactional
import pl.krzxs.taskflow.util.DateMapper

@Transactional
class TaskService {

    @Transactional(readOnly = true)
    def findTasks(Map params) {
        def sortField = params.sort ?: "createdAt"
        def sortDir = params.order ?: "asc"

        def criteria = Task.createCriteria()

        return criteria.list {
            if (params.status) {
                eq("status", TaskStatus.parse("${params.status}"))
            }

            if (params.priority) {
                eq("priority", TaskPriority.parse("${params.priority}"))
            }

            if (params.search) {
                ilike("title", "%${params.search}%")
            }

            order(sortField, sortDir)
        }
    }

    @Transactional(readOnly = true)
    def findTaskById(Long id) {
        return Task.get(id)
    }

    def createTask(Map json) {
        def task = new Task(
                title: json.title,
                description: json.description,
                status: TaskStatus.parse("${json.status}"),
                priority: TaskPriority.parse("${json.priority}"),
                dueDate: DateMapper.parseDateTime(json.dueDate)
        )

        task.save(flush: true)
        return task
    }

    def updateTask(Long id, Map json) {
        def task = Task.get(id)
        if (!task) return null

        task.title = json.title ?: task.title
        task.description = json.description
        task.status = TaskStatus.parse("${json.status}")
        task.priority = TaskPriority.parse("${json.priority}")
        task.dueDate = DateMapper.parseDateTime(json.dueDate)

        task.save(flush: true)
        return task
    }

    def deleteTask(Long id) {
        def task = Task.get(id)
        if (!task) return false

        task.delete(flush: true)
        return true
    }
}
