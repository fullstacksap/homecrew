sap.ui.define([
  "sap/ui/core/mvc/Controller",
  "sap/ui/model/json/JSONModel",
  "sap/m/MessageToast",
  "sap/ui/core/Messaging"
], function (Controller, JSONModel, MessageToast, Messaging) {
  "use strict";

  const RATE = 90;
  const STATE = { NEW: "Warning", IN_PROGRESS: "Information", DONE: "Success", CANCELLED: "Error" };

  // Practice only. In a real app the service works this out from the login.
  const CUSTOMER = "C1001";

  return Controller.extend("homecrew.book.controller.App", {
    onInit() {
      this.getView().setModel(new JSONModel({ hours: 2, answer: "" }), "ui");
      this.onHoursChange();
      this.startBooking();
    },

    async onHoursChange() {
      const ui = this.getView().getModel("ui");
      const texts = await this.getTexts();
      const hours = ui.getProperty("/hours");
      ui.setProperty("/answer", texts.getText("answer", [hours * RATE, hours]));
    },

    // An empty booking that lives only in the browser until onBook sends it.
    startBooking() {
      const newBookings = this.getOwnerComponent().getModel().bindList("/Bookings", undefined, [], [], {
        $$updateGroupId: "newBooking"
      });
      newBookings.attachCreateCompleted(this.onAnswer, this);
      this.booking = newBookings.create({
        customer_ID: CUSTOMER,
        service_ID: null,
        preferredDate: null,
        address: "",
        problem: ""
      });
      this.byId("form").setBindingContext(this.booking);
    },

    onBook() {
      Messaging.removeMessages(this.booking.getMessages());
      this.getOwnerComponent().getModel().submitBatch("newBooking");
    },

    // Runs when the service has answered, with yes or with no.
    async onAnswer(event) {
      const texts = await this.getTexts();

      if (!event.getParameter("success")) {
        MessageToast.show(texts.getText("checkForm"));
        return;
      }

      await this.booking.created();
      MessageToast.show(texts.getText("booked", [this.booking.getProperty("ID")]));
      this.byId("bookings").getBinding("items").refresh();
      this.startBooking();
    },

    statusState(status) {
      return STATE[status] || "None";
    },

    getTexts() {
      return this.getOwnerComponent().getModel("i18n").getResourceBundle();
    }
  });
});
