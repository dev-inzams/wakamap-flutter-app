"use client"
import React from 'react';
import {Logo} from "@/components/logo";
import Link from 'next/link';
import { cn } from '@/lib/utils';
import { Button } from './ui/button';
import { useRouter } from 'next/navigation'
import { Menu } from 'lucide-react';
import { Sheet, SheetTrigger, SheetContent, SheetTitle } from '@/components/ui/sheet';

const MainNav = ({ items }) => {
    const router = useRouter();
    return (
        <div className={"container mx-auto flex items-center justify-between px-4"}>
            <Logo />
            {/* Desktop navigation */}
            <div className="hidden md:flex items-center space-x-6">
                {items?.length ? (
                    <nav className="flex justify-center items-center gap-6 xl:gap-8">
                        {items?.map((item, index) => (
                            <Link
                                key={index}
                                href={item.disabled ? "#" : item.href}
                                className={cn(
                                    "flex items-center text-sm xl:text-base font-medium transition-colors hover:text-foreground/80"
                                )}
                            >
                                {item.title}
                            </Link>
                        ))}
                    </nav>
                ) : null}
                <div className="flex items-center space-x-2">
                    <Button size="sm" onClick={() => router.push('/login')}>
                        Login
                    </Button>
                    <Button size="sm" onClick={() => router.push('/signup')}>
                        Signup
                    </Button>
                </div>
            </div>
            {/* Mobile navigation trigger */}
            <div className="md:hidden">
                <Sheet>
                    <SheetTrigger asChild>
                        <Button variant="outline" size="icon" aria-label="Open menu">
                            <Menu className="h-5 w-5" />
                        </Button>
                    </SheetTrigger>
                    <SheetContent side="left" className="p-0 w-72" aria-label="Main navigation menu">
                        {/* Accessible title (visually hidden) required by Radix Dialog */}
                        <SheetTitle className="sr-only">Main navigation menu</SheetTitle>
                        <div className="px-6 py-5 flex flex-col h-full overflow-y-auto">
                            <div className="flex items-center justify-between">
                                <Logo />
                            </div>
                            {items?.length ? (
                                <nav className="mt-8 flex flex-col space-y-4" aria-label="Primary">
                                    {items.map((item, i) => (
                                        <Link
                                            key={i}
                                            href={item.disabled ? '#' : item.href}
                                            className="text-base font-medium tracking-wide hover:text-foreground/80"
                                        >
                                            {item.title}
                                        </Link>
                                    ))}
                                </nav>
                            ) : null}
                            <div className="mt-auto pt-10 flex gap-3">
                                <Button className="flex-1" size="sm" onClick={() => router.push('/login')}>Login</Button>
                                <Button className="flex-1" size="sm" onClick={() => router.push('/signup')}>Signup</Button>
                            </div>
                        </div>
                    </SheetContent>
                </Sheet>
            </div>
        </div>
    );
};

export default MainNav;