"use client"
import React, {useState} from 'react';
import ServiceLocationMap from "@/components/map";
import {Col, Form, Row} from "antd";
import PageTitle from "@/components/common/common/page-title";
import {useFetch, userAction} from "@/hooks/hooks";
import {
    createUserBusinessProfile,
    getBusinessCategories,
} from "@/hooks/backend_helper";
import FormInput from "@/components/form/input";
import FormSelect from "@/components/form/select";
import {Button} from "@/components/ui/button";
import {useRouter} from "next/navigation";
import MultipleImageInput from "@/components/form/multiImage";
import uploadFiles from "@/hooks/uploadFiles";
import {useUser} from "@/contexts/profile";
import {toast} from "sonner";


const Page = () => {
    const {user} = useUser();
    const [form] = Form.useForm();
    const router = useRouter()
    const [categories, getCategories] = useFetch(getBusinessCategories, {onlyName: true});
    const [imageUrls, setImageUrls] = useState()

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
                            const toastId = toast.loading('processing...');
                            values.images = undefined;
                            values.business_user = user?._id;
                            values.price = +values.price;
                            values.position = {
                                lat: +values.position?.lat,
                                lng: +values.position?.lng,
                            };
                            if (imageUrls) {
                                const image_dates = await uploadFiles(imageUrls, 'profile_image', false);
                                values.images = image_dates;
                            }
                           try {
                               return await userAction(createUserBusinessProfile, values, () => {
                                   toast.success("Profile created successfully", {id: toastId, duration: 3000});
                                   router.push('/business/profile')
                               })
                           } catch (error) {
                                toast.error("Failed to create! Please try again.", {id: toastId, duration: 3000});
                           }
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
                                        max={3}
                                    />
                                </Col>
                            </Row>
                        </div>
                        <Row gutter={16}>
                            <Col xs={8}>
                                <FormInput
                                    required
                                    name={"name"}
                                    label={"Name"}
                                    placeholder={"Enter your business profile name"}
                                    type={"text"}
                                />
                            </Col>
                            <Col xs={8}>
                                <FormInput
                                    required
                                    name={["contacts", "email"]}
                                    label={"Email"}
                                    placeholder={"Enter your email"}
                                    type={"email"}
                                />
                            </Col>
                            <Col xs={8}>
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
                            <Col xs={8}>
                                <FormInput
                                    required
                                    name={["contacts", "website"]}
                                    label={"Website"}
                                    placeholder={"Enter your website URL"}
                                    type={"text"}
                                />
                            </Col>
                            <Col xs={8}>
                                <FormInput
                                    required
                                    name={"price"}
                                    label={"Price (₦)"}
                                    placeholder={"Enter service price"}
                                    type={"number"}
                                />
                            </Col>
                            <Col xs={8}>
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
                            <Col xs={8}>
                                <FormInput
                                    required
                                    name={"address"}
                                    label={"Address"}
                                    placeholder={"Enter your business address"}
                                />
                            </Col>
                            <Col xs={8}>
                                <FormInput
                                    required
                                    name={["position", "lat"]}
                                    label={"Latitude"}
                                    placeholder={"Enter your location latitude"}
                                    type={"number"}
                                />
                            </Col>
                            <Col xs={8}>
                                <FormInput
                                    required
                                    name={["position", "lng"]}
                                    label={"Longitude"}
                                    placeholder={"Enter your location longitude"}
                                    type={"number"}
                                />
                            </Col>
                        </Row>
                        <Button
                            className={"bg-button_color-light hover:bg-button_color-primary mt-3"}
                        >
                            Add Profile
                        </Button>
                    </Form>
                    <div className={"mt-10"}>
                        <ServiceLocationMap form={form}/>
                    </div>
                </div>
            </div>
        </div>
    );
};

export default Page;