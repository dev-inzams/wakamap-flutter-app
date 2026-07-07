import express from 'express';
import validateRequest from '../../middlewares/validateRequest';
import auth from '../../middlewares/auth';
import { createFaqValidation, updateFaqValidation } from './faq.validation';
import { createFaq, deleteFaq, getFaqList, updateFaq } from './faq.controller';

const router = express.Router();

router.post(
    '/create',
    auth('admin','employee'),
    validateRequest(createFaqValidation),
    createFaq,
);
router.patch(
    '/update',
    auth('admin','employee'),
    validateRequest(updateFaqValidation),
    updateFaq,
);
router.get(
    '/list',
    auth('user','driver','admin','employee'),
    getFaqList,
);
router.delete(
    '/delete',
    auth('admin','employee'),
    deleteFaq,
);

export const faqRoutes = router;