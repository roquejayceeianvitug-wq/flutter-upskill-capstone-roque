'use client';

import { useState } from 'react';
import Navigation from '@/components/Navigation';
import Footer from '@/components/Footer';

export default function FormPage() {
  const [formData, setFormData] = useState({
    fullName: '',
    email: ''
  });

  const [checkboxes, setCheckboxes] = useState({
    agreeToTerms: false,
    receiveEmails: false
  });

  const [submitted, setSubmitted] = useState(false);
  const [errors, setErrors] = useState<{[key: string]: string}>({});

  const validateForm = () => {
    const newErrors: {[key: string]: string} = {};

    if (!formData.fullName.trim()) {
      newErrors.fullName = 'Full name is required';
    }

    if (!formData.email.trim()) {
      newErrors.email = 'Email is required';
    } else if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(formData.email)) {
      newErrors.email = 'Please enter a valid email address';
    }

    if (!checkboxes.agreeToTerms) {
      newErrors.terms = 'You must agree to the Terms of Service and Privacy Policy';
    }

    return newErrors;
  };

  const handleChange = (e: React.ChangeEvent<HTMLInputElement>) => {
    const { name, value } = e.target;
    setFormData(prev => ({
      ...prev,
      [name]: value
    }));
    if (errors[name]) {
      setErrors(prev => ({
        ...prev,
        [name]: ''
      }));
    }
  };

  const handleCheckboxChange = (e: React.ChangeEvent<HTMLInputElement>) => {
    const { name, checked } = e.target;
    setCheckboxes(prev => ({
      ...prev,
      [name]: checked
    }));
    if (errors.terms) {
      setErrors(prev => ({
        ...prev,
        terms: ''
      }));
    }
  };

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault();
    
    const newErrors = validateForm();
    if (Object.keys(newErrors).length > 0) {
      setErrors(newErrors);
      return;
    }

    console.log('Form submitted:', formData);
    setSubmitted(true);
    setFormData({ fullName: '', email: '' });
    
    setTimeout(() => setSubmitted(false), 5000);
  };

  return (
    <div className="min-h-screen bg-slate-900 dark:bg-slate-950">
      <Navigation />

      {/* Form Section */}
      <section className="relative min-h-screen pt-32 pb-20 px-6 flex items-center justify-center overflow-hidden bg-gradient-to-br from-blue-50 via-white to-cyan-100 dark:from-slate-900 dark:via-slate-950 dark:to-blue-900">
        {/* Animated background elements */}
        <div className="absolute inset-0 overflow-hidden">
          <div className="absolute top-20 left-10 w-72 h-72 bg-blue-300 rounded-full mix-blend-multiply filter blur-3xl opacity-20 animate-pulse"></div>
          <div className="absolute top-40 right-10 w-72 h-72 bg-cyan-300 rounded-full mix-blend-multiply filter blur-3xl opacity-20 animate-pulse" style={{animationDelay: '2s'}}></div>
          <div className="absolute -bottom-8 left-1/2 w-72 h-72 bg-blue-300 rounded-full mix-blend-multiply filter blur-3xl opacity-20 animate-pulse" style={{animationDelay: '4s'}}></div>
        </div>

        <div className="relative z-10 w-full max-w-md">
          <div className="text-center mb-10">
            <div className="mb-6 inline-block animate-bounce" style={{animationDuration: '2s'}}>
              <span className="text-7xl drop-shadow-lg">📋</span>
            </div>
            <h1 className="text-5xl md:text-6xl font-black text-gray-900 dark:text-white mb-4 leading-tight">
              Join<span className="bg-gradient-to-r from-blue-600 to-cyan-600 bg-clip-text text-transparent"> Us</span>
            </h1>
            <p className="text-lg text-gray-700 dark:text-gray-200 mb-8">
              Register with us to receive real-time flood alerts and stay protected.
            </p>
          </div>

          {/* Form Card */}
          <div className="bg-white dark:bg-slate-800 rounded-2xl shadow-2xl p-8 md:p-10 border border-blue-200 dark:border-blue-800">
            <form onSubmit={handleSubmit} className="space-y-6">
              {/* Full Name Field */}
              <div>
                <label htmlFor="fullName" className="block text-sm font-bold text-gray-900 dark:text-white mb-2">
                  Full Name
                </label>
                <input
                  type="text"
                  id="fullName"
                  name="fullName"
                  value={formData.fullName}
                  onChange={handleChange}
                  placeholder="Enter your full name"
                  className={`w-full px-4 py-3 bg-white dark:bg-slate-700 border-2 rounded-lg text-gray-900 dark:text-white placeholder-gray-500 dark:placeholder-gray-400 focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent transition ${
                    errors.fullName ? 'border-red-500' : 'border-gray-300 dark:border-slate-600'
                  }`}
                />
                {errors.fullName && (
                  <p className="mt-1 text-sm text-red-600 dark:text-red-400 font-medium">{errors.fullName}</p>
                )}
              </div>

              {/* Email Field */}
              <div>
                <label htmlFor="email" className="block text-sm font-bold text-gray-900 dark:text-white mb-2">
                  Email Address
                </label>
                <input
                  type="email"
                  id="email"
                  name="email"
                  value={formData.email}
                  onChange={handleChange}
                  placeholder="Enter your email address"
                  className={`w-full px-4 py-3 bg-white dark:bg-slate-700 border-2 rounded-lg text-gray-900 dark:text-white placeholder-gray-500 dark:placeholder-gray-400 focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent transition ${
                    errors.email ? 'border-red-500' : 'border-gray-300 dark:border-slate-600'
                  }`}
                />
                {errors.email && (
                  <p className="mt-1 text-sm text-red-600 dark:text-red-400 font-medium">{errors.email}</p>
                )}
              </div>

              {/* Terms and Privacy Checkboxes */}
              <div className="space-y-4 pt-4">
                {/* Required Terms Checkbox */}
                <div className="flex items-start gap-3">
                  <input
                    type="checkbox"
                    id="agreeToTerms"
                    name="agreeToTerms"
                    checked={checkboxes.agreeToTerms}
                    onChange={handleCheckboxChange}
                    className="mt-1 w-5 h-5 cursor-pointer accent-blue-600 dark:accent-blue-400"
                  />
                  <label htmlFor="agreeToTerms" className="text-sm text-gray-700 dark:text-gray-300 cursor-pointer">
                    I agree to the{' '}
                    <a 
                      href="/terms" 
                      target="_blank" 
                      rel="noopener noreferrer"
                      className="font-bold text-blue-600 dark:text-blue-400 hover:text-blue-800 dark:hover:text-blue-300 underline hover:no-underline transition"
                    >
                      Terms of Service
                    </a>
                    {' '}and{' '}
                    <a 
                      href="/privacy" 
                      target="_blank" 
                      rel="noopener noreferrer"
                      className="font-bold text-blue-600 dark:text-blue-400 hover:text-blue-800 dark:hover:text-blue-300 underline hover:no-underline transition"
                    >
                      Privacy Policy
                    </a>
                    <span className="text-red-600">*</span>
                  </label>
                </div>
                {errors.terms && (
                  <p className="text-sm text-red-600 dark:text-red-400 font-medium ml-8">{errors.terms}</p>
                )}

                {/* Optional Email Checkbox */}
                <div className="flex items-start gap-3">
                  <input
                    type="checkbox"
                    id="receiveEmails"
                    name="receiveEmails"
                    checked={checkboxes.receiveEmails}
                    onChange={handleCheckboxChange}
                    className="mt-1 w-5 h-5 cursor-pointer accent-blue-600 dark:accent-blue-400"
                  />
                  <label htmlFor="receiveEmails" className="text-sm text-gray-700 dark:text-gray-300 cursor-pointer">
                    📧 I would like to receive promotional emails and updates
                  </label>
                </div>
              </div>

              {/* Submit Button */}
              <button
                type="submit"
                disabled={!checkboxes.agreeToTerms}
                className={`w-full py-3 font-bold rounded-lg transition transform shadow-lg mt-8 ${
                  checkboxes.agreeToTerms
                    ? 'bg-gradient-to-r from-blue-600 to-blue-700 hover:from-blue-700 hover:to-blue-800 text-white hover:scale-105 cursor-pointer'
                    : 'bg-gray-400 dark:bg-gray-600 text-gray-600 dark:text-gray-400 cursor-not-allowed opacity-60'
                }`}
              >
                Register Now
              </button>

              {/* Helper Text */}
              {!checkboxes.agreeToTerms && (
                <p className="text-center text-xs text-gray-600 dark:text-gray-400">
                  * Please accept the terms to continue
                </p>
              )}

              {/* Back to Home Link */}
              <div className="text-center">
                <a href="/" className="text-blue-600 dark:text-blue-400 hover:text-blue-700 dark:hover:text-blue-300 font-medium">
                  ← Back to Home
                </a>
              </div>
            </form>

            {/* Success Message */}
            {submitted && (
              <div className="mt-6 p-4 bg-green-50 dark:bg-green-950 border-2 border-green-500 rounded-lg animate-pulse">
                <p className="text-green-700 dark:text-green-300 font-bold text-center">
                  ✓ Registration successful! You'll receive flood alerts at {formData.email}
                </p>
              </div>
            )}
          </div>

          {/* Info Box */}
          <div className="mt-8 bg-white/80 dark:bg-slate-800/80 rounded-xl p-6 backdrop-blur-sm border border-blue-200 dark:border-blue-800">
            <h3 className="font-bold text-gray-900 dark:text-white mb-3 flex items-center gap-2">
              <span className="text-2xl">🔒</span> Why Register?
            </h3>
            <ul className="space-y-2 text-sm text-gray-700 dark:text-gray-300">
              <li className="flex items-start gap-2">
                <span className="text-blue-600">✓</span>
                <span>Get real-time flood alerts for your area</span>
              </li>
              <li className="flex items-start gap-2">
                <span className="text-blue-600">✓</span>
                <span>Access community safety resources</span>
              </li>
              <li className="flex items-start gap-2">
                <span className="text-blue-600">✓</span>
                <span>Receive emergency updates and guidelines</span>
              </li>
            </ul>
          </div>
        </div>
      </section>

      <Footer />
    </div>
  );
}
