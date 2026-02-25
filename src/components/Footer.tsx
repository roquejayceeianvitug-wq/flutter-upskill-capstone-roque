export default function Footer() {
  return (
    <footer className="py-16 px-6 bg-gradient-to-b from-sky-50 to-white dark:from-slate-900 dark:to-slate-950 text-gray-900 dark:text-white border-t-2 border-sky-200 dark:border-indigo-800">
      <div className="max-w-6xl mx-auto">
        <div className="grid md:grid-cols-4 gap-12 mb-12">
          <div>
            <div className="mb-4">
              <img src="/logo.svg" alt="Logo" className="h-10 w-auto drop-shadow-lg" />
            </div>
            <p className="text-gray-700 dark:text-gray-300 text-sm leading-relaxed">
              Protecting communities from floods through real-time monitoring and alerts.
            </p>
          </div>
          <div>
            <h4 className="font-bold mb-4 text-lg text-gray-900 dark:text-white">Product</h4>
            <ul className="space-y-3 text-gray-700 dark:text-gray-300 text-sm">
              <li>
                <a href="/#features" className="hover:text-teal-600 dark:hover:text-teal-400 transition font-medium">
                  Features
                </a>
              </li>
              <li>
                <a href="/#how-it-works" className="hover:text-teal-600 dark:hover:text-teal-400 transition font-medium">
                  How It Works
                </a>
              </li>
              <li>
                <a href="/alerts" className="hover:text-teal-600 dark:hover:text-teal-400 transition font-medium">
                  Live Alerts
                </a>
              </li>
            </ul>
          </div>
          <div>
            <h4 className="font-bold mb-4 text-lg text-gray-900 dark:text-white">Company</h4>
            <ul className="space-y-3 text-gray-700 dark:text-gray-300 text-sm">
              <li>
                <a href="/about" className="hover:text-teal-600 dark:hover:text-teal-400 transition font-medium">
                  About Us
                </a>
              </li>
              <li>
                <a href="/blog" className="hover:text-teal-600 dark:hover:text-teal-400 transition font-medium">
                  Blog
                </a>
              </li>
              <li>
                <a href="/contact" className="hover:text-teal-600 dark:hover:text-teal-400 transition font-medium">
                  Contact
                </a>
              </li>
            </ul>
          </div>
          <div>
            <h4 className="font-bold mb-4 text-lg text-gray-900 dark:text-white">Legal</h4>
            <ul className="space-y-3 text-gray-700 dark:text-gray-300 text-sm">
              <li>
                <a href="/privacy" className="hover:text-teal-600 dark:hover:text-teal-400 transition font-medium">
                  Privacy Policy
                </a>
              </li>
              <li>
                <a href="/terms" className="hover:text-teal-600 dark:hover:text-teal-400 transition font-medium">
                  Terms of Service
                </a>
              </li>
              <li>
                <a href="/contact" className="hover:text-teal-600 dark:hover:text-teal-400 transition font-medium">
                  Support
                </a>
              </li>
            </ul>
          </div>
        </div>
        <div className="border-t border-sky-200 dark:border-slate-700 pt-8 text-center text-gray-700 dark:text-gray-400 text-sm">
          <p>&copy; 2026 AlistoPH. All rights reserved. Keeping communities safe during flood events.</p>
        </div>
      </div>
    </footer>
  );
}
