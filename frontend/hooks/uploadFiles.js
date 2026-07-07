import {toast} from "sonner";
import axios from "axios";

const uploadFiles = async (
    files,
    file_name,
    error = true
) => {
    let urls = [];
    const formData = new FormData();
    formData.append("file_name", file_name);
    for (let i = 0; i < files.length; i++) {
        if(files[i].originFileObj) {
            formData.append("files", files[i].originFileObj);
        } else if (files[i].url) {
            urls.push(files[i].url);
        }
    }
    try {
        const token = localStorage.getItem("token");
        const response = await axios.post(process.env.BACKEND_URL + 'api/v1/file/multiple-file-upload', formData, {
            headers: {
                "Content-Type": "multipart/form-data",
                Authorization: `Bearer ${token}`,
            },
        });
        if(response?.data?.success) {
            urls.push(...response.data?.data?.data);
            error && toast.success("File uploaded successfully")
        } else {
            error && toast.success("Failed to upload file")
        }
    } catch (e) {
        console.log(e);
        error && toast.success(e?.message || "File uploaded successfully")
    }
    return urls;
};

export default uploadFiles;
