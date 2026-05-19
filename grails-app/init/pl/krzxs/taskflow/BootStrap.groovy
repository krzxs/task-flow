package pl.krzxs.taskflow

import grails.converters.JSON

class BootStrap {

    def init = {
        JSON.registerObjectMarshaller(Enum, { Enum e -> e.name() })
    }

    def destroy = {
    }

}