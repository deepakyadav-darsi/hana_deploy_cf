const cds = require("@sap/cds");

class empsrv extends cds.ApplicationService {
    init() {
        const { demographics } = this.entities;

        // Validation for Create and Update
        this.before(['CREATE', 'UPDATE'], demographics, this.checkvalidation);

        // Validation for Delete
        this.before('DELETE', demographics, this.checkDeleteValidation);

        return super.init();
    }

    checkvalidation(req) {
        const { name, age } = req.data;
        if (!name || !age) {
            req.error(400, 'Name and Age are mandatory fields.');
        }
    }

    async checkDeleteValidation(req) {
        const { demographics } = this.entities;
        
        // 1. Fetch the record from the DB using the ID in the request
        // req.data contains the keys (e.g., { ID: ... })
        const record = await SELECT.one.from(demographics).where(req.data);

        // 2. Check if the record exists and if the 'role' field is empty/null
        if (record && !record.role) {
            return req.error(400, 'The record cannot be deleted because the Role is missing.');
        }
    }
}

module.exports = empsrv;