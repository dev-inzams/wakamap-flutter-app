"use client";
import React, {useEffect, useState} from "react";
import {Card, Col, Form, Row, Spin} from "antd";
import {useI18n} from "@/contexts/i18n";
import uploadSingleImage from "@/hooks/uploadSingleImage";
import {fetchSettings, updateSettings} from "@/hooks/backend_helper";
import PageTitle from "@/components/common/common/page-title";
import MultipleImageInput from "@/components/form/multiImage";
import FormInput from "@/components/form/input";
import PhoneNumberInput from "@/components/form/PhoneInput";
import FormSelect from "@/components/form/select";
import {currencyOptions} from "@/hooks/currencies";
import {Button} from "@/components/ui/button";
import {toast} from "sonner";


const AdminSettings = () => {
    const [form] = Form.useForm();
    const [settings, setSettings] = useState();
    const i18n = useI18n();
    const [imageUrl, setImageUrl] = useState("")
    const [loading, setLoading] = useState(false)
    const [submitLoading, setSubmitLoading] = useState(false)
    const [refresh, setRefresh] = useState(false)

    useEffect(() => {
        (async() => {
            const siteSettings = await fetchSettings();
            if(siteSettings?.success === true) {
                setSettings(siteSettings?.data);
            }
        })()
    }, [refresh]);

    useEffect(() => {
        form.setFieldsValue({
            ...settings,
            logo:
                settings?.logo && settings?.logo.length > 0
                    ? [
                        {
                            uid: "-1",
                            name: "logo.png",
                            status: "done",
                            url: settings?.logo,
                        },
                    ]
                    : [],
        });
        setImageUrl(settings?.logo)
    }, [settings]);

    const handleImageUpload = async (image) => {
        setLoading(true)
        if (image[0]?.status !== "uploading") {
            let logo = await uploadSingleImage(image, 'logo');
            setImageUrl(logo[0]);
            setLoading(false)
        }
    }

    const handleFinish = async (values) => {
        values.logo = imageUrl;
        const data = {
            ...values,
            _id: values?._id,
        };
        setSubmitLoading(true)
        const {success, message, errorMessage} = await updateSettings(data);
        if (success) {
            toast.success(message);
            setRefresh(true);
            setSubmitLoading(false)
        } else {
            toast.error(errorMessage);
            setSubmitLoading(false)
        }
    };

    return (
        <div>
            <PageTitle title={"Site Settings"}/>
            <Card>
                <Row>
                    <Col span={24}>
                        <Form form={form} layout="vertical" onFinish={handleFinish}>
                            <Row gutter={24}>
                                <Col xs={24}>
                                    <MultipleImageInput
                                        name="logo"
                                        label={i18n.t("Logo")}
                                        required
                                        onChange={handleImageUpload}
                                    />
                                    {
                                        loading && <Spin fullscreen/>
                                    }
                                </Col>
                                <Col md={12} xs={24}>
                                    <FormInput name="site_name" label={i18n.t("Site Name")} required/>
                                </Col>
                                <Col md={12} xs={24}>
                                    <FormInput name="email" label={i18n.t("Email")} required isEmail/>
                                </Col>
                                <Col md={12} xs={24}>
                                    <PhoneNumberInput
                                        name="phone"
                                        label={i18n.t("Phone Number")}
                                        required
                                        placeholder={i18n.t("Enter driver phone number")}
                                    />
                                </Col>
                                <Col md={12} xs={24}>
                                    <FormInput name="address" label={i18n.t("Address")} required/>
                                </Col>
                                <Col md={12} xs={24}>
                                    <FormSelect
                                        name="currency_code"
                                        label={"Currency"}
                                        placeholder={"Select currency"}
                                        options={currencyOptions?.map(currency => ({
                                            label: currency.label,
                                            value: currency.value
                                        }))}
                                        search
                                        required
                                    />
                                </Col>
                                <Col md={12} xs={24}>
                                    <FormInput name="currency_symbol" label={i18n.t("Currency Symbol")} required/>
                                </Col>

                                {/*<Col md={12} xs={24}>*/}
                                {/*    <FormInput name="map_key" label={i18n.t("Google Map Key")} required/>*/}
                                {/*</Col>*/}

                                <Col xs={24}>
                                    <FormInput
                                        name="description"
                                        label={i18n.t("Description")}
                                        required
                                        textArea
                                    />
                                </Col>

                                <Col xs={24}>
                                    <FormInput name="footer" label={i18n.t("Footer Copyright")} required/>
                                </Col>

                            </Row>

                            <Button loading={submitLoading} className="mt-4" type="primary">
                                {i18n.t("Submit")}
                            </Button>
                        </Form>
                    </Col>
                </Row>
            </Card>
        </div>
    );
};

export default AdminSettings;
