"use client"
import React, {useEffect} from 'react';
import PageTitle from "@/components/common/common/page-title";
import {useRouter, useSearchParams} from "next/navigation";
import {useFetch, userActionConfirm} from "@/hooks/hooks";
import {fetchNotificationList, getUserList, sendNotification} from "@/hooks/backend_helper";
import Table, {TableImage} from "@/components/common/common/table";
import {Checkbox, Select} from "antd";
import {Button} from "@/components/ui/button";
import {useI18n} from "@/contexts/i18n";
import moment from "moment";
import {toast} from "sonner";

const Page = () => {
    const i18n = useI18n();
    const router = useRouter();
    const [notifications, getNotification] = useFetch(fetchNotificationList, {}, false);
    const [users, getUsers, {loading, error}] = useFetch(getUserList);
    const searchParams = useSearchParams();
    const _id = searchParams.get('_id');
    const [checkedAll, setCheckedAll] = React.useState();
    const [selectedUsers, setSelectedUsers] = React.useState([]);

    useEffect(() => {
        if(_id) {
            getNotification({_id})
        }
    }, [_id])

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

    const onChange = (e, _id) => {
        if(e === true) {
            setSelectedUsers(pre => [...new Set([...pre, _id])]);
        } else {
            setSelectedUsers(pre => pre.filter(id => id !== _id));
        }
    };

    useEffect(() => {
        if(checkedAll) {
            setSelectedUsers([])
        }
    }, [checkedAll]);

    let columns = [
        {
            dataField: '_id', text: <Checkbox onChange={e => setCheckedAll(pre => pre = e?.target?.checked === false ? undefined : true)} />,
            formatter: _id => <Checkbox
                checked={checkedAll ? true : selectedUsers?.find(d => d === _id) === _id}
                onChange={e => onChange(e?.target?.checked, _id)}
            />
        },
        {
            dataField: 'image', text: 'Image',
            formatter: d => <TableImage url={d  || "/assets/profile.png"}/>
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
            formatter: (status, data) => <span className={colors[status]}>{statuses[status]}</span>
        },
        {
            dataField: 'createdAt', text: 'CreatedAt',
            formatter: createdAt => <span className=''>{moment(createdAt).format('lll')}</span>
        },
    ];

    const action = (
        <div className="flex items-center justify-end gap-2">
            <Select
                size={'large'}
                style={{
                    width: "200px",
                }}
                onChange={e => {
                    getUsers({sort: e})
                }}
                options={[
                    {
                        value: "new_user",
                        label: <span className={"text-blue-600"}>New User</span>,
                    },
                    {
                        value: "old_user",
                        label: <span className={"text-emerald-600"}>Old User</span>,
                    },
                    // {
                    //     value: "active_user",
                    //     label: <span className={"text-emerald-600"}>Active User</span>,
                    // },
                    // {
                    //     value: "heavy_subscribers",
                    //     label: <span className={"text-orange-600"}>Heavy Subscribers</span>,
                    // },
                ]}
                placeholder={"Sorted by"}
                allowClear={true}
            />
            <Select
                size={'large'}
                style={{
                    width: "200px",
                }}
                onChange={e => {
                    getUsers({status: e})
                }}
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
                placeholder={"Filter User"}
                allowClear={true}
            />
            <Button className="bg-button_color-light hover:bg-button_color-primary"
                    onClick={() => {
                        if(!checkedAll && selectedUsers?.length === 0) {
                            return toast.warning("Please select at least one user");
                        }
                        const payload = {
                            type: checkedAll ? "all" : 'selected_users',
                            selected_users: selectedUsers,
                            title: notifications?.title,
                            message: notifications?.message,
                            from: "control_panel",
                            msg_type: "general",
                        }
                        return userActionConfirm(
                            sendNotification,
                            payload,
                            getUsers,
                            `Do you want to send a notification to ${checkedAll ? "all users" : "the selected users"}?`,
                            'Send',
                            "",
                            true,
                            false,
                        )
                    }}
            >
                {!!i18n && i18n?.t("Send Notification")}
            </Button>
        </div>)

    return (
        <div>
            <div className="bg-gray-50 p-4 rounded-md shadow-sm">
                <PageTitle title="Management User & Notification"/>
                <div className="bg-white p-4 rounded-md shadow-sm">
                    <h4 className={'font-semibold'}>Title: {notifications?.title || ""}</h4>
                    <p>Message: {notifications?.message || ""}</p>
                </div>
                <div className="bg-white p-4 rounded-md shadow-sm mt-5">
                    <Table
                        columns={columns}
                        data={users}
                        action={action}
                        pagination={true}
                        noActions={false}
                        indexed={true}
                        shadow={false}
                        onReload={getUsers}
                        error={error}
                        loading={loading}
                        onView={data => {
                            router.push(`/admin/user/view?id=${data?._id}`)
                        }}
                    />
                </div>
            </div>
        </div>
    );
};

export default Page;