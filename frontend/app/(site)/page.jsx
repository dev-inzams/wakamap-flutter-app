"use client";

import {
  Link,
  Hotel,
  Megaphone,
  Route,
  Shrink,
  TentTree,
  User,
  Workflow,
  House,
  Handshake,
  Loader2,
} from "lucide-react";
import { useEffect, useState } from "react";
import { useToast } from "@/hooks/use-toast";
import BrandLogos from "@/components/BrandLogos";
import { getBusinessCategories } from "@/hooks/backend_helper";
import { useFetch } from "@/hooks/hooks";
const Home = () => {
  const [activeTab, setActiveTab] = useState("nearest");
  const [isSubmitting, setIsSubmitting] = useState(false);
  const { toast } = useToast();

  const [formData, setFormData] = useState({
    name: "",
    email: "",
    subject: "",
    phone: "",
    message: "",
  });

  const handleInputChange = (e) => {
    const { name, value } = e.target;
    setFormData((prev) => ({
      ...prev,
      [name]: value,
    }));
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    setIsSubmitting(true);

    // Basic validation
    if (!formData.name || !formData.email || !formData.message) {
      toast({
        title: "Validation Error",
        description:
          "Please fill in all required fields (Name, Email, and Message).",
        variant: "destructive",
      });
      setIsSubmitting(false);
      return;
    }

    // Email validation
    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    if (!emailRegex.test(formData.email)) {
      toast({
        title: "Invalid Email",
        description: "Please enter a valid email address.",
        variant: "destructive",
      });
      setIsSubmitting(false);
      return;
    }

    try {
      // Use the backend URL from Next.js environment configuration
      const backendUrl =
        process.env.NODE_ENV === "development"
          ? "http://localhost:8080/"
          : "https://api.dev.wakamap.com/";

      const response = await fetch(`${backendUrl}api/v1/contact-us/submit`, {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
        },
        body: JSON.stringify(formData),
      });

      if (response.ok) {
        toast({
          title: "Success!",
          description:
            "Your message has been sent successfully. We'll get back to you soon!",
          variant: "default",
        });

        // Reset form
        setFormData({
          name: "",
          email: "",
          subject: "",
          phone: "",
          message: "",
        });
      } else {
        throw new Error("Failed to send message");
      }
    } catch (error) {
      console.error("Error sending message:", error);
      toast({
        title: "Error",
        description: "Failed to send your message. Please try again later.",
        variant: "destructive",
      });
    } finally {
      setIsSubmitting(false);
    }
  };

  const services = {
    nearest: {
      icon: Hotel,
      title: "Nearest Suggestions",
      description:
        "Never feel lost again! With WakaApp's Nearest Suggestions, you can locate essential services and popular spots with just a tap. Whether you're looking for a cozy café, the nearest ATM, or a gas station on your route, WakaApp curates suggestions based on your current location for ultimate convenience.",
      features: [
        "Real-time location-based recommendations",
        "Filter by categories (restaurants, ATMs, gas stations, etc.)",
        "Distance and rating information",
        "Instant navigation to selected places",
      ],
      image: "assets/img/Nearest-Suggestions.png",
    },
    connect: {
      icon: Workflow,
      title: "Connect With Friends",
      description:
        "Make socializing effortless with WakaApp. Share your live location, plan meetups, and stay in touch with friends and family, no matter where you are. Connecting with loved ones has never been easier.",
      features: [
        "Live location sharing for real-time tracking",
        "Easy meetup planning with precise navigation",
        "Group location coordination",
        "A secure and private way to stay in touch",
      ],
      image: "assets/img/Connect-With-Friends.png",
    },
    placecode: {
      icon: Shrink,
      title: "Place Code @waka",
      description:
        "With our Place Code feature, finding and sharing locations has never been easier. Forget complex addresses and navigate using simple, memorable codes that anyone can use.",
      features: [
        "Generate unique codes for any location",
        "Share locations with simple @waka codes",
        "No need for complex addresses",
        "Works anywhere in the world",
      ],
      image: "assets/img/Place-code.png",
    },
    business: {
      icon: User,
      title: "Business Profile",
      description:
        "Showcase your business and connect with customers effortlessly. Our platform helps businesses gain visibility and reach potential customers in their area.",
      features: [
        "Create detailed business profiles",
        "Showcase products and services",
        "Customer reviews and ratings",
        "Direct customer communication",
      ],
      image: "assets/img/Business-profile.png",
    },
    ads: {
      icon: Megaphone,
      title: "Targeted Ads",
      description:
        "Boost your business with location-based ads that target the right audience, ensuring your message is delivered at the perfect time and place.",
      features: [
        "Location-based ad targeting",
        "Real-time audience insights",
        "Cost-effective advertising solutions",
        "Detailed analytics and reporting",
      ],
      image: "assets/img/Targeted-ads.png",
    },
  };
  const [categories, getCategories] = useFetch(getBusinessCategories);

  return (
    <main className="overflow-x-hidden">
      <section id="navigate">
        <div className="container mx-auto px-4 md:px-0">
          <div className="flex items-center flex-col md:flex-row gap-6 md:gap-0">
            <div class="flex">
              <div class="w-full section-left opacity-100 md:w-2/3 md:opacity-0 transform translate-x-0 md:translate-x-[-100%] lg:opacity-100 lg:translate-x-0 transition-all duration-1000 ease-out">
                <h2 class="font-bold text-2xl md:text-3xl">
                  Navigate Smarter, Travel Easier with <span>Wakamap</span>
                </h2>
                <p class="nevigate-p text-sm md:text-base mt-[10px]">
                  Your ultimate travel companion for seamless, stress-free
                  navigation anywhere, anytime, for easy accessibility
                </p>
                <div class="mt-4">
                  <span class="text-sm md:text-base/8 leading-relaxed">
                    Say goodbye to the hassle of getting lost! Wakamap is
                    designed to guide you effortlessly through  cities,
                    towns, and scenic routes. With real-time traffic updates,
                    offline maps, and landmark-base navigation, Wakamap
                    ensures every journey is smooth and stress-free. Whether
                    you're commuting
                    to work or discovering new places, trust Wakamap to get you
                    there faster and smarter.
                    <br /> Let me know if you'd like more tweaks!
                  </span>
                </div>
                <div class="download-the-app mt-4">
                  <h2 class="text-xl md:text-2xl">Download the App</h2>
                  <p class="text-sm md:text-base">
                    Available on Google Play and App Store
                  </p>
                  <div class="download-buttons flex gap-4 mt-3 animate-pulse">
                    <a href="https://apps.apple.com/us/app/waka-map/id6751460065">
                      <img
                        class="h-10 md:h-16"
                        src="assets/img/app-store.png"
                        alt="wakamap Play Store"
                      />
                    </a>
                    <a href="https://play.google.com/store/apps/details?id=com.oduwaglobal.waka">
                      <img
                        class="h-10 md:h-16"
                        src="assets/img/playstore.png"
                        alt="wakamap Play Store"
                      />
                    </a>
                  </div>
                </div>
              </div>

              <div class="hidden w-1/3 flex justify-center items-center md:block">
                <img
                  src="assets/img/mapRoad.jpg"
                  alt="Wakamap"
                  class="w-full h-full object-cover"
                />
              </div>
            </div>
            <div className="flex-1 justify-items-center section-right opacity-100 md:opacity-0 transform translate-x-0 md:translate-x-[-100%] lg:opacity-100 lg:translate-x-0 transition-all duration-1000 ease-out">
              <img
                className="w-full h-auto max-w-sm md:max-w-none"
                src="assets/img/banner-main.png"
                alt="wakamap banner"
              />
            </div>
          </div>
        </div>
      </section>

      <section
        id="info-area"
        className="section-bottom opacity-100 md:opacity-0 transform translate-x-0 md:translate-x-[-100%] lg:opacity-100 lg:translate-x-0 transition-all duration-1000 ease-out mt-8 md:mt-0"
      >
        <div className="container mx-auto px-4 md:px-0">
          <div className="flex flex-col md:flex-row bg-white rounded-3xl py-6 px-4 content-center gap-4">
            <div className="flex-1 border-r-0 md:border-r-2 text-center md:text-left">
              <h2 className="text-xl md:text-2xl">10M+</h2>
              <p className="text-sm md:text-base">
                Routes Optimized for Faster Travel
              </p>
            </div>
            <div className="flex-1 border-r-0 md:border-r-2 text-center md:text-left">
              <h2 className="text-xl md:text-2xl">99.9%</h2>
              <p className="text-sm md:text-base">
                Navigation Accuracy in Real-Time
              </p>
            </div>
            <div className="flex-1 border-r-0 md:border-r-2 text-center md:text-left">
              <h2 className="text-xl md:text-2xl">5M+</h2>
              <p className="text-sm md:text-base">
                Users Navigating Confidently Every Day
              </p>
            </div>
            <div className="flex-1 text-center md:text-left">
              <h2 className="text-xl md:text-2xl">50K+</h2>
              <p className="text-sm md:text-base">Offline Maps Downloaded</p>
            </div>
          </div>
        </div>
      </section>

      <section id="service" className="py-8 md:py-12 pt-12 md:pt-12">
        <div className="container mx-auto px-4 md:px-0">
          <div className="text-center mb-8">
            <h2 className="text-xl md:text-2xl mb-4">
              Our Services at WakaApp
            </h2>
            <p className="text-sm md:text-base text-gray-600 max-w-2xl mx-auto">
              Discover our comprehensive suite of navigation and location-based
              services designed to make your journey seamless and efficient.
            </p>
          </div>

          {/* Service Tabs - Mobile: Horizontal scroll, Desktop: Full width */}
          <div className="mb-8">
            <div className="flex overflow-x-auto md:justify-center gap-2 md:gap-4 pb-2 md:pb-0">
              {Object.entries(services).map(([key, service]) => {
                const IconComponent = service.icon;
                return (
                  <button
                    key={key}
                    onClick={() => setActiveTab(key)}
                    className={`flex flex-col items-center min-w-[80px] md:min-w-[120px] p-3 md:p-4 rounded-lg transition-all duration-300 ${
                      activeTab === key
                        ? "bg-blue-500 text-white shadow-lg"
                        : "bg-gray-100 text-gray-600 hover:bg-gray-200"
                    }`}
                  >
                    <IconComponent size={24} className="mb-2" />
                    <span className="text-xs md:text-sm font-medium text-center leading-tight">
                      {service.title}
                    </span>
                  </button>
                );
              })}
            </div>
          </div>

          {/* Active Tab Content */}
          <div className="bg-white rounded-xl shadow-lg p-6 md:p-8">
            <div className="flex flex-col md:flex-row gap-6 md:gap-8 items-center">
              <div className="flex-1">
                <div className="flex items-center gap-3 mb-4">
                  {(() => {
                    const IconComponent = services[activeTab].icon;
                    return (
                      <IconComponent size={32} className="text-blue-500" />
                    );
                  })()}
                  <h3 className="text-xl md:text-2xl font-bold">
                    {services[activeTab].title}
                  </h3>
                </div>

                <p className="text-sm md:text-base text-gray-600 mb-6 leading-relaxed">
                  {services[activeTab].description}
                </p>

                <div className="mb-6">
                  <h4 className="text-lg font-semibold mb-3">Key Features:</h4>
                  <ul className="space-y-2">
                    {services[activeTab].features.map((feature, index) => (
                      <li key={index} className="flex items-start gap-2">
                        <div className="w-1.5 h-1.5 bg-blue-500 rounded-full mt-2 flex-shrink-0"></div>
                        <span className="text-sm md:text-base text-gray-600">
                          {feature}
                        </span>
                      </li>
                    ))}
                  </ul>
                </div>

                <div className="download-the-app">
                  <h4 className="text-lg font-semibold mb-3">
                    Download the App
                  </h4>
                  <p className="text-sm md:text-base text-gray-600 mb-4">
                    Available on Google Play and App Store
                  </p>
                  <div className="download-buttons flex gap-4 animate-pulse">
                    <a href="https://apps.apple.com/us/app/waka-map/id6751460065">
                      <img
                        className="h-10 md:h-16"
                        src="assets/img/app-store.png"
                        alt="App Store"
                      />
                    </a>
                    <a href="https://play.google.com/store/apps/details?id=com.oduwaglobal.waka">
                      <img
                        className="h-10 md:h-16"
                        src="assets/img/playstore.png"
                        alt="Play Store"
                      />
                    </a>
                  </div>
                </div>
              </div>

              <div className="flex-1 flex justify-center items-center">
                <div className="w-full max-w-sm md:max-w-md lg:max-w-lg">
                  <img
                    className="w-full h-80 md:h-96 lg:h-[28rem] object-contain rounded-lg"
                    src={services[activeTab].image}
                    alt={`${services[activeTab].title} illustration`}
                  />
                </div>
              </div>
            </div>
          </div>
        </div>
      </section>

      <section id="why-us" className="py-8 md:py-12">
        <div className="container mx-auto px-4 md:px-0">
          <div className="text-center mb-8">
            <h2 className="font-bold text-xl md:text-2xl mb-4">
              Why Choose Us?
            </h2>
            <p className="text-sm md:text-base max-w-3xl mx-auto">
              At WakaApp, we're committed to providing a smarter, faster, and
              more personalized navigation experience that goes beyond
              expectations.
            </p>
          </div>

          <div className="grid grid-cols-1 md:grid-cols-3 gap-6 mb-8">
            <div className="way section-left opacity-100 md:opacity-0 transform translate-x-0 md:translate-x-[-100%] lg:opacity-100 lg:translate-x-0 transition-all duration-1000 ease-out text-center">
              <div className={"flex items-center justify-center mb-4"}>
                <Route
                  size={40}
                  className={"border rounded-md p-2 md:w-[50px] md:h-[50px]"}
                />
              </div>
              <h3 className="text-lg md:text-xl font-semibold mb-2">
                Fast and Reliable Navigation
              </h3>
              <p className="text-sm">
                Get to your destination faster with accurate, real-time
                directions and optimized routes that save you time and effort.
              </p>
            </div>
            <div className="way section-bottom opacity-100 md:opacity-0 transform translate-x-0 md:translate-x-[-100%] lg:opacity-100 lg:translate-x-0 transition-all duration-1000 ease-out text-center">
              <div className={"flex items-center justify-center mb-4"}>
                <TentTree
                  size={40}
                  className={"border rounded-md p-2 md:w-[50px] md:h-[50px]"}
                />
              </div>
              <h3 className="text-lg md:text-xl font-semibold mb-2">
                Smart Suggestions
              </h3>
              <p className="text-sm">
                Discover nearby places that matter most to you, from restaurants
                and gas stations to local landmarks, all tailored to your
                preferences.
              </p>
            </div>
            <div className="way section-right opacity-100 md:opacity-0 transform translate-x-0 md:translate-x-[-100%] lg:opacity-100 lg:translate-x-0 transition-all duration-1000 ease-out text-center">
              <div className={"flex items-center justify-center mb-4"}>
                <Link
                  size={40}
                  className={"border rounded-md p-2 md:w-[50px] md:h-[50px]"}
                />
              </div>
              <h3 className="text-lg md:text-xl font-semibold mb-2">
                Stay Connected
              </h3>
              <p className="text-sm">
                Share your location, meet up with friends, or explore together
                seamlessly using our Connect With Friends feature.
              </p>
            </div>
          </div>
          <div className="grid grid-cols-1 md:grid-cols-3 gap-6">
            <div className="way section-left opacity-100 md:opacity-0 transform translate-x-0 md:translate-x-[-100%] lg:opacity-100 lg:translate-x-0 transition-all duration-1000 ease-out text-center">
              <div className={"flex items-center justify-center mb-4"}>
                <House
                  size={40}
                  className={"border rounded-md p-2 md:w-[50px] md:h-[50px]"}
                />
              </div>
              <h3 className="text-lg md:text-xl font-semibold mb-2">
                Simplified Addressing
              </h3>
              <p className="text-sm">
                With our Place Code feature, finding and sharing locations has
                never been easier. Forget complex addresses and navigate.
              </p>
            </div>
            <div className="way section-bottom opacity-100 md:opacity-0 transform translate-x-0 md:translate-x-[-100%] lg:opacity-100 lg:translate-x-0 transition-all duration-1000 ease-out text-center">
              <div className={"flex items-center justify-center mb-4"}>
                <Handshake
                  size={40}
                  className={"border rounded-md p-2 md:w-[50px] md:h-[50px]"}
                />
              </div>
              <h3 className="text-lg md:text-xl font-semibold mb-2">
                Business Integration
              </h3>
              <p className="text-sm">
                Showcase your business and connect with customers effortlessly.
                Our platform helps businesses gain visibility and reach
              </p>
            </div>
            <div className="way section-right opacity-100 md:opacity-0 transform translate-x-0 md:translate-x-[-100%] lg:opacity-100 lg:translate-x-0 transition-all duration-1000 ease-out text-center">
              <div className={"flex items-center justify-center mb-4"}>
                <Megaphone
                  size={40}
                  className={"border rounded-md p-2 md:w-[50px] md:h-[50px]"}
                />
              </div>
              <h3 className="text-lg md:text-xl font-semibold mb-2">
                Ad Services That Work
              </h3>
              <p className="text-sm">
                Boost your business with location-based ads that target the
                right audience, ensuring your message is delivered at the
                perfect time.
              </p>
            </div>
          </div>
        </div>
      </section>

      <section id="find-way" className="py-8 md:py-12">
        <div className="container mx-auto px-4 md:px-0">
          <div className="text-center mb-8">
            <h2 className="font-bold text-xl md:text-2xl mb-4">
              Find Your Way, Every Single Day!
            </h2>
            <p className="text-sm md:text-base max-w-4xl mx-auto">
              "From your daily commute to exciting adventures, we're here to
              guide you at every turn. With real-time navigation, smart
              suggestions, and seamless connectivity, WakaApp ensures your
              journey is smooth, safe, and stress-free. Let us lead the
              way—every step of the way!"
            </p>
          </div>

          {/* Mobile Grid - 1 column */}
          <div className="grid grid-cols-1 gap-3 md:hidden">
            <img
              className="w-full find-way-img rounded-lg"
              src="/assets/img/find-way.png"
              alt="wakamap"
            />
            <img
              className="w-full find-way-img rounded-lg"
              src="/assets/img/find-way-3.png"
              alt="wakamap"
            />
            <img
              className="w-full find-way-img rounded-lg"
              src="/assets/img/find-way-two.png"
              alt="wakamap"
            />
            <img
              className="w-full find-way-img rounded-lg"
              src="/assets/img/find-way-4.png"
              alt="wakamap"
            />
            <img
              className="w-full find-way-img rounded-lg hidden sm:block"
              src="/assets/img/find-way-5.png"
              alt="wakamap"
            />
            <img
              className="w-full find-way-img rounded-lg hidden sm:block"
              src="/assets/img/find-way-6.png"
              alt="wakamap"
            />
          </div>

          {/* Desktop Grid - Reduced Height */}
          <div className="hidden md:block">
            <div className="grid grid-cols-[minmax(0,305px)_minmax(0,415px)_minmax(0,550px)] gap-12 mb-4">
              <div className="section-left opacity-0 transform -translate-x-full lg:opacity-100 lg:translate-x-0 transition-all duration-1000 ease-out">
                <img
                  className="w-full find-way-img rounded max-h-[280px] object-cover"
                  src="/assets/img/find-way.png"
                  alt="wakamap"
                />
              </div>
              <div className="section-bottom opacity-0 transform -translate-x-full lg:opacity-100 lg:translate-x-0 transition-all duration-1000 ease-out">
                <img
                  className="w-full find-way-img rounded max-h-[280px] object-cover"
                  src="/assets/img/find-way-two.png"
                  alt="wakamap"
                />
              </div>
              <div className="section-right opacity-0 transform -translate-x-full lg:opacity-100 lg:translate-x-0 transition-all duration-1000 ease-out">
                <img
                  className="w-full find-way-img rounded max-h-[280px] object-cover"
                  src="/assets/img/find-way-3.png"
                  alt="wakamap"
                />
              </div>
            </div>

            <div className="grid grid-cols-[minmax(0,550px)_minmax(0,305px)_minmax(0,415px)] gap-12 mt-12">
              <div className="section-left opacity-0 transform -translate-x-full lg:opacity-100 lg:translate-x-0 transition-all duration-1000 ease-out">
                <img
                  className="w-full find-way-img rounded max-h-[280px] object-cover"
                  src="/assets/img/find-way-4.png"
                  alt="wakamap"
                />
              </div>
              <div className="section-bottom opacity-0 transform -translate-x-full lg:opacity-100 lg:translate-x-0 transition-all duration-1000 ease-out">
                <img
                  className="w-full find-way-img rounded max-h-[280px] object-cover"
                  src="/assets/img/find-way-5.png"
                />
              </div>
              <div className="section-right opacity-0 transform -translate-x-full lg:opacity-100 lg:translate-x-0 transition-all duration-1000 ease-out">
                <img
                  className="w-full find-way-img rounded max-h-[280px] object-cover"
                  src="/assets/img/find-way-6.png"
                  alt="wakamap"
                />
              </div>
            </div>
          </div>
        </div>
      </section>

      <section id="discover-nearby">
        <div className="container mx-auto px-4 md:px-0 flex flex-col sm:flex-row items-center sm:justify-between md:gap-4 lg:gap-x-8">
          <div className="discover-nearby-left flex-1 section-left opacity-100 md:opacity-0 transform translate-x-0 md:translate-x-[-100%] lg:opacity-100 lg:translate-x-0 transition-all duration-1000 ease-out">
            <div className="introduction">
              <h2 className="text-xl md:text-2xl mb-4">
                Stay Connected, Wherever You Go!
              </h2>
              <p className="text-sm md:text-base">
                Make socializing effortless with WakaApp. Share your live
                location, plan meetups, and stay in touch with friends and
                family, no matter where you are. Connecting with loved ones has
                never been easier.
              </p>
            </div>
            <div className="key-benefits">
              <h2 className="text-xl md:text-2xl mb-4">Key Benefits</h2>
              <ul className="list-disc list-inside mx-4 text-sm md:text-base">
                <li>Live location sharing for real-time tracking.</li>
                <li>Easy meetup planning with precise navigation.</li>
                <li>A secure and private way to stay in touch.</li>
              </ul>
            </div>

            <div className="download-the-app">
              <h2 className="text-xl md:text-2xl">Download the App</h2>
              <p className="text-sm md:text-base">
                Available on Google Play and App Store
              </p>
              <div className="download-buttons flex gap-4 mt-3 animate-pulse">
                <a href="https://apps.apple.com/us/app/waka-map/id6751460065">
                  <img
                    className="h-10 md:h-16"
                    src="assets/img/app-store.png"
                    alt="App Store"
                  />
                </a>
                <a href="https://play.google.com/store/apps/details?id=com.oduwaglobal.waka">
                  <img
                    className="h-10 md:h-16"
                    src="assets/img/playstore.png"
                    alt="Play Store"
                  />
                </a>
              </div>
            </div>
          </div>
          <div className="discover-nearby-right flex-1 section-right opacity-100 md:opacity-0 transform translate-x-0 md:translate-x-[-100%] lg:opacity-100 lg:translate-x-0 transition-all duration-1000 ease-out">
            <img
              className="w-full h-auto max-w-sm md:max-w-none"
              src="assets/img/Connect-With-Friends.png"
              alt="Discover Nearby"
            />
          </div>
        </div>
      </section>

      <section id="service-category">
        <div className="container mx-auto px-4 md:px-0">
          <h2 className="text-xl md:text-2xl text-center font-bold mb-4">
            Our Service Category
          </h2>
          <p className="text-center text-sm md:text-base px-4 md:px-0">
            WakaApp is here to make your journey seamless, wherever you are. Our
            services cover a wide range of locations, ensuring that you can
            navigate with ease across cities, towns, and beyond.
          </p>

          <div className="grid grid-cols-2 md:grid-cols-3 lg:grid-cols-6 gap-4 mt-4">
            {categories?.map((category) => (
              <div
                key={category._id}
                className="category-card content-end bg-cover bg-center bgSame"
                style={{ backgroundImage: `url(${category.image})` }}
              >
                <p className="text-white font-semibold p-2">{category.name}</p>
              </div>
            ))}
          </div>
        </div>
      </section>

      <section id="accordion"></section>

      <section id="contact">
        <div className="container mx-auto px-4 md:px-0 sm:flex-row sm:justify-between md:gap-4 lg:gap-x-8 justify-items-center">
          <div className="contact section-bottom opacity-100 md:opacity-0 transform translate-x-0 md:translate-x-[-100%] lg:opacity-100 lg:translate-x-0 transition-all duration-1000 ease-out">
            <span className="opacity-50 text-sm md:text-base">
              if you have any questions or feedback, please don't hesitate to
              contact us.
            </span>
            <h2 className="text-xl md:text-2xl">Contact with us</h2>
            <form onSubmit={handleSubmit}>
              <div className="flex flex-col md:flex-row gap-3 md:gap-6 mb-3">
                <div className="flex-1">
                  <label
                    htmlFor="name"
                    className="text-sm md:text-base block mb-1"
                  >
                    Name *
                  </label>
                  <input
                    className="w-full px-4 py-2 text-sm md:text-base border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent text-gray-900 bg-white"
                    type="text"
                    name="name"
                    id="name"
                    value={formData.name}
                    onChange={handleInputChange}
                    placeholder="Enter your name"
                    required
                  />
                </div>
                <div className="flex-1">
                  <label
                    htmlFor="email"
                    className="text-sm md:text-base block mb-1"
                  >
                    Email *
                  </label>
                  <input
                    className="w-full px-4 py-2 text-sm md:text-base border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent text-gray-900 bg-white"
                    type="email"
                    name="email"
                    id="email"
                    value={formData.email}
                    onChange={handleInputChange}
                    placeholder="Enter your email"
                    required
                  />
                </div>
              </div>
              <div className="flex flex-col md:flex-row gap-3 md:gap-6 mb-3">
                <div className="flex-1">
                  <label
                    htmlFor="subject"
                    className="text-sm md:text-base block mb-1"
                  >
                    Subject
                  </label>
                  <input
                    className="w-full px-4 py-2 text-sm md:text-base border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent text-gray-900 bg-white"
                    type="text"
                    name="subject"
                    id="subject"
                    value={formData.subject}
                    onChange={handleInputChange}
                    placeholder="Enter your subject"
                  />
                </div>
                <div className="flex-1">
                  <label
                    htmlFor="phone"
                    className="text-sm md:text-base block mb-1"
                  >
                    Phone
                  </label>
                  <input
                    className="w-full px-4 py-2 text-sm md:text-base border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent text-gray-900 bg-white"
                    type="tel"
                    name="phone"
                    id="phone"
                    value={formData.phone}
                    onChange={handleInputChange}
                    placeholder="Enter your phone"
                  />
                </div>
              </div>
              <div className="mb-4">
                <label
                  htmlFor="message"
                  className="text-sm md:text-base block mb-1"
                >
                  Message *
                </label>
                <textarea
                  className="w-full px-4 py-2 text-sm md:text-base border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent text-gray-900 bg-white resize-vertical"
                  name="message"
                  id="message"
                  cols="25"
                  rows="6"
                  value={formData.message}
                  onChange={handleInputChange}
                  placeholder="Enter your message"
                  required
                ></textarea>
              </div>
              <div className="flex justify-center mt-4">
                <button
                  type="submit"
                  disabled={isSubmitting}
                  className="btn px-6 py-2 text-sm md:text-base bg-blue-500 hover:bg-blue-600 text-white rounded-md transition-colors duration-200 disabled:opacity-50 disabled:cursor-not-allowed flex items-center gap-2"
                >
                  {isSubmitting && <Loader2 className="h-4 w-4 animate-spin" />}
                  {isSubmitting ? "Sending..." : "Submit"}
                </button>
              </div>
            </form>
          </div>
        </div>
      </section>

      <section id="brand-logo" className="py-8 md:py-12">
        <div className="container mx-auto px-4 md:px-0 items-center">
          <h2 className="text-xl md:text-2xl text-center font-bold mb-8">
            WE WORKED WITH GLOBAL LARGEST BRAND
          </h2>
          <div className="logo-carosel">
            <BrandLogos />
          </div>
        </div>
      </section>

      <section id="map">
        <iframe
          src="https://www.google.com/maps/embed?pb=!1m14!1m12!1m3!1d56110.48480732179!2d7.49133519891655!3d9.06227766302391!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!5e1!3m2!1sen!2sbd!4v1757442639623!5m2!1sen!2sbd"
          width="100%"
          height="450"
          className="border:0;"
          allowFullScreen=""
          loading="lazy"
          referrerPolicy="no-referrer-when-downgrade"
        ></iframe>
      </section>
    </main>
  );
};

export default Home;
