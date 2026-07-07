"use client"
import React, { useState, useEffect } from 'react';
import { useFetch, userActionConfirm } from "@/hooks/hooks";
import {
    getContactList,
    getContactDetails,
    deleteContact
} from "@/hooks/backend_helper";
import Table from "@/components/common/common/table";
import PageTitle from "@/components/common/common/page-title";
import { useRouter } from 'next/navigation';
import { Modal, Button, Badge } from "antd";
import { FaEye, FaCalendarAlt, FaEnvelope, FaPhone, FaUser, FaComment } from "react-icons/fa";

const AdminContact = () => {
    const router = useRouter();
    const [contacts, getContacts, { loading, error }] = useFetch(getContactList);
    const [selectedContact, setSelectedContact] = useState(null);
    const [viewModalVisible, setViewModalVisible] = useState(false);
    const [viewLoading, setViewLoading] = useState(false);
    const [isClient, setIsClient] = useState(false);

    console.log(contacts);
    

    // Handle hydration
    useEffect(() => {
        setIsClient(true);
    }, []);

    // Handle view contact details in modal
    const handleView = async (contact) => {
        setViewLoading(true);
        setViewModalVisible(true);
        try {
            const response = await getContactDetails({ _id: contact._id });
            if (response.status) {
                setSelectedContact(response.data);
            }
        } catch (error) {
            console.error('Error fetching contact details:', error);
        } finally {
            setViewLoading(false);
        }
    };

    // Handle delete contact
    const handleDelete = async (data) => {
        try {
            const response = await deleteContact({ _id: data._id });
            if (response.status) {
                getContacts(); // Refresh the list
                return true;
            }
            return false;
        } catch (error) {
            console.error('Error deleting contact:', error);
            return false;
        }
    };

    // Format date consistently for SSR
    const formatDate = (dateString) => {
        if (!dateString || !isClient) return 'Loading...';
        try {
            const date = new Date(dateString);
            // Use a more consistent format that works the same on server and client
            return new Intl.DateTimeFormat('en-US', {
                year: 'numeric',
                month: 'short',
                day: 'numeric',
                hour: '2-digit',
                minute: '2-digit',
                hour12: true
            }).format(date);
        } catch (error) {
            return 'Invalid date';
        }
    };

    // Table columns configuration
    const columns = [
        {
            dataField: 'name',
            text: 'Name',
            formatter: (name) => (
                <div className="flex items-center">
                    <FaUser className="text-gray-500 mr-2" />
                    <span className="font-medium">{name || 'N/A'}</span>
                </div>
            )
        },
        {
            dataField: 'email',
            text: 'Email',
            formatter: (email) => (
                <div className="flex items-center">
                    <FaEnvelope className="text-blue-500 mr-2" />
                    <span className="text-blue-600">{email || 'N/A'}</span>
                </div>
            )
        },
        {
            dataField: 'phone',
            text: 'Phone',
            formatter: (phone) => (
                <div className="flex items-center">
                    <FaPhone className="text-green-500 mr-2" />
                    <span>{phone || 'N/A'}</span>
                </div>
            )
        },
        {
            dataField: 'subject',
            text: 'Subject',
            formatter: (subject) => (
                <span className="text-gray-700">
                    {subject ? (subject.length > 30 ? `${subject.substring(0, 30)}...` : subject) : 'N/A'}
                </span>
            )
        },
        {
            dataField: 'message',
            text: 'Message',
            formatter: (message) => (
                <div className="flex items-center">
                    <FaComment className="text-gray-500 mr-2" />
                    <span className="text-gray-600">
                        {message ? (message.length > 40 ? `${message.substring(0, 40)}...` : message) : 'N/A'}
                    </span>
                </div>
            )
        },
        {
            dataField: 'createdAt',
            text: 'Date',
            formatter: (date) => (
                <div className="flex items-center">
                    <FaCalendarAlt className="text-gray-500 mr-2" />
                    <span className="text-sm text-gray-600">
                        {isClient ? formatDate(date) : 'Loading...'}
                    </span>
                </div>
            )
        }
    ];

    return (
        <div>
            <div className="bg-gray-50 p-4 rounded-md shadow-sm">
                <PageTitle title="Contact Management" />
                <div className="bg-white p-4 rounded-md shadow-sm">
                    <div className="mb-4">
                        <p className="text-gray-600">Manage contact form submissions from website visitors</p>
                    </div>

                    <Table
                        columns={columns}
                        data={contacts || []}
                        loading={loading}
                        onView={(contact) => router.push(`/admin/contact/view?id=${contact._id}`)}
                        onDelete={handleDelete}
                        onReload={getContacts}
                        pagination={true}
                        title={
                            <div className="flex items-center justify-between">
                                <span className="text-lg font-medium mr-3">Contact Submissions </span>
                                <Badge 
                                    count={contacts?.totalDocs || 0} 
                                    showZero 
                                    style={{ backgroundColor: '#1890ff' }}
                                />
                            </div>
                        }
                        permission="contact"
                    />
                </div>
            </div>

            {/* View Contact Modal */}
            <Modal
                title={
                    <div className="flex items-center">
                        <FaEye className="mr-2 text-blue-500" />
                        Contact Details
                    </div>
                }
                open={viewModalVisible}
                onCancel={() => {
                    setViewModalVisible(false);
                    setSelectedContact(null);
                }}
                footer={[
                    <Button key="detailed" type="primary" onClick={() => {
                        if (selectedContact) {
                            setViewModalVisible(false);
                            handleViewDetailed(selectedContact);
                        }
                    }}>
                        View Details
                    </Button>,
                    <Button key="close" onClick={() => {
                        setViewModalVisible(false);
                        setSelectedContact(null);
                    }}>
                        Close
                    </Button>
                ]}
                width={600}
                loading={viewLoading}
            >
                {selectedContact && !viewLoading && (
                    <div className="space-y-4">
                        <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
                            <div className="space-y-3">
                                <div className="flex items-center">
                                    <FaUser className="text-gray-500 mr-3 w-4" />
                                    <div>
                                        <label className="text-sm font-medium text-gray-600">Name</label>
                                        <p className="text-gray-800 font-medium">
                                            {selectedContact.name || 'Not provided'}
                                        </p>
                                    </div>
                                </div>

                                <div className="flex items-center">
                                    <FaEnvelope className="text-blue-500 mr-3 w-4" />
                                    <div>
                                        <label className="text-sm font-medium text-gray-600">Email</label>
                                        <p className="text-blue-600">
                                            {selectedContact.email || 'Not provided'}
                                        </p>
                                    </div>
                                </div>

                                <div className="flex items-center">
                                    <FaPhone className="text-green-500 mr-3 w-4" />
                                    <div>
                                        <label className="text-sm font-medium text-gray-600">Phone</label>
                                        <p className="text-gray-800">
                                            {selectedContact.phone || 'Not provided'}
                                        </p>
                                    </div>
                                </div>
                            </div>

                            <div className="space-y-3">
                                <div className="flex items-start">
                                    <FaCalendarAlt className="text-gray-500 mr-3 w-4 mt-1" />
                                    <div>
                                        <label className="text-sm font-medium text-gray-600">Date Submitted</label>
                                        <p className="text-gray-800">
                                            {formatDate(selectedContact.createdAt)}
                                        </p>
                                    </div>
                                </div>

                                <div className="flex items-start">
                                    <FaComment className="text-purple-500 mr-3 w-4 mt-1" />
                                    <div>
                                        <label className="text-sm font-medium text-gray-600">Subject</label>
                                        <p className="text-gray-800">
                                            {selectedContact.subject || 'No subject'}
                                        </p>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div className="border-t pt-4">
                            <div className="flex items-start">
                                <FaComment className="text-gray-500 mr-3 w-4 mt-1" />
                                <div className="flex-1">
                                    <label className="text-sm font-medium text-gray-600">Message</label>
                                    <div className="mt-2 p-3 bg-gray-50 rounded-lg border">
                                        <p className="text-gray-800 whitespace-pre-wrap leading-relaxed">
                                            {selectedContact.message || 'No message provided'}
                                        </p>
                                    </div>
                                </div>
                            </div>
                        </div>

                        {/* Additional metadata if available */}
                        {selectedContact.updatedAt && (
                            <div className="border-t pt-4">
                                <div className="text-sm text-gray-500">
                                    <strong>Last Updated:</strong> {formatDate(selectedContact.updatedAt)}
                                </div>
                            </div>
                        )}
                    </div>
                )}

                {viewLoading && (
                    <div className="flex justify-center items-center py-8">
                        <div className="animate-spin rounded-full h-8 w-8 border-b-2 border-blue-500"></div>
                    </div>
                )}
            </Modal>
        </div>
    );
};

export default AdminContact;
