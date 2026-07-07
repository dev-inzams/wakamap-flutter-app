"use client"
import {useState, useCallback, useEffect} from "react"
import {GoogleMap, useJsApiLoader, Marker} from "@react-google-maps/api"

const containerStyle = {
    width: "100%",
    height: "400px",
}
const center = {
    lat: 9.387398,
    lng: 7.877547,
}

export default function Map({location, form}) {
    const [marker, setMarker] = useState(null)

    useEffect(() => {
        if (location) {
            setMarker({
                lat: location.lat,
                lng: location.lng,
            })
        }
    }, [location])

    const {isLoaded} = useJsApiLoader({
        id: "google-map-script",
        googleMapsApiKey: process.env.google_map,
    })

    const onMapClick = useCallback((e) => {
        if (e.latLng) {
            setMarker({
                lat: e.latLng.lat(),
                lng: e.latLng.lng(),
            })
            form.setFieldsValue({
                position: {
                    lat: e.latLng.lat(),
                    lng: e.latLng.lng(),
                },
            })
        }
    }, [])

    if (!isLoaded) return <div>Loading...</div>

    return (
        <div>
            <GoogleMap
                mapContainerStyle={containerStyle}
                center={location || center}
                zoom={5}
                onClick={onMapClick}
            >
                {marker && <Marker position={marker}/>}
            </GoogleMap>
        </div>
    )
}

