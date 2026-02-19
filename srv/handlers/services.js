const cds = require("@sap/cds");
const LOG = cds.log("services.js");

const MaterialManagementHandler = require("./MaterialManagementHandlers/MaterialManagementHandler");

module.exports = cds.service.impl(async function () {
  //#region #Material Management
  this.on("getMaterialData", async (req) => {
    try {
      return await MaterialManagementHandler.handleGetMaterialList(this, req);
    } catch (error) {
      req.error(error.message);
      LOG.error(error.stack);
      LOG.error(error.message);
    }
  });

  this.on("addMaterialData", async (req) => {
    try {
      return await MaterialManagementHandler.handleAddMaterial(this, req);
    } catch (error) {
      req.error(error.message);
      LOG.error(error.stack);
      LOG.error(error.message);
    }
  });

  this.on("deleteMaterialData", async (req) => {
    try {
      return await MaterialManagementHandler.handleDeleteMaterial(this, req);
    } catch (error) {
      req.error(error.message);
      LOG.error(error.stack);
      LOG.error(error.message);
    }
  });

  this.on("activateMaterialModel", async (req) => {
    try {
      return await MaterialManagementHandler.handleActivateMaterial(this, req);
    } catch (error) {
      req.error(error.message);
      LOG.error(error.stack);
      LOG.error(error.message);
    }
  });

  this.on("deactivateMaterialData", async (req) => {
    try {
      return await MaterialManagementHandler.handleDeactivateMaterial(
        this,
        req,
      );
    } catch (error) {
      req.error(error.message);
      LOG.error(error.stack);
      LOG.error(error.message);
    }
  });

  this.on("uploadMaterialExcel", async (req) => {
    try {
      return await MaterialManagementHandler.handleUploadMaterialExcel(
        this,
        req,
      );
    } catch (error) {
      req.error(error.message);
      LOG.error(error.stack);
      LOG.error(error.message);
    }
  });

  this.on("downloadMaterialExcel", async (req) => {
    try {
      return await MaterialManagementHandler.handleDownloadMaterialExcelTemplate(
        this,
        req,
      );
    } catch (error) {
      req.error(error.message);
      LOG.error(error.stack);
      LOG.error(error.message);
    }
  });

  this.on("editMaterialModel", async (req) => {
    try {
      return await MaterialManagementHandler.handleEditMaterial(this, req);
    } catch (error) {
      req.error(error.message);
      LOG.error(error.stack);
      LOG.error(error.message);
    }
  });
  //#endregion

  
});
