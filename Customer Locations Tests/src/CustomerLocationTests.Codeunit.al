namespace Haddley.CustomerLocationsTests;

using Haddley.CustomerLocations;
using Microsoft.Foundation.Company;
using Microsoft.Sales.Customer;
using System.TestLibraries.Utilities;

codeunit 50250 "Customer Location Tests"
{
    Subtype = Test;

    var
        Assert: Codeunit "Library Assert";
        CityCoordinates: Codeunit "City Coordinates";

    [Test]
    procedure AtlantaCustomerGetsAtlantaCoordinates()
    var
        Customer: Record Customer;
    begin
        // [GIVEN] a test customer in Atlanta
        CreateCustomer(Customer, 'TEST-ATL', 'Atlanta');

        // [WHEN] I set the location from the city
        Assert.IsTrue(CityCoordinates.SetLocationFromCity(Customer), 'Atlanta is a known city');

        // [THEN] the customer has the coordinates of Atlanta
        Assert.AreEqual(33.749, Customer.Latitude, 'Latitude');
        Assert.AreEqual(-84.388, Customer.Longitude, 'Longitude');
    end;

    [Test]
    procedure UnknownCityLeavesTheLocationEmpty()
    var
        Customer: Record Customer;
    begin
        // [GIVEN] a test customer in a city that I have not listed
        CreateCustomer(Customer, 'TEST-XXX', 'Atlantis');

        // [THEN] nothing is filled in
        Assert.IsFalse(CityCoordinates.SetLocationFromCity(Customer), 'Atlantis is not a known city');
        Assert.AreEqual(0, Customer.Latitude, 'Latitude');
        Assert.AreEqual(0, Customer.Longitude, 'Longitude');
    end;

    [Test]
    procedure ExistingCustomersAreFilledFromTheirCity()
    var
        Customer: Record Customer;
    begin
        // [GIVEN] a test customer in Miami with no location
        CreateCustomer(Customer, 'TEST-MIA', 'Miami');

        // [WHEN] I fill all of the customers, as the install codeunit does
        CityCoordinates.SetLocationsForAllCustomers();

        // [THEN] the test customer has the coordinates of Miami
        Customer.Get('TEST-MIA');
        Assert.AreEqual(25.7617, Customer.Latitude, 'Latitude');
        Assert.AreEqual(-80.1918, Customer.Longitude, 'Longitude');
    end;

    [Test]
    procedure ChicagoCustomerIsAbout947KmFromACompanyInAtlanta()
    var
        CompanyInformation: Record "Company Information";
        Customer: Record Customer;
    begin
        // [GIVEN] my company is in Atlanta and a test customer is in Chicago
        CompanyInformation.Get();
        CompanyInformation.City := 'Atlanta';
        CompanyInformation.Modify();
        CreateCustomer(Customer, 'TEST-CHI', 'Chicago');
        CityCoordinates.SetLocationFromCity(Customer);

        // [THEN] the distance comes from the Maths app
        Assert.AreNearlyEqual(947.5, CityCoordinates.DistanceFromCompanyInKm(Customer), 1, 'Atlanta to Chicago');
    end;

    [Test]
    procedure ChangingTheCityMovesTheLocation()
    var
        Customer: Record Customer;
    begin
        // [GIVEN] a test customer with no location
        CreateCustomer(Customer, 'TEST-MOVE', '');

        // [WHEN] the city is entered
        Customer.Validate(City, 'Chicago');

        // [THEN] the location follows it
        Assert.AreEqual(41.8781, Customer.Latitude, 'Latitude');
        Assert.AreEqual(-87.6298, Customer.Longitude, 'Longitude');
    end;

    [Test]
    procedure TheMapAsksForTheRoadMapStyle()
    var
        MapStyle: Codeunit "Map Style";
    begin
        // [THEN] the tile address asks Google for style r
        Assert.IsTrue(StrPos(MapStyle.TileUrl(), 'lyrs=r&') > 0, 'The map should ask for style r');

        // [THEN] and no longer for the hybrid style y
        Assert.AreEqual(0, StrPos(MapStyle.TileUrl(), 'lyrs=y&'), 'The map should not ask for style y');
    end;

    local procedure CreateCustomer(var Customer: Record Customer; CustomerNo: Code[20]; CustomerCity: Text[30])
    begin
        Customer.Init();
        Customer."No." := CustomerNo;
        Customer.Name := 'Test customer in ' + CustomerCity;
        Customer.City := CustomerCity;
        Customer.Insert();
    end;
}
