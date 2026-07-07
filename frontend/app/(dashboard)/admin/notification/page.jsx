"use client"
import React, {useState} from 'react';
import {useFetch, userAction} from "@/hooks/hooks";
import {
    addNotification,
    delNotification,
    fetchNotificationList,
    updateNotification
} from "@/hooks/backend_helper";
import Table from "@/components/common/common/table";
import {Form, Modal} from "antd";
import PageTitle from "@/components/common/common/page-title";
import {useI18n} from "@/contexts/i18n";
import FormInput, {HiddenFormItem} from "@/components/form/input";
import {Button} from "@/components/ui/button";
import DotLoader from "react-spinners/DotLoader";
import {useRouter} from "next/navigation";

const Notifications = () => {
    const router = useRouter();
    const [form] = Form.useForm();
    const i18n = useI18n();
    const [notifications, getNotification, {loading, error}] = useFetch(fetchNotificationList);
    const [isModalVisible, setIsModalVisible] = useState(false);
    const [isEdit, setIsEdit] = useState(false);
    const [loadingSpinner, setLoadSpinner] = useState(false);

    let columns = [
        {
            dataField: 'title', text: 'Title',
            formatter: title => <span className='capitalize'>{title}</span>
        },
        {
            dataField: 'message', text: 'Message',
            formatter: message => <span className='capitalize'>{message?.slice(1,100)}{message?.length >= 100 ? "..." : ""}</span>
        },
    ];

    let action = (
        <Button className="bg-button_color-light hover:bg-button_color-primary"
                onClick={() => {
                    form.resetFields();
                    setIsModalVisible(true);
                    setIsEdit(false)
                }}
        >
            {!!i18n && i18n?.t("Add Notification")}
        </Button>
    )

    return (
        <section>
            <div className="bg-gray-50 p-4 rounded-md shadow-sm">
                <PageTitle title="Notification List"/>
                <Table
                    columns={columns}
                    data={notifications}
                    pagination={true}
                    noActions={false}
                    action={action}
                    indexed={true}
                    shadow={false}
                    onView={data => router.push(`/admin/notification/send?_id=${data._id}`)}
                    onEdit={(data) => {
                        form.resetFields();
                        form.setFieldsValue({
                            ...data,
                        });
                        setIsModalVisible(true);
                        setIsEdit(true)
                    }}
                    onDelete={delNotification}
                    onReload={getNotification}
                    error={error}
                    loading={loading}
                />
            </div>

            <Modal
                title={isEdit ? "Update Notification" : `Add Notification`}
                open={isModalVisible}
                onCancel={() => setIsModalVisible(false)}
                destroyOnClose
                footer={null}
            >
                <Form
                    form={form}
                    onFinish={async (values) => {
                        setLoadSpinner(true)
                        if(values?._id) {
                            return userAction(updateNotification, values, () => {
                                setLoadSpinner(false)
                                getNotification()
                                setIsModalVisible(false);
                            })
                        } else {
                            delete values._id
                            const payload = {
                                title: values?.title,
                                message: values?.message,
                            }
                            return userAction(addNotification, payload, () => {
                                setLoadSpinner(false)
                                getNotification()
                                setIsModalVisible(false);
                            })
                        }
                        setLoadSpinner(false)
                    }}
                    layout='vertical'
                    className={'mt-3'}
                >
                    <HiddenFormItem name="_id"/>
                    <FormInput name='title' placeholder='Enter title' label='Title' required/>
                    <FormInput name="message" label="Message" textArea/>
                    <div className={'flex items-center gap-5 mt-10'}>
                        <Button className="bg-button_color-light hover:bg-button_color-primary">{isEdit ? "Update Notification" : "Add Notification"}</Button>
                        {
                            loadingSpinner === true &&
                            <div>
                                <DotLoader color="purple" size={20} className='ml-5'/>
                            </div>
                        }
                    </div>
                </Form>
            </Modal>
        </section>
    );
};

export default Notifications;