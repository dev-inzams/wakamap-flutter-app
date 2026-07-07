import express from 'express';
import validateRequest from '../../middlewares/validateRequest';
import auth from '../../middlewares/auth';
import { 
    createContactUsValidation
} from './contact-us.validation';
import { 
    submitContactUs, 
    getContactUsList, 
    viewContactUs, 
    deleteContactUs 
} from './contact-us.controller';

const router = express.Router();

// Public route for submitting contact us form
router.post(
    '/submit',
    validateRequest(createContactUsValidation),
    submitContactUs,
);

// Admin routes for managing contact us data
router.get(
    '/list',
    auth('admin', 'employee'),
    getContactUsList,
);

router.get(
    '/view',
    auth('admin', 'employee'),
    viewContactUs,
);

router.delete(
    '/delete',
    auth('admin', 'employee'),
    deleteContactUs,
);

export const contactUsRoutes = router;
