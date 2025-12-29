sap.ui.define([
    "sap/ui/core/UIComponent",
    "treeui/model/models"
], (UIComponent, models) => {
    "use strict";

    return UIComponent.extend("treeui.Component", {
        metadata: {
            manifest: "json",
            interfaces: [
                "sap.ui.core.IAsyncContentCreation"
            ]
        },

        init() {
            // call the base component's init function
            UIComponent.prototype.init.apply(this, arguments);

            // set the device model
            this.setModel(models.createDeviceModel(), "device");

            // set th ui model
                 this.setModel(models.createdataModel(), "datamodel");

            // enable routing
            this.getRouter().initialize();
        }
    });
});