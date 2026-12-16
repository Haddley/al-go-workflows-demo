namespace Haddley.CustomerLocations;

controladdin "Customer Map"
{
    RequestedHeight = 300;
    MinimumHeight = 300;
    HorizontalStretch = true;
    HorizontalShrink = true;

    Scripts = 'https://unpkg.com/leaflet@1.9.4/dist/leaflet.js', 'map/CustomerMap.js';
    StyleSheets = 'https://unpkg.com/leaflet@1.9.4/dist/leaflet.css';
    StartupScript = 'map/Startup.js';

    event ControlReady();
    procedure ShowLocation(Latitude: Decimal; Longitude: Decimal; CustomerName: Text; TileUrl: Text);
}
