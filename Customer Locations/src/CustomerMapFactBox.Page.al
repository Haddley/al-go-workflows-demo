namespace Haddley.CustomerLocations;

using Microsoft.Sales.Customer;

page 50200 "Customer Map FactBox"
{
    PageType = CardPart;
    SourceTable = Customer;
    Caption = 'Customer Map';

    layout
    {
        area(Content)
        {
            usercontrol(Map; "Customer Map")
            {
                ApplicationArea = All;

                trigger ControlReady()
                begin
                    MapIsReady := true;
                    ShowCustomer();
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        ShowCustomer();
    end;

    local procedure ShowCustomer()
    var
        MapStyle: Codeunit "Map Style";
    begin
        if MapIsReady then
            CurrPage.Map.ShowLocation(Rec.Latitude, Rec.Longitude, Rec.Name, MapStyle.TileUrl());
    end;

    var
        MapIsReady: Boolean;
}
