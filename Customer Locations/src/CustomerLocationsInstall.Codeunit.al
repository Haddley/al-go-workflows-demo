namespace Haddley.CustomerLocations;

codeunit 50201 "Customer Locations Install"
{
    Subtype = Install;

    trigger OnInstallAppPerCompany()
    var
        CityCoordinates: Codeunit "City Coordinates";
    begin
        // Fill in the existing customers from the City that they already have
        CityCoordinates.SetLocationsForAllCustomers();
    end;
}
