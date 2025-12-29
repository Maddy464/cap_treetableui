// db/schema.cds
namespace my.app;

entity OrganizationalNodes {
    @Core.Immutable : true
    @Common.Label : 'Node ID'
    key ID          : String;
    @Common.Label : 'Node Name'
    name        : String;
    parent      : Association to OrganizationalNodes; // Self-association to parent
    @UI.Hidden: true // Hide internal fields in the UI
    DistanceFromRoot : Integer64; // Field to store the hierarchy level, populated by the back-end logic
    @UI.Hidden: true
    HasChild   : Boolean; // Indicates if node has children
    @UI.Hidden: true
    DrillState : String; // Tracks expand/collapse state
}
entity ProductsHierarchy {
    key ID                     : String;
    Parent                    : Association to ProductsHierarchy; // Self-association to parent
    @Common.Label : 'Product Name'
    Name                      : String;
    @Common.Label : 'Price'
    Price                     : Decimal;
    @UI.Hidden: true
    LimitedDescendantCount    : Integer64; // Field to store the number of descendants
    @UI.Hidden: true
    DistanceFromRoot          : Integer64; // Field to store the hierarchy level
    @UI.Hidden: true
    Matched                   : Boolean; // Indicates if the node matches the filter criteria
    @UI.Hidden: true
    MatchedDescendantCount    : Integer64; // Count of matched descendants
}entity Products {
    key ID                     : String;
    @Common.Label : 'Product Name'
    Name                      : String;
    @Common.Label : 'Category'
    Category                  : Association to ProductCategories; // Association to product category
    @Common.Label : 'Price'
    Price                     : Decimal;
    @UI.Hidden: true
    Stock                     : Integer64; // Field to store available stock
    @UI.Hidden: true
    Description               : String; // Field for product description
}entity ProductCategories {
    key ID                     : String;
    @Common.Label : 'Category Name'
    Name                      : String;
    @UI.Hidden: true
    Description               : String; // Field for category description
    HasChild                  : Boolean; // Indicates if category has subcategories
    SubCategories             : Composition of Products; // Field to store subcategories
}