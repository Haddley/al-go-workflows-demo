namespace Haddley.CustomerLocations;

codeunit 50202 "Map Style"
{
    procedure TileUrl(): Text
    begin
        // Google style r: a road map
        exit('https://mt{s}.google.com/vt/lyrs=r&x={x}&y={y}&z={z}');
    end;
}
