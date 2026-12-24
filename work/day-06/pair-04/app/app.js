const museum = [59.9398, 30.3320];
const theatre = [59.9275, 30.3354];
const map = L.map('map').setView([59.9343, 30.3331], 14);
L.tileLayer('https://tile.openstreetmap.org/{z}/{x}/{y}.png', {
  maxZoom: 19,
  attribution: '&copy; OpenStreetMap contributors'
}).addTo(map);
const pin = L.divIcon({ className: 'map-pin', html: '<span></span>', iconSize: [18, 18], iconAnchor: [9, 9] });
L.marker(museum, { icon: pin }).addTo(map).bindPopup('Русский музей');
L.marker(theatre, { icon: pin }).addTo(map).bindPopup('Александринский театр');
const mapLayers = {};
const vectorStyles = {
  water: { color: '#5897b8', weight: 1, fillColor: '#98cee0', fillOpacity: 0.6 },
  building: { color: '#7d7771', weight: 1, fillColor: '#c9c1b6', fillOpacity: 0.8 },
  transportation: { color: '#e5aa50', weight: 2, opacity: 0.75 },
  landcover: { color: '#82a77c', weight: 1, fillColor: '#b5c9a6', fillOpacity: 0.18 }
};
for (const [name, featureSet] of Object.entries(city)) {
  mapLayers[name] = L.geoJSON(featureSet, { style: vectorStyles[name] || {} }).addTo(map);
}
L.control.layers({}, mapLayers, { collapsed: false }).addTo(map);
const status = document.querySelector('#status');
const result = document.querySelector('#result');
let cafeLayer = L.layerGroup().addTo(map);
let routeLayer;

async function getJson(url) {
  const response = await fetch(url);
  if (!response.ok) throw new Error(`HTTP ${response.status}`);
  return response.json();
}

function showError(error) {
  status.textContent = 'Не удалось получить данные.';
  result.textContent = error.message;
}

document.querySelector('#cafes').addEventListener('click', async () => {
  status.textContent = 'Ищу кафе в радиусе 500 м…';
  const query = `[out:json][timeout:20];(node[amenity=cafe](around:500,${museum[0]},${museum[1]});way[amenity=cafe](around:500,${museum[0]},${museum[1]}););out center tags;`;
  try {
    const data = await getJson(`https://overpass-api.de/api/interpreter?data=${encodeURIComponent(query)}`);
    cafeLayer.clearLayers();
    const cafes = data.elements || [];
    for (const cafe of cafes) {
      const lat = cafe.lat ?? cafe.center?.lat;
      const lon = cafe.lon ?? cafe.center?.lon;
      if (lat == null || lon == null) continue;
      L.circleMarker([lat, lon], { radius: 7, color: '#b04e36' })
        .bindPopup(cafe.tags?.name || 'Кафе без названия').addTo(cafeLayer);
    }
    status.textContent = `Найдено объектов: ${cafes.length}.`;
    result.textContent = cafes.map(c => c.tags?.name || `OSM ${c.type} ${c.id}`).join('\n') || 'В радиусе нет отмеченных кафе.';
  } catch (error) { showError(error); }
});

document.querySelector('#route').addEventListener('click', async () => {
  status.textContent = 'Считаю маршрут…';
  try {
    const coords = `${museum[1]},${museum[0]};${theatre[1]},${theatre[0]}`;
    const data = await getJson(`https://router.project-osrm.org/route/v1/driving/${coords}?overview=full&geometries=geojson`);
    const route = data.routes?.[0];
    if (!route) throw new Error('Маршрут не найден');
    if (routeLayer) map.removeLayer(routeLayer);
    routeLayer = L.geoJSON(route.geometry, { style: { color: '#245cc4', weight: 5 } }).addTo(map);
    map.fitBounds(routeLayer.getBounds(), { padding: [20, 20] });
    const km = route.distance / 1000;
    const minutes = Math.round(route.duration / 60);
    const fare = Math.round(120 + km * 42);
    status.textContent = 'Маршрут построен.';
    result.textContent = `Русский музей → Александринский театр\nРасстояние: ${km.toFixed(2)} км\nВремя по графу OSRM: ${minutes} мин\nУчебная оценка поездки: 120 ₽ + 42 ₽/км = ${fare} ₽`;
  } catch (error) { showError(error); }
});

document.querySelector('#weather').addEventListener('click', async () => {
  status.textContent = 'Загружаю почасовой прогноз…';
  try {
    const data = await getJson(`https://api.open-meteo.com/v1/forecast?latitude=${museum[0]}&longitude=${museum[1]}&hourly=temperature_2m&forecast_days=3&timezone=Europe%2FMoscow`);
    const temps = data.hourly?.temperature_2m || [];
    const times = data.hourly?.time || [];
    const coldHours = temps.filter(value => value < 0).length;
    const bins = new Map();
    for (let i = 0; i < Math.min(temps.length, times.length); i++) {
      const cell = h3.latLngToCell(museum[0], museum[1], 8);
      bins.set(cell, (bins.get(cell) || 0) + (temps[i] < 0 ? 1 : 0));
    }
    const cell = [...bins.keys()][0];
    const boundary = h3.cellToBoundary(cell).map(([lat, lon]) => [lat, lon]);
    L.polygon(boundary, { color: '#4183a8', fillColor: '#76c7e8', fillOpacity: 0.18 }).addTo(map).bindPopup(`H3 ${cell}: ${coldHours} часов ниже 0 °C`);
    status.textContent = 'Расчёт выполнен по трёхдневному почасовому прогнозу.';
    result.textContent = `H3 resolution 8: ${cell}\nХолодных часов (< 0 °C): ${coldHours}\nТочка расчёта: ${museum[0]}, ${museum[1]}\nДиапазон API: ${times[0]} — ${times.at(-1)}`;
  } catch (error) { showError(error); }
});
