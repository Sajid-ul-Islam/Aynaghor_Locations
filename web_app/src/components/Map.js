"use client";

import { useEffect, useState } from "react";
import { MapContainer, TileLayer, Marker, Popup } from "react-leaflet";
import "leaflet/dist/leaflet.css";
import Papa from "papaparse";
import L from "leaflet";

// Fix for default marker icon in React-Leaflet
delete L.Icon.Default.prototype._getIconUrl;
L.Icon.Default.mergeOptions({
    iconRetinaUrl:
        "https://unpkg.com/leaflet@1.7.1/dist/images/marker-icon-2x.png",
    iconUrl: "https://unpkg.com/leaflet@1.7.1/dist/images/marker-icon.png",
    shadowUrl: "https://unpkg.com/leaflet@1.7.1/dist/images/marker-shadow.png",
});

const DATA_URL =
    "https://docs.google.com/spreadsheets/d/e/2PACX-1vQyW2GaApIo_jB4Kbh5jv5aPuN-eIlb3P__-EC6bUHQvGf7siqPh04JfxfNYNFCg3VHwDUO1DSry4HT/pub?output=csv";

export default function Map() {
    const [locations, setLocations] = useState([]);

    useEffect(() => {
        Papa.parse(DATA_URL, {
            download: true,
            header: true,
            complete: (results) => {
                // Filter out invalid rows (missing lat/lng)
                const validData = results.data.filter(
                    (row) => row.Latitude && row.Longitude
                );
                setLocations(validData);
            },
            error: (err) => {
                console.error("Error parsing CSV:", err);
            },
        });
    }, []);

    // Default center: Bangladesh
    const center = [23.685, 90.3563];
    const zoom = 7;

    return (
        <MapContainer
            center={center}
            zoom={zoom}
            style={{ height: "100%", width: "100%" }}
        >
            <TileLayer
                attribution='&copy; <a href="https://www.openstreetmap.org/copyright">OpenStreetMap</a> contributors'
                url="https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png"
            />
            {locations.map((loc, index) => (
                <Marker
                    key={index}
                    position={[parseFloat(loc.Latitude), parseFloat(loc.Longitude)]}
                >
                    <Popup>
                        <b>Location:</b> {loc.Location} <br />
                        <b>Note:</b> {loc.Note}
                    </Popup>
                </Marker>
            ))}
        </MapContainer>
    );
}
