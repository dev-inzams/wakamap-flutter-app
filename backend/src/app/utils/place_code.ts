import axios from 'axios';
import config from '../config';

const GOOGLE_MAPS_API_KEY = config.google_api_key;

// Function to get Place Code from Latitude and Longitude
async function getPlaceCode(lat: number, lng: number): Promise<string | null> {
    try {
        const response = await axios.get(
            `https://maps.googleapis.com/maps/api/geocode/json`,
            {
                params: {
                    latlng: `${lat},${lng}`,
                    key: GOOGLE_MAPS_API_KEY
                }
            }
        );
        if (response.data.status === 'OK' && response.data.results.length > 0) {
            return response.data.results[0].place_id;
        }
        return null;
    } catch (error) {
        console.error('Error fetching place code:', error);
        return null;
    }
}

// Function to get Latitude, Longitude, and Address from Place Code
async function getLatLngAndAddressFromPlaceCode(placeCode: string): Promise<{
    lat: number;
    lng: number;
    address: string
} | null> {
    try {
        const response = await axios.get(
            `https://maps.googleapis.com/maps/api/geocode/json`,
            {
                params: {
                    place_id: placeCode,
                    key: GOOGLE_MAPS_API_KEY
                }
            }
        );
        if (response.data.status === 'OK' && response.data.results.length > 0) {
            const location = response.data.results[0].geometry.location;
            let address = response.data.results[0].formatted_address;
            // Remove plus codes from the address
            address = address?.replace(/^\S+\s/, '');
            return { lat: location.lat, lng: location.lng, address };
        }
        return null;
    } catch (error) {
        console.error('Error fetching lat/lng and address from place code:', error);
        return null;
    }
}


export {
    getPlaceCode,
    getLatLngAndAddressFromPlaceCode
}