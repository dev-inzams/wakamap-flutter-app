import { z } from 'zod';

const adServiceCreateValidationSchema = z.object({
    body: z.object({
        business_user: z.string({
            invalid_type_error: 'business_user must be string',
            required_error: 'business_user is required',
        }),
        business_profile_service: z.string({
            invalid_type_error: 'business_profile_service must be string',
            required_error: 'business_profile_service is required',
        }),
        coupon_code: z.string({
            invalid_type_error: 'Description must be string',
            required_error: 'Description is required',
        }),
        time_range: z.object({
            start: z.string().datetime({offset: true}),
            end: z.string().datetime({offset: true}),
        }),
        banner_images: z.array(z.string({
            invalid_type_error: 'banner_images must be string',
            required_error: 'banner_images is required',
        })),
        budget: z.number({
            invalid_type_error: 'budget must be number',
            required_error: 'budget is required',
        }),
        per_day_frequency_display: z.number({
            invalid_type_error: 'per_day_frequency_display must be number',
            required_error: 'per_day_frequency_display is required',
        }),
    }),
});

const adServiceUpdateValidationSchema = z.object({
    body: z.object({
        business_user: z.string({
            invalid_type_error: 'business_user must be string',
            required_error: 'business_user is required',
        }).optional(),
        business_profile_service: z.string({
            invalid_type_error: 'business_profile_service must be string',
            required_error: 'business_profile_service is required',
        }).optional(),
        coupon_code: z.string({
            invalid_type_error: 'Description must be string',
            required_error: 'Description is required',
        }).optional(),
        time_range: z.object({
            start: z.string().datetime({offset: true}).optional(),
            end: z.string().datetime({offset: true}).optional(),
        }).optional(),
        banner_images: z.array(z.string({
            invalid_type_error: 'banner_images must be string',
            required_error: 'banner_images is required',
        })).optional(),
        budget: z.number({
            invalid_type_error: 'budget must be number',
            required_error: 'budget is required',
        }).optional(),
        per_day_frequency_display: z.number({
            invalid_type_error: 'per_day_frequency_display must be number',
            required_error: 'per_day_frequency_display is required',
        }).optional(),
    }),
});

export const adServiceValidationSchema = {
    adServiceCreateValidationSchema,
    adServiceUpdateValidationSchema
};
