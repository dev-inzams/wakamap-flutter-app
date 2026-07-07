import redisClient from "../../redisClient";

/**
 *
 * Get Redis Data
 *
 */
export const getSingleRedisValue = async(key: string) => {
    try {
        const stringValue = await redisClient.get(key);
        return stringValue
    } catch (error) {
        console.log(error);
        return null;
    }
}

export const getSingleRedisObject = async(key: string) => {
    try {
        const objValue = await redisClient.get(key);
        if(objValue) {
            return JSON.parse(objValue);
        }
        return null;
    } catch (error) {
        console.log(error);
        return null;
    }
}

/**
 *
 * Set Redis Data
 * time in seconds
 *
 */
export const setSingleRedisKeyValue = async({key, value, time}: {key: string, value: any, time?: number }) => {
    try {
        if(time) {
            await redisClient.set(key, value?.toString(), {EX: time});
        } else {
            await redisClient.set(key, value?.toString());
        }
        return true;
    } catch (error) {
        console.log(error);
        return false
    }
}

export const setSingleRedisObject = async({key, value, time}: {key: string, value: any, time?: number }) => {
    try {
        if(time) {
            await redisClient.set(key, JSON.stringify(value), {EX: time});
        } else {
            await redisClient.set(key, JSON.stringify(value));
        }
        return true;
    } catch (error) {
        console.log(error);
        return false
    }
}


/**
 *
 * Delete Redis Data
 *
 */
export const delSingleRedisValue = async(key: string) => {
    try {
        await redisClient.del(key);
        return true;
    } catch (error) {
        console.log({error});
        return false;
    }
}