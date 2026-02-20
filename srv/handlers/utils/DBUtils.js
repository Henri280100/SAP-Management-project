"use strict";

//#region get Company
// get all company data
const onQueryGetCompany = async (srv) => {
  const { Company } = srv.entities;
  try {
    const companyList = await SELECT.from(Company);
    return companyList;
  } catch (error) {
    throw error;
  }
};

// get by company code
const onQueryGetCompanyByCode = async (srv, req) => {
  const { Company } = srv.entities;
  const { companyCode } = req.data;
  try {
    const company = await SELECT.from(Company).where({
      CompanyCode: companyCode,
    });
    return company.length > 0 ? company[0] : null;
  } catch (error) {
    throw error;
  }
};

const onQueryCurrencyByCompany = async (srv, req) => {
  const { Currency } = srv.entities;
  const { companyCode } = req.data;
  try {
    const currency = await SELECT.from(Currency).where({
      CompanyCode: companyCode,
    });
    return currency.length > 0 ? currency[0] : null;
  } catch (error) {
    throw error;
  }
};

//#endregion

//#region get Plant
const onQueryGetPlant = async (srv) => {
  const { Plant } = srv.entities;
  try {
    const plantList = await SELECT.from(Plant);
    return plantList;
  } catch (error) {
    throw error;
  }
};
//#endregion

//#region Material Management Query Handlers

/**
 * Retrieves a filtered list of materials based on company code and plant code.
 *
 * This function queries the MaterialModel entity and returns materials matching
 * the specified CompanyCode and PlantCode, sorted by MaterialCode.
 *
 * @param {object} srv - The CAP service instance providing access to entities
 * @param {object} req - The CAP request object containing input parameters
 * @param {string} req.data.CompanyCode - The company code to filter by (mandatory)
 * @param {string} req.data.PlantCode   - The plant code to filter by (mandatory)
 * @returns {Promise<Array<object>>} Promise resolving to an array of material records
 * @throws {Error} If the database query fails
 */
const onQueryGetMaterialList = async (srv, req) => {
  const { MaterialModel } = srv.entities;
  const { CompanyCode, PlantCode } = req.data;

  try {
    const materialList = await SELECT.from(MaterialModel)
      .where({
        CompanyCode: CompanyCode,
        PlantCode: PlantCode,
      })
      .orderBy("MaterialCode");

    return materialList;
  } catch (error) {
    throw new Error(`Failed to retrieve material list: ${error.message}`);
  }
};

/**
 * Updates the name of an existing material record.
 *
 * Updates only the MaterialName field for the material identified by
 * MaterialCode, CompanyCode, and PlantCode.
 *
 * @param {object} srv - The CAP service instance
 * @param {object} req - The CAP request object
 * @param {string} req.data.MaterialCode - Unique material identifier
 * @param {string} req.data.CompanyCode  - Company code of the material
 * @param {string} req.data.PlantCode    - Plant code of the material
 * @param {string} req.data.MaterialName - New name to set for the material
 * @returns {Promise<void>} Resolves when update is successful
 * @throws {Error} If no matching record is found or update fails
 */
const onQueryUpdateMaterial = async (srv, req) => {
  const { MaterialModel } = srv.entities;
  const { MaterialCode, CompanyCode, PlantCode, MaterialName } = req.data;

  try {
    const updated = await UPDATE(MaterialModel)
      .set({ MaterialName: MaterialName })
      .where({
        MaterialCode: MaterialCode,
        CompanyCode: CompanyCode,
        PlantCode: PlantCode,
      });

    if (updated === 0) {
      throw new Error(
        `Material not found: ${MaterialCode} (Company: ${CompanyCode}, Plant: ${PlantCode})`,
      );
    }
  } catch (error) {
    throw new Error(`Failed to update material: ${error.message}`);
  }
};

/**
 * Creates a new material entry if it does not already exist.
 *
 * Performs a uniqueness check based on MaterialCode + CompanyCode + PlantCode
 * combination before inserting the new record.
 *
 * @param {object} srv - The CAP service instance
 * @param {object} req - The CAP request object
 * @param {string} req.data.MaterialCode - Unique material code
 * @param {string} req.data.CompanyCode  - Company code
 * @param {string} req.data.PlantCode    - Plant code
 * @param {string} req.data.MaterialName - Material description/name
 * @param {string} [req.data.FiscalYear] - Optional fiscal year
 * @param {boolean} [req.data.isActive=true] - Active status flag
 * @param {boolean} [req.data.deletionFlag=false] - Deletion flag
 * @returns {Promise<void>} Resolves when creation is successful
 * @throws {Error} If material already exists or insertion fails
 */
