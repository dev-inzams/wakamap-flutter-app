import { z } from 'zod';

export const createContactUsValidation = z.object({
    body: z.object({
        name: z
            .string({
                invalid_type_error: 'Name must be string type',
                required_error: 'Name is required',
            })
            .min(1, 'Name cannot be empty'),
        email: z
            .string({
                invalid_type_error: 'Email must be string type',
                required_error: 'Email is required',
            })
            .email('Please provide a valid email address'),
        subject: z
            .string({
                invalid_type_error: 'Subject must be string type',
                required_error: 'Subject is required',
            })
            .min(1, 'Subject cannot be empty'),
        phone: z
            .string({
                invalid_type_error: 'Phone must be string type',
                required_error: 'Phone is required',
            })
            .min(1, 'Phone cannot be empty'),
        message: z
            .string({
                invalid_type_error: 'Message must be string type',
                required_error: 'Message is required',
            })
            .min(1, 'Message cannot be empty'),
        timestamp: z
            .string({
                invalid_type_error: 'Timestamp must be string type',
            })
            .optional(),
    }),
});
