using { my.enterprise as db } from '../db/Schema';

@path: '/service/document-management'

service DocumentService {

    // Expose the main entity with Draft functionality enabled
    @odata.draft.enabled
    entity BusinessDocuments as projection on db.BusinessDocuments actions {
        
        // Bound action to progress the workflow/NFA process
        @cds.odata.bindingparameter.name: '_it'
        action approveDocument(comments: String) returns BusinessDocuments;
        
        @cds.odata.bindingparameter.name: '_it'
        action rejectDocument(comments: String) returns BusinessDocuments;
    };

    // Auto-exposed via the composition, but explicitly projected for direct access if needed
    entity DocumentItems as projection on db.DocumentItems;
    
    // Read-only projection for audit logs
    @readonly
    entity WorkflowHistory as projection on db.WorkflowHistory;

    // Read-only for UI dropdowns
    @readonly
    entity DocumentStatus as projection on db.DocumentStatus;

    // Unbound function for a centralized microservice call (e.g., generating the next sequence)
    function generateNextDocumentNumber() returns String;
}