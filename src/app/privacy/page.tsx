export default function PrivacyPage() {
  return (
    <div className="min-h-screen bg-gradient-to-b from-slate-50 to-slate-100 dark:from-slate-950 dark:to-slate-900 py-16 px-4 sm:px-6 lg:px-8">
      <div className="max-w-4xl mx-auto">
        {/* Header */}
        <div className="mb-12 text-center">
          <h1 className="text-4xl sm:text-5xl font-bold text-slate-900 dark:text-white mb-4">
            Privacy Policy
          </h1>
          <p className="text-lg text-slate-600 dark:text-slate-300">
            AlistoPH: A Flood-Aware Route Planning Navigation Application
          </p>
          <p className="text-sm text-slate-500 dark:text-slate-400 mt-2">
            Last Updated: February 2026
          </p>
        </div>

        {/* Content */}
        <div className="bg-white dark:bg-slate-800 rounded-lg shadow-lg p-8 sm:p-12 space-y-8">
          <section>
            <h2 className="text-2xl font-bold text-slate-900 dark:text-white mb-4">
              1. Information We Collect
            </h2>
            <p className="text-slate-700 dark:text-slate-300 leading-relaxed">
              AlistoPH collects personal information such as your name and email address when you create
              an account. The application also collects real-time GPS location data to provide navigation,
              hazard detection, and flood-aware routing. Additionally, users may submit flood reports
              containing flood depth, descriptions, timestamps, and location information. Device information
              such as model, operating system, and diagnostic logs may also be collected to improve system
              performance.
            </p>
          </section>

          <section>
            <h2 className="text-2xl font-bold text-slate-900 dark:text-white mb-4">
              2. How We Use Your Information
            </h2>
            <p className="text-slate-700 dark:text-slate-300 leading-relaxed">
              The information collected by AlistoPH is used to provide real-time flood alerts, compute RWR
              and CHI values, generate safe route recommendations, maintain account functionality, and
              improve system accuracy. User-generated flood reports are used to enhance hazard mapping and
              validate system outputs. We do not sell or share personal information for advertising purposes.
            </p>
          </section>

          <section>
            <h2 className="text-2xl font-bold text-slate-900 dark:text-white mb-4">
              3. Data Sources Used by AlistoPH
            </h2>
            <p className="text-slate-700 dark:text-slate-300 leading-relaxed">
              AlistoPH integrates data from PAGASA, Project NOAH, Open-Meteo, OpenWeatherMap, and Mapbox.
              These services may collect anonymized usage data according to their respective Privacy Policies.
              AlistoPH does not control how these third-party services process their data.
            </p>
          </section>

          <section>
            <h2 className="text-2xl font-bold text-slate-900 dark:text-white mb-4">
              4. Data Storage and Retention
            </h2>
            <p className="text-slate-700 dark:text-slate-300 leading-relaxed">
              User accounts, flood reports, and system logs are stored permanently in our secure cloud
              database unless the user requests deletion. Diagnostic logs may be retained for troubleshooting
              and system improvement. All data is stored using industry-standard security measures.
            </p>
          </section>

          <section>
            <h2 className="text-2xl font-bold text-slate-900 dark:text-white mb-4">
              5. Data Sharing
            </h2>
            <p className="text-slate-700 dark:text-slate-300 leading-relaxed">
              We may share anonymized or aggregated data with academic researchers, disaster management
              agencies, or local government units to support flood preparedness and disaster risk reduction.
              Personal identifiers such as names and email addresses will not be shared without explicit
              user consent.
            </p>
          </section>

          <section>
            <h2 className="text-2xl font-bold text-slate-900 dark:text-white mb-4">
              6. Security Measures
            </h2>
            <p className="text-slate-700 dark:text-slate-300 leading-relaxed">
              We implement encryption, secure authentication, and access-controlled databases to protect
              user information. However, no system is completely secure, and users acknowledge that data
              transmission and storage carry inherent risks.
            </p>
          </section>

          <section>
            <h2 className="text-2xl font-bold text-slate-900 dark:text-white mb-4">
              7. Children's Privacy
            </h2>
            <p className="text-slate-700 dark:text-slate-300 leading-relaxed">
              AlistoPH is not intended for children under the age of 13. We do not knowingly collect
              personal information from minors. If we discover that a child has provided personal data,
              we will take steps to delete it promptly.
            </p>
          </section>

          <section>
            <h2 className="text-2xl font-bold text-slate-900 dark:text-white mb-4">
              8. User Rights
            </h2>
            <p className="text-slate-700 dark:text-slate-300 leading-relaxed">
              Users have the right to access, update, or delete their personal information. Users may also
              request account deletion or withdraw consent for location tracking, although this may limit
              the functionality of the application.
            </p>
          </section>

          <section>
            <h2 className="text-2xl font-bold text-slate-900 dark:text-white mb-4">
              9. Changes to This Policy
            </h2>
            <p className="text-slate-700 dark:text-slate-300 leading-relaxed">
              We may update this Privacy Policy periodically. Significant changes will be communicated
              through the application or via email. Continued use of the application after updates
              constitutes acceptance of the revised policy.
            </p>
          </section>

          <section>
            <h2 className="text-2xl font-bold text-slate-900 dark:text-white mb-4">
              10. Contact Information
            </h2>
            <p className="text-slate-700 dark:text-slate-300 leading-relaxed">
              For privacy-related concerns, you may contact:
            </p>
            <a
              href="https://mail.google.com/mail/?view=cm&fs=1&to=gonzaga.tyronjon524@gmail.com&subject=Privacy%20Policy%20Inquiry&body=Hello%2C%0A%0AI%20have%20a%20question%20about%20the%20AlistoPH%20Privacy%20Policy%3A%0A%0A"
              target="_blank"
              rel="noopener noreferrer"
              className="text-slate-700 dark:text-slate-300 mt-3 font-semibold hover:text-blue-600 dark:hover:text-blue-400 transition flex items-center gap-2 cursor-pointer"
            >
              📧 gonzaga.tyronjon524@gmail.com
            </a>
          </section>

          {/* Footer Note */}
          <div className="border-t pt-8 mt-8">
            <p className="text-sm text-slate-500 dark:text-slate-400">
              © 2026 AlistoPH. All rights reserved. This document is provided for informational purposes only.
            </p>
          </div>
        </div>
      </div>
    </div>
  );
}
