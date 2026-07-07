import { useEffect, useState } from 'react';
import axios from "axios";
import swalAlert from "@/components/common/common/alert";
import {hideLoader, showLoader} from "@/components/common/common/preloader";
import {useRouter} from "next/navigation";

export const useFetch = (func, query = {}, load = true) => {
    const router = useRouter()
    const [data, setData] = useState();
    const [loading, setLoading] = useState(load)
    const [error, setError] = useState(false)
    const [errorMessage, setErrorMessage] = useState('')
    const [params, setParams] = useState({
        ...query,
        page: query?.page || 1,
        size: query?.size || 10,
    })

    useEffect(() => {
        if (load) {
            getData(params)
        }
    }, []);


    const getData = (query) => {
        setLoading(true)
        setError(false)
        setParams({ ...params, ...query })
        try{
            func({ ...params, ...query }).then(({ error, success, data, errorMessage, meta, ...rest }) => {
                setLoading(false)
                if (success === true) {
                    setData(data)
                } else {
                    setError(true)
                    setErrorMessage(errorMessage)
                    setData(undefined)
                }
                if (rest) {
                    if ((Object.values(rest) + "").replaceAll(',', '') === 'Unauthorized.') {
                        router.push('/login')
                    }
                }
            }).catch(e => {
                console.log(e)
            })
        }catch (e) {
            console.log(e)
            console.log(func)
        }
    }
    const clear = () => setData(undefined)
    return [data, getData, { query: params, loading, error, errorMessage, clear }];
}

export const userAction = async (func, data, reload, alert= true, t, res=true) => {
    showLoader()
    const { error, success, message, errorMessage, data: d } = await func({ ...data })
    hideLoader()
    if (success === true) {
        if (reload) {
            reload(res && d)
        }
        if (!!alert) {
            await swalAlert.success(!!t ? t(message) : message, t)
        }
    } else {
        if(errorMessage) {
            await swalAlert.error(!!t ? t(errorMessage) : errorMessage, t)
        } else {
            await swalAlert.error(!!t ? t(message) : message, t)
        }
    }
}

export const userActionConfirm = async (func, data, reload, message, confirmText, t, alert = true, res=true) => {
    const { isConfirmed } = await swalAlert.confirm(t ? t(message) : message, t ? t(confirmText) : confirmText, t)
    if (isConfirmed) {
        await userAction(func, data, reload, alert, t, res)
    }
}


export const useLocations = () => {
    const [date, setData] = useState({})
    useEffect(() => {
        (async () => {
            const { data } = await axios.get('/locations.json')
            setData(data)
        })()
    }, [])
    return date
}