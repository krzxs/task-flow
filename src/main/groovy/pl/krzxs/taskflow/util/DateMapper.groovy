package pl.krzxs.taskflow.util

import java.time.LocalDateTime
import java.time.ZoneId
import java.time.format.DateTimeFormatter

class DateMapper {

    private static final def DATE_TIME_FORMAT = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm")

    static Date parseDateTime(Object dateTime) {
        if (!dateTime) return null
        try {
            def localDateTime = LocalDateTime.parse(dateTime as String, DATE_TIME_FORMAT)
            return Date.from(localDateTime.atZone(ZoneId.systemDefault()).toInstant())
        } catch (Exception ignored) {
            return null
        }
    }
}
