const ExcelJS = require("exceljs");
const DBUtils = require("../utils/DBUtils");
const Utils = require("../utils/Utils");

const handleActivateMaterial = async (srv, req) => {
  try {
    await DBUtils.onQueryActivateMaterial(srv, req);
  } catch (error) {
    req.error(error.message);
  }
};

const handleDeactivateMaterial = async (srv, req) => {
  try {
    await DBUtils.onQueryDeactivateMaterial(srv, req);
  } catch (error) {
    req.error(error.message);
  }
};

const handleGetMaterialList = async (srv, req) => {
  try {
    const result = await DBUtils.onQueryGetMaterialList(srv, req);
    return result;
  } catch (error) {
    req.error(error.message);
  }
};

const handleAddMaterial = async (srv, req) => {
  try {
    await DBUtils.onQueryCreateMaterial(srv, req);
  } catch (error) {
    req.error(error.message);
  }
};

const handleUploadMaterialExcel = async (srv, req) => {};

const handleDownloadMaterialExcelTemplate = async (srv, req) => {};

const handleEditMaterial = async (srv, req) => {
  try {
    await DBUtils.onQueryUpdateMaterial(srv, req);
  } catch (error) {
    req.error(error.message);
  }
};

const handleDeleteMaterial = async (srv, req) => {
  try {
    await DBUtils.onQueryDeleteMaterial(srv, req);
  } catch (error) {
    req.error(error.message);
  }
};

module.exports = {
  handleAddMaterial,
  handleUploadMaterialExcel,
  handleDownloadMaterialExcelTemplate,
  handleEditMaterial,
  handleActivateMaterial,
  handleDeactivateMaterial,
  handleGetMaterialList,
  handleDeleteMaterial,
};
