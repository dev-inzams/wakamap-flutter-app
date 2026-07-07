'use client'
import React, {useEffect, useState, Suspense} from "react"
import {getProfile, updateUserProfile} from "@/hooks/backend_helper"
import PageTitle from "@/components/common/common/page-title";
import {Col, Form, Row, Skeleton, Spin} from 'antd';
import {useFetch, userAction} from "@/hooks/hooks";
import DotLoader from "react-spinners/DotLoader";
import FormInput, {HiddenFormItem} from "@/components/form/input";
import FormSelect from "@/components/form/select";
import {Button} from "@/components/ui/button";
import {colors, statuses} from "@/lib/utils";
import MultipleImageInput from "@/components/form/multiImage";
import uploadSingleImage from "@/hooks/uploadSingleImage";

const UserViewContent = () => {
    const [form] = Form.useForm();
    const [form2] = Form.useForm();
    const [user, getUser] = useFetch(getProfile)
    const [loading, setLoading] = useState(false)
    const [imageUrl, setImageUrl] = useState()

    useEffect(() => {
        if (user?._id) {
            form.setFieldsValue({
                ...user,
            });
            setImageUrl(user?.image)
        }
    }, [user?._id])

    useEffect(() => {
        form2.setFieldsValue({
            image: imageUrl ? [
                    {
                        uid: "-1",
                        name: "profile_image.png",
                        status: "done",
                        url: imageUrl,
                    },
                ]
                : [],
        });
    }, [imageUrl])

    const handleImageUpload = async (image) => {
        setLoading(true)
        if (image) {
            let image_data = await uploadSingleImage(image, 'profile_image', false);
            await updateUserProfile({_id: user?._id, image: image_data[0]})
            setImageUrl(image_data[0])
        }
        setLoading(false)
    }

    if (!user?._id) {
        return <div className={"flex items-center justify-center h-[80vh]"}>
            <DotLoader
                size={30}
                color="#0A97B0"
            />
        </div>
    }

    return (
        <div>
            <div className="bg-gray-50 p-4 rounded-md shadow-sm mb-10">
                <PageTitle title="User Information"/>
                <div className={"bg-white p-4 rounded-md shadow-sm"}>
                    <div>
                        <h4 className={"border-b border-gray-400 pb-2 mb-3"}>Image</h4>
                        <div className={"flex justify-between items-center"}>
                            <Form form={form2}>
                                <Row>
                                    <Col xs={24}>
                                        <MultipleImageInput
                                            name="image"
                                            required
                                            onChange={handleImageUpload}
                                        />
                                        {
                                            loading && <Spin fullscreen/>
                                        }
                                    </Col>
                                </Row>
                            </Form>
                            <h4>Account Status: <span
                                className={`${colors[user?.status]} border px-4 py-2 rounded-md`}>{statuses[user?.status]}</span>
                            </h4>
                        </div>
                    </div>
                    <div className={"mt-2"}>
                        <h4 className={"border-b border-gray-400 pb-2 mb-3"}>General Information</h4>
                        <div className={""}>
                            <Form
                                form={form}
                                onFinish={async (values) => {
                                    values.status = undefined;
                                    values.image = undefined;
                                    return userAction(updateUserProfile, values, () => getProfile())
                                }}
                                layout={"vertical"}
                            >
                                <HiddenFormItem name={"_id"} initialValue={user?._id}/>
                                <Row gutter={16}>
                                    <Col md={8}>
                                        <FormInput
                                            required
                                            name={"name"}
                                            label={"Name"}
                                            placeholder={"Enter your name"}
                                            type={"text"}
                                        />
                                    </Col>
                                    <Col md={8}>
                                        <FormInput
                                            required
                                            name={"email"}
                                            label={"Email"}
                                            placeholder={"Enter your email"}
                                            type={"email"}
                                        />
                                    </Col>
                                    <Col md={8}>
                                        <FormInput
                                            required
                                            name={"phone"}
                                            label={"phone"}
                                            placeholder={"Enter your phone number with country code"}
                                            type={"text"}
                                        />
                                    </Col>
                                </Row>
                                <Row gutter={16}>
                                    <Col md={8}>
                                        <FormInput
                                            required
                                            name={"status"}
                                            label={"Account Status"}
                                            placeholder={"Account status"}
                                            type={"text"}
                                            readOnly
                                            disableInput={true}
                                        />
                                    </Col>
                                    <Col md={8}>
                                        <FormSelect
                                            name="gender"
                                            label="Gender"
                                            placeholder="Select your gender"
                                            required
                                            options={[
                                                {label: "Male", value: "male"},
                                                {label: "Female", value: "female"},
                                                {label: "Other", value: "other"},
                                            ]}
                                            clearable
                                        />
                                    </Col>
                                    <Col md={8}>
                                        <FormInput
                                            required
                                            name={["address", "city"]}
                                            label={"City"}
                                            placeholder={"Enter your city"}
                                            type={"text"}
                                        />
                                    </Col>
                                </Row>
                                <Row gutter={16}>
                                    <Col md={8}>
                                        <FormInput
                                            required
                                            name={["address", "zip_code"]}
                                            label={"Zip Code"}
                                            placeholder={"Enter your zip_code"}
                                            type={"text"}
                                        />
                                    </Col>
                                    <Col md={8}>
                                        <FormInput
                                            required
                                            name={["address", "state"]}
                                            label={"State"}
                                            placeholder={"Enter your state"}
                                            type={"text"}
                                        />
                                    </Col>
                                    <Col md={8}>
                                        <FormInput
                                            required
                                            name={["address", "country"]}
                                            label={"Country"}
                                            placeholder={"Enter your country"}
                                            type={"text"}
                                        />
                                    </Col>
                                </Row>
                                <Row gutter={16}>
                                    <Col md={8}>
                                        <FormInput
                                            required
                                            name={["address", "present"]}
                                            label={"Present Address"}
                                            placeholder={"Enter your present address"}
                                            type={"text"}
                                        />
                                    </Col>
                                    <Col md={8}>
                                        <FormInput
                                            required
                                            name={["address", "permanent"]}
                                            label={"Permanent Address"}
                                            placeholder={"Enter your permanent address"}
                                            type={"text"}
                                        />
                                    </Col>
                                    <Col md={8}>
                                        <FormInput
                                            name={["social_links", "facebook"]}
                                            label={"Facebook Link"}
                                            placeholder={"Enter your facebook link"}
                                            type={"text"}
                                        />
                                    </Col>
                                </Row>
                                <Row gutter={16}>
                                    <Col md={8}>
                                        <FormInput
                                            name={["social_links", "twitter"]}
                                            label={"Twitter Link"}
                                            placeholder={"Enter your twitter link"}
                                            type={"text"}
                                        />
                                    </Col>
                                    <Col md={8}>
                                        <FormInput
                                            name={["social_links", "instagram"]}
                                            label={"Instagram Link"}
                                            placeholder={"Enter your instagram link"}
                                            type={"text"}
                                        />
                                    </Col>
                                    <Col md={8}>
                                        <FormInput
                                            name={["social_links", "linkedin"]}
                                            label={"Linkedin Link"}
                                            placeholder={"Enter your linkedin link"}
                                            type={"text"}
                                        />
                                    </Col>
                                </Row>
                                <Row gutter={16}>
                                    <Col md={8}>
                                        <FormInput
                                            name={["social_links", "youtube"]}
                                            label={"YouTube Link"}
                                            placeholder={"Enter your youtube link"}
                                            type={"text"}
                                        />
                                    </Col>
                                </Row>

                                <Button
                                    className={"bg-button_color-light hover:bg-button_color-primary"}
                                >
                                    Submit
                                </Button>
                            </Form>
                            <small className={"mt-2 block text-gray-700"}>* All updates are subject to approval from the control panel.</small>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    )
}

const UserView = () => {
    return (
        <Suspense fallback={<div><Skeleton active/></div>}>
            <UserViewContent/>
        </Suspense>
    )
}

export default UserView
