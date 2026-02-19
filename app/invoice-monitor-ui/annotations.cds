using InvoiceService as service from '../../srv/invoice-service';

annotate service.FlaggedInvoices with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'invoiceNumber',
                Value : invoiceNumber,
            },
            {
                $Type : 'UI.DataField',
                Label : 'vendorName',
                Value : vendorName,
            },
            {
                $Type : 'UI.DataField',
                Label : 'amount',
                Value : amount,
            },
            {
                $Type : 'UI.DataField',
                Label : 'currency',
                Value : currency,
            },
            {
                $Type : 'UI.DataField',
                Label : 'submissionDate',
                Value : submissionDate,
            },
            {
                $Type : 'UI.DataField',
                Label : 'approvalStatus',
                Value : approvalStatus,
            },
            {
                $Type : 'UI.DataField',
                Label : 'costCenter',
                Value : costCenter,
            },
            {
                $Type : 'UI.DataField',
                Label : 'department',
                Value : department,
            },
            {
                $Type : 'UI.DataField',
                Label : 'approverID',
                Value : approverID,
            },
            {
                $Type : 'UI.DataField',
                Label : 'approvalDate',
                Value : approvalDate,
            },
            {
                $Type : 'UI.DataField',
                Label : 'daysPending',
                Value : daysPending,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Business Partner',
                Value : businessPartner.CompanyName,
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'BusinessPartnerFacet',
            Label : 'Business Partner Details',
            Target : '@UI.FieldGroup#BusinessPartnerGroup',
        },
    ],
    UI.FieldGroup #BusinessPartnerGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'Business Partner ID',
                Value : businessPartner.BusinessPartner,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Company Name',
                Value : businessPartner.CompanyName,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Email',
                Value : businessPartner.EmailAddress,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Phone',
                Value : businessPartner.PhoneNumber,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Approval Status',
                Value : businessPartner.BuPaApprovalStatus,
            },
        ],
    },
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'Invoice Number',
            Value : invoiceNumber,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Vendor Name',
            Value : vendorName,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Business Partner',
            Value : businessPartner.CompanyName,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Amount',
            Value : amount,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Currency',
            Value : currency,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Cost Center',
            Value : costCenter,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Days Pending',
            Value : daysPending,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Submission Date',
            Value : submissionDate,
        },
    ],
);
