// Runs CustomerMap.js with stand-ins for Leaflet and the page, and records what it asks Leaflet to draw
const test = require('node:test');
const assert = require('node:assert');
const fs = require('node:fs');
const path = require('node:path');
const vm = require('node:vm');

function loadMap() {
    const tileAddresses = [];
    const layer = { addTo: () => layer };
    const map = { setView: () => map };
    const marker = { addTo: () => marker, bindPopup: () => marker, remove: () => {} };
    const page = {
        document: {
            getElementById: () => ({ appendChild: () => {} }),
            createElement: () => ({ style: {} })
        },
        L: {
            map: () => map,
            tileLayer: (address) => { tileAddresses.push(address); return layer; },
            marker: () => marker
        }
    };
    vm.createContext(page);
    const file = path.join(__dirname, '..', '..', 'Customer Locations', 'map', 'CustomerMap.js');
    vm.runInContext(fs.readFileSync(file, 'utf8'), page);
    return { page, tileAddresses };
}

test('the map draws its tiles from the address that AL sends', () => {
    const { page, tileAddresses } = loadMap();

    page.ShowLocation(41.8781, -87.6298, 'Trey Research', 'https://tiles.example/{z}/{x}/{y}?style=r');

    assert.deepStrictEqual(tileAddresses, ['https://tiles.example/{z}/{x}/{y}?style=r']);
});
