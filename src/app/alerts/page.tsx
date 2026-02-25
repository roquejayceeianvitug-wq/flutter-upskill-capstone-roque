'use client';

import Navigation from '@/components/Navigation';
import Footer from '@/components/Footer';

export default function Alerts() {
  const alerts = [
    {
      barangay: 'Barangay A',
      level: 'HIGH',
      color: 'red',
      rainfall: '125mm',
      temp: '28°C',
      time: '2 mins ago'
    },
    {
      barangay: 'Barangay D',
      level: 'HIGH',
      color: 'red',
      rainfall: '110mm',
      temp: '27°C',
      time: '15 mins ago'
    },
    {
      barangay: 'Barangay B',
      level: 'MEDIUM',
      color: 'yellow',
      rainfall: '85mm',
      temp: '29°C',
      time: '45 mins ago'
    },
  ];

  return (
    <div className="min-h-screen bg-slate-900 dark:bg-black">
      <Navigation />

      <div className="pt-32 pb-12 px-6 bg-gradient-to-br from-blue-50 to-blue-100 dark:from-gray-900 dark:to-blue-900">
        <div className="max-w-6xl mx-auto">
          <h1 className="text-5xl font-bold text-gray-900 dark:text-white mb-3">
            Live Flood Alerts
          </h1>
          <p className="text-lg text-gray-600 dark:text-gray-300">
            Real-time flood risk updates for all monitored areas
          </p>
        </div>
      </div>

      <section className="py-12 px-6 bg-slate-900 dark:bg-black">
        <div className="max-w-6xl mx-auto">
          <div className="grid md:grid-cols-3 gap-6 mb-12">
            <div className="bg-red-50 dark:bg-red-950 p-6 rounded-lg border-l-4 border-red-600">
              <div className="text-3xl font-bold text-red-600">{alerts.filter(a => a.level === 'HIGH').length}</div>
              <p className="text-gray-600 dark:text-gray-400">High Risk Areas</p>
            </div>
            <div className="bg-yellow-50 dark:bg-yellow-950 p-6 rounded-lg border-l-4 border-yellow-600">
              <div className="text-3xl font-bold text-yellow-600">{alerts.filter(a => a.level === 'MEDIUM').length}</div>
              <p className="text-gray-600 dark:text-gray-400">Medium Risk Areas</p>
            </div>
            <div className="bg-green-50 dark:bg-green-950 p-6 rounded-lg border-l-4 border-green-600">
              <div className="text-3xl font-bold text-green-600">30+</div>
              <p className="text-gray-600 dark:text-gray-400">Safe Areas</p>
            </div>
          </div>

          <h2 className="text-2xl font-bold text-gray-900 dark:text-white mb-6">
            Current Alerts
          </h2>
          <div className="space-y-4">
            {alerts.map((alert, idx) => (
              <div
                key={idx}
                className={`border-l-4 p-6 rounded-lg bg-gray-50 dark:bg-gray-900 border-${alert.color}-500`}
              >
                <div className="flex justify-between items-start mb-4">
                  <div>
                    <h3 className="text-xl font-bold text-gray-900 dark:text-white">
                      {alert.barangay}
                    </h3>
                    <span
                      className={`inline-block mt-2 px-3 py-1 text-sm font-bold rounded text-white ${
                        alert.color === 'red' ? 'bg-red-600' : 'bg-yellow-600'
                      }`}
                    >
                      {alert.level} RISK
                    </span>
                  </div>
                  <span className="text-sm text-gray-500 dark:text-gray-400">{alert.time}</span>
                </div>
                <div className="grid grid-cols-2 gap-4 text-sm">
                  <div>
                    <p className="text-gray-600 dark:text-gray-400">Rainfall</p>
                    <p className="font-semibold text-gray-900 dark:text-white">{alert.rainfall}</p>
                  </div>
                  <div>
                    <p className="text-gray-600 dark:text-gray-400">Temperature</p>
                    <p className="font-semibold text-gray-900 dark:text-white">{alert.temp}</p>
                  </div>
                </div>
              </div>
            ))}
          </div>

          <div className="mt-12 p-6 bg-blue-50 dark:bg-blue-950 rounded-lg text-center">
            <h3 className="text-xl font-bold text-gray-900 dark:text-white mb-3">
              Get Real-Time Alerts
            </h3>
            <p className="text-gray-600 dark:text-gray-300 mb-4">
              Subscribe to receive notifications for your area
            </p>
            <a
              href="/#contact"
              className="inline-block px-8 py-3 bg-blue-600 hover:bg-blue-700 text-white font-semibold rounded-lg transition"
            >
              Subscribe Now
            </a>
          </div>
        </div>
      </section>

      <Footer />
    </div>
  );
}
