import {get, post, patch, del, postForm } from './api_helpers'

// user API's
export const userLogin = data => post('/user/login', data);
export const createBusinessAccount = data => post('/user/registration', data);
export const getProfile = data => get('/user/profile', data)
export const updateUserProfile = data => patch('/user/profile', data)
export const getProfileById = data => get('/user', data)

export const getUserList = data => get('/user/list', data)
export const updateUser = data => patch('/user/update/admin', data)
export const delUser = data => del('/user', data)

// OTP
export const sendOTP = data => post('/otp/send', data);

export const getSiteSettings = data => get('/settings/site', data)

// bucket file upload
export const postSingleFile = data => postForm('/file/single-file-upload', data)
export const postSingleImage = data => postForm('/file/single-image-upload', data)
export const postMultiFile = data => postForm('/file/upload-multiple-aws', data)
export const awsFileRemove = data => post('/file/remove-file-aws', data);
export const deleteFile = data => post('/file/delete', data)

// business API's
export const getAdminBusinessCategories = data => get('/service/category/list/admin', data)
export const getBusinessCategories = data => get('/service/category/list', data)
export const addBusinessCategory = data => post('/service/category/create', data)
export const updateBusinessCategory = data => patch('/service/category/update', data)
export const delBusinessCategory = data => del('/service/category', data)

// business user
export const getBusinessUserList = data => get('/user/list/business', data)

// business Profile
export const getUserBusinessProfileList = data => get('/service/list/controller', data)
export const updateUserBusinessProfile = data => patch('/service/update', data)
export const createUserBusinessProfile = data => post('/service/create', data)
export const delUserBusinessProfile = data => del('/service', data)
export const fetchBusinessProfileListByToken = data => get('/service/profile/list', data)

// ads
export const getBusinessProfileAds = data => get('/ad/list/controller', data)
export const updateBusinessProfileAd = data => patch('/ad/update', data)
export const delBusinessProfileAd = data => del('/ad', data)
export const createBusinessUserAds = data => post('/ad/create', data)

// dashboard
export const fetchDashboard = data => get('/dashboard/admin', data)

// contact API's
export const getContactList = data => get('/contact-us/list', data)
export const getContactDetails = data => get('/contact-us/view', data)
export const deleteContact = data => del('/contact-us/delete', data)

// translations
export const fetchTranslations = (data) => get("/language/translation", data);
export const fetchAllLanguages = (data) => get("/language/all", data);

// settings
export const fetchAdminDashboard = (data) => get("/settings/admin-dashboard", data);
export const fetchBusinessDashboard = (data) => get("/settings/business/user-dashboard", data);
export const fetchSiteSettings = (data) => get("/settings/site", data);
export const fetchSettings = (data) => get("/settings", data);
export const updateSettings = data => post('/settings', data)

// notification
export const fetchNotificationList = data => get('/notification/list/control-panel', data)
export const delNotification = data => del('/notification/delete', data)
export const addNotification = data => post('/notification/create', data)
export const updateNotification = data => post('/notification/update', data)
export const sendNotification = data => post('/notification/send', data)
export const markAsCompleteNotification = data => del('/notification/mark-as-read', data)
