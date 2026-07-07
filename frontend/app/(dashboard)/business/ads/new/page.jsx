"use client"
import React, {useState} from 'react';
import {Col, Form, Row} from "antd";
import PageTitle from "@/components/common/common/page-title";
import {useFetch, userAction} from "@/hooks/hooks";
import {
    createBusinessUserAds,
    fetchBusinessProfileListByToken,
} from "@/hooks/backend_helper";
import FormInput from "@/components/form/input";
import FormSelect from "@/components/form/select";
import {Button} from "@/components/ui/button";
import {useRouter} from "next/navigation";
import MultipleImageInput from "@/components/form/multiImage";
import uploadFiles from "@/hooks/uploadFiles";
import {useUser} from "@/contexts/profile";
import {toast} from "sonner";
import {getPerDayTimes} from "@/lib/utils";


const Page = () => {
    const {user} = useUser();
    const [form] = Form.useForm();
    const router = useRouter()
    const [businessProfile, getBusinessProfile] = useFetch(fetchBusinessProfileListByToken, {onlyName: true, size: 500});
    const [imageUrls, setImageUrls] = useState()

    const handleImageUpload = async (images) => {
        setImageUrls(images)
    }

    return (
        <div>
            <div className="bg-gray-50 p-4 rounded-md shadow-sm mb-10">
                <PageTitle title="Create New Ads"/>
                <div className={"bg-white p-4 rounded-md shadow-sm"}>
                    <Form
                        form={form}
                        onFinish={async (values) => {
                            toast.info('processing...', {duration: 3000});
                            values.banner_images = undefined;
                            values.business_user = user?._id;
                            values.budget = +values.budget;
                            if (imageUrls) {
                                const image_dates = await uploadFiles(imageUrls, 'profile_image', false);
                                values.banner_images = image_dates;
                            }
                            try {
                                return await userAction(createBusinessUserAds, values, () => {
                                    toast.success("New Ads created successfully", {duration: 3000});
                                    router.push('/business/ads')
                                })
                            } catch (error) {
                                toast.error("Failed to create! Please try again.", {duration: 3000});
                            }
                        }}
                        layout={"vertical"}
                    >
                        <div>
                            <h4 className={"border-b border-gray-400 pb-2 mb-3"}>Banner Image</h4>
                            <Row>
                                <Col xs={24}>
                                    <p className={"py-2 inline-block italic"}>Recommended image size: 4:3 ratio (w:h) </p>
                                    <MultipleImageInput
                                        name="banner_images"
                                        required
                                        onChange={handleImageUpload}
                                        max={1}
                                    />
                                </Col>
                            </Row>
                        </div>
                        <Row gutter={16}>
                            <Col xs={12}>
                                <FormSelect
                                    name="business_profile_service"
                                    label="Business Profile Category"
                                    placeholder="Select your category"
                                    required
                                    options={businessProfile?.docs || []}
                                    clearable
                                />
                            </Col>
                            <Col xs={12}>
                                <FormInput
                                    required
                                    name={"coupon_code"}
                                    label={"Add Coupon code"}
                                    placeholder={"Enter service price"}
                                    type={"text"}
                                />
                            </Col>
                        </Row>
                        <Row gutter={16}>
                            <Col xs={12}>
                                <FormInput
                                    required
                                    name={["time_range", "start"]}
                                    label={"Time Range (Start)"}
                                    placeholder={"Select start time"}
                                    type={"date"}
                                />
                            </Col>
                            <Col xs={12}>
                                <FormInput
                                    required
                                    name={["time_range", "end"]}
                                    label={"Time Range (End)"}
                                    placeholder={"Select end time"}
                                    type={"date"}
                                />
                            </Col>
                        </Row>
                        <FormSelect
                            name="per_day_frequency_display"
                            label="Per Day How Mush Time"
                            placeholder="Select ad frequency that you want to show"
                            required
                            options={getPerDayTimes()}
                            clearable
                        />
                        <div>
                            <FormInput
                                required
                                name={"budget"}
                                label={"Amount (₦)"}
                                placeholder={"Enter your budget"}
                                type={"number"}
                            />
                        </div>
                        <Button
                            className={"bg-button_color-light hover:bg-button_color-primary mt-3"}
                        >
                            Create & Request for Payment
                        </Button>
                    </Form>
                </div>
            </div>
        </div>
    );
};

export default Page;