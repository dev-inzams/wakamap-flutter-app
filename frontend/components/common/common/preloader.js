import {useEffect} from "react";
import DotLoader from "react-spinners/DotLoader";

const RouteLoader = () => {
    const hide = () => {
        hideLoader()
    }
    useEffect(() => {
        hide()
    }, [])
    return (
        <div className="loader" id="main-loader">
            <Loader/>
        </div>
    )
}
export default RouteLoader

export const showLoader = () => {
    try {
        document.querySelector('#main-loader').style.visibility = 'visible'
    } catch (e) {

    }
}

export const hideLoader = () => {
    try {
        document.querySelector('#main-loader').style.visibility = 'hidden'
    } catch (e) {

    }
}

export const Loader = () => {
    return (
        <div className="inline-block">
            <div className="relative">
                <DotLoader
                    size={30}
                    color="#0A97B0"
                    aria-label="infinity-spin-loading"
                />
            </div>
        </div>
    )
}