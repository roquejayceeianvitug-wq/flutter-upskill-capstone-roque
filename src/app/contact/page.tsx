'use client';

import { useState } from 'react';
import Navigation from '@/components/Navigation';
import Footer from '@/components/Footer';

export default function Contact() {
  const [formData, setFormData] = useState({
    name: '',
    email: '',
    barangay: '',
    message: ''
  });
  const [submitted, setSubmitted] = useState(false);

  const handleChange = (e: React.ChangeEvent<HTMLInputElement | HTMLTextAreaElement | HTMLSelectElement>) => {
    const { name, value } = e.target;
    setFormData(prev => ({ ...prev, [name]: value }));
  };

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault();
    setSubmitted(true);
    setFormData({ name: '', email: '', barangay: '', message: '' });
    setTimeout(() => setSubmitted(false), 3000);
  };

  return (
    <div className="min-h-screen bg-slate-900 dark:bg-slate-950">
      <Navigation />

      <div className="pt-40 pb-12 px-6 bg-gradient-to-br from-blue-50 via-white to-blue-100 dark:from-slate-900 dark:via-slate-950 dark:to-slate-900">
        <div className="max-w-4xl mx-auto text-center">
          <h1 className="text-4xl md:text-5xl lg:text-6xl font-black text-gray-900 dark:text-white mb-3 leading-tight">
            Get in Touch
          </h1>
          <p className="text-lg md:text-xl text-gray-600 dark:text-gray-300">
            Have questions? We'd love to hear from you. Contact our support team anytime.
          </p>
        </div>
      </div>

      <section className="py-20 px-6 bg-white dark:bg-slate-950">
        <div className="max-w-4xl mx-auto grid md:grid-cols-2 gap-12">
          <div>
            <h2 className="text-3xl font-bold text-gray-900 dark:text-white mb-8">
              Send us a Message
            </h2>
            <form onSubmit={handleSubmit} className="space-y-6">
              <div>
                <label className="block text-sm font-bold text-gray-900 dark:text-white mb-2">
                  Full Name
                </label>
                <input
                  type="text"
                  name="name"
                  value={formData.name}
                  onChange={handleChange}
                  required
                  className="w-full px-4 py-3 bg-white dark:bg-slate-800 border-2 border-blue-200 dark:border-blue-700 rounded-lg text-gray-900 dark:text-white focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                  placeholder="Your name"
                />
              </div>

              <div>
                <label className="block text-sm font-bold text-gray-900 dark:text-white mb-2">
                  Email
                </label>
                <input
                  type="email"
                  name="email"
                  value={formData.email}
                  onChange={handleChange}
                  required
                  className="w-full px-4 py-3 bg-white dark:bg-slate-800 border-2 border-blue-200 dark:border-blue-700 rounded-lg text-gray-900 dark:text-white focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                  placeholder="your@email.com"
                />
              </div>

              <div>
                <label className="block text-sm font-bold text-gray-900 dark:text-white mb-2">
                  Barangay
                </label>
                <select
                  name="barangay"
                  value={formData.barangay}
                  onChange={handleChange}
                  className="w-full px-4 py-3 bg-white dark:bg-slate-800 border-2 border-blue-200 dark:border-blue-700 rounded-lg text-gray-900 dark:text-white focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                >
                  <option value="">Select your barangay</option>
                  <option value="barangay-a">Barangay A</option>
                  <option value="barangay-b">Barangay B</option>
                  <option value="barangay-c">Barangay C</option>
                  <option value="other">Other</option>
                </select>
              </div>

              <div>
                <label className="block text-sm font-bold text-gray-900 dark:text-white mb-2">
                  Message
                </label>
                <textarea
                  name="message"
                  value={formData.message}
                  onChange={handleChange}
                  required
                  rows={5}
                  className="w-full px-4 py-3 bg-white dark:bg-slate-800 border-2 border-blue-200 dark:border-blue-700 rounded-lg text-gray-900 dark:text-white focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                  placeholder="Your message..."
                />
              </div>

              <button
                type="submit"
                className="w-full px-6 py-3 bg-gradient-to-r from-blue-600 to-blue-700 hover:from-blue-700 hover:to-blue-800 text-white font-bold rounded-lg transition shadow-lg transform hover:scale-105"
              >
                Send Message
              </button>

              {submitted && (
                <div className="p-4 bg-green-100 dark:bg-green-900 border-2 border-green-500 dark:border-green-700 rounded-lg shadow-md">
                  <p className="text-green-800 dark:text-green-200 font-bold text-lg">
                    ✓ Message sent successfully! We'll get back to you soon.
                  </p>
                </div>
              )}
            </form>
          </div>

          <div>
            <h2 className="text-3xl font-bold text-gray-900 dark:text-white mb-8">
              Contact Information
            </h2>
            <div className="space-y-6">
              <div className="bg-gradient-to-br from-red-100 to-red-50 dark:from-red-900 dark:to-red-800 p-6 rounded-xl border-2 border-red-200 dark:border-red-700 shadow-md">
                <h3 className="text-lg font-bold text-gray-900 dark:text-white mb-3">
                  📞 Emergency Hotline
                </h3>
                <p className="text-gray-700 dark:text-gray-300 text-lg">
                  <a href="tel:911" className="font-bold hover:text-red-700 dark:hover:text-red-300 transition">
                    911 (Emergency)
                  </a>
                </p>
              </div>

              <div className="bg-gradient-to-br from-blue-100 to-blue-50 dark:from-blue-900 dark:to-blue-800 p-6 rounded-xl border-2 border-blue-200 dark:border-blue-700 shadow-md">
                <h3 className="text-lg font-bold text-gray-900 dark:text-white mb-3">
                  📧 Email Support
                </h3>
                <p className="text-gray-700 dark:text-gray-300 text-lg">
                  <a href="mailto:support@floodmanagement.com" className="font-bold hover:text-blue-700 dark:hover:text-blue-300 transition">
                    support@floodmanagement.com
                  </a>
                </p>
              </div>

              <div className="bg-gradient-to-br from-purple-100 to-purple-50 dark:from-purple-900 dark:to-purple-800 p-6 rounded-xl border-2 border-purple-200 dark:border-purple-700 shadow-md">
                <h3 className="text-lg font-bold text-gray-900 dark:text-white mb-3">
                  🕐 Support Hours
                </h3>
                <p className="text-gray-700 dark:text-gray-300 text-lg font-semibold">
                  24/7 Available<br />
                  Always here when you need us
                </p>
              </div>

              <div className="bg-gradient-to-br from-yellow-100 to-yellow-50 dark:from-yellow-900 dark:to-yellow-800 p-6 rounded-xl border-2 border-yellow-200 dark:border-yellow-700 shadow-md">
                <h3 className="font-bold text-gray-900 dark:text-white mb-2 text-lg">
                  💡 Pro Tip
                </h3>
                <p className="text-gray-700 dark:text-gray-300">
                  For immediate flood alerts, subscribe to our newsletter. Early warnings can save lives!
                </p>
              </div>
            </div>
          </div>
        </div>
      </section>

      <Footer />
    </div>
  );
}
