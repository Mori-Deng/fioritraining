sap.ui.define([
    "sap/ui/core/mvc/ControllerExtension",
    "sap/m/MessageToast"
], function(ControllerExtension, MessageToast) {
    'use strict';

    return ControllerExtension.extend("hidenoauthbtn.ext.controller.elementsExt", {

        override: {
            onInit: function() {

                const oToolbar = this.getView().getAggregation("content")[0].getAggregation("content").getAggregation("content")._oToolbar;
                const aActions = oToolbar.getAggregation("actions");
                const oCreateButton = aActions.find(btn => btn.sId.includes("Create"));

                const oModel = this.base.editFlow.getAppComponent().getModel();
                const oAction = oModel.bindContext( '/Header/com.sap.gateway.srvd.zui_yst_dmo_sohd_o4.v0001.ChkCreateAuth(...)');
                oModel.attachDataReceived(this.onDataReceived, this);
                
                let fnSuccess = function() {
                    let oResults = oAction.getBoundContext().getObject();
                    oCreateButton.setVisible(oResults.IsAuth);
                    console.log('Success');
                }.bind(this);

                let fnerror = function(oError) {
                    MessageToast.show("Auth Error")
                }
                oAction.invoke().then(fnSuccess, fnerror);

            },

        },
    });
});
