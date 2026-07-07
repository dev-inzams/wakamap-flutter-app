import dotenv from 'dotenv';
import path from 'path';

// eslint-disable-next-line no-undef
const pathData = path.join(__dirname, `../../../.env.${process.env.NODE_ENV}`)
dotenv.config({ path: pathData });

export default {
    node_env: process.env.NODE_ENV,
    website_name: process.env.WEBSITE_NAME,

    port: process.env.PORT,
    dev_port: process.env.DEV_PORT,

    redis_live_url: process.env.REDIS_LIVE_URL,
    redis_dev_url: process.env.REDIS_DEV_URL,

    db_string: process.env.DB_STRING,

    bcrypt_salt_rounds: process.env.BCRYPT_SALT_ROUNDS,

    jwt_access_secret: process.env.JWT_ACCESS_SECRET,
    jwt_access_expires_in: process.env.JWT_ACCESS_EXPIRES_IN,

    jwt_refresh_secret: process.env.JWT_REFRESH_SECRET,
    jwt_refresh_expires_in: process.env.JWT_REFRESH_EXPIRES_IN,

    map_provider: process.env.MAP_PROVIDER,

    live_timezone: process.env.LIVE_TIMEZONE,
    dev_bd_timezone: process.env.DEV_BD_TIMEZONE,
    dev_bd_iana_timezone: process.env.DEV_BD_IANA_TIMEZONE,
    live_iana_timezone: process.env.LIVE_IANA_TIMEZONE,

    google_api_key: process.env.GOOGLE_API_KEY,

    international_mobile_country_code: process.env.INTERNATIONAL_MOBILE_COUNTRY_CODE,

    aws_private_bucket_name: process.env.AWS_PRIVATE_BUCKET_NAME,
    aws_live_bucket_name: process.env.AWS_LIVE_BUCKET_NAME,
    aws_dev_bucket_name: process.env.AWS_DEV_BUCKET_NAME,
    aws_access_key_id: process.env.AWS_ACCESS_KEY_ID,
    aws_secret_access_key: process.env.AWS_SECRET_ACCESS_KEY,
    aws_region: process.env.AWS_REGION,
}