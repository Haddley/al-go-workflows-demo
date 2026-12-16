namespace Haddley.CustomerLocations;

using Microsoft.Sales.Customer;

pageextension 50201 "Customer List Location" extends "Customer List"
{
    layout
    {
        addfirst(factboxes)
        {
            part(CustomerMap; "Customer Map FactBox")
            {
                ApplicationArea = All;
                SubPageLink = "No." = field("No.");
            }
        }
    }
}
