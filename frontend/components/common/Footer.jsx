import React from "react";
import { Clock, PhoneOutgoing } from "lucide-react";
import Link from "next/link";
import { fetchSiteSettings } from "@/hooks/backend_helper";
import { useFetch } from "@/hooks/hooks";

const Footer = () => {
  const [settings, getSettings] = useFetch(fetchSiteSettings);
  const logoUrl = settings?.logo || "/assets/img/logo.png";

  return (
    <div>
      <section id="footer">
        <div className="container mx-auto flex flex-col sm:flex-row sm:justify-between md:gap-4 lg:gap-x-8">
          <div className="flex-1 brand">
            <img src={logoUrl} alt={settings?.site_name || "logo"} />
            <p>
              Navigate smarter with WakaApp—your ultimate companion for seamless
              journeys.
            </p>
            <ul className="flex gap-4 social-icon">
              <li>
                <Link href="#">
                  <i className="fa-brands fa-facebook"></i>
                </Link>
              </li>
              <li>
                <Link href="#">
                  <i className="fa-solid fa-x"></i>
                </Link>
              </li>
              <li>
                <Link href="#">
                  <i className="fa-brands fa-instagram"></i>
                </Link>
              </li>
              <li>
                <Link href="#">
                  <i className="fa-brands fa-linkedin-in"></i>
                </Link>
              </li>
            </ul>
          </div>
          <div className="flex-1 feature">
            <h2 className="text-1xl">Our Features</h2>
            <ul className="footer-list">
              <li>
                <Link href="/nearest-suggestions">
                  {">>"} Nearest Suggestions
                </Link>
              </li>
              <li>
                <Link href="/connect-with-friends">
                  {">>"} Connect With Friends
                </Link>
              </li>
              <li>
                <Link href="/place-code">{">>"} Place Code</Link>
              </li>
              <li>
                <Link href="/business-profile">{">>"} Business Profiles</Link>
              </li>
              <li>
                <Link href="/targeted-ads">{">>"} Targeted Ads</Link>
              </li>
            </ul>
          </div>
          <div className="flex-1 quick-link">
            <h2 className="text-1xl">Quick Link</h2>
            <ul className="footer-list">
              <li>
                <Link href="#">{">>"} Features</Link>
              </li>
              <li>
                <Link href="#">{">>"} Pricing</Link>
              </li>
              <li>
                <Link href="#">{">>"} Blog</Link>
              </li>
              <li>
                <Link href="#">{">>"} Documentation</Link>
              </li>
              <li>
                <Link href="#">{">>"} Help</Link>
              </li>
            </ul>
          </div>
          <div className="flex-1 hours">
            <h2 className="text-1xl">Contact Us</h2>
            <div className="mt-[12]">
            <span className="opacity-50">
              Head Office.
              <br />
              Abuja, Nigeria.
            </span>
            </div>
          </div>
        </div>
      </section>

      <section id="copy-right">
        <div className="container mx-auto flex flex-col sm:flex-row items-center sm:justify-between md:gap-4 lg:gap-x-8">
          <div className="flex-1">
            <p>Copyright © 2023 WakaApp. All rights reserved.</p>
          </div>
          <div className="flex-1 justify-items-end">
            <ul className="flex gap-4">
              <li>
                <Link href="/terms-conditions">Terms & Conditions</Link>
              </li>
              <li>
                <Link href="/privacy-policy">Privacy Policy</Link>
              </li>
            </ul>
          </div>
        </div>
      </section>
    </div>
  );
};

export default Footer;
