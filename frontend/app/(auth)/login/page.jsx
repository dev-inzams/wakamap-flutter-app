"use client"
import {toast} from "sonner"
import {Button} from '@/components/ui/button';
import {Checkbox} from '@/components/ui/checkbox';
import {Form, Input, Modal, Space} from 'antd';
import Image from 'next/image';
import {useState} from 'react';
import {useRouter} from "next/navigation";
import {userLogin} from "@/hooks/backend_helper";
import ReCAPTCHA from "react-google-recaptcha";

const Login = () => {
    const [terms, setTerms] = useState()
    const router = useRouter();
    const [captcha, setCaptcha] = useState();

    const onFinish = async (values) => {
        const toastId = toast.loading('Logging in...');
        values.terms_conditions = terms;
        try {
            const result = await userLogin(values);
            if (result?.success === true) {
                localStorage.setItem("token", result?.data?.accessToken);
                if (result?.data?.user?.role === "admin") {
                    toast.success("Logged in successfully", {id: toastId, duration: 2000});
                    router.push("/admin")
                } else if (result?.data?.user?.role === "business") {
                    toast.success("Logged in successfully", {id: toastId, duration: 2000});
                    router.push("/business")
                }
            } else {
                toast.error(result?.errorMessage || "Login failed! Please try again.", {id: toastId, duration: 2000})
            }
        } catch (e) {
            toast.error(e?.message || 'Something went wrong', {id: toastId, duration: 2000})
        }
    };

    return (
        <div className="flex justify-center items-center h-screen overflow-auto">
            <div className="bg-[#FFFFFF80] backdrop-blur opacity-100 border-[6px]
                overflow-auto rounded-md border-white w-full md:w-2/4 lg:w-3/5 h-[80%]
                flex flex-col justify-center"
            >
                <div className={"pt-5"}>
                    <div>
                        <Image
                            src={"/assets/logo.svg"}
                            width={200}
                            height={100}
                            className="mx-auto"
                            alt="logo"
                        />
                        <h1 className="text-[25px] mt-3 mb-5 font-semibold text-center">
                            Log In To Control Panel
                        </h1>
                    </div>
                    <div className={"md:mx-[20%] lg:mx-[25%] my-10 rounded-md"}>
                        <Form
                            onFinish={onFinish}
                            layout="vertical"
                            className=""
                        >
                            <Form.Item
                                label={<p className='font-semibold'>Email</p>}
                                name="identifier"
                                rules={[
                                    {
                                        required: true,
                                        message: "Please input your username!",
                                    },
                                ]}
                            >
                                <Input size="large" placeholder="Example@gmail.com"
                                       style={{backgroundColor: '#C9D8FF'}}/>
                            </Form.Item>
                            <Form.Item
                                label={<p className='font-semibold'>Password</p>}
                                name="password"
                                rules={[
                                    {
                                        required: true,
                                        message: "Please input your password!",
                                    },
                                ]}
                            >
                                <Input.Password size="large" placeholder="**************"
                                                style={{backgroundColor: '#C9D8FF'}}/>
                            </Form.Item>

                            <Space className="flex justify-between items-center w-full">
                                <Form.Item name="remember" valuePropName="checked" label={null}>
                                    <div className="flex items-center space-x-2">
                                        <Checkbox id="terms2" onCheckedChange={e => setTerms(e)}/>
                                        <label
                                            htmlFor="terms2"
                                            className="text-sm font-medium leading-none peer-disabled:cursor-not-allowed peer-disabled:opacity-70"
                                        >
                                            Remember Me
                                        </label>
                                    </div>
                                </Form.Item>
                                <Form.Item>
                                    <a
                                        href="#"
                                        className="text-[#1C3AA9] font-semibold hover:text-blue-700"
                                    >
                                        Forgot Password?
                                    </a>
                                </Form.Item>
                            </Space>

                            <div className="flex flex-col gap-7 justify-center items-center">
                                <ReCAPTCHA
                                    sitekey="6LdgnbcqAAAAAIWfhu7bkxu30WPUN-CUuyeDwq2A"
                                    onChange={(v) => setCaptcha(v)}
                                />
                                <Button
                                    className={`bg-button_color-primary w-[236px] h-[47px] hover:bg-button_color-light`}
                                    disabled={!captcha}
                                >
                                    Login
                                </Button>
                            </div>
                        </Form>

                        <div className={"pt-6 text-center flex justify-center gap-1"}>
                            <p>Don't have an account?</p>
                            <p onClick={() => router.push("/signup")}
                               className={"underline text-[#1C3AA9] font-semibold cursor-pointer"}>
                                SignUp
                            </p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    );
};

export default Login;