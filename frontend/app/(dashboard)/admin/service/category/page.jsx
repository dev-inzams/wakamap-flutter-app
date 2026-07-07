"use client"
import React, {useState} from 'react';
import {useFetch, userAction} from "@/hooks/hooks";
import {
    addBusinessCategory,
    delBusinessCategory,
    getAdminBusinessCategories,
    postSingleFile,
    updateBusinessCategory
} from "@/hooks/backend_helper";
import Table, {TableImage} from "@/components/common/common/table";
import {Form, Modal, Switch} from "antd";
import PageTitle from "@/components/common/common/page-title";
import {useI18n} from "@/contexts/i18n";
import FormInput, {HiddenFormItem} from "@/components/form/input";
import ImageInput from "@/components/form/image";
import {Button} from "@/components/ui/button";
import DotLoader from "react-spinners/DotLoader";

const ServiceCategory = () => {
    const [form] = Form.useForm();
    const i18n = useI18n();
    const [categories, getCategories, {loading, error}] = useFetch(getAdminBusinessCategories);
    const [isModalVisible, setIsModalVisible] = useState(false);
    const [isEdit, setIsEdit] = useState(false);
    const [images, setImages] = useState()
    const [loadingSpinner, setLoadSpinner] = useState(false);

    let columns = [
        {
            dataField: 'image', text: 'Image',
            formatter: d => d && <TableImage url={d}/>
        },
        {
            dataField: 'name', text: 'Name',
            formatter: name => <span className='capitalize'>{name}</span>
        },
        {
            dataField: 'name', text: 'Active',
            formatter: (name, data) =>
                <Switch
                    className="text-black bg-[#5664d2] !rounded-full"
                    checkedChildren="Active"
                    unCheckedChildren="In-active"
                    checked={data?.status}
                    onChange={e => userAction(
                        updateBusinessCategory,
                        {
                            _id: data?._id,
                            status: e
                        },
                        () => getCategories())
                    }
                />
        }
    ];

    let action = (
        <Button className="bg-button_color-light hover:bg-button_color-primary"
                onClick={() => {
                    form.resetFields();
                    setIsModalVisible(true);
                    setIsEdit(false)
                    setImages(undefined)
                }}
        >
            {!!i18n && i18n?.t("Add Category")}
        </Button>
    )

    return (
        <section>
            <div className="bg-gray-50 p-4 rounded-md shadow-sm">
                <PageTitle title="Business Category"/>
                <Table
                    columns={columns}
                    data={categories}
                    pagination={true}
                    // actions={actions}
                    noActions={false}
                    action={action}
                    indexed={true}
                    shadow={false}
                    onEdit={(data) => {
                        form.resetFields();
                        form.setFieldsValue({
                            ...data,
                            image: data?.image
                        });
                        setImages(data?.image)
                        setIsModalVisible(true);
                        setIsEdit(true)
                    }}
                    onDelete={delBusinessCategory}
                    onReload={getCategories}
                    error={error}
                    loading={loading}
                />
            </div>

            <Modal
                title={isEdit ? "Update Business Category" : `Add Business Category`}
                open={isModalVisible}
                onCancel={() => setIsModalVisible(false)}
                destroyOnClose
                footer={null}
            >
                <Form
                    form={form}
                    onFinish={async (values) => {
                        setLoadSpinner(true)
                        if (typeof images === "object") {
                            const image = {_id: values?._id, file: images, file_name: 'category-' + Date.now()}
                            const {data} = await postSingleFile(image);
                            values.image = data?.data;
                        }
                        setLoadSpinner(false)
                        if(values?._id) {
                            return userAction(updateBusinessCategory, values, () => {
                                getCategories()
                                setIsModalVisible(false);
                            })
                        } else {
                            delete values._id
                            const payload = {
                                name: values?.name,
                                description: values?.description,
                                image: values?.image
                            }
                            return userAction(addBusinessCategory, payload, () => {
                                getCategories()
                                setIsModalVisible(false);
                            })
                        }
                    }}
                    layout='vertical'
                    className={'mt-3'}
                >
                    <HiddenFormItem name="_id"/>
                    <FormInput name='name' placeholder='Enter category name' label='Category Name' required/>
                    <FormInput name="description" label="Description" textArea/>
                    <ImageInput name={'image'} url={typeof images === "string" && images} value={images} onChange={e => setImages(e)}/>
                    <div className={'flex items-center gap-5 mt-10'}>
                        <Button className="bg-button_color-light hover:bg-button_color-primary">{isEdit ? "Update" : "Add Category"}</Button>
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

export default ServiceCategory;