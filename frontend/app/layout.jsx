import {Inter, Poppins} from "next/font/google";
import {AntdRegistry} from "@ant-design/nextjs-registry";
import {Toaster} from 'sonner'
import {Toaster as ShadcnToaster} from "@/components/ui/toaster"
import "./globals.css";
import {cn} from "@/lib/utils";
import {UserContextProvider} from "@/contexts/profile";
import I18nProvider from "@/contexts/i18n";
import {SettingContextProvider} from "@/contexts/site";

const inter = Inter({subsets: ["latin"]});
const poppins = Poppins({
    subsets: ["latin"],
    weight: ["100", "200", "300", "400", "500", "600", "700", "800", "900"],
    variable: "--font-poppins",
});

export const metadata = {
    title: "Waka Map",
    description: "SHOW YA WAY!",
};

export default function RootLayout({children}) {
    return (
        <html lang="en">
        <body
            className={cn(inter.className, poppins.className)}
        >
        <AntdRegistry>
            <SettingContextProvider>
                <I18nProvider>
                    <UserContextProvider>
                        {children}
                    </UserContextProvider>
                </I18nProvider>
            </SettingContextProvider>
        </AntdRegistry>
        <Toaster/>
        <ShadcnToaster />
        </body>
        </html>
    );
}