const onQueryCreateMaterial = async (srv, req) => {
  const { MaterialModel } = srv.entities;
  const {
    MaterialCode,
    CompanyCode,
    PlantCode,
    MaterialName,
    FiscalYear,
    isActive = true,
    deletionFlag = false,
  } = req.data;

  try {
    const entries = {
      MaterialCode,
      CompanyCode,
      PlantCode,
      MaterialName,
      FiscalYear,
      isActive,
      deletionFlag,
    };

    // Check for existing material with same composite key
    const existing = await SELECT.one.from(MaterialModel).where({
      MaterialCode,
      CompanyCode,
      PlantCode,
    });

    if (existing) {
      throw new Error(
        `Material with code ${MaterialCode} already exists for Company ${CompanyCode} and Plant ${PlantCode}.`,
      );
    }

    await INSERT.into(MaterialModel).entries(entries);
  } catch (error) {
    throw new Error(`Failed to create material: ${error.message}`);
  }
};

/**
 * Performs a soft delete on a material record.
 *
 * Sets deletionFlag = true and isActive = false instead of physically deleting.
 *
 * @param {object} srv - The CAP service instance
 * @param {object} req - The CAP request object
 * @param {string} req.data.MaterialCode - Material identifier
 * @param {string} req.data.CompanyCode  - Company code
 * @param {string} req.data.PlantCode    - Plant code
 * @returns {Promise<void>} Resolves when soft delete is successful
 * @throws {Error} If update fails or record not found
 */
const onQueryDeleteMaterial = async (srv, req) => {
  const { MaterialModel } = srv.entities;
  const { MaterialCode, CompanyCode, PlantCode } = req.data;

  try {
    const updated = await UPDATE(MaterialModel)
      .set({
        deletionFlag: true,
        isActive: false,
      })
      .where({
        MaterialCode,
        CompanyCode,
        PlantCode,
      });

    if (updated === 0) {
      throw new Error(`Material not found or already deleted: ${MaterialCode}`);
    }
  } catch (error) {
    throw new Error(`Failed to soft-delete material: ${error.message}`);
  }
};

/**
 * Activates a previously soft-deleted or deactivated material.
 *
 * Sets isActive = true and deletionFlag = false.
 *
 * @param {object} srv - The CAP service instance
 * @param {object} req - The CAP request object
 * @param {string} req.data.MaterialCode - Material identifier
 * @param {string} req.data.CompanyCode  - Company code
 * @param {string} req.data.PlantCode    - Plant code
 * @returns {Promise<void>} Resolves when activation is successful
 * @throws {Error} If update fails
 */
const onQueryActivateMaterial = async (srv, req) => {
  const { MaterialModel } = srv.entities;
  const { MaterialCode, CompanyCode, PlantCode } = req.data;

  try {
    const updated = await UPDATE(MaterialModel)
      .set({
        isActive: true,
        deletionFlag: false,
      })
      .where({
        MaterialCode,
        CompanyCode,
        PlantCode,
      });

    if (updated === 0) {
      throw new Error(`Material not found: ${MaterialCode}`);
    }
  } catch (error) {
    throw new Error(`Failed to activate material: ${error.message}`);
  }
};

/**
 * Deactivates a material record by setting its active status to false.
 *
 * This function performs a soft deactivation of the material identified by
 * the combination of MaterialCode, CompanyCode, and PlantCode. It only updates
 * the `isActive` flag to `false` without affecting the deletion flag.
 *
 * If no matching record is found, an error is thrown.
 *
 * @param {object} srv - The CAP service instance providing access to entities and transaction context
 * @param {object} req - The CAP request object containing input parameters
 * @param {string} req.data.MaterialCode - The unique material identifier (mandatory)
 * @param {string} req.data.CompanyCode  - The company code associated with the material (mandatory)
 * @param {string} req.data.PlantCode    - The plant code associated with the material (mandatory)
 * @returns {Promise<void>} Resolves when the deactivation is successfully applied
 * @throws {Error} If no matching material record is found
 * @throws {Error} If the database update operation fails
 */
const onQueryDeactivateMaterial = async (srv, req) => {
  const { MaterialModel } = srv.entities;
  const { MaterialCode, CompanyCode, PlantCode } = req.data;

  try {
    const updated = await UPDATE(MaterialModel)
      .set({
        isActive: false,
      })
      .where({
        MaterialCode,
        CompanyCode,
        PlantCode,
      });

    // Check if any record was actually updated
    if (updated === 0) {
      throw new Error(
        `Material not found: ${MaterialCode} (Company: ${CompanyCode}, Plant: ${PlantCode})`,
      );
    }
  } catch (error) {
    // Re-throw with additional context for better debugging and error handling
    throw new Error(`Failed to deactivate material: ${error.message}`);
  }
};
//#endregion

module.exports = {
  onQueryGetMaterialList,
  onQueryUpdateMaterial,
  onQueryCreateMaterial,
  onQueryDeleteMaterial,
  onQueryActivateMaterial,
  onQueryDeactivateMaterial,
  onQueryGetCompany,
  onQueryGetCompanyByCode,
  onQueryGetPlant,
  onQueryCurrencyByCompany,
};
