"use client"
import React, {useEffect, useState} from 'react';
import ServiceLocationMap from "@/components/map";
import {Col, Form, Row, Spin} from "antd";
import PageTitle from "@/components/common/common/page-title";
import {useFetch, userAction} from "@/hooks/hooks";
import {
    getBusinessCategories,
    getUserBusinessProfileList, updateUserBusinessProfile,
} from "@/hooks/backend_helper";
import FormInput, {HiddenFormItem} from "@/components/form/input";
import FormSelect from "@/components/form/select";
import {Button} from "@/components/ui/button";
import {useSearchParams} from "next/navigation";
import moment from "moment";
import MultipleImageInput from "@/components/form/multiImage";
import uploadFiles from "@/hooks/uploadFiles";


const Page = () => {
    const [form] = Form.useForm();
    const searchParams = useSearchParams()
    const id = searchParams.get('id')
    const [categories, getCategories] = useFetch(getBusinessCategories, {onlyName: true});
    const [data, getData] = useFetch(getUserBusinessProfileList, {}, false);
    const [location, setLocation] = useState({lat: 0, lng: 0});
    const [imageUrls, setImageUrls] = useState()

    useEffect(()=>{
        if (id) {
            getData({_id: id})
            getCategories()
        }
    },[id])

    useEffect(() => {
        if(data?._id) {
            form.setFieldsValue({
                ...data,
                createdAt: data?.createdAt && moment(data?.createdAt).format('lll'),
                category: data?.category?._id,
                images: data?.images?.map((imageUrl,i) => ({
                    uid: `-${i+1}`,
                    name: "profile_image.png",
                    status: "done",
                    url: imageUrl,
                }))
            });
            setLocation({lat: form?.getFieldsValue()?.position?.lat, lng: form?.getFieldsValue()?.position?.lng});
        }
    }, [data?._id])

    const handleImageUpload = async (images) => {
        setImageUrls(images)
    }

    return (
        <div>
            <div className="bg-gray-50 p-4 rounded-md shadow-sm mb-10">
                <PageTitle title="Business Profile Information"/>
                <div className={"bg-white p-4 rounded-md shadow-sm"}>
                    <Form
                        form={form}
                        onFinish={async (values) => {
                            values.status = undefined;
                            values.images = undefined;
                            values.createdAt = undefined;
                            if (imageUrls) {
                                const image_dates = await uploadFiles(imageUrls, 'profile_image', false);
                                values.images = image_dates;
                            }
                            return userAction(updateUserBusinessProfile, values, () => getData({_id: id}))
                        }}
                        layout={"vertical"}
                    >
                        <div>
                            <h4 className={"border-b border-gray-400 pb-2 mb-3"}>Images</h4>
                            <Row>
                                <Col xs={24}>
                                    <MultipleImageInput
                                        name="images"
                                        required
                                        onChange={handleImageUpload}
                                        max={5}
                                    />
                                </Col>
                            </Row>
                        </div>
                        <HiddenFormItem name={"_id"} initialValue={""}/>
                        <Row gutter={16}>
                            <Col xs={8} md={6}>
                                <FormInput
                                    name={"uid"}
                                    label={"Business Profile ID"}
                                    type={"text"}
                                    readOnly={true}
                                    disableInput={true}
                                />
                            </Col>
                            <Col xs={8} md={6}>
                                <FormInput
                                    required
                                    name={"name"}
                                    label={"Name"}
                                    placeholder={"Enter your business profile name"}
                                    type={"text"}
                                />
                            </Col>
                            <Col xs={8} md={6}>
                                <FormInput
                                    required
                                    name={["contacts", "email"]}
                                    label={"Email"}
                                    placeholder={"Enter your email"}
                                    type={"email"}
                                />
                            </Col>
                            <Col xs={8} md={6}>
                                <FormInput
                                    required
                                    name={["contacts", "phone"]}
                                    label={"Phone"}
                                    placeholder={"Enter your phone number with country code"}
                                    type={"text"}
                                />
                            </Col>
                        </Row>
                        <Row gutter={16}>
                            <Col xs={8} md={6}>
                                <FormInput
                                    required
                                    name={["contacts", "website"]}
                                    label={"Website"}
                                    placeholder={"Enter your website URL"}
                                    type={"text"}
                                />
                            </Col>
                            <Col xs={8} md={6}>
                                <FormInput
                                    required
                                    name={"price"}
                                    label={"Price (₦)"}
                                    placeholder={"Enter service price"}
                                    type={"number"}
                                />
                            </Col>
                            <Col xs={8} md={6}>
                                <FormInput
                                    name={"status"}
                                    label={"Profile Status"}
                                    readOnly
                                    disableInput
                                />
                            </Col>
                            <Col xs={8} md={6}>
                                <FormInput
                                    name={"createdAt"}
                                    label={"CreatedAt"}
                                    readOnly
                                    disableInput
                                />
                            </Col>
                        </Row>
                        <FormInput
                            required
                            name={"description"}
                            label={"Description"}
                            placeholder={"Write a short description about your business profile"}
                            type={"textArea"}
                            rows={4}
                            cols={4}
                        />
                        <Row gutter={16}>
                            <Col xs={8} md={6}>
                                <FormInput
                                    required
                                    name={"address"}
                                    label={"Address"}
                                    placeholder={"Enter your business address"}
                                />
                            </Col>
                            <Col xs={8} md={6}>
                                <FormInput
                                    required
                                    name={["position", "lat"]}
                                    label={"Latitude"}
                                    placeholder={"Enter your location latitude"}
                                />
                            </Col>
                            <Col xs={8} md={6}>
                                <FormInput
                                    required
                                    name={["position", "lng"]}
                                    label={"Longitude"}
                                    placeholder={"Enter your location longitude"}
                                />
                            </Col>
                            <Col xs={8} md={6}>
                                <FormSelect
                                    name="category"
                                    label="Business Profile Category"
                                    placeholder="Select your category"
                                    required
                                    options={categories || []}
                                    clearable
                                />
                            </Col>
                        </Row>
                        <Button
                            className={"bg-button_color-light hover:bg-button_color-primary mt-3"}
                        >
                            Update Profile
                        </Button>
                    </Form>
                    <div className={"mt-10"}>
                        <ServiceLocationMap location={location} form={form}/>
                    </div>
                </div>
            </div>
        </div>
    );
};

export default Page;