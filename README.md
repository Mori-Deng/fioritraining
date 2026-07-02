## hidenoauthbtn

An SAP Fiori elements application that demonstrates hiding the Create button when the user lacks authorization.

## Background

This application needs to hide the Create button for users without create permissions. When using the RAP model for backend development, Fiori Elements cannot directly control the Create button visibility through RAP authorization or feature control.

## Approach

- Frontend control: send a request during onInit to check authorization, then hide the button based on the response.

### Backend implementation - RAP

Define a static action in the RAP backend that returns the authorization check result.

```abap
static action ChkCreateAuth external 'ChkCreateAuth' result [1] zi_yspara_output;
```

### Frontend implementation

- Hide the button

```js
    const oToolbar = this.getView().getAggregation("content")[0].getAggregation("content").getAggregation("content")._oToolbar;
    const aActions = oToolbar.getAggregation("actions");
    const oCreateButton = aActions.find(btn => btn.sId.includes("Create"));
    // Hide the Create button when authorization is denied
    oCreateButton.setVisible(false);
```

## Application Details
|               |
| ------------- |
|**Generation Date and Time**<br>Wed Jun 24 2026 03:10:53 GMT+0000 (Coordinated Universal Time)|
|**App Generator**<br>SAP Fiori Application Generator|
|**App Generator Version**<br>1.27.0|
|**Generation Platform**<br>SAP Business Application Studio|
|**Template Used**<br>List Report Page V4|
|**Service Type**<br>SAP System (ABAP Cloud)|
|**Service URL**<br>https://e9233ee0-105b-4c71-893f-d4b6f0ddd36a.abap.us10.hana.ondemand.com/sap/opu/odata4/sap/zui_yst_dmo_sohd_o4/srvd/sap/zui_yst_dmo_sohd_o4/0001/|
|**Module Name**<br>hidenoauthbtn|
|**Application Title**<br>App Title|
|**Namespace**<br>|
|**UI5 Theme**<br>sap_horizon|
|**UI5 Version**<br>1.145.3|
|**Enable TypeScript**<br>False|
|**Add Eslint configuration**<br>True, see https://www.npmjs.com/package/@sap-ux/eslint-plugin-fiori-tools#rules for the eslint rules.|
|**Value Help Metadata**<br>Downloaded for external services|
|**Main Entity**<br>Header|

### Starting the generated app

-   This app has been generated using the SAP Fiori tools - App Generator, as part of the SAP Fiori tools suite.  To launch the generated application, run the following from the generated application root folder:

```
    npm start
```

- It is also possible to run the application using mock data that reflects the OData Service URL supplied during application generation.  In order to run the application with Mock Data, run the following from the generated app root folder:

```
    npm run start-mock
```

#### Pre-requisites:

1. Active NodeJS LTS (Long Term Support) version and associated supported NPM version.  (See https://nodejs.org)


