const cds = require('@sap/cds');

module.exports = cds.service.impl(async function () {
    
    // Connect to external Business Partner service
    const ZVDTEST_BUSINESSPARTNER = await cds.connect.to('ZVDTEST_BUSINESSPARTNER');

    // Pass-through handler for BusinessPartners
    this.on('READ', 'BusinessPartners', async (req) => {
        try { 
            return await ZVDTEST_BUSINESSPARTNER.run(req.query); 
        }
        catch (error) { 
            console.error('Error reading from external Business Partner service:', error);
            // Fallback to local data if external service is down
            return cds.run(req.query); 
        }
    });

    // Handler for Invoices with BusinessPartner expansion
    this.on('READ', 'Invoices', async (req, next) => {
        
        // --- STEP A: Foreign Key Injection ---
        const columns = req.query.SELECT.columns;
        const expandIndex = columns?.findIndex(c => c.ref && c.ref[0] === 'businessPartner');

        if (columns && expandIndex > -1) {
            const hasForeignKey = columns.find(c => c.ref && c.ref[0] === 'businessPartner_BusinessPartnerUUID');
            if (!hasForeignKey) {
                columns.push({ ref: ['businessPartner_BusinessPartnerUUID'] });
            }
        }

        // --- STEP B: Run Local Query ---
        const invoices = await next();
        if (!invoices) return invoices;

        // --- STEP C: Manual Enrichment ---
        const asArray = Array.isArray(invoices) ? invoices : [invoices];

        if (expandIndex > -1) {
            await enrichInvoicesWithBusinessPartners(asArray, ZVDTEST_BUSINESSPARTNER);
        }

        return invoices;
    });

    // Handler for FlaggedInvoices with BusinessPartner expansion
    this.on('READ', 'FlaggedInvoices', async (req, next) => {
        
        // --- STEP A: Foreign Key Injection ---
        const columns = req.query.SELECT.columns;
        const expandIndex = columns?.findIndex(c => c.ref && c.ref[0] === 'businessPartner');

        if (columns && expandIndex > -1) {
            const hasForeignKey = columns.find(c => c.ref && c.ref[0] === 'businessPartner_BusinessPartnerUUID');
            if (!hasForeignKey) {
                columns.push({ ref: ['businessPartner_BusinessPartnerUUID'] });
            }
        }

        // --- STEP B: Run Local Query ---
        const invoices = await next();
        if (!invoices) return invoices;

        // --- STEP C: Manual Enrichment ---
        const asArray = Array.isArray(invoices) ? invoices : [invoices];

        if (expandIndex > -1) {
            await enrichInvoicesWithBusinessPartners(asArray, ZVDTEST_BUSINESSPARTNER);
        }

        return invoices;
    });
});

// Helper Function to Stitch Business Partner Data
async function enrichInvoicesWithBusinessPartners(invoices, bpService) {
    // 1. Collect Business Partner UUIDs
    const bpUUIDs = [...new Set(invoices.map(inv => inv.businessPartner_BusinessPartnerUUID).filter(id => id != null))];
    if (bpUUIDs.length === 0) return;

    // 2. Fetch Remote Business Partner Data
    try {
        const remoteBusinessPartners = await bpService.run(
            SELECT.from('ZVDTEST_BUSINESSPARTNER.BusinessPartner')
                .where({ BusinessPartnerUUID: { in: bpUUIDs } })
        );

        // 3. Map & Merge
        const bpMap = new Map(remoteBusinessPartners.map(bp => [bp.BusinessPartnerUUID, bp]));
        invoices.forEach(invoice => {
            if (invoice.businessPartner_BusinessPartnerUUID && bpMap.has(invoice.businessPartner_BusinessPartnerUUID)) {
                invoice.businessPartner = bpMap.get(invoice.businessPartner_BusinessPartnerUUID);
            }
        });
    } catch (error) {
        console.error('Error enriching invoices with business partners:', error);
        // Continue without enrichment if external service fails
    }
}
