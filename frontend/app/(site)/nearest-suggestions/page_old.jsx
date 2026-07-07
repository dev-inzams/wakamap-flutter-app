import React from 'react';

const Page = () => {
    return (
        <div className="py-5 sm:py-8 md:py-10">
            <section id="page-banner">
                <div className="container mx-auto px-4 sm:px-6 lg:px-8">
                    <h2 className="text-2xl sm:text-3xl md:text-4xl font-bold text-center mb-4 sm:mb-6">Nearest Suggestions</h2>
                </div>
            </section>

            <section id="discover-nearby">
                <div className="container mx-auto px-4 sm:px-6 lg:px-8 flex flex-col lg:flex-row items-center lg:justify-between gap-8 lg:gap-12 py-8 sm:py-12">
                    <div
                        className="discover-nearby-left flex-1 section-left opacity-0 transform translate-x-[-100%] lg:opacity-100 lg:translate-x-0 transition-all duration-1000 ease-out">
                        <div className="introduction">
                            <h2 className="text-2xl">"Discover Nearby Essentials at Your Fingertips!"</h2>
                            <p>Never miss a thing! WakaApp’s Nearest Suggestions feature helps you find exactly what you
                                need—wherever you are. From local restaurants and cafes to ATMs, gas stations, and
                                pharmacies, we provide tailored recommendations based on your location and
                                preferences.</p>
                        </div>
                        <div className="key-benefits">
                            <h2 className="text-2xl">Key Benefits</h2>
                            <ul className="list-disc list-inside mx-4">
                                <li>Instant access to essential services</li>
                                <li>Improve your experience</li>
                                <li>Save time and money</li>
                            </ul>
                        </div>

                        <div className="download-the-app">
                            <h2 className="text-2xl">Download the App</h2>
                            <p>Available on Google Play and App Store</p>
                            <div className="download-buttons flex gap-4 mt-3 animate-pulse">
                                <a href="https://apps.apple.com/us/app/waka-map/id6751460065"><img className="h-10 md:h-16" src="assets/img/app-store.png" alt="App Store"/></a>
                                <a href="https://play.google.com/store/apps/details?id=com.oduwaglobal.waka"><img className="h-10 md:h-16" src="assets/img/playstore.png" alt="Play Store"/></a>
                            </div>
                        </div>
                    </div>
                    <div className="discover-nearby-right flex-1 w-full lg:w-auto section-right opacity-100 transform translate-x-0 transition-all duration-1000 ease-out">
                        <div className="flex justify-center">
                            <img className="w-full max-w-md sm:max-w-lg md:max-w-xl lg:max-w-none h-auto object-contain" src="assets/img/Nearest-Suggestions.png" alt="Discover Nearby"/>
                        </div>
                    </div>
                </div>
            </section>

            <section id="contact">
                <div
                    className="container mx-auto  sm:flex-row sm:justify-between md:gap-4 lg:gap-x-8 justify-items-center">
                    <div
                        className="contact section-bottom opacity-0 transform translate-x-[-100%] lg:opacity-100 lg:translate-x-0 transition-all duration-1000 ease-out">
                        <span className="opacity-50">if you have any questions or feedback, please don't hesitate to contact us.</span>
                        <h2>Contact with us</h2>
                        <form action="">
                            <div className="flex gap-6 mb-3">
                                <div className="flex-1">
                                    <label htmlFor="name">Name</label>
                                    <input className="w-full px-4 py-2" type="text" name="name" id="name"
                                           placeholder="Enter your name"/>
                                </div>
                                <div className="flex-1">
                                    <label htmlFor="email">Email</label>
                                    <input className="w-full px-4 py-2" type="email" name="email" id="email"
                                           placeholder="Enter your email"/>
                                </div>
                            </div>
                            <div className="flex gap-6 mb-3">
                                <div className="flex-1">
                                    <label htmlFor="subject">Subject</label>
                                    <input className="w-full px-4 py-2" type="text" name="subject" id="subject"
                                           placeholder="Enter your subject"/>
                                </div>
                                <div className="flex-1">
                                    <label htmlFor="phone">Phone</label>
                                    <input className="w-full px-4 py-2" type="phone" name="phone" id="phone"
                                           placeholder="Enter your phone"/>
                                </div>
                            </div>
                            <div>
                                <label htmlFor="message">Message</label>
                                <textarea className="w-full px-4 py-2" name="message" id="message" cols="25" rows="8"
                                          placeholder="Enter your message"></textarea>
                            </div>
                            <div className="flex justify-center mt-4">
                                <button className="btn">Submit</button>
                            </div>
                        </form>
                    </div>
                </div>
            </section>

            <section id="brand-logo">
                <div className="container mx-auto items-center">
                    <h2 className="text-2xl text-center">WE WORKED WITH GLOBAL LARGEST BRAND</h2>
                    <div className="logo-carosel">

                    </div>
                </div>
            </section>

            <section id="map">
                <iframe
                    src="https://www.google.com/maps/embed?pb=!1m14!1m12!1m3!1d14538.036278434305!2d88.62413395!3d24.36358815!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!5e0!3m2!1sen!2sbd!4v1737905621804!5m2!1sen!2sbd"
                    width="100%" height="300" className="border:0;" allowFullScreen="" loading="lazy"
                    referrerPolicy="no-referrer-when-downgrade"></iframe>
            </section>
        </div>
    );
};

export default Page;