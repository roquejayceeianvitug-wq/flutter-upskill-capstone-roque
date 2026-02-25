'use client';

import { usePathname } from 'next/navigation';
import { useState, useEffect } from 'react';

export default function Navigation() {
  const pathname = usePathname();
  const [hash, setHash] = useState('');
  
  useEffect(() => {
    // Get initial hash
    setHash(window.location.hash);
    
    // Listen for hash changes
    const handleHashChange = () => {
      setHash(window.location.hash);
    };
    
    window.addEventListener('hashchange', handleHashChange);
    return () => window.removeEventListener('hashchange', handleHashChange);
  }, []);

  return (
    <>
      <nav className="fixed top-0 w-full bg-white backdrop-blur-sm z-50 border-b border-gray-200 shadow-sm">
        <div className="max-w-6xl mx-auto px-6 py-5 flex justify-between items-center">
          <a href="/" className="flex items-center group cursor-pointer hover:opacity-90 transition">
            <img src="/logo.svg" alt="Logo" className="h-10 w-auto group-hover:scale-110 transition-transform duration-300 drop-shadow-lg" />
          </a>
          <div className="space-x-8 hidden md:flex items-center">
            <a 
              href="/#features" 
              className={`transition font-medium ${
                pathname === '/' && (hash === '#features' || hash === '') 
                  ? 'text-teal-600 font-bold' 
                  : 'text-gray-700 hover:text-teal-600 hover:font-bold'
              }`}
            >
              FEATURES
            </a>
            <a 
              href="/#how-it-works" 
              className={`transition font-medium ${
                pathname === '/' && hash === '#how-it-works' 
                  ? 'text-teal-600 font-bold' 
                  : 'text-gray-700 hover:text-teal-600 hover:font-bold'
              }`}
            >
              PROCESS
            </a>
            <a 
              href="/alerts" 
              className={`transition font-medium ${
                pathname === '/alerts' 
                  ? 'text-teal-600 font-bold' 
                  : 'text-gray-700 hover:text-teal-600 hover:font-bold'
              }`}
            >
              ALERTS
            </a>
            <a 
              href="/faq" 
              className={`transition font-medium ${
                pathname === '/faq' 
                  ? 'text-teal-600 font-bold' 
                  : 'text-gray-700 hover:text-teal-600 hover:font-bold'
              }`}
            >
              FAQS
            </a>
            <a 
              href="/about" 
              className={`transition font-medium ${
                pathname === '/about' 
                  ? 'text-teal-600 font-bold' 
                  : 'text-gray-700 hover:text-teal-600 hover:font-bold'
              }`}
            >
              ABOUT US
            </a>
          </div>
        </div>
      </nav>
    </>
  );
}
