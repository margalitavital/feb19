namespace invoice.management;

using { managed, cuid } from '@sap/cds/common';
using { ZVDTEST_BUSINESSPARTNER as external } from '../srv/external/ZVDTEST_BUSINESSPARTNER';

/**
 * Business Partner projection from external service
 */
entity BusinessPartners as projection on external.BusinessPartner {
  key BusinessPartnerUUID,
  BusinessPartner,
  CompanyName,
  EmailAddress,
  PhoneNumber,
  BuPaApprovalStatus
};

/**
 * Invoice entity for storing invoice data
 */
entity Invoices : cuid, managed {
  invoiceNumber   : String(50) not null;
  vendorName      : String(255) not null;
  amount          : Decimal(15,2) not null;
  currency        : String(3) default 'USD';
  submissionDate  : DateTime not null;
  approvalStatus  : String(20) default 'Pending' @assert.enum: ['Pending', 'Approved', 'Rejected'];
  costCenter      : String(50) not null;
  department      : String(100);
  approverID      : String(50);
  approvalDate    : DateTime;
  daysPending     : Integer; // Calculated field
  // Association to Business Partner
  businessPartner : Association to one BusinessPartners;
}

/**
 * Summary entity for tracking weekly summaries
 */
entity Summaries : cuid, managed {
  generatedAt     : DateTime not null;
  totalCount      : Integer not null;
  totalValue      : Decimal(15,2) not null;
  trendIndicator  : String(10) @assert.enum: ['Up', 'Down', 'Stable'];
  topCostCenters  : String(500); // Stored as JSON array
  summaryText     : LargeString;
}
