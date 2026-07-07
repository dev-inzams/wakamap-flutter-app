interface Module {
    name: string;
    permission: string;
    child?: Array<{ name: string; permission: string }>;
    hasChild?: true;
  }

const crud = [
    {
        name: 'Create',
        permission: 'create'
    },
    {
        name: 'Edit',
        permission: 'edit'
    },
    {
        name: 'Delete',
        permission: 'delete'
    },
    {
        name: 'View',
        permission: 'view'
    }
]

const modules: Module[] = [
    {
        name: 'Dashboard',
        permission: 'dashboard',
    },
    {
        name: 'Live Site',
        permission: 'live_site',
    },
    // ----------------------------------
    {
        name: 'Service Management',
        permission: 'service_management',
        hasChild: true
    },
    {
        name: 'Vehicle Type',
        permission: 'vehicle_type',
        child: crud
    },
    {
        name: 'Category',
        permission: 'category',
        child: crud
    },
    {
        name: 'Attribute',
        permission: 'attribute',
        child: crud
    },
    {
        name: 'Subscriptions',
        permission: 'subscriptions',
        child: crud
    },
    {
        name: 'Package',
        permission: 'package',
        child: crud
    },
    {
        name: 'Train Station',
        permission: 'train_station',
        child: crud
    },
    {
        name: 'Special Places',
        permission: 'special_places',
        child: crud
    },
    // ----------------------------------
    {
        name: 'Fare Management',
        permission: 'fare_management',
        hasChild: true
    },
    {
        name: 'Fare Types',
        permission: 'fare_types',
        child: crud
    },
    {
        name: 'Service Area',
        permission: 'service_area',
        child: crud
    },
    // ----------------------------------
    {
        name: 'Driver Management',
        permission: 'driver_management',
        hasChild: true
    },
    {
        name: 'Driver List',
        permission: 'driver_list',
        child: crud
    },
    {
        name: 'Driver Rating',
        permission: 'driver_rating',
        child: crud
    },
    // ----------------------------------
    {
        name: 'User Management',
        permission: 'user_management',
        hasChild: true
    },
    {
        name: 'User List',
        permission: 'user_list',
        child: crud
    },
    {
        name: 'User Rating',
        permission: 'user_rating',
        child: crud
    },
    // ----------------------------------
    {
        name: 'Vehicle Management',
        permission: 'vehicle_management',
        hasChild: true
    },
    {
        name: 'Vehicle List',
        permission: 'Vehicle_list',
        child: crud
    },
    {
        name: 'Trash Vehicle',
        permission: 'trash_vehicle',
        child: crud
    },
    // ----------------------------------
    {
        name: 'Trip Management',
        permission: 'trip_management',
        hasChild: true
    },
    {
        name: 'Trip List',
        permission: 'trip_list',
        child: crud
    },
    {
        name: 'Driver Share Rides',
        permission: 'share_ride_list',
        child: crud
    },
    {
        name: 'User Schedule Rides',
        permission: 'schedule_trip_list',
        child: crud
    },
    {
        name: 'Cancelled Trips',
        permission: 'cancelled_trips',
        child: crud
    },
    // ----------------------------------
    {
        name: 'Withdraw Management',
        permission: 'withdraw_management',
        hasChild: true
    },
    {
        name: 'Withdraw History',
        permission: 'withdraw_history',
        child: crud
    },
    {
        name: 'Withdraw Methods',
        permission: 'withdraw_methods',
        child: crud
    },
    // ----------------------------------
    {
        name: 'Orders',
        permission: 'orders',
        hasChild: true
    },
    {
        name: 'Subscription',
        permission: 'order_subscription',
        child: crud
    },
    {
        name: 'Package',
        permission: 'order_package',
        child: crud
    },
    {
        name: 'Top Up -> User',
        permission: 'order_top_up_user',
        child: crud
    },
    {
        name: 'Top Up -> Driver',
        permission: 'order_top_up_driver',
        child: crud
    },
    // ----------------------------------
    {
        name: 'Payments',
        permission: 'payments',
        hasChild: true
    },
    {
        name: 'Transaction History',
        permission: 'transaction_history',
        child: crud
    },
    // ----------------------------------
    // {
    //     name: 'HRM',
    //     permission: 'hrm',
    //     hasChild: true
    // },
    // {
    //     name: 'All Employee',
    //     permission: 'hrm_all_employee',
    //     child: crud
    // },
    // {
    //     name: 'Roles',
    //     permission: 'hrm_roles',
    //     child: crud
    // },
    // ----------------------------------
    {
        name: 'Company Management',
        permission: 'company_management',
        hasChild: true
    },
    {
        name: 'All Company',
        permission: 'all_company',
        child: crud
    },
    {
        name: 'Referral System',
        permission: 'referral_system',
        hasChild: true
    },
    {
        name: 'Personalize Url List',
        permission: 'all_person',
        child: crud
    },

    // ----------------------------------
    {
        name: 'Coupon Management',
        permission: 'coupon_management',
    },
    // ----------------------------------
    // ----------------------------------
    {
        name: 'Otp List',
        permission: 'otp',
    },
    // ----------------------------------
    {
        name: 'Cancellation Settings',
        permission: 'cancellation_settings',
    },
    // ----------------------------------
    {
        name: 'Contact Message',
        permission: 'contact_message',
    },
    // ----------------------------------
    {
        name: 'Languages',
        permission: 'languages',
    },
    // ----------------------------------
    {
        name: 'Settings',
        permission: 'settings',
        hasChild: true
    },
    {
        name: 'Ride Settings',
        permission: 'ride_settings',
        child: crud
    },
    {
        name: 'Site Settings',
        permission: 'site_settings',
        child: crud
    },
    {
        name: 'Page Settings',
        permission: 'page_settings',
        child: crud
    },
    {
        name: 'App Settings',
        permission: 'app_settings',
        child: crud
    },
    // ----------------------------------
]


const permissions = modules?.map(m => {
    if (m.child) {
        return {
            ...m,
            child: m.child?.map(c => ({
                ...c,
                permission: `${m.permission}_${c.permission}`
            }))
        }
    }
    return m
})
export default permissions
