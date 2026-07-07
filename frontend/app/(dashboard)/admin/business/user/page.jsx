"use client"
import React from 'react';
import {useFetch, userActionConfirm} from "@/hooks/hooks";
import {
    delUser,
    getBusinessUserList,
    updateUser
} from "@/hooks/backend_helper";
import Table, {TableImage} from "@/components/common/common/table";
import PageTitle from "@/components/common/common/page-title";
import {useRouter} from "next/navigation";
import {Select} from "antd";

const BusinessUser = () => {
    const router = useRouter()
    const [users, getUsers, {loading, error}] = useFetch(getBusinessUserList);

    const statuses = {
        pending: "Pending",
        approved: "Approved",
        cancelled: "Cancelled",
        suspended: "Suspended",
    }

    const colors = {
        pending: "text-blue-600",
        approved: "text-emerald-600",
        cancelled: "text-amber-600",
        suspended: "text-red-600",
    }

    let columns = [
        {
            dataField: 'images', text: 'Images',
            formatter: d => <TableImage url={d || "/assets/profile.png"}/>
        },
        {
            dataField: 'name', text: 'Name',
            formatter: name => <span className='capitalize'>{name}</span>
        },
        {
            dataField: 'email', text: 'Email',
            formatter: email => <span className=''>{email}</span>
        },
        {
            dataField: 'phone', text: 'Phone',
            formatter: phone => <span className='capitalize'>{phone}</span>
        },
        {
            dataField: 'status', text: 'Status',
            formatter: (status, data) => (<Select
                style={{
                    width: "200px",
                    color: status === "approved" ?? "#58d68d"
                }}
                onChange={e => userActionConfirm(
                    updateUser,
                    {_id: data?._id, status: e},
                    getUsers,
                    'Do you want to update this user status?',
                    'Yes',
                    "",
                    true,
                    false,
                )}
                options={[
                    {
                        value: "pending",
                        label: <span className={"text-blue-600"}>Pending</span>,
                    },
                    {
                        value: "approved",
                        label: <span className={"text-emerald-600"}>Approved</span>,
                    },
                    {
                        value: "cancelled",
                        label: <span className={"text-amber-600"}>Cancelled</span>,
                    },
                    {
                        value: "suspended",
                        label: <span className={"text-red-600"}>Suspended</span>,
                    },
                ]}
                placeholder={<span className={colors[status]}>{statuses[status]}</span>}
            />)
        },
    ];

    return (
        <section>
            <div className="bg-gray-50 p-4 rounded-md shadow-sm">
                <PageTitle title="Business User List"/>
                <Table
                    columns={columns}
                    data={users}
                    pagination={true}
                    noActions={false}
                    indexed={true}
                    shadow={false}
                    onView={data => {
                        router.push(`/admin/business/user/view?id=${data?._id}`)
                    }}
                    onDelete={delUser}
                    onReload={getUsers}
                    error={error}
                    loading={loading}
                />
            </div>
        </section>
    );
};

export default BusinessUser;