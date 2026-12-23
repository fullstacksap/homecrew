import com.sap.gateway.ip.core.customdev.util.Message

def script = new GroovyShell(this.class.classLoader).parse(new File('script/BookingToJson.groovy'))

def run = { String xml -> script.processData(new Message(body: xml)) }

def ok = run('''<Booking externalId="WO-7003">
  <customer_ID>C1003</customer_ID>
  <service_ID>SVC-PLUMB-CALLOUT</service_ID>
  <preferredDate>2027-01-18</preferredDate>
  <problem>Pipe &amp; valve leaking next to "pump 2"</problem>
</Booking>''')
println ok.body
println "externalId = ${ok.properties.externalId}, headers = ${ok.headers}"

try {
  run('<Booking externalId="WO-9"><customer_ID>C1003</customer_ID></Booking>')
  println 'WRONG: a booking without a date went through'
} catch (IllegalArgumentException e) {
  println "Refused: ${e.message}"
}
