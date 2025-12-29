sap.ui.define([
    "sap/ui/core/mvc/Controller"
], (Controller) => {
    "use strict";

    return Controller.extend("treeui.controller.Display", {
        onInit() {
        },

        onavigate:function() {
            // Navigation logic goes here

         this.getOwnerComponent().getRouter().navTo("RouteTreeTable");

        },

        onavigatetosmtree: function() {
            // Navigation logic to Smart Tree goes here
            this.getOwnerComponent().getRouter().navTo("RouteSmartTable");
        }
    });
});