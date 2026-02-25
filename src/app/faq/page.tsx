'use client';

import { useState } from 'react';
import Navigation from '@/components/Navigation';
import Footer from '@/components/Footer';

export default function FAQ() {
  const [openIdx, setOpenIdx] = useState<number | null>(null);

  const faqs = [
    {
      q: 'What is this system?',
      a: 'This is a real-time flood risk management system that monitors weather data and provides early warnings to protect communities.'
    },
    {
      q: 'How do I get flood alerts?',
      a: 'Subscribe with your email on our website or download the mobile app. You\'ll receive real-time notifications when floods are detected in your area.'
    },
    {
      q: 'Is the service free?',
      a: 'Yes! We provide free flood monitoring and alerts to all communities. We believe safety should be accessible to everyone.'
    },
    {
      q: 'What areas are covered?',
      a: 'Currently, we cover 50+ barangays. We\'re expanding coverage monthly. Check our alerts page to see if your area is covered.'
    },
    {
      q: 'How accurate are the predictions?',
      a: 'Our system uses advanced algorithms and multiple data sources. Accuracy typically ranges from 85-95% depending on weather patterns.'
    },
    {
      q: 'Can I use the app offline?',
      a: 'The mobile app can cache recent data. However, for real-time updates, you need an internet connection.'
    },
  ];

  return (
    <div className="min-h-screen bg-slate-900 dark:bg-slate-950">
      <Navigation />

      <div className="pt-40 pb-20 px-6 bg-gradient-to-br from-blue-50 via-white to-blue-100 dark:from-slate-900 dark:via-slate-950 dark:to-slate-900">
        <div className="max-w-4xl mx-auto text-center">
          <h1 className="text-4xl md:text-5xl lg:text-6xl font-black text-gray-900 dark:text-white mb-4 leading-tight">
            Frequently Asked Questions
          </h1>
          <p className="text-lg md:text-xl text-gray-600 dark:text-gray-300">
            Find answers to common questions about our flood management system
          </p>
        </div>
      </div>

      <section className="py-20 px-6 bg-slate-900 dark:bg-slate-950">
        <div className="max-w-3xl mx-auto space-y-4">
          {faqs.map((faq, idx) => (
            <div
              key={idx}
              className="border-2 border-blue-200 dark:border-blue-700 rounded-lg overflow-hidden shadow-md hover:shadow-lg transition"
            >
              <button
                onClick={() => setOpenIdx(openIdx === idx ? null : idx)}
                className="w-full px-6 py-4 text-left bg-gradient-to-r from-blue-50 to-cyan-50 dark:from-slate-800 dark:to-slate-700 hover:from-blue-100 hover:to-cyan-100 dark:hover:from-slate-700 dark:hover:to-slate-600 transition flex justify-between items-center"
              >
                <span className="font-bold text-lg text-gray-900 dark:text-white">{faq.q}</span>
                <span className="text-blue-600 dark:text-blue-400 text-2xl font-bold">
                  {openIdx === idx ? '−' : '+'}
                </span>
              </button>
              {openIdx === idx && (
                <div className="px-6 py-4 bg-white dark:bg-slate-900 border-t-2 border-blue-200 dark:border-blue-700">
                  <p className="text-gray-700 dark:text-gray-300 text-lg leading-relaxed">{faq.a}</p>
                </div>
              )}
            </div>
          ))}
        </div>
      </section>

      <section className="py-16 px-6 bg-gradient-to-r from-blue-50 to-cyan-50 dark:from-slate-900 dark:to-slate-800 border-t-2 border-blue-200 dark:border-blue-700">
        <div className="max-w-3xl mx-auto text-center">
          <h2 className="text-3xl md:text-4xl font-bold text-gray-900 dark:text-white mb-4">
            Still have questions?
          </h2>
          <p className="text-lg text-gray-600 dark:text-gray-400 mb-8">
            Our support team is here to help 24/7. Reach out anytime!
          </p>
          <a
            href="/contact"
            className="inline-block px-8 py-4 bg-gradient-to-r from-blue-600 to-blue-700 hover:from-blue-700 hover:to-blue-800 text-white font-bold rounded-lg transition shadow-lg transform hover:scale-105"
          >
            Contact Support
          </a>
        </div>
      </section>

      <Footer />
    </div>
  );
}
