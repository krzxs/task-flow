package pl.krzxs.taskflow

class Task {

    String title
    String description
    TaskStatus status = TaskStatus.TODO
    TaskPriority priority = TaskPriority.MEDIUM
    Date dueDate
    Date createdAt = new Date()
    Date completedAt
    Date lastUpdatedAt

    static constraints = {
        title blank: false, size: 2..100
        description nullable: true, maxSize: 500
        status nullable: false
        priority nullable: false
        dueDate nullable: true
        createdAt nullable: false
        completedAt nullable: true
        lastUpdatedAt nullable: true
    }

    def beforeValidate() {
        if (status == TaskStatus.COMPLETED && !completedAt) {
            completedAt = new Date()
        } else {
            completedAt = null
        }
    }

    def beforeUpdate() {
        lastUpdatedAt = new Date()
    }

    @Override
    String toString() {
        return title
    }
}

enum TaskStatus {
    TODO('To Do'),
    IN_PROGRESS('In Progress'),
    COMPLETED('Completed'),
    CANCELLED('Cancelled')

    final String displayName

    TaskStatus(String displayName) {
        this.displayName = displayName
    }

    @Override
    String toString() {
        return displayName
    }

    static TaskStatus parse(String value) {
        if (!value) return TODO
        try {
            return valueOf(value)
        } catch (Exception ignored) {
            return TODO
        }
    }
}

enum TaskPriority {
    LOW('Low'),
    MEDIUM('Medium'),
    HIGH('High'),
    CRITICAL('Critical')

    final String displayName

    TaskPriority(String displayName) {
        this.displayName = displayName
    }

    @Override
    String toString() {
        return displayName
    }

    static TaskPriority parse(String value) {
        if (!value) return MEDIUM
        try {
            return valueOf(value)
        } catch (Exception ignored) {
            return MEDIUM
        }
    }
}