import axios from "axios";
import config from "../config";

type TDistance = {
    latitude: number;
    longitude: number;
}

export const getDistance = async (origin: TDistance, destination: TDistance) => {
    const source = `${origin?.latitude},${origin?.longitude}`;
    const target_destination = `${destination?.latitude},${destination?.longitude}`;
    const response = await axios.get('https://maps.googleapis.com/maps/api/distancematrix/json', {
        params: {
            origins: source,
            destinations: target_destination,
            key: config.google_api_key
        }
    })
    return response.data
}


export async function getMapDistance(source: TDistance, destination: TDistance) {
    const mode = 'driving';
    const url = `https://maps.googleapis.com/maps/api/distancematrix/json?origins=${source?.latitude},${source?.longitude}&destinations=${destination?.latitude},${destination?.longitude}&key=${config.google_api_key || ''}&mode=${mode}`;
    const request = await fetch(url)
    const {status, rows} = await request.json()
    if (status === 'OK') {
        return rows[0]?.elements[0]
    }
    return undefined
}


/*
    const source = {
        latitude: source?.lat,
        longitude: source?.lng,
    }
    const destination = {
        latitude: destination?.lat,
        longitude: destination?.lng,
    }
*/