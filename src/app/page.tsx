'use client';

import { useState } from 'react';
import Navigation from '@/components/Navigation';
import Footer from '@/components/Footer';

export default function Home() {
  const [email, setEmail] = useState('');
  const [submitted, setSubmitted] = useState(false);
  const [currentFeatureIndex, setCurrentFeatureIndex] = useState(0);

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault();
    setSubmitted(true);
    setEmail('');
    setTimeout(() => setSubmitted(false), 4000);
  };

  const features = [
    { 
      icon: '📊', 
      title: 'Real-Time Monitoring', 
      desc: 'Live weather data and flood risk assessments updated every minute' 
    },
    { 
      icon: '🗺️', 
      title: 'Geographic Coverage', 
      desc: 'Barangay-level tracking with detailed interactive maps' 
    },
    { 
      icon: '⚡', 
      title: 'Instant Alerts', 
      desc: 'Immediate notifications for all flood risks to your devices' 
    },
    { 
      icon: '🔬', 
      title: 'Advanced Analytics', 
      desc: 'Weather data analysis and predictive insights' 
    },
    { 
      icon: '📱', 
      title: 'Mobile Accessible', 
      desc: 'Access anytime, anywhere on any device' 
    },
    {
      icon: '🛡️',
      title: 'Community Safe',
      desc: 'Protecting barangays with reliable flood detection'
    }
  ];

  const nextFeature = () => {
    setCurrentFeatureIndex((prev) => (prev + 1) % features.length);
  };

  const prevFeature = () => {
    setCurrentFeatureIndex((prev) => (prev - 1 + features.length) % features.length);
  };

  return (
    <div className="min-h-screen bg-slate-900 dark:bg-slate-950">
      <Navigation />

      {/* Hero Section */}
      <section className="relative min-h-screen pt-32 pb-20 px-6 flex items-center justify-center bg-gradient-to-br from-slate-900 via-slate-800 to-slate-900 overflow-hidden">
        {/* Animated background elements - softer */}
        <div className="absolute inset-0 overflow-hidden pointer-events-none">
          <div className="absolute top-20 left-10 w-72 h-72 bg-blue-200 rounded-full mix-blend-multiply filter blur-3xl opacity-15 animate-pulse"></div>
          <div className="absolute top-40 right-10 w-72 h-72 bg-teal-200 rounded-full mix-blend-multiply filter blur-3xl opacity-15 animate-pulse" style={{animationDelay: '2s'}}></div>
          <div className="absolute -bottom-8 left-1/2 w-72 h-72 bg-indigo-200 rounded-full mix-blend-multiply filter blur-3xl opacity-15 animate-pulse" style={{animationDelay: '4s'}}></div>
        </div>

        <div className="relative z-10 max-w-3xl mx-auto text-center w-full">
          <h1 className="text-2xl sm:text-3xl md:text-4xl lg:text-5xl font-black text-white mb-4 sm:mb-6 leading-tight">
            Protect Your Community from <span className="bg-gradient-to-r from-blue-400 to-teal-400 bg-clip-text text-transparent">Floods</span>
          </h1>
          <p className="text-sm sm:text-base md:text-lg text-gray-300 mb-8 sm:mb-12 max-w-2xl mx-auto leading-relaxed">
            Real-time flood monitoring and instant alerts to keep your community safe
          </p>
          <div className="flex flex-col sm:flex-row gap-3 sm:gap-4 justify-center items-center">
            <a href="#features" className="px-6 sm:px-8 py-2.5 sm:py-3 bg-gradient-to-r from-blue-600 to-blue-700 hover:from-blue-700 hover:to-blue-800 text-white font-bold rounded-lg transition transform hover:scale-105 shadow-lg text-xs sm:text-sm md:text-base">
              Learn More
            </a>
            <a href="/form" className="px-6 sm:px-8 py-2.5 sm:py-3 border-2 border-blue-600 text-blue-600 hover:bg-blue-50 font-bold rounded-lg transition transform hover:scale-105 text-xs sm:text-sm md:text-base">
              Register
            </a>
            <a href="/form" className="px-6 sm:px-8 py-2.5 sm:py-3 border-2 border-teal-600 text-teal-600 hover:bg-teal-50 font-bold rounded-lg transition transform hover:scale-105 text-xs sm:text-sm md:text-base">
              Become a Tester
            </a>
          </div>
        </div>
      </section>

      {/* Features Carousel */}
      <section id="features" className="py-32 px-6 bg-slate-900 dark:bg-slate-950 border-t border-slate-700 dark:border-slate-800">
        <div className="max-w-4xl mx-auto">
          <h2 className="text-4xl font-black text-center bg-gradient-to-r from-blue-700 to-teal-700 bg-clip-text text-transparent mb-16">
            Key Features
          </h2>
          
          {/* Carousel Container */}
          <div className="relative">
            {/* Feature Card */}
            <div className="bg-gradient-to-br from-sky-50 to-teal-50 dark:from-slate-800 dark:to-slate-700 rounded-2xl p-12 text-center border-2 border-sky-200 dark:border-indigo-700 shadow-lg min-h-96 flex flex-col items-center justify-center">
              <div className="text-7xl mb-6 animate-bounce">
                {features[currentFeatureIndex].icon}
              </div>
              <h3 className="text-2xl font-bold text-gray-900 dark:text-white mb-4">
                {features[currentFeatureIndex].title}
              </h3>
              <p className="text-lg text-gray-700 dark:text-gray-300 max-w-md leading-relaxed">
                {features[currentFeatureIndex].desc}
              </p>
            </div>

            {/* Navigation Buttons */}
            <div className="flex justify-center gap-4 mt-10">
              <button
                onClick={prevFeature}
                className="p-3 bg-blue-600 hover:bg-blue-700 text-white rounded-full transition transform hover:scale-110 shadow-lg"
                aria-label="Previous feature"
              >
                ← Prev
              </button>
              
              <div className="flex gap-2 items-center">
                {features.map((_, idx) => (
                  <button
                    key={idx}
                    onClick={() => setCurrentFeatureIndex(idx)}
                    className={`w-3 h-3 rounded-full transition ${
                      idx === currentFeatureIndex 
                        ? 'bg-teal-600 w-8' 
                        : 'bg-teal-300 hover:bg-teal-400'
                    }`}
                    aria-label={`Go to feature ${idx + 1}`}
                  ></button>
                ))}
              </div>

              <button
                onClick={nextFeature}
                className="p-3 bg-blue-600 hover:bg-blue-700 text-white rounded-full transition transform hover:scale-110 shadow-lg"
                aria-label="Next feature"
              >
                Next →
              </button>
            </div>

            {/* Counter */}
            <div className="text-center mt-6 text-gray-600 dark:text-gray-400">
              {currentFeatureIndex + 1} / {features.length}
            </div>
          </div>

          {/* Feature Grid - Optional for reference */}
          <div className="mt-20 pt-10 border-t-2 border-blue-200 dark:border-blue-800">
            <h3 className="text-lg font-bold text-gray-900 dark:text-white mb-8 text-center">All Features</h3>
            <div className="grid md:grid-cols-3 gap-6">
              {features.map((feature, idx) => (
                <div 
                  key={idx}
                  onClick={() => setCurrentFeatureIndex(idx)}
                  className={`p-6 rounded-lg cursor-pointer tryansition transform hover:scale-105 border-2 ${
                    idx === currentFeatureIndex
                      ? 'bg-blue-100 dark:bg-blue-900 border-blue-600'
                      : 'bg-gray-50 dark:bg-slate-800 border-gray-200 dark:border-slate-700'
                  }`}
                >
                  <div className="text-4xl mb-3 text-center">{feature.icon}</div>
                  <h4 className="font-bold text-gray-900 dark:text-white text-center">{feature.title}</h4>
                </div>
              ))}
            </div>
          </div>
        </div>
      </section>

      {/* How It Works */}
      <section id="how-it-works" className="py-32 px-6 bg-sky-50 dark:bg-slate-900">
        <div className="max-w-6xl mx-auto">
          <h2 className="text-4xl font-black text-center bg-gradient-to-r from-blue-700 to-teal-700 bg-clip-text text-transparent mb-4">
            How It Works
          </h2>
          <p className="text-center text-gray-700 dark:text-gray-300 max-w-2xl mx-auto mb-16">
            Our advanced flood detection system uses real-time data and predictive analytics to protect communities
          </p>
          <div className="grid md:grid-cols-4 gap-8">
            {[
              { 
                num: '1', 
                title: 'Monitor', 
                desc: 'Collect real-time weather and hydrological data from multiple sources including weather stations, satellites, and ground sensors' 
              },
              { 
                num: '2', 
                title: 'Analyze', 
                desc: 'Process data through advanced algorithms to assess flood risk levels and predict potential flooding scenarios' 
              },
              { 
                num: '3', 
                title: 'Alert', 
                desc: 'Send instant notifications to residents and emergency responders about upcoming flood risks' 
              },
              { 
                num: '4', 
                title: 'Protect', 
                desc: 'Provide actionable guidance and resources to help communities prepare and stay safe during flood events' 
              }
            ].map((step, idx) => (
              <div key={idx} className="text-center p-6 rounded-lg bg-slate-800 dark:bg-slate-800 hover:shadow-lg transition">
                <div className="w-16 h-16 bg-gradient-to-br from-blue-600 to-cyan-600 text-white rounded-full flex items-center justify-center mx-auto mb-4 text-2xl font-black shadow-lg">
                  {step.num}
                </div>
                <h3 className="font-bold text-gray-900 dark:text-white mb-2 text-lg">{step.title}</h3>
                <p className="text-gray-700 dark:text-gray-300 text-sm leading-relaxed">{step.desc}</p>
              </div>
            ))}
          </div>
        </div>
      </section>
 
      {/* Testimonials */}
      <section className="py-32 px-6 bg-slate-900 dark:bg-slate-950 border-t border-slate-700 dark:border-slate-800">
        <div className="max-w-6xl mx-auto">
          <h2 className="text-4xl font-black text-center bg-gradient-to-r from-blue-700 to-teal-700 bg-clip-text text-transparent mb-16">
            Community Stories
          </h2>   
          <div className="grid md:grid-cols-3 gap-8">
            {[
              { name: 'Juan Carlo', role: 'Barangay Captain', quote: 'This system saved our community. We evacuated safely!' },
              { name: 'Drei tayag ', role: 'Community Member', quote: 'The alerts gave us time to prepare. Highly recommended!' },
              { name: 'Henry Dan Jayag', role: 'Emergency Officer', quote: 'Accurate predictions helped us coordinate relief quickly.' }
            ].map((testimonial, idx) => (
              <div key={idx} className="p-8 bg-blue-50 dark:bg-slate-800 rounded-lg border border-blue-200 dark:border-blue-800">
                <p className="text-gray-700 dark:text-gray-300 mb-6 italic">"{testimonial.quote}"</p>
                <p className="font-bold text-gray-900 dark:text-white">{testimonial.name}</p>
                <p className="text-sm text-gray-600 dark:text-gray-400">{testimonial.role}</p>
              </div>
            ))} 
          </div>
        </div>
      </section>

      {/* Stats */}
      <section className="py-32 px-6 bg-gradient-to-r from-blue-600 to-teal-600 text-white">
        <div className="max-w-6xl mx-auto text-center">
          <h2 className="text-4xl font-black mb-16">By The Numbers</h2>
          <div className="grid md:grid-cols-4 gap-8">
            <div>
              <div className="text-5xl font-black mb-2">50+</div>
              <p className="text-lg">Barangays Covered</p>
            </div>
            <div>
              <div className="text-5xl font-black mb-2">24/7</div>
              <p className="text-lg">Real-Time Monitoring</p>
            </div>
            <div>
              <div className="text-5xl font-black mb-2">100K+</div>
              <p className="text-lg">Lives Protected</p>
            </div>
            <div>
              <div className="text-5xl font-black mb-2">99%</div>
              <p className="text-lg">Alert Accuracy</p>
            </div>
          </div>
        </div>
      </section>

      {/* Newsletter */}
      <section className="py-32 px-6 bg-sky-50 dark:bg-slate-950">
        <div className="max-w-2xl mx-auto text-center">
          <h2 className="text-4xl font-black bg-gradient-to-r from-blue-700 to-teal-700 bg-clip-text text-transparent mb-6">
            Stay Updated
          </h2>
          <p className="text-gray-700 dark:text-gray-400 mb-10">
            Get flood alerts and safety tips delivered to your email
          </p>
          
          <form onSubmit={handleSubmit} className="flex flex-col sm:flex-row gap-3 mb-6">
            <input
              type="email"
              placeholder="Enter your email"
              value={email}
              onChange={(e) => setEmail(e.target.value)}
              required
              className="flex-1 px-6 py-3 bg-white dark:bg-slate-800 border-2 border-sky-200 dark:border-slate-700 rounded-lg focus:outline-none focus:ring-2 focus:ring-teal-500"
            />
            <button
              type="submit"
              className="px-8 py-3 bg-gradient-to-r from-blue-600 to-teal-600 hover:from-blue-700 hover:to-teal-700 text-white font-bold rounded-lg transition shadow-lg"
            >
              Subscribe
            </button>
          </form>

          {submitted && (
            <p className="text-green-600 dark:text-green-400 font-bold">
              ✓ Thanks for subscribing!
            </p>
          )}
        </div>
      </section>

      {/* CTA */}
      <section className="py-32 px-6 bg-blue-50 dark:bg-slate-900">
        <div className="max-w-2xl mx-auto text-center">
          <h2 className="text-4xl font-black text-gray-900 dark:text-white mb-6">
            Get Started
          </h2>
          <p className="text-lg text-gray-700 dark:text-gray-300 mb-8">
            Register now to protect your community
          </p>
          <a href="/form" className="inline-block px-8 py-4 bg-blue-600 hover:bg-blue-700 text-white font-bold rounded-lg transition">
            Register Now
          </a>
        </div>
      </section>

      <Footer />
    </div>
  );
}
