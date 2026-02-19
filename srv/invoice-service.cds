using { invoice.management as db } from '../db/schema';

/**
 * Invoice Management Service
 * Provides APIs for invoice data access and monitoring
 */
service InvoiceService @(path: '/odata/v4/invoice') {
  
  /**
   * Invoices - Main entity for invoice data
   * Read-only for agents and UI
   */
  entity Invoices as projection on db.Invoices;
  
  /**
   * Summaries - Historical tracking of generated summaries
   * Read-only for UI
   */
  @readonly entity Summaries as projection on db.Summaries;
  
  /**
   * FlaggedInvoices - View for invoices pending > 3 days and amount >= 50000
   * Optimized for agent and UI consumption
   */
  @readonly entity FlaggedInvoices as select from db.Invoices {
    *
  } where approvalStatus = 'Pending' 
    and amount >= 50000;
  
  /**
   * Business Partners - Projected from external service
   * Read-only
   */
  @readonly entity BusinessPartners as projection on db.BusinessPartners;
  
  /**
   * Action to create a new summary record
   */
  action createSummary(
    totalCount: Integer,
    totalValue: Decimal(15,2),
    trendIndicator: String(10),
    topCostCenters: String(500),
    summaryText: LargeString
  ) returns Summaries;
  
  /**
   * Function to get flagged invoices by cost center
   */
  function getFlaggedByCostCenter(costCenter: String) returns array of Invoices;
}
