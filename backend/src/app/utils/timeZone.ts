import config from "../config";

export const timeZoneOffset = config.node_env === "dev" ? config.dev_bd_timezone : config.live_timezone;

export const timeZoneIANA = config.node_env === "dev" ? config.dev_bd_iana_timezone : config.live_iana_timezone;