namespace my.enterprise;

using { cuid, managed, sap.common.CodeList } from '@sap/cds/common';

// Main Business Object
entity BusinessDocuments : cuid, managed {
    documentNumber : String(50) @title: 'Document Number'; // Candidate for sequential number range logic
    title          : String(100);
    status         : Association to DocumentStatus default 'N';
    workflowStep   : Integer default 1; // Tracks progress for multi-step wizards
    
    // Composition handles the deep insert/update/delete automatically
    items          : Composition of many DocumentItems on items.parent = $self;
    history        : Composition of many WorkflowHistory on history.document = $self;
}

// Child Items
entity DocumentItems : cuid, managed {
    parent       : Association to BusinessDocuments;
    itemPosition : Integer;
    description  : String(255);
    quantity     : Decimal(10, 2);
}

// Audit & Workflow Tracking
entity WorkflowHistory : cuid, managed {
    document : Association to BusinessDocuments;
    action   : String(50);
    comments : String;
}

// Reusable Code List for Status Dropdowns
entity DocumentStatus : CodeList {
    key code : String(1) enum {
        New      = 'N';
        Draft    = 'D';
        Pending  = 'P';
        Approved = 'A';
        Rejected = 'R';
    };
}