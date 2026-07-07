"use client";

import React, { useState } from 'react';
import { Loader2 } from "lucide-react";
import { useToast } from "@/hooks/use-toast";
import BrandLogos from "@/components/BrandLogos";

const Page = () => {
    const [isSubmitting, setIsSubmitting] = useState(false);
    const { toast } = useToast();
    
    const [formData, setFormData] = useState({
        name: '',
        email: '',
        subject: '',
        phone: '',
        message: ''
    });

    const handleInputChange = (e) => {
        const { name, value } = e.target;
        setFormData(prev => ({
            ...prev,
            [name]: value
        }));
    };

    const handleSubmit = async (e) => {
        e.preventDefault();
        setIsSubmitting(true);

        // Basic validation
        if (!formData.name || !formData.email || !formData.message) {
            toast({
                title: "Validation Error",
                description: "Please fill in all required fields (Name, Email, and Message).",
                variant: "destructive",
            });
            setIsSubmitting(false);
            return;
        }

        // Email validation
        const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        if (!emailRegex.test(formData.email)) {
            toast({
                title: "Invalid Email",
                description: "Please enter a valid email address.",
                variant: "destructive",
            });
            setIsSubmitting(false);
            return;
        }

        try {
            // Use the backend URL from Next.js environment configuration
            const backendUrl = process.env.NODE_ENV === 'development' 
                ? 'http://localhost:8080/' 
                : 'https://api.dev.wakamap.com/';
            
            const response = await fetch(`${backendUrl}api/v1/contact-us/submit`, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json',
                },
                body: JSON.stringify(formData),
            });

            if (response.ok) {
                toast({
                    title: "Success!",
                    description: "Your message has been sent successfully. We'll get back to you soon!",
                    variant: "default",
                });
                
                // Reset form
                setFormData({
                    name: '',
                    email: '',
                    subject: '',
                    phone: '',
                    message: ''
                });
            } else {
                throw new Error('Failed to send message');
            }
        } catch (error) {
            console.error('Error sending message:', error);
            toast({
                title: "Error",
                description: "Failed to send your message. Please try again later.",
                variant: "destructive",
            });
        } finally {
            setIsSubmitting(false);
        }
    };
    return (
        <div className="py-5 sm:py-8 md:py-10">
            <section id="page-banner">
                <div className="container mx-auto px-4 sm:px-6 lg:px-8">
                    <h2 className="text-2xl sm:text-3xl md:text-4xl font-bold text-center mb-4 sm:mb-6">Connect With Friends</h2>
                </div>
            </section>

            <section id="discover-nearby">
                <div className="container mx-auto px-4 sm:px-6 lg:px-8 flex flex-col lg:flex-row items-center lg:justify-between gap-8 lg:gap-12 py-8 sm:py-12">
                    <div className="discover-nearby-left flex-1 w-full lg:w-auto section-left opacity-100 transform translate-x-0 transition-all duration-1000 ease-out">
                        <div className="introduction mb-8 sm:mb-10">
                            <h2 className="text-xl sm:text-2xl md:text-3xl font-bold mb-4 text-center lg:text-left">Stay Connected, Wherever You Go!</h2>
                            <p className="text-sm sm:text-base md:text-lg leading-relaxed text-gray-600 text-center lg:text-left">
                                Make socializing effortless with WakaApp. Share your live location, plan meetups, and
                                stay in touch with friends and family, no matter where you are. Connecting with loved
                                ones has never been easier.
                            </p>
                        </div>
                        
                        <div className="key-benefits mb-8 sm:mb-10">
                            <h2 className="text-xl sm:text-2xl md:text-3xl font-bold mb-4 text-center lg:text-left">Key Benefits</h2>
                            <ul className="list-disc list-inside space-y-2 mx-4 sm:mx-6 lg:mx-4 text-sm sm:text-base">
                                <li className="text-gray-600">Live location sharing for real-time tracking.</li>
                                <li className="text-gray-600">Easy meetup planning with precise navigation.</li>
                                <li className="text-gray-600">A secure and private way to stay in touch.</li>
                            </ul>
                        </div>

                        <div className="download-the-app text-center lg:text-left">
                            <h2 className="text-xl sm:text-2xl md:text-3xl font-bold mb-2">Download the App</h2>
                            <p className="text-sm sm:text-base text-gray-600 mb-4">Available on Google Play and App Store</p>
                            <div className="download-buttons flex flex-col sm:flex-row gap-3 sm:gap-4 mt-3 items-center lg:items-start justify-center lg:justify-start">
                                <a 
                                    href="https://apps.apple.com/us/app/waka-map/id6751460065"
                                    className="transition-transform hover:scale-105"
                                >
                                    <img className="h-12 sm:h-14 md:h-16 w-auto" src="assets/img/app-store.png" alt="App Store"/>
                                </a>
                                <a 
                                    href="https://play.google.com/store/apps/details?id=com.oduwaglobal.waka"
                                    className="transition-transform hover:scale-105"
                                >
                                    <img className="h-12 sm:h-14 md:h-16 w-auto" src="assets/img/playstore.png" alt="Play Store"/>
                                </a>
                            </div>
                        </div>
                    </div>
                    
                    <div className="discover-nearby-right flex-1 w-full lg:w-auto section-right opacity-100 transform translate-x-0 transition-all duration-1000 ease-out">
                        <div className="flex justify-center">
                            <img 
                                className="w-full max-w-sm sm:max-w-md md:max-w-md lg:max-w-md h-auto object-contain rounded-2xl shadow-xl" 
                                src="assets/img/Connect-With-Friends.png" 
                                alt="Connect With Friends"
                            />
                        </div>
                    </div>
                </div>
            </section>

            <section id="contact" className="bg-gray-50 py-8 sm:py-12 md:py-16">
                <div className="container mx-auto px-4 sm:px-6 lg:px-8">
                    <div className="contact section-bottom opacity-100 transform translate-x-0 transition-all duration-1000 ease-out max-w-4xl mx-auto">
                        <div className="text-center mb-8">
                            <span className="text-sm sm:text-base text-gray-500 block mb-2">
                                If you have any questions or feedback, please don't hesitate to contact us.
                            </span>
                            <h2 className="text-2xl sm:text-3xl md:text-4xl font-bold">Contact with us</h2>
                        </div>
                        
                        <form onSubmit={handleSubmit} className="space-y-6">
                            <div className="grid grid-cols-1 sm:grid-cols-2 gap-4 sm:gap-6">
                                <div className="space-y-2">
                                    <label htmlFor="name" className="block text-sm sm:text-base font-medium text-gray-700">Name *</label>
                                    <input 
                                        className="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-primary focus:border-transparent transition-colors text-sm sm:text-base" 
                                        type="text" 
                                        name="name" 
                                        id="name"
                                        value={formData.name}
                                        onChange={handleInputChange}
                                        placeholder="Enter your name"
                                        required
                                    />
                                </div>
                                <div className="space-y-2">
                                    <label htmlFor="email" className="block text-sm sm:text-base font-medium text-gray-700">Email *</label>
                                    <input 
                                        className="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-primary focus:border-transparent transition-colors text-sm sm:text-base" 
                                        type="email" 
                                        name="email" 
                                        id="email"
                                        value={formData.email}
                                        onChange={handleInputChange}
                                        placeholder="Enter your email"
                                        required
                                    />
                                </div>
                            </div>
                            
                            <div className="grid grid-cols-1 sm:grid-cols-2 gap-4 sm:gap-6">
                                <div className="space-y-2">
                                    <label htmlFor="subject" className="block text-sm sm:text-base font-medium text-gray-700">Subject</label>
                                    <input 
                                        className="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-primary focus:border-transparent transition-colors text-sm sm:text-base" 
                                        type="text" 
                                        name="subject" 
                                        id="subject"
                                        value={formData.subject}
                                        onChange={handleInputChange}
                                        placeholder="Enter your subject"
                                    />
                                </div>
                                <div className="space-y-2">
                                    <label htmlFor="phone" className="block text-sm sm:text-base font-medium text-gray-700">Phone</label>
                                    <input 
                                        className="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-primary focus:border-transparent transition-colors text-sm sm:text-base" 
                                        type="tel" 
                                        name="phone" 
                                        id="phone"
                                        value={formData.phone}
                                        onChange={handleInputChange}
                                        placeholder="Enter your phone"
                                    />
                                </div>
                            </div>
                            
                            <div className="space-y-2">
                                <label htmlFor="message" className="block text-sm sm:text-base font-medium text-gray-700">Message *</label>
                                <textarea 
                                    className="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-primary focus:border-transparent transition-colors text-sm sm:text-base resize-none" 
                                    name="message" 
                                    id="message" 
                                    rows="6"
                                    value={formData.message}
                                    onChange={handleInputChange}
                                    placeholder="Enter your message"
                                    required
                                ></textarea>
                            </div>
                            
                            <div className="flex justify-center pt-4">
                                <button 
                                    type="submit"
                                    disabled={isSubmitting}
                                    className="bg-primary hover:bg-primary/90 text-white px-8 py-3 rounded-lg font-medium transition-colors text-sm sm:text-base disabled:opacity-50 disabled:cursor-not-allowed flex items-center gap-2"
                                >
                                    {isSubmitting && <Loader2 className="h-4 w-4 animate-spin" />}
                                    {isSubmitting ? 'Sending...' : 'Submit Message'}
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            </section>

            <section id="brand-logo" className="py-8 sm:py-12 md:py-16">
                <div className="container mx-auto px-4 sm:px-6 lg:px-8 text-center">
                    <h2 className="text-xl sm:text-2xl md:text-3xl font-bold mb-8">WE WORKED WITH GLOBAL LARGEST BRAND</h2>
                    <div className="logo-carosel">
                        <BrandLogos />
                    </div>
                </div>
            </section>

            <section id="map" className="w-full">
                <iframe
                    src="https://www.google.com/maps/embed?pb=!1m14!1m12!1m3!1d14538.036278434305!2d88.62413395!3d24.36358815!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!5e0!3m2!1sen!2sbd!4v1737905621804!5m2!1sen!2sbd"
                    width="100%" 
                    height="300" 
                    className="border-0 w-full h-[250px] sm:h-[300px] md:h-[400px]" 
                    allowFullScreen="" 
                    loading="lazy"
                    referrerPolicy="no-referrer-when-downgrade"
                ></iframe>
            </section>
        </div>
    );
};

export default Page;