import express from 'express';
import fileUpload from 'express-fileupload';
import auth from '../../middlewares/auth';
import { FileControllers } from './file.controller';

const router = express.Router();

router.use(fileUpload({
    limits: { fileSize: 50 * 1024 * 1024 }
}));


router.post('/single-file-upload',
    auth('user', 'admin', 'employee', 'business'),
    FileControllers.singleFileUpload
);
router.post('/multiple-file-upload',
    auth('user', 'admin', 'employee', 'business'),
    FileControllers.multipleFileUpload
);
router.post('/delete',
    auth('user', 'admin', 'employee', 'business'),
    FileControllers.removeFile
);

// private
router.post('/upload/private-single',
    auth('user', 'admin', 'employee', 'business'),
    FileControllers.singlePrivateFileUpload
);
router.post('/upload/private-multiple',
    auth('user', 'admin', 'employee', 'business'),
    FileControllers.multiplePrivateFileUpload
);
router.post('/view/private',
    auth('user', 'admin', 'employee', 'business'),
    FileControllers.privateFileView
);


export const fileRoutes = router;