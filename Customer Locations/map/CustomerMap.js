var map;
var marker;

function ShowLocation(latitude, longitude, customerName) {
    if (!map) {
        var container = document.getElementById('controlAddIn');
        var mapDiv = document.createElement('div');
        mapDiv.style.height = '100vh';
        container.appendChild(mapDiv);

        map = L.map(mapDiv);

        // The map style: Google hybrid, satellite pictures with road and place names
        L.tileLayer('https://mt{s}.google.com/vt/lyrs=y&x={x}&y={y}&z={z}', {
            subdomains: ['0', '1', '2', '3'],
            maxZoom: 20,
            attribution: 'Map data &copy; Google'
        }).addTo(map);
    }

    if (marker) {
        marker.remove();
        marker = null;
    }

    // A customer with no location gets a map of the world
    if (latitude === 0 && longitude === 0) {
        map.setView([20, 0], 1);
        return;
    }

    map.setView([latitude, longitude], 11);
    marker = L.marker([latitude, longitude]).addTo(map).bindPopup(customerName);
}
