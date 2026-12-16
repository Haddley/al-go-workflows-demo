namespace Haddley.CustomerLocations;

using Microsoft.Sales.Customer;

tableextension 50200 "Customer Location" extends Customer
{
    fields
    {
        field(50200; Latitude; Decimal)
        {
            Caption = 'Latitude';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 6;
            MinValue = -90;
            MaxValue = 90;
        }
        field(50201; Longitude; Decimal)
        {
            Caption = 'Longitude';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 6;
            MinValue = -180;
            MaxValue = 180;
        }

        // When the City changes, move the customer on the map
        modify(City)
        {
            trigger OnAfterValidate()
            var
                CityCoordinates: Codeunit "City Coordinates";
            begin
                if not CityCoordinates.SetLocationFromCity(Rec) then begin
                    Rec.Latitude := 0;
                    Rec.Longitude := 0;
                end;
            end;
        }
    }
}
