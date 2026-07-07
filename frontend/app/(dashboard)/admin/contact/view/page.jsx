"use client"
import React, { useState, useEffect } from 'react';
import { useRouter, useSearchParams } from 'next/navigation';
import { getContactDetails } from "@/hooks/backend_helper";
import PageTitle from "@/components/common/common/page-title";
import { Button, Card, Spin, Alert } from "antd";
import { FaArrowLeft, FaUser, FaEnvelope, FaPhone, FaCalendarAlt, FaComment, FaEdit } from "react-icons/fa";

const ViewContact = () => {
    const router = useRouter();
    const searchParams = useSearchParams();
    const contactId = searchParams.get('id');
    
    const [contact, setContact] = useState(null);
    const [loading, setLoading] = useState(true);
    const [error, setError] = useState(null);
    const [isClient, setIsClient] = useState(false);

    useEffect(() => {
        setIsClient(true);
        if (contactId) {
            fetchContactDetails();
        }
    }, [contactId]);

    const fetchContactDetails = async () => {
        setLoading(true);
        setError(null);
        try {
            const response = await getContactDetails({ _id: contactId });
            if (response.success) {
                setContact(response.data);
            } else {
                setError('Failed to fetch contact details');
            }
        } catch (error) {
            console.error('Error fetching contact details:', error);
            setError('Error loading contact details');
        } finally {
            setLoading(false);
        }
    };

    // Format date consistently for SSR
    const formatDate = (dateString) => {
        if (!dateString || !isClient) return 'Loading...';
        try {
            const date = new Date(dateString);
            return new Intl.DateTimeFormat('en-US', {
                year: 'numeric',
                month: 'long',
                day: 'numeric',
                hour: '2-digit',
                minute: '2-digit',
                hour12: true
            }).format(date);
        } catch (error) {
            return 'Invalid date';
        }
    };

    if (loading) {
        return (
            <div className="bg-gray-50 p-4 rounded-md shadow-sm">
                <PageTitle title="Contact Details" />
                <div className="bg-white p-8 rounded-md shadow-sm flex justify-center items-center">
                    <Spin size="large" />
                </div>
            </div>
        );
    }

    if (error) {
        return (
            <div className="bg-gray-50 p-4 rounded-md shadow-sm">
                <PageTitle title="Contact Details" />
                <div className="bg-white p-4 rounded-md shadow-sm">
                    <Alert 
                        message="Error" 
                        description={error} 
                        type="error" 
                        showIcon 
                        action={
                            <Button size="small" danger onClick={fetchContactDetails}>
                                Retry
                            </Button>
                        }
                    />
                </div>
            </div>
        );
    }

    if (!contact) {
        return (
            <div className="bg-gray-50 p-4 rounded-md shadow-sm">
                <PageTitle title="Contact Details" />
                <div className="bg-white p-4 rounded-md shadow-sm">
                    <Alert 
                        message="Not Found" 
                        description="Contact record not found" 
                        type="warning" 
                        showIcon 
                    />
                </div>
            </div>
        );
    }

    return (
        <div>
            <div className="bg-gray-50 p-4 rounded-md shadow-sm">
                <div className="flex items-center justify-between mb-4">
                    <PageTitle title="Contact Details" />
                    <Button 
                        icon={<FaArrowLeft />} 
                        onClick={() => router.push('/admin/contact')}
                        type="default"
                    >
                        Back to Contact List
                    </Button>
                </div>

                <div className="bg-white p-6 rounded-md shadow-sm">
                    <div className="mb-6">
                        <h2 className="text-2xl font-bold text-gray-800 mb-2">Contact Information</h2>
                        <p className="text-gray-600">Detailed view of the contact submission</p>
                    </div>

                    <div className="grid grid-cols-1 lg:grid-cols-2 gap-6">
                        {/* Personal Information Card */}
                        <Card title="Personal Information" className="shadow-sm">
                            <div className="space-y-4">
                                <div className="flex items-center border-b pb-3">
                                    <FaUser className="text-gray-500 mr-3 w-5" />
                                    <div className="flex-1">
                                        <label className="text-sm font-medium text-gray-600 block">Full Name</label>
                                        <p className="text-gray-800 font-medium text-lg">
                                            {contact.name || 'Not provided'}
                                        </p>
                                    </div>
                                </div>

                                <div className="flex items-center border-b pb-3">
                                    <FaEnvelope className="text-blue-500 mr-3 w-5" />
                                    <div className="flex-1">
                                        <label className="text-sm font-medium text-gray-600 block">Email Address</label>
                                        <p className="text-blue-600 font-medium">
                                            <a href={`mailto:${contact.email}`} className="hover:underline">
                                                {contact.email || 'Not provided'}
                                            </a>
                                        </p>
                                    </div>
                                </div>

                                <div className="flex items-center">
                                    <FaPhone className="text-green-500 mr-3 w-5" />
                                    <div className="flex-1">
                                        <label className="text-sm font-medium text-gray-600 block">Phone Number</label>
                                        <p className="text-gray-800 font-medium">
                                            {contact.phone ? (
                                                <a href={`tel:${contact.phone}`} className="hover:underline">
                                                    {contact.phone}
                                                </a>
                                            ) : 'Not provided'}
                                        </p>
                                    </div>
                                </div>
                            </div>
                        </Card>

                        {/* Submission Details Card */}
                        <Card title="Submission Details" className="shadow-sm">
                            <div className="space-y-4">
                                <div className="flex items-center border-b pb-3">
                                    <FaCalendarAlt className="text-purple-500 mr-3 w-5" />
                                    <div className="flex-1">
                                        <label className="text-sm font-medium text-gray-600 block">Date Submitted</label>
                                        <p className="text-gray-800 font-medium">
                                            {formatDate(contact.createdAt)}
                                        </p>
                                    </div>
                                </div>

                                <div className="flex items-center border-b pb-3">
                                    <FaEdit className="text-orange-500 mr-3 w-5" />
                                    <div className="flex-1">
                                        <label className="text-sm font-medium text-gray-600 block">Subject</label>
                                        <p className="text-gray-800 font-medium">
                                            {contact.subject || 'No subject provided'}
                                        </p>
                                    </div>
                                </div>

                                {contact.updatedAt && (
                                    <div className="flex items-center">
                                        <FaCalendarAlt className="text-gray-500 mr-3 w-5" />
                                        <div className="flex-1">
                                            <label className="text-sm font-medium text-gray-600 block">Last Updated</label>
                                            <p className="text-gray-800 font-medium">
                                                {formatDate(contact.updatedAt)}
                                            </p>
                                        </div>
                                    </div>
                                )}
                            </div>
                        </Card>
                    </div>

                    {/* Message Section */}
                    <Card title="Message Content" className="mt-6 shadow-sm">
                        <div className="flex items-start">
                            <FaComment className="text-gray-500 mr-3 w-5 mt-1" />
                            <div className="flex-1">
                                <label className="text-sm font-medium text-gray-600 block mb-3">
                                    Full Message
                                </label>
                                <div className="p-4 bg-gray-50 rounded-lg border min-h-[120px]">
                                    <p className="text-gray-800 whitespace-pre-wrap leading-relaxed">
                                        {contact.message || 'No message provided'}
                                    </p>
                                </div>
                            </div>
                        </div>
                    </Card>

                    {/* Action Buttons */}
                    <div className="mt-6 flex justify-between items-center">
                        <div className="text-sm text-gray-500">
                            Contact ID: <span className="font-mono">{contact._id}</span>
                        </div>
                        {/* <div className="space-x-3">
                            <Button 
                                type="primary" 
                                icon={<FaEnvelope />}
                                href={`mailto:${contact.email}?subject=Re: ${contact.subject || 'Your inquiry'}`}
                                target="_blank"
                            >
                                Reply via Email
                            </Button>
                            <Button 
                                icon={<FaArrowLeft />} 
                                onClick={() => router.push('/admin/contact')}
                            >
                                Back to List
                            </Button>
                        </div> */}
                    </div>
                </div>
            </div>
        </div>
    );
};

export default ViewContact;
