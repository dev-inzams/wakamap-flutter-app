/* eslint-disable @typescript-eslint/ban-ts-comment */
/* eslint-disable @typescript-eslint/no-explicit-any */
import {DeleteObjectCommand, PutObjectCommand, S3, GetObjectCommand, S3Client} from "@aws-sdk/client-s3";
import {getSignedUrl} from "@aws-sdk/s3-request-presigner";
import {generateID} from "./helpers";
import config from "../config";

const awsBucket = config.node_env === "development" ? config.aws_dev_bucket_name : config.aws_live_bucket_name;

export const s3UploadFiles = async (files: any, folder: string) => {
    if (files.length === 0) return Promise.resolve([])
    const s3 = new S3();
    const params = files.map((file: any) => {
        return {
            ACL: 'public-read',
            Bucket: awsBucket,
            Key: `${config.website_name}-storage/${folder}/${generateID('', 8)}-${file.name}`.split(' ').join('-'),
            Body: file.data
        }
    });
    return await Promise.all(params.map(async (param: any) => {
        await s3.send(new PutObjectCommand(param))
        return `https://${awsBucket}.s3.${config.aws_region}.amazonaws.com/${param.Key}`
    }));
}

export const s3DeleteFiles = async (files: any) => {
    if (files.length === 0) return Promise.resolve()
    const s3 = new S3();
    const params = files.map((file: any) => {
        return {
            Bucket: awsBucket,
            Key: file.replace(`https://${awsBucket}.s3.${config.aws_region}.amazonaws.com/`, ''),
        }
    });
    return await Promise.all(params.map(async (param: any) => await s3.send(new DeleteObjectCommand(param))));
}

export const s3UploadFile = async (file: any, folder: string) => {
    const s3 = new S3();
    const randNumber = generateID('', 8)
    const params = {
        ACL: 'public-read',
        Bucket: awsBucket,
        Key: `${config.website_name}-storage/${folder}/${randNumber}-${file.name}`.split(' ').join('-'),
        Body: file.data
    }
    // @ts-ignore
    await s3.send(new PutObjectCommand(params))
    return `https://${awsBucket}.s3.${config.aws_region}.amazonaws.com/${params.Key}`
}


/*
  Private files
*/
// expiresIn -> seconds
export async function preSignedUrlAWS(filePath: string, expiresIn = 3600) {
    if (!filePath) return;
    const keyName = `https://${config.aws_private_bucket_name}.s3.${config.aws_region}.amazonaws.com/`;
    const command = new GetObjectCommand({
        Bucket: config.aws_private_bucket_name,
        Key: filePath?.split(keyName)[1],
    });
    try {
        const configure = {
            region: config.aws_region as string,
            credentials: {
                accessKeyId: config.aws_access_key_id as string,
                secretAccessKey: config.aws_secret_access_key as string,
            },
        }
        const s3Client = new S3Client(configure)
        const url = await getSignedUrl(s3Client as any, command as any, {expiresIn});
        return url || undefined
    } catch (error) {
        console.error('Error generating pre-signed URL:', error);
    }
}

export const s3PrivateUploadFile = async (file: any, folder: string) => {
    const s3 = new S3();
    const randNumber = generateID('', 8)
    const params = {
        Bucket: config.aws_private_bucket_name,
        Key: `${config.website_name}-storage/${folder}/${randNumber}-${file.name}`.split(' ').join('-'),
        Body: file.data
    }
    // @ts-ignore
    await s3.send(new PutObjectCommand(params))
    return `https://${config.aws_private_bucket_name}.s3.${config.aws_region}.amazonaws.com/${params.Key}`
}

export const s3PrivateUploadFiles = async (files: any, folder: string) => {
    if (files.length === 0) return Promise.resolve([])
    const s3 = new S3();
    const params = files.map((file: any) => {
        return {
            Bucket: config.aws_private_bucket_name,
            Key: `${config.website_name}-storage/${folder}/${generateID('', 8)}-${file.name}`.split(' ').join('-'),
            Body: file.data
        }
    });
    return await Promise.all(params.map(async (param: any) => {
        await s3.send(new PutObjectCommand(param))
        return `https://${config.aws_private_bucket_name}.s3.${config.aws_region}.amazonaws.com/${param.Key}`
    }));
}