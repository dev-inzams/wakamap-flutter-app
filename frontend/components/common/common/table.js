"use client";
import {FaEye, FaPencilAlt, FaTimes, FaTrashAlt} from "react-icons/fa";
import {Modal} from "antd";
import {useState} from "react";
import {Loader} from "./preloader";
import Pagination from "./pagination";
import {useUserContext} from "@/contexts/user";
import {useI18n} from "@/contexts/i18n";
import SearchInput from "@/components/form/search";
import {havePermission} from "@/lib/utils";
import {userActionConfirm} from "@/hooks/hooks";
import Image from "next/image";

const Table = (
    {
        columns,
        data,
        indexed,
        loading = false,
        noActions,
        actions,
        afterActions,
        action,
        onView,
        onEdit,
        onDelete,
        onReload,
        pagination = false,
        shadow = true,
        title,
        permission,
        noHeader = false,
        afterSearch,
        onSearchChange,
    }
) => {
    const i18n = useI18n()
    const user = useUserContext()

    const checkPermissions = name => {
        if (user?.role === 'admin') {
            return true
        }
        if (permission) {
            return havePermission(name, [user?.permission])
        }
        return true
    }

    let cols = noActions ? columns : [...columns, {
        text: 'Action',
        dataField: 'no_actions',
        className: 'w-auto text-right',
        formatter: (noActions, data) => {
            return (
                <div className="flex justify-end gap-3">
                    {actions && actions(data)}
                    {onView && (
                        <button className="btn btn-outline-success btn-sm focus:shadow-none border border-[#3498db] text-[#3498db] p-2 rounded hover:bg-[#3498db] hover:text-white"
                                title="View" onClick={() => onView(data)}>
                            <FaEye/>
                        </button>
                    )}
                    {data.disableEdit === 1 && !onView && data.disableDelete === 1 && !actions && '-'}
                    {onEdit && checkPermissions(permission + '_edit') && (data?.disableEdit !== 1) && (
                        <button className="border border-teal-500 text-emerald-600 p-2 rounded hover:bg-teal-500 hover:text-white focus:shadow-none"
                                title="Edit" onClick={() => onEdit(data)}>
                            <FaPencilAlt/>
                        </button>
                    )}
                    {onDelete && checkPermissions(permission + '_delete') && (data?.disableDelete !== 1) && (
                        <button className="border border-red-700 p-2 rounded hover:bg-red-700 text-red-600 hover:text-white focus:shadow-none"
                                title="Delete" onClick={async () => {
                            return await userActionConfirm(
                                onDelete,
                                {_id: data?._id},
                                onReload, 'Are you sure you want to delete?', 'Yes', i18n?.t)
                        }}>
                            <FaTrashAlt/>
                        </button>
                    )}
                    {afterActions && afterActions(data)}
                </div>
            )
        }
    }]


    return (
        <>
            <div className={`w-full bg-white ${shadow ? 'shadow-lg' : ''} rounded-sm mb-4`}>
                {noHeader || (
                    <header className="px-4 pt-3 pb-2 border-b border-gray-100 flex justify-between flex-wrap">
                        {title ? (
                            <>
                                {typeof title === 'string' ?
                                    <h4 className="text-base font-medium text-gray-700">{title}</h4> : title}
                            </>
                        ) : (
                            <div className="flex flex-wrap">
                                <SearchInput className="w-60" onChange={e => {
                                    onReload({search: e.target.value || undefined, page: 1})
                                    onSearchChange && onSearchChange(e.target.value || '')
                                }}/>
                                {afterSearch}
                            </div>
                        )}
                        {checkPermissions(permission + '_create') && action}
                    </header>
                )}
                <div className="p-3 relative">
                    <div className="overflow-x-auto">
                        <table className="table-auto w-full">
                            <thead className="text-xs font-semibold uppercase bg-gray-100 text-gray-500">
                            <tr>
                                {indexed && (
                                    <th className="p-2 whitespace-nowrap">
                                        <div className="font-semibold text-left">#</div>
                                    </th>
                                )}
                                {cols?.map((column, index) => (
                                    <th className="p-2 whitespace-nowrap" key={index}>
                                        <div
                                            className={`font-semibold text-left ${column?.className}`}>{!!i18n.t && i18n.t(column.text)}</div>
                                        <div style={{fontSize: 10}}>{column.description}</div>
                                    </th>
                                ))}
                            </tr>
                            </thead>
                            <tbody className="text-sm divide-y divide-gray-100">
                            {loading ? (
                                <tr>
                                    <td className="h-96 pb-16">
                                        <div className='absolute w-full flex justify-center'>
                                            <Loader />
                                        </div>
                                    </td>
                                </tr>
                            ) : (
                                <>
                                    {(pagination ? data?.docs : data)?.map((row, index) => (
                                        <tr key={index}>
                                            {indexed &&
                                                <td className="p-2 whitespace-nowrap text-gray-500">{(pagination ? (data?.page - 1) * data.limit : 0) + index + 1}</td>}
                                            {cols?.map((column, index) => (
                                                <td className={`p-2 whitespace-nowrap text-gray-500 ${column?.className || ''}`}
                                                    key={index}>
                                                    {column.formatter ? column.formatter(row[column.dataField], row) : (row[column.dataField] || '-')}
                                                </td>
                                            ))}
                                        </tr>
                                    ))}
                                </>
                            )}
                            </tbody>
                        </table>
                    </div>
                    {pagination && (
                        <div className="pt-3 mt-1 border-t">
                            <Pagination page={data?.page} total={data?.totalDocs}
                                        onSizeChange={size => onReload({size})} limit={data?.limit}
                                        totalPages={data?.totalPages} onPageChange={page => onReload({page})}/>
                        </div>
                    )}
                </div>
            </div>
        </>
    )
}
export default Table

export const TableImage = ({url}) => {
    const [image, setImage] = useState()
    return (
        <div className="w-inline-block h-8">
            <img role="button" src={url} alt="" onClick={() => setImage(url)}
                 style={{maxWidth: '100%', maxHeight: '100%'}}/>
            <Modal width={800} visible={image} onCancel={() => setImage(undefined)} footer={null}
                   bodyStyle={{padding: 0, zIndex: 60}}
                   closeIcon={<FaTimes size={18}
                                       className="bg-dark absolute inline-block right-4 rounded bg-gray-300 bg-opacity-25 text-white top-4"/>}>
                <img className="w-100" style={{minHeight: 400}} src={image} alt={''}/>
            </Modal>
        </div>
    )
}

// export const TableImage = ({url}) => {
//     const [image, setImage] = useState()
//     return (
//         <div>
//             {
//                 url &&
//                 // <Image
//                 //     alt="Image"
//                 //     src={url}
//                 //     height={50}
//                 //     width={50}
//                 //     onClick={() => setImage(url)}
//                 //     className={"cursor-pointer"}
//                 // />
//                 <img
//                     src={url}
//                     alt="Image"
//                     onClick={() => setImage(url)}
//                     style={{
//                         width: '10px',
//                         height: '100%',
//                     }}
//                 />
//             }
//             <Modal width={800} open={image} onCancel={() => setImage(undefined)} footer={null}
//                    style={{padding: 0, zIndex: 60}}
//                    closeIcon={<FaTimes size={18}
//                                        className="bg-dark absolute inline-block right-4 rounded bg-gray-300 bg-opacity-25 text-white top-4"/>}>
//                 <img className="w-100" style={{minHeight: 400}} src={image} alt={''}/>
//             </Modal>
//         </div>
//     )
// }
