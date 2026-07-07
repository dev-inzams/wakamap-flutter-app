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
        <div className="min-h-screen">
            {/* Hero Section */}
            <section id="page-banner" className="bg-gradient-to-r from-purple-50 to-pink-50 py-12 md:py-16">
                <div className="container mx-auto px-4 sm:px-6 lg:px-8 text-center">
                    <h1 className="text-3xl sm:text-4xl md:text-5xl font-bold text-gray-900 mb-4">
                        Place Code
                    </h1>
                    <p className="text-lg sm:text-xl text-gray-600 max-w-2xl mx-auto">
                        Redefining location sharing with unique codes
                    </p>
                </div>
            </section>

            {/* Main Content Section */}
            <section id="discover-nearby" className="py-16 md:py-24">
                <div className="container mx-auto px-4 sm:px-6 lg:px-8">
                    <div className="grid grid-cols-1 lg:grid-cols-2 gap-12 lg:gap-16 items-center">
                        {/* Content */}
                        <div className="space-y-8">
                            <div className="introduction">
                                <h2 className="text-2xl sm:text-3xl md:text-4xl font-bold text-gray-900 mb-6">
                                    Redefining Location Sharing with Place Code!
                                </h2>
                                <p className="text-base sm:text-lg text-gray-600 leading-relaxed">
                                    Say goodbye to confusing directions. WakaApp's Place Code generates a unique,
                                    easy-to-share code for any location. Whether you're guiding someone to your home,
                                    office, or a favorite spot, Place Code makes it simple and accurate.
                                </p>
                            </div>
                            
                            <div className="key-benefits">
                                <h3 className="text-xl sm:text-2xl font-bold text-gray-900 mb-4">Key Benefits</h3>
                                <ul className="space-y-3 text-gray-600">
                                    <li className="flex items-start">
                                        <span className="flex-shrink-0 w-6 h-6 bg-purple-500 rounded-full flex items-center justify-center mr-3 mt-0.5">
                                            <svg className="w-3 h-3 text-white" fill="currentColor" viewBox="0 0 20 20">
                                                <path fillRule="evenodd" d="M16.707 5.293a1 1 0 010 1.414l-8 8a1 1 0 01-1.414 0l-4-4a1 1 0 011.414-1.414L8 12.586l7.293-7.293a1 1 0 011.414 0z" clipRule="evenodd"></path>
                                            </svg>
                                        </span>
                                        Simplifies location sharing with unique codes
                                    </li>
                                    <li className="flex items-start">
                                        <span className="flex-shrink-0 w-6 h-6 bg-purple-500 rounded-full flex items-center justify-center mr-3 mt-0.5">
                                            <svg className="w-3 h-3 text-white" fill="currentColor" viewBox="0 0 20 20">
                                                <path fillRule="evenodd" d="M16.707 5.293a1 1 0 010 1.414l-8 8a1 1 0 01-1.414 0l-4-4a1 1 0 011.414-1.414L8 12.586l7.293-7.293a1 1 0 011.414 0z" clipRule="evenodd"></path>
                                            </svg>
                                        </span>
                                        Enhances accuracy and eliminates confusion
                                    </li>
                                    <li className="flex items-start">
                                        <span className="flex-shrink-0 w-6 h-6 bg-purple-500 rounded-full flex items-center justify-center mr-3 mt-0.5">
                                            <svg className="w-3 h-3 text-white" fill="currentColor" viewBox="0 0 20 20">
                                                <path fillRule="evenodd" d="M16.707 5.293a1 1 0 010 1.414l-8 8a1 1 0 01-1.414 0l-4-4a1 1 0 011.414-1.414L8 12.586l7.293-7.293a1 1 0 011.414 0z" clipRule="evenodd"></path>
                                            </svg>
                                        </span>
                                        Works seamlessly across all devices
                                    </li>
                                </ul>
                            </div>

                            <div className="download-the-app">
                                <h3 className="text-xl sm:text-2xl font-bold text-gray-900 mb-4">Download the App</h3>
                                <p className="text-base sm:text-lg text-gray-600 mb-6">Available on Google Play and App Store</p>
                                <div className="flex flex-col sm:flex-row gap-4">
                                    <a 
                                        href="https://apps.apple.com/us/app/waka-map/id6751460065"
                                        className="transition-transform hover:scale-105 hover:shadow-lg"
                                    >
                                        <img className="h-12 sm:h-14 w-auto" src="assets/img/app-store.png" alt="Download on App Store"/>
                                    </a>
                                    <a 
                                        href="https://play.google.com/store/apps/details?id=com.oduwaglobal.waka"
                                        className="transition-transform hover:scale-105 hover:shadow-lg"
                                    >
                                        <img className="h-12 sm:h-14 w-auto" src="assets/img/playstore.png" alt="Get it on Google Play"/>
                                    </a>
                                </div>
                            </div>
                        </div>
                        
                        {/* Image - Reduced Size with max-width */}
                        <div className="order-first lg:order-last">
                            <div className="relative">
                                <img 
                                    className="w-full h-auto max-w-md mx-auto rounded-2xl shadow-xl" 
                                    src="assets/img/Place-code.png" 
                                    alt="WakaApp Place Code Feature"
                                />
                            </div>
                        </div>
                    </div>
                </div>
            </section>

            {/* Contact Section */}
            <section id="contact" className="bg-gray-50 py-16 md:py-24">
                <div className="container mx-auto px-4 sm:px-6 lg:px-8">
                    <div className="max-w-4xl mx-auto">
                        <div className="text-center mb-12">
                            <h2 className="text-3xl sm:text-4xl font-bold text-gray-900 mb-4">Contact with us</h2>
                            <p className="text-lg text-gray-600">
                                If you have any questions or feedback, please don't hesitate to contact us.
                            </p>
                        </div>
                        
                        <div className="bg-white rounded-2xl shadow-xl p-8 md:p-12">
                            <form onSubmit={handleSubmit}>
                                <div className="grid grid-cols-1 md:grid-cols-2 gap-6">
                                    <div>
                                        <label htmlFor="name" className="block text-sm font-medium text-gray-700 mb-2">
                                            Name *
                                        </label>
                                        <input 
                                            className="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors" 
                                            type="text" 
                                            name="name" 
                                            id="name"
                                            value={formData.name}
                                            onChange={handleInputChange}
                                            placeholder="Enter your name"
                                            required
                                        />
                                    </div>
                                    <div>
                                        <label htmlFor="email" className="block text-sm font-medium text-gray-700 mb-2">
                                            Email *
                                        </label>
                                        <input 
                                            className="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors" 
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
                                
                                <div className="grid grid-cols-1 md:grid-cols-2 gap-6">
                                    <div>
                                        <label htmlFor="subject" className="block text-sm font-medium text-gray-700 mb-2">
                                            Subject
                                        </label>
                                        <input 
                                            className="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors" 
                                            type="text" 
                                            name="subject" 
                                            id="subject"
                                            value={formData.subject}
                                            onChange={handleInputChange}
                                            placeholder="Enter your subject"
                                        />
                                    </div>
                                    <div>
                                        <label htmlFor="phone" className="block text-sm font-medium text-gray-700 mb-2">
                                            Phone
                                        </label>
                                        <input 
                                            className="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors" 
                                            type="tel" 
                                            name="phone" 
                                            id="phone"
                                            value={formData.phone}
                                            onChange={handleInputChange}
                                            placeholder="Enter your phone"
                                        />
                                    </div>
                                </div>
                                
                                <div>
                                    <label htmlFor="message" className="block text-sm font-medium text-gray-700 mb-2">
                                        Message *
                                    </label>
                                    <textarea 
                                        className="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors resize-none" 
                                        name="message" 
                                        id="message" 
                                        rows="6"
                                        value={formData.message}
                                        onChange={handleInputChange}
                                        placeholder="Enter your message"
                                        required
                                    ></textarea>
                                </div>
                                
                                <div className="text-center">
                                    <button 
                                        type="submit"
                                        disabled={isSubmitting}
                                        className="bg-purple-600 hover:bg-purple-700 text-white px-8 py-4 rounded-lg font-medium text-lg transition-colors shadow-lg hover:shadow-xl disabled:opacity-50 disabled:cursor-not-allowed flex items-center gap-2 mx-auto"
                                    >
                                        {isSubmitting && <Loader2 className="h-4 w-4 animate-spin" />}
                                        {isSubmitting ? 'Sending...' : 'Submit Message'}
                                    </button>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </section>

            {/* Brand Section */}
            <section id="brand-logo" className="py-16 md:py-24">
                <div className="container mx-auto px-4 sm:px-6 lg:px-8 text-center">
                    <h2 className="text-2xl sm:text-3xl md:text-4xl font-bold text-gray-900 mb-12">
                        WE WORKED WITH GLOBAL LARGEST BRAND
                    </h2>
                    <div className="logo-carousel">
                        <BrandLogos />
                    </div>
                </div>
            </section>

            {/* Map Section */}
            <section id="map" className="w-full">
                <iframe
                    src="https://www.google.com/maps/embed?pb=!1m14!1m12!1m3!1d14538.036278434305!2d88.62413395!3d24.36358815!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!5e0!3m2!1sen!2sbd!4v1737905621804!5m2!1sen!2sbd"
                    width="100%" 
                    height="400" 
                    className="border-0 w-full h-[300px] sm:h-[400px] md:h-[500px]" 
                    allowFullScreen="" 
                    loading="lazy"
                    referrerPolicy="no-referrer-when-downgrade"
                    title="WakaApp Location Map"
                ></iframe>
            </section>
        </div>
    );
};

export default Page;