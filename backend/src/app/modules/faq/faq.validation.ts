import { z } from 'zod';

export const createFaqValidation = z.object({
    body: z.object({
        title: z
            .string({
                invalid_type_error: 'Title must be string type',
                required_error: 'Title is required',
            }),
        description: z
            .string({
                invalid_type_error: 'Description must be string type',
                required_error: 'Description is required',
            }),
        for: z.enum(['user', 'driver'], {
            invalid_type_error: 'Faq for must be string type',
            required_error: 'Faq for is required',
        }),
    }),
});

export const updateFaqValidation = z.object({
    body: z.object({
        _id: z.string({
            invalid_type_error: '_id must be string',
            required_error: '_id is required',
        }),
        title: z
            .string({
                invalid_type_error: 'Title must be string type',
                required_error: 'Title is required',
            }).optional(),
        description: z
            .string({
                invalid_type_error: 'Description must be string type',
                required_error: 'Description is required',
            }).optional(),
        for: z.enum(['user', 'driver'], {
            invalid_type_error: 'Faq for must be string type',
            required_error: 'Faq for is required',
        }).optional(),
    }),
});

