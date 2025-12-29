sap.ui.define([
    "sap/ui/core/mvc/Controller",
    "sap/ui/model/json/JSONModel"
], (Controller,JSONModel) => {
    "use strict";

    return Controller.extend("treeui.controller.TreeTable", {
        onInit() {

         var oModel = new JSONModel();
          oModel.loadData("model/Products.json"); // Assuming data.json is in a 'model' folder

            // Set the model to the view
            this.getView().setModel(oModel);

            
            //alert( "TreeTable Controller Initialized" );
        }
    });
});