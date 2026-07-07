import { z } from "zod";

const translationValidation = z.object({
    key: z
        .string({
            invalid_type_error: 'Key must be a string',
            required_error: 'Key is required'
        }).optional(),
    value: z
        .string({
            invalid_type_error: 'Value must be a string',
            required_error: 'Value is required'
        }).optional()
})

const createLanguageValidationSchema = z.object({
    body: z.object({
        name: z
            .string({
                invalid_type_error: 'Name must be string',
                required_error: 'Name is required'
            }),
        code: z
            .string({
                invalid_type_error: 'Code must be string',
                required_error: 'Code is required'
            }),
        flag: z
            .string({
                invalid_type_error: 'Flag must be string',
                required_error: 'Flag is required'
            }),
        rtl: z.boolean(),
    })
});

const updateLanguageValidationSchema = z.object({
    body: z.object({
        _id: z
            .string({
                invalid_type_error: '_id must be string',
                required_error: '_id is required'
            }),
        name: z
            .string({
                invalid_type_error: 'Name must be string',
                required_error: 'Name is required'
            }).optional(),
        code: z
            .string({
                invalid_type_error: 'Code must be string',
                required_error: 'Code is required'
            }).optional(),
        flag: z
            .string({
                invalid_type_error: 'Flag must be string',
                required_error: 'Flag is required'
            }).optional(),
        translations: z.object({}).optional(),
        rtl: z.boolean().optional(),
    })
})


export const languageValidationSchema = {
    createLanguageValidationSchema,
    updateLanguageValidationSchema,
    translationValidation
}