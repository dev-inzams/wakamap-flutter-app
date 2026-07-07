/** @type {import('next').NextConfig} */
const nextConfig = {
    env: {
        google_map: process.env.NEXT_PUBLIC_GOOGLE_MAPS_API_KEY || "",
        BACKEND_URL: process.env.NODE_ENV === 'development' ?
            'http://localhost:8080/' :
            'https://api.dev.wakamap.com/',
    },
    images: {
        domains: [
            "dev.wakamap.com.s3.eu-west-3.amazonaws.com",
            "live.wakamap.com.s3.eu-west-3.amazonaws.com",
            "wakamap.com.s3.eu-west-3.amazonaws.com",
            "m.atcdn.co.uk",
            "static-new.lhw.com",
            "wakamaplive.s3.eu-west-3.amazonaws.com",
            "wakamapdev.s3.eu-west-3.amazonaws.com",
            "www.travelandleisure.com"
        ],
    },
};

export default nextConfig;
