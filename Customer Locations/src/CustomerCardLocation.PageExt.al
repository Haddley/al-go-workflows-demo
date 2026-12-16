namespace Haddley.CustomerLocations;

using Microsoft.Sales.Customer;

pageextension 50200 "Customer Card Location" extends "Customer Card"
{
    layout
    {
        addafter("Address & Contact")
        {
            group(CustomerLocation)
            {
                Caption = 'Location';

                field(Latitude; Rec.Latitude)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the latitude of the customer.';
                }
                field(Longitude; Rec.Longitude)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the longitude of the customer.';
                }
                field(DistanceFromCompany; DistanceFromCompanyKm)
                {
                    ApplicationArea = All;
                    Caption = 'Distance from us (km)';
                    Editable = false;
                    ToolTip = 'Specifies the distance from the city of the company to the customer.';
                }
            }
        }
        addfirst(factboxes)
        {
            part(CustomerMap; "Customer Map FactBox")
            {
                ApplicationArea = All;
                SubPageLink = "No." = field("No.");
            }
        }
    }

    actions
    {
        addlast(processing)
        {
            action(SetLocationFromCity)
            {
                ApplicationArea = All;
                Caption = 'Set Location from City';
                Image = Map;
                ToolTip = 'Fills in the latitude and longitude from the City field.';

                trigger OnAction()
                var
                    CityCoordinates: Codeunit "City Coordinates";
                begin
                    if CityCoordinates.SetLocationFromCity(Rec) then begin
                        Rec.Modify(true);
                        CurrPage.Update(false);
                    end else
                        Message(UnknownCityMsg, Rec.City);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        CityCoordinates: Codeunit "City Coordinates";
    begin
        DistanceFromCompanyKm := CityCoordinates.DistanceFromCompanyInKm(Rec);
    end;

    var
        DistanceFromCompanyKm: Decimal;
        UnknownCityMsg: Label 'I do not know the coordinates of %1.', Comment = '%1 = the city name';
}
