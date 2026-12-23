// A small stand-in for the Message class of Cloud Integration, for local tests only.
package com.sap.gateway.ip.core.customdev.util

class Message {
  Object body
  Map<String, Object> headers = [:]
  Map<String, Object> properties = [:]

  Object getBody() { body }
  Object getBody(Class type) { type == Reader ? new StringReader(body as String) : body.asType(type) }
  void setHeader(String name, Object value) { headers[name] = value }
  void setProperty(String name, Object value) { properties[name] = value }
}
