namespace Haddley.CustomerLocations;

using Haddley.Maths;
using Microsoft.Foundation.Company;
using Microsoft.Sales.Customer;

codeunit 50200 "City Coordinates"
{
    procedure GetCoordinates(City: Text; var Latitude: Decimal; var Longitude: Decimal): Boolean
    begin
        case UpperCase(City) of
            'ATLANTA':
                begin
                    Latitude := 33.749;
                    Longitude := -84.388;
                end;
            'CHICAGO':
                begin
                    Latitude := 41.8781;
                    Longitude := -87.6298;
                end;
            'MIAMI':
                begin
                    Latitude := 25.7617;
                    Longitude := -80.1918;
                end;
            else
                exit(false);
        end;

        exit(true);
    end;

    procedure SetLocationFromCity(var Customer: Record Customer): Boolean
    var
        Latitude: Decimal;
        Longitude: Decimal;
    begin
        if not GetCoordinates(Customer.City, Latitude, Longitude) then
            exit(false);

        Customer.Latitude := Latitude;
        Customer.Longitude := Longitude;
        exit(true);
    end;

    procedure SetLocationsForAllCustomers()
    var
        Customer: Record Customer;
    begin
        if Customer.FindSet(true) then
            repeat
                if SetLocationFromCity(Customer) then
                    Customer.Modify();
            until Customer.Next() = 0;
    end;

    procedure DistanceFromCompanyInKm(Customer: Record Customer): Decimal
    var
        CompanyInformation: Record "Company Information";
        Maths: Codeunit Maths;
        CompanyLatitude: Decimal;
        CompanyLongitude: Decimal;
    begin
        if (Customer.Latitude = 0) and (Customer.Longitude = 0) then
            exit(0);
        if not CompanyInformation.Get() then
            exit(0);
        if not GetCoordinates(CompanyInformation.City, CompanyLatitude, CompanyLongitude) then
            exit(0);

        exit(Maths.DistanceInKm(CompanyLatitude, CompanyLongitude, Customer.Latitude, Customer.Longitude));
    end;
}
