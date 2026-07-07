import Image from "next/image";
import { cn } from "@/lib/utils";
import { useRouter } from "next/navigation";
import { useFetch } from "@/hooks/hooks";
import { fetchSiteSettings } from "@/hooks/backend_helper";

export const Logo = ({ className = "" }) => {
  const router = useRouter();
  const [settings, getSettings] = useFetch(fetchSiteSettings);

  const logoUrl = settings?.logo || "/assets/img/logo.png";

  return (
    <Image
      className={cn("max-w-[100px] cursor-pointer", className)}
      src={logoUrl}
      alt="logo"
      height={60}
      width={80}
      onClick={() => router.push("/")}
    />
  );
};
