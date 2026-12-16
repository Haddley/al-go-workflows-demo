namespace Haddley.MathsTests;

using Haddley.Maths;
using System.TestLibraries.Utilities;

codeunit 50150 "Maths Tests"
{
    Subtype = Test;

    var
        Assert: Codeunit "Library Assert";
        Maths: Codeunit Maths;

    [Test]
    procedure DistanceFromAtlantaToChicago()
    var
        Distance: Decimal;
    begin
        // [WHEN] I ask for the distance from Atlanta to Chicago
        Distance := Maths.DistanceInKm(33.749, -84.388, 41.8781, -87.6298);

        // [THEN] it is about 947.5 km
        Assert.AreNearlyEqual(947.5, Distance, 1, 'Atlanta to Chicago');
    end;

    [Test]
    procedure DistanceFromAPointToItself()
    begin
        // [THEN] there is no distance from a point to itself
        Assert.AreEqual(0, Maths.DistanceInKm(33.749, -84.388, 33.749, -84.388), 'Atlanta to Atlanta');
    end;

    [Test]
    procedure PercentOfAPart()
    begin
        // [THEN] 1 of 8 is 12.5 percent
        Assert.AreEqual(12.5, Maths.PercentOf(1, 8), '1 of 8');
    end;

    [Test]
    procedure PercentOfRejectsAZeroWhole()
    begin
        // [WHEN] I divide by zero
        asserterror Maths.PercentOf(1, 0);

        // [THEN] I get my own error message
        Assert.ExpectedError('The whole cannot be zero.');
    end;
}
