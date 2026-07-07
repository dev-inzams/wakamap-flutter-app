"use client";

import { useState, useEffect } from "react";
import { getSiteSettings } from "@/hooks/backend_helper";

const BrandLogos = () => {
  const [settings, setSettings] = useState(null);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    const fetchSettings = async () => {
      try {
        const result = await getSiteSettings();
        if (result?.success === true) {
          setSettings(result?.data);
        }
      } catch (error) {
        console.error("Error fetching settings:", error);
      } finally {
        setLoading(false);
      }
    };

    fetchSettings();
  }, []);

  if (loading) {
    return (
      <div className="logo-carousel">
        <div className="text-center text-gray-500 italic">
          Loading brand logos...
        </div>
      </div>
    );
  }

  // If we have brand logos in settings
  if (
    settings?.brand_logos &&
    Array.isArray(settings.brand_logos) &&
    settings.brand_logos.length > 0
  ) {
    return (
      <div className="logo-carousel">
        <div className="grid grid-cols-2 md:grid-cols-4 lg:grid-cols-6 gap-8 items-center justify-items-center">
          {settings.brand_logos.map((logo, index) => (
            <div
              key={index}
              className="flex items-center justify-center p-4 bg-white rounded-lg shadow-sm hover:shadow-md transition-shadow"
            >
              <img
                src={logo.image_url || logo.url || logo.src}
                alt={logo.name || logo.alt || `Brand logo ${index + 1}`}
                className="max-h-12 max-w-24 object-contain grayscale hover:grayscale-0 transition-all duration-300"
                onError={(e) => {
                  e.target.style.display = "none";
                }}
              />
            </div>
          ))}
        </div>
      </div>
    );
  }

  // If we have partner logos in settings
  if (
    settings?.partner_logos &&
    Array.isArray(settings.partner_logos) &&
    settings.partner_logos.length > 0
  ) {
    return (
      <div className="logo-carousel">
        <div className="grid grid-cols-2 md:grid-cols-4 lg:grid-cols-6 gap-8 items-center justify-items-center">
          {settings.partner_logos.map((logo, index) => (
            <div
              key={index}
              className="flex items-center justify-center p-4 bg-white rounded-lg shadow-sm hover:shadow-md transition-shadow"
            >
              <img
                src={logo.image_url || logo.url || logo.src}
                alt={logo.name || logo.alt || `Partner logo ${index + 1}`}
                className="max-h-12 max-w-24 object-contain grayscale hover:grayscale-0 transition-all duration-300"
                onError={(e) => {
                  e.target.style.display = "none";
                }}
              />
            </div>
          ))}
        </div>
      </div>
    );
  }

  // If we have logos as a simple array of strings or objects
  if (
    settings?.logos &&
    Array.isArray(settings.logos) &&
    settings.logos.length > 0
  ) {
    return (
      <div className="logo-carousel">
        <div className="grid grid-cols-2 md:grid-cols-4 lg:grid-cols-6 gap-8 items-center justify-items-center">
          {settings.logos.map((logo, index) => (
            <div
              key={index}
              className="flex items-center justify-center p-4 bg-white rounded-lg shadow-sm hover:shadow-md transition-shadow"
            >
              <img
                src={
                  typeof logo === "string"
                    ? logo
                    : logo.image_url || logo.url || logo.src
                }
                alt={
                  typeof logo === "string"
                    ? `Logo ${index + 1}`
                    : logo.name || logo.alt || `Logo ${index + 1}`
                }
                className="max-h-12 max-w-24 object-contain grayscale hover:grayscale-0 transition-all duration-300"
                onError={(e) => {
                  e.target.style.display = "none";
                }}
              />
            </div>
          ))}
        </div>
      </div>
    );
  }

  // Fallback: Show example logos with placeholder data
  const fallbackLogos = [
    {
      name: "Google",
      url: "https://www.google.com/images/branding/googlelogo/1x/googlelogo_color_272x92dp.png",
    },
    {
      name: "Microsoft",
      url: "https://img-prod-cms-rt-microsoft-com.akamaized.net/cms/api/am/imageFileData/RE1Mu3b?ver=5c31",
    },
    { name: "Oduwa Bull", url: "/assets/img/oduwapay.jpg" },
    {
      name: "Meta",
      url: "https://upload.wikimedia.org/wikipedia/commons/thumb/7/7b/Meta_Platforms_Inc._logo.svg/1024px-Meta_Platforms_Inc._logo.svg.png",
    },
    {
      name: "Apple",
      url: "https://upload.wikimedia.org/wikipedia/commons/thumb/f/fa/Apple_logo_black.svg/814px-Apple_logo_black.svg.png",
    },
    { name: "Oduwa Bull", url: "/assets/img/oduwaBull.png" },
  ];

  return (
    <div className="logo-carousel">
      <div className="grid grid-cols-2 md:grid-cols-4 lg:grid-cols-6 gap-8 items-center justify-items-center">
        {fallbackLogos.map((logo, index) => (
          <div
            key={index}
            className="flex items-center justify-center p-4 bg-white rounded-lg shadow-sm hover:shadow-md transition-shadow"
          >
            <img
              src={logo.url}
              alt={logo.name}
              className="max-h-12 max-w-24 object-contain grayscale hover:grayscale-0 transition-all duration-300"
              onLoad={(e) => {
                e.target.style.opacity = "1";
              }}
              onError={(e) => {
                // If image fails, replace with styled text
                const placeholder = document.createElement("div");
                placeholder.className =
                  "w-24 h-12 bg-gradient-to-r from-blue-100 to-blue-50 rounded flex items-center justify-center text-xs text-gray-700 font-medium border border-gray-200";
                placeholder.textContent = logo.name;
                e.target.parentNode.replaceChild(placeholder, e.target);
              }}
              style={{ opacity: 0, transition: "opacity 0.3s ease" }}
            />
          </div>
        ))}
      </div>
    </div>
  );
};

export default BrandLogos;
