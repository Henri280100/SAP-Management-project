import ResourceBundle from "sap/base/i18n/ResourceBundle";
import MessageBox from "sap/m/MessageBox";
import Event from "sap/ui/base/Event";
import SmartFilterBar from "sap/ui/comp/smartfilterbar/SmartFilterBar";
import Controller from "sap/ui/core/mvc/Controller";
import JSONModel from "sap/ui/model/json/JSONModel";
import ResourceModel from "sap/ui/model/resource/ResourceModel";
import UITable from "sap/ui/table/Table";
import { FilterData } from "../types/FilterTypes.type";
import { handleProcessWithConfirm } from "../utils/ShowMessageUtil";
/**
 * @namespace mm.material.controller
 */
export default class material_management extends Controller {
  /*eslint-disable @typescript-eslint/no-empty-function*/
  private _i18nBundle: ResourceBundle = {
    getText: (key: string, params?: any[]) => key,
    hasText: (key: string) => true,
  };
  public onInit(): void {
    let oModel = new JSONModel();

    let oData = {
      bEnableSaveButton: false,
      bVisibleTable: true,
      isEditMode: false,
      bIsActiveBtn: false,
      bIsDeactivateBtn: false,
      bIsActiveDownloadBtn: false,
      bIsActiveUploadBtn: false,
      bHasSelection: false,
    };
    oModel.setData(oData);
    this.getView()?.setModel(oModel, "mainViewModel");

    const oI18nModel = this.getOwnerComponent()?.getModel("i18n") as
      | ResourceModel
      | undefined;
    if (oI18nModel) {
      const bundleOrPromise = oI18nModel.getResourceBundle();

      if (bundleOrPromise instanceof Promise) {
        // Asynchronous case — wait for bundle to load
        bundleOrPromise
          .then((bundle: ResourceBundle) => {
            this._i18nBundle = bundle;
          })
          .catch((err) => {
            console.warn("Failed to load i18n bundle:", err);
          });
      } else {
        // Synchronous case — bundle is already available
        this._i18nBundle = bundleOrPromise;
      }
    }

    (this?.getView()?.getModel("mainViewModel") as JSONModel)?.setProperty(
      "/bHasSelection",
      false,
    );
  }

  public onFiscalYearChange(): void {}

  public onSmartFilterBarInitialise(): void {}

  public onFilterBarChanged(oEvent: Event): void {
    const oView = this.getView();
    const oSmartFilterBar = oView?.byId("idSmartFilterBar") as SmartFilterBar;
    const oFilterData = oSmartFilterBar.getFilterData() as FilterData;
    const sCompanyCode = oFilterData.CompanyCode;
  }

  // Build dynamic column for table
  private async onBuildDynamicColumns(): Promise<void> {}

  public async onSearchButtonPress(): Promise<void> {
    const oView = this.getView();

    const bEditMode = (
      this?.getView()?.getModel("mainViewModel") as JSONModel
    )?.getProperty("/isEditMode");

    if (bEditMode) {
      let sText = this._i18nBundle.getText(
        "confirmExitEditModeMessage",
      ) as string;
      let isConfirmed = handleProcessWithConfirm({
        confirmMessage: sText,
        process: async () => {
          // Reset edit mode and perform search
          (
            this?.getView()?.getModel("mainViewModel") as JSONModel
          )?.setProperty("/isEditMode", false);
        },
      });
      if (!isConfirmed) return;
    }

    // Validate filters before searching
    const oSmartFilterBar = this.getView()?.byId(
      "idSmartFilterBar",
    ) as SmartFilterBar;
    const oFilterData = oSmartFilterBar.getFilterData();
    if (
      !oFilterData.hasOwnProperty("CompanyCode") ||
      !oFilterData.hasOwnProperty("PlantCode") ||
      !oFilterData.hasOwnProperty("FiscalYear")
    ) {
      const sMessage = this._i18nBundle.getText(
        "mandatoryFieldsMessage",
      ) as string;
      MessageBox.error(sMessage);
      return;
    }
    oView?.setBusyIndicatorDelay(0);
    oView?.setBusy(true);

    // get Plants information based on selected Company code
  }

  public onUploadButtonPress(): void {}

  public onDownloadButtonPress(): void {}

  public onSaveButtonPress(): void {}

  public onAddButtonPress(): void {}

  public onEditButtonPress(): void {}

  public onDeleteButtonPress(): void {}

  public onActivateButtonPress(): void {}

  public onDeactivateButtonPress(): void {}

  public onTableRowSelectionChange(oEvent: Event): void {
    const oTable = oEvent.getSource() as UITable;
    const bHasSelection = oTable.getSelectedIndices().length > 0;
    (this?.getView()?.getModel("mainViewModel") as JSONModel)?.setProperty(
      "/bHasSelection",
      bHasSelection,
    );
  }
}
