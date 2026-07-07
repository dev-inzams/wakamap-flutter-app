import express from 'express';
import auth from '../../middlewares/auth';
import { LanguageControllers } from './language.controller';
import { languageValidationSchema } from './language.validation';
import validateRequest from '../../middlewares/validateRequest';

const router = express.Router();


router.post('/',
    auth('admin','employee'),
    validateRequest(languageValidationSchema.createLanguageValidationSchema),
    LanguageControllers.postLanguage
)

router.patch('/',
    auth('admin','employee'),
    validateRequest(languageValidationSchema.updateLanguageValidationSchema),
    LanguageControllers.patchLanguage
)

router.get('/',
    LanguageControllers.getLanguage
)

router.get('/list',
    LanguageControllers.getAllLanguage
)

router.get('/all',
    LanguageControllers.getAllLanguageWithoutPagination
)

router.get('/translation',
    LanguageControllers.getLanguageTranslator
)

router.delete('/',
    auth('admin','employee'),
    LanguageControllers.deleteLanguage
)


export const languageRoutes = router;