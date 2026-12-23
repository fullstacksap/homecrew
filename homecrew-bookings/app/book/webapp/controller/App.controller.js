sap.ui.define([
  "sap/ui/core/mvc/Controller",
  "sap/ui/model/json/JSONModel"
], function (Controller, JSONModel) {
  "use strict";

  const RATE = 90;
  const STATE = { NEW: "Warning", IN_PROGRESS: "Information", DONE: "Success", CANCELLED: "Error" };

  return Controller.extend("homecrew.book.controller.App", {
    onInit() {
      this.getView().setModel(new JSONModel({ hours: 2, answer: "" }), "ui");
      this.onHoursChange();
    },

    async onHoursChange() {
      const ui = this.getView().getModel("ui");
      const texts = await this.getOwnerComponent().getModel("i18n").getResourceBundle();
      const hours = ui.getProperty("/hours");
      ui.setProperty("/answer", texts.getText("answer", [hours * RATE, hours]));
    },

    statusState(status) {
      return STATE[status] || "None";
    }
  });
});
