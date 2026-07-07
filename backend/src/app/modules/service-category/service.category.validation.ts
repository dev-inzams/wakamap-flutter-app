import { z } from 'zod';

const createCategoryValidationSchema = z.object({
    body: z.object({
        name: z.string({
            invalid_type_error: 'Name must be string',
            required_error: 'Name is required',
        }),
        image: z.string({
            invalid_type_error: 'Image must be string',
            required_error: 'Image is required',
        }).optional(),
        description: z.string({
            invalid_type_error: 'Description must be string',
            required_error: 'Description is required',
        }),
    }),
});

const updateCategoryValidationSchema = z.object({
    body: z.object({
        _id: z.string({
            invalid_type_error: '_id must be string',
            required_error: '_id is required',
        }),
        name: z.string({
            invalid_type_error: 'Name must be string',
            required_error: 'Name is required',
        }).optional(),
        image: z.string({
            invalid_type_error: 'Image must be string',
            required_error: 'Image is required',
        }).optional(),
        description: z.string({
            invalid_type_error: 'Description must be string',
            required_error: 'Description is required',
        }).optional(),
    }),
});

export const serviceCategoryValidationSchema = {
    createCategoryValidationSchema,
    updateCategoryValidationSchema
};
