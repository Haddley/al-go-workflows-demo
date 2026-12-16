namespace Haddley.Maths;

using System.Utilities;

codeunit 50100 Maths
{
    procedure DistanceInKm(FromLatitude: Decimal; FromLongitude: Decimal; ToLatitude: Decimal; ToLongitude: Decimal): Decimal
    var
        Math: Codeunit Math;
        HaversineValue: Decimal;
    begin
        // The haversine formula: the distance between two points on a sphere
        HaversineValue :=
            Math.Sin(ToRadians(ToLatitude - FromLatitude) / 2) * Math.Sin(ToRadians(ToLatitude - FromLatitude) / 2) +
            Math.Cos(ToRadians(FromLatitude)) * Math.Cos(ToRadians(ToLatitude)) *
            Math.Sin(ToRadians(ToLongitude - FromLongitude) / 2) * Math.Sin(ToRadians(ToLongitude - FromLongitude) / 2);

        exit(Round(2 * EarthRadiusInKm() * Math.Atan2(Math.Sqrt(HaversineValue), Math.Sqrt(1 - HaversineValue)), 0.1));
    end;

    procedure PercentOf(Part: Decimal; Whole: Decimal): Decimal
    var
        ZeroWholeErr: Label 'The whole cannot be zero.';
    begin
        if Whole = 0 then
            Error(ZeroWholeErr);

        exit(Round(Part / Whole * 100, 0.01));
    end;

    local procedure ToRadians(AngleInDegrees: Decimal): Decimal
    var
        Math: Codeunit Math;
    begin
        exit(AngleInDegrees * Math.Pi() / 180);
    end;

    local procedure EarthRadiusInKm(): Decimal
    begin
        exit(6371);
    end;
}
