package pl.krzxs.taskflow

class UrlMappings {

    static mappings = {

        "/data"(controller: "taskRest") {
            action = [GET: "index", POST: "save"]
        }

        "/data/$id"(controller: "taskRest") {
            action = [GET: "show", PUT: "update", DELETE: "delete"]
            constraints {
                id matches: /\d+/
            }
        }

        "/data/search"(controller: "taskRest", action: "index", method: "GET")

        "/"(controller: "task", action: "index")
        "/tasks"(controller: "task", action: "index")
        "/tasks/create"(controller: "task", action: "create")
        "/tasks/save"(controller: "task", action: "save", method: "POST")
        "/tasks/$id/edit"(controller: "task", action: "edit") {
            constraints {
                id matches: /\d+/
            }
        }
        "/tasks/$id/update"(controller: "task", action: "update", method: "POST") {
            constraints {
                id matches: /\d+/
            }
        }
        "/tasks/$id/delete"(controller: "task", action: "delete", method: "POST") {
            constraints {
                id matches: /\d+/
            }
        }

        "/$controller/$action?/$id?"()

        "500"(view: "/error")
        "422"(view: "/error")
        "404"(view: "/notFound")
        "400"(view: "/error")
    }
}