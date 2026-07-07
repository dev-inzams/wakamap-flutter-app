import React from 'react';
import Image from 'next/image';
import mountains from '@/public/assets/mountain.png';

const AuthLayout = ({ children }) => {
    return (
        <div className="relative min-h-screen w-full">
            <Image
                alt="Mountains"
                src={mountains}
                quality={100}
                fill
                sizes="100vw"
                priority
                style={{
                    objectFit: 'cover',
                    zIndex: -1
                }}
            />
            <div className="relative z-10 h-full w-full">
                {children}
            </div>
        </div>
    );
};

export default AuthLayout;
