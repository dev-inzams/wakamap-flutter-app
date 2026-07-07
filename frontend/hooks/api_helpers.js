import axios from "axios";

const API_URL = process.env.BACKEND_URL + 'api/v1';


const axiosApi = axios.create({
    baseURL: API_URL,
    validateStatus: function (status) {
        return status >= 200 && status < 600;
    },
})


axios.interceptors.response.use(
    response => response,
    error => Promise.reject(error)
)


// for data fetching
export async function get(url, data, config = {}) {
    axiosApi.defaults.headers.common["Authorization"] = `Bearer ${localStorage.getItem('token') ?? ''}`;
    return await axiosApi.get(url, { ...config, params: data }).then(response => response.data)
}


// for data posting
export async function post(url, data, config = {}) {
    axiosApi.defaults.headers.common["Authorization"] = `Bearer ${localStorage.getItem('token') ?? ''}`;
    axiosApi.defaults.headers.common["Content-Type"] = "application/json";
    return await axiosApi.post(url, data, { ...config }).then(response => response.data)
}

export async function patch(url, data, config = {}) {
    axiosApi.defaults.headers.common["Authorization"] = `Bearer ${localStorage.getItem('token') ?? ''}`;
    axiosApi.defaults.headers.common["Content-Type"] = "application/json";
    return await axiosApi.patch(url, data, { ...config }).then(response => response.data)
}

export async function postForm(url, data, config = {}) {
    axiosApi.defaults.headers.common["Authorization"] = `Bearer ${localStorage.getItem('token') ?? ''}`
    axiosApi.defaults.headers.common["Content-Type"] = "multipart/form-data"
    let form = new FormData()
    for (let key in data) {
        form.append(key, data[key])
    }
    return axiosApi
        .post(url, form, {...config})
        .then(response => response.data)
}


// for data updating
export async function put(url, data, queryValue, config = {}) {
    axiosApi.defaults.headers.common["Authorization"] = `Bearer ${localStorage.getItem('token') ?? ''}`;
    return await axiosApi.put(url, { ...data }, { ...config, params: queryValue }).then(response => response.data)
}


// for data deleting
export async function del(url, data, config = {}) {
    axiosApi.defaults.headers.common["Authorization"] = `Bearer ${localStorage.getItem('token') ?? ''}`;
    return await axiosApi.delete(url, { ...config, params: data }).then(response => response.data)
}