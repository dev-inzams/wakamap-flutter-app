"use client"
import {Button} from '@/components/ui/button';
import {Form, Input} from 'antd';
import Image from 'next/image';
import {useState} from 'react';
import {useRouter} from "next/navigation";
import FormInput from "@/components/form/input";
import {toast} from "sonner";
import {createBusinessAccount, getSiteSettings, sendOTP} from "@/hooks/backend_helper";
import {useFetch} from "@/hooks/hooks";
import { Modal } from 'antd';

const Signup = () => {
    const [data, getSetting, { error, loading }] = useFetch(getSiteSettings)
    const [signUpData, setSignUpData] = useState({});
    const router = useRouter();
    const [isModalOpen, setIsModalOpen] = useState(false);
    const [otpMsg, setOtpMsg] = useState('');

    const onFinish = async (values) => {
        if(!data) {
            toast.info('Data not found! Please try again.')
            return
        }
        setSignUpData(values);
        const toastId = toast.loading('Sending OTP...');
        try {
            const result = await sendOTP({
                "identifier": data?.otp_verification_type === "email" ? values?.email : values?.phone,
                "action": "signup"
            });
            if(result?.success === true) {
                toast.success(result?.message, {id: toastId, duration: 5000});
                setOtpMsg("* " + result?.message);
                setIsModalOpen(true)
            } else {
                if(result?.errorMessage === "OTP already sent! Please try after 3 minutes.") {
                    setIsModalOpen(true)
                }
                toast.error(result?.errorMessage || "Failed to send OTP! Please try again.", {id: toastId, duration: 5000})
            }
        } catch (e) {
            toast.error(e?.message || "Failed to send OTP! Please try again.", {id: toastId, duration: 5000})
        }
    };

    return (
        <div className="flex justify-center items-center h-screen overflow-auto">
            <div className="bg-[#FFFFFF80] backdrop-blur opacity-100 border-[6px] overflow-auto rounded-md border-white px-[15%] py-[3%]">
                <div>
                    <Image
                        src={"/assets/logo.svg"}
                        width={100}
                        height={80}
                        className="mx-auto"
                        alt="logo"
                    />
                    <h1 className="text-[25px] mt-3 mb-5 font-semibold text-center">
                        Sign Up for Your Business Account
                    </h1>
                </div>
                <div className={"border p-5 rounded-md"}>
                    <Form
                        onFinish={onFinish}
                        layout="vertical"
                        className=""
                    >
                        <FormInput
                            name="name"
                            label={<p className='font-semibold'>Full Name</p>}
                            placeholder="Enter your full name"
                            style={{backgroundColor: '#C9D8FF'}}
                            rules={[
                                {
                                    required: true,
                                    message: 'Enter your full name',
                                },
                            ]}
                        />
                        <FormInput
                            name="email"
                            label={<p className='font-semibold'>Email</p>}
                            placeholder="Enter your email"
                            style={{backgroundColor: '#C9D8FF'}}
                            rules={[
                                {
                                    required: true,
                                    message: 'Enter your email',
                                },
                            ]}
                        />
                        <FormInput
                            name="phone"
                            label={<p className='font-semibold'>Phone</p>}
                            placeholder="Enter your phone number with country code"
                            style={{backgroundColor: '#C9D8FF'}}
                            rules={[
                                {
                                    required: true,
                                    message: 'Enter your phone number',
                                },
                            ]}
                        />
                        <FormInput
                            name="password"
                            label={<p className='font-semibold'>Password</p>}
                            placeholder="Enter your password"
                            style={{backgroundColor: '#C9D8FF'}}
                            rules={[
                                {
                                    required: true,
                                    message: 'Please input your password!',
                                },
                            ]}
                            hasFeedback
                            type={'password'}
                        />
                        <FormInput
                            name="confirm_password"
                            label={<p className='font-semibold'>Confirm Password</p>}
                            placeholder="Enter your password"
                            style={{backgroundColor: '#C9D8FF'}}
                            rules={[
                                {
                                    required: true,
                                    message: 'Please confirm your password!',
                                },
                                ({getFieldValue}) => ({
                                    validator(_, value) {
                                        if (!value || getFieldValue('password') === value) {
                                            return Promise.resolve();
                                        }
                                        return Promise.reject(new Error('The new password that you entered do not match!'));
                                    },
                                }),
                            ]}
                            hasFeedback
                            dependencies={['password']}
                            type={'password'}
                        />
                        <div className="flex justify-center">
                            <Button className="bg-button_color-primary w-[236px] h-[47px] hover:bg-button_color-light">
                                Register
                            </Button>
                        </div>
                    </Form>
                    <div className={"text-center flex justify-center gap-1 mt-4"}>
                        <p>Already have an account?</p>
                        <p onClick={() => router.push("/login")}
                           className={"underline text-[#1C3AA9] font-semibold cursor-pointer"}>
                            Login
                        </p>
                    </div>
                </div>
            </div>
            <Modal
                title="Signup"
                open={isModalOpen}
                onCancel={() => setIsModalOpen(false)}
                footer={null}
            >
                <Form
                    onFinish={async (values) => {
                        const toastId = toast.loading('Signup processing...');
                        try {
                            const result = await createBusinessAccount({
                                ...signUpData,
                                ...values,
                                role: "business"
                            });
                            if(result?.success === true) {
                                toast.success("Registration successful! Please login.", {id: toastId, duration: 5000});
                                setIsModalOpen(false)
                                router.push("/login")
                            } else {
                                toast.error(result?.errorMessage || "Registration failed! Please try again.", {id: toastId, duration: 3000})
                            }
                        } catch (e) {
                            toast.error(e?.message || "Registration failed! Please try again.", {id: toastId, duration: 3000})
                        }
                    }}
                    layout="vertical"
                    className=""
                >
                    <div className={"flex flex-col justify-center items-center mb-10"}>
                        <h4 className={"font-semibold mb-5"}>One-Time Password</h4>
                        <Form.Item
                            name="otp"
                        >
                            <Input.OTP
                                formatter={(str) => str?.toUpperCase()}

                                size={"large"}
                            />
                        </Form.Item>
                        <small className={"text-teal-700"}>{otpMsg || "Please check your phone or email address"}</small>
                        <small className={"text-orange-800"}>{"Remaining Time: 3 minutes"}</small>
                    </div>

                    <div className="flex justify-center">
                        <Button className="bg-button_color-primary w-[236px] h-[47px] hover:bg-button_color-light">
                            Verify OTP
                        </Button>
                    </div>
                </Form>
            </Modal>
        </div>
    );
};

export default Signup;