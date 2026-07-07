import {postSingleFile} from "@/hooks/backend_helper";
import {toast} from "sonner";

const uploadSingleImage = async (
    files,
    file_name,
    error=true
) => {
    const url = [];
    if (files?.length > 0) {
        for (let i = 0; i < files.length; i++) {
            if (files[i].url) {
                url.push(files[i].url);
                continue;
            }
            const payload = {file: files[i].originFileObj, file_name: file_name};
            try {
                let {data, success, message, errorMessage} = await postSingleFile(payload);
                if (success) {
                    toast.success(message || "File uploaded successfully")
                    url.push(data?.data);
                } else {
                    error && toast.success(errorMessage || "File uploaded successfully")
                }
            } catch (e) {
                console.log(e);
                error && toast.success(e?.message || "File uploaded successfully")
            }
        }
    }
    return url;
};

export default uploadSingleImage;
