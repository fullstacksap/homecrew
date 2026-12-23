import com.sap.gateway.ip.core.customdev.util.Message
import groovy.json.JsonOutput
import groovy.xml.XmlSlurper

def Message processData(Message message) {
    def booking = new XmlSlurper().parse(message.getBody(Reader))

    def fields = [:]
    booking.children().each { fields[it.name()] = it.text() }

    if (!fields.preferredDate)
        throw new IllegalArgumentException("Booking ${booking.@externalId} has no date")

    message.setProperty('externalId', booking.@externalId.text())
    message.setHeader('Content-Type', 'application/json')
    message.setBody(JsonOutput.toJson(fields))
    return message
}
