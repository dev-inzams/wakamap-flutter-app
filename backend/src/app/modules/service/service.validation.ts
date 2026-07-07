import { z } from 'zod';

const createValidationSchema = z.object({
    body: z.object({
        name: z.string({
            invalid_type_error: 'Name must be string',
            required_error: 'Name is required',
        }),
        category: z.string({
            invalid_type_error: 'category must be string',
            required_error: 'category is required',
        }),
        business_user: z.string({
            invalid_type_error: 'business_user must be string',
            required_error: 'business_user is required',
        }),
        images: z.array(z.string({
            invalid_type_error: 'Image must be string',
            required_error: 'Image is required',
        }).optional()).optional(),
        description: z.string({
            invalid_type_error: 'Description must be string',
            required_error: 'Description is required',
        }),
        price: z.number({
            invalid_type_error: 'Price must be number',
            required_error: 'Price is required',
        }),
        contacts: z.object({
            website: z.string({
                invalid_type_error: 'website must be string',
                required_error: 'website is required',
            }).optional(),
            email: z.string({
                invalid_type_error: 'email must be string',
                required_error: 'email is required',
            }).optional(),
            phone: z.string({
                invalid_type_error: 'phone must be string',
                required_error: 'phone is required',
            }).optional(),
        }).optional(),
        address: z.string({
            invalid_type_error: 'address must be string',
            required_error: 'address is required',
        }),
        position: z.object({
            lat: z.number({
                invalid_type_error: 'lat must be number',
                required_error: 'lat is required',
            }),
            lng: z.number({
                invalid_type_error: 'lng must be number',
                required_error: 'lng is required',
            }),
        })
    }),
});

const updateValidationSchema = z.object({
    body: z.object({
        _id: z.string({
            invalid_type_error: '_id must be string',
            required_error: '_id is required',
        }),
        name: z.string({
            invalid_type_error: 'Name must be string',
            required_error: 'Name is required',
        }).optional(),
        category: z.string({
            invalid_type_error: 'category must be string',
            required_error: 'category is required',
        }).optional(),
        business_user: z.string({
            invalid_type_error: 'business_user must be string',
            required_error: 'business_user is required',
        }).optional(),
        images: z.array(z.string({
            invalid_type_error: 'Image must be string',
            required_error: 'Image is required',
        }).optional()).optional(),
        description: z.string({
            invalid_type_error: 'Description must be string',
            required_error: 'Description is required',
        }).optional(),
        price: z.number({
            invalid_type_error: 'Price must be number',
            required_error: 'Price is required',
        }).optional(),
        contacts: z.object({
            website: z.string({
                invalid_type_error: 'website must be string',
                required_error: 'website is required',
            }).optional(),
            email: z.string({
                invalid_type_error: 'email must be string',
                required_error: 'email is required',
            }).optional(),
            phone: z.string({
                invalid_type_error: 'phone must be string',
                required_error: 'phone is required',
            }).optional(),
        }).optional(),
        address: z.string({
            invalid_type_error: 'address must be string',
            required_error: 'address is required',
        }).optional(),
        position: z.object({
            lat: z.number({
                invalid_type_error: 'lat must be number',
                required_error: 'lat is required',
            }),
            lng: z.number({
                invalid_type_error: 'lng must be number',
                required_error: 'lng is required',
            })
        }).optional(),
    }),
});

export const serviceValidationSchema = {
    createValidationSchema,
    updateValidationSchema
};
