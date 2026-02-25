'use client';

import Navigation from '@/components/Navigation';
import Footer from '@/components/Footer';

export default function Dashboard() {
  const barangays = [
    { name: 'Barangay A', riskLevel: 'High', rainfall: '125mm', status: '🔴' },
    { name: 'Barangay B', riskLevel: 'Medium', rainfall: '85mm', status: '🟡' },
    { name: 'Barangay C', riskLevel: 'Low', rainfall: '45mm', status: '🟢' },
    { name: 'Barangay D', riskLevel: 'High', rainfall: '110mm', status: '🔴' },
    { name: 'Barangay E', riskLevel: 'Medium', rainfall: '70mm', status: '🟡' },
    { name: 'Barangay F', riskLevel: 'Low', rainfall: '30mm', status: '🟢' },
  ];

  const weatherData = {
    temperature: '28°C',
    humidity: '72%',
    windSpeed: '15 km/h',
    rainfall: '2.5mm',
    forecast: 'Heavy Rain Expected',
  };

  return (
    <div className="min-h-screen bg-slate-900 dark:bg-slate-950">
      <Navigation />

      {/* Header Section */}
      <section className="pt-40 pb-12 px-6 bg-gradient-to-br from-sky-50 via-white to-teal-50 dark:from-slate-900 dark:via-slate-950 dark:to-slate-900 border-b border-sky-200 dark:border-slate-800">
        <div className="max-w-6xl mx-auto">
          <h1 className="text-4xl md:text-5xl font-bold bg-gradient-to-r from-blue-700 to-teal-700 bg-clip-text text-transparent mb-3">
            Flood Risk Dashboard
          </h1>
          <p className="text-lg text-gray-700 dark:text-gray-300">
            Real-time monitoring and analysis for flood-prone areas
          </p>
        </div>
      </section>

      {/* Main Dashboard */}
      <section className="py-12 px-6 bg-slate-900 dark:bg-slate-950">
        <div className="max-w-6xl mx-auto">
          {/* Weather Cards */}
          <div className="grid md:grid-cols-2 lg:grid-cols-5 gap-4 mb-8">
            <div className="bg-gradient-to-br from-teal-100 to-sky-100 dark:from-teal-900 dark:to-sky-900 p-6 rounded-lg border-2 border-teal-200 dark:border-teal-700 shadow-md">
              <div className="text-sm font-semibold text-gray-700 dark:text-gray-400 mb-2">Temperature</div>
              <div className="text-3xl font-bold text-gray-900 dark:text-white">{weatherData.temperature}</div>
            </div>
            <div className="bg-gradient-to-br from-cyan-100 to-cyan-50 dark:from-cyan-900 dark:to-cyan-800 p-6 rounded-lg border-2 border-cyan-200 dark:border-cyan-700 shadow-md">
              <div className="text-sm font-semibold text-gray-600 dark:text-gray-400 mb-2">Humidity</div>
              <div className="text-3xl font-bold text-gray-900 dark:text-white">{weatherData.humidity}</div>
            </div>
            <div className="bg-gradient-to-br from-green-100 to-green-50 dark:from-green-900 dark:to-green-800 p-6 rounded-lg border-2 border-green-200 dark:border-green-700 shadow-md">
              <div className="text-sm font-semibold text-gray-600 dark:text-gray-400 mb-2">Wind Speed</div>
              <div className="text-3xl font-bold text-gray-900 dark:text-white">{weatherData.windSpeed}</div>
            </div>
            <div className="bg-gradient-to-br from-purple-100 to-purple-50 dark:from-purple-900 dark:to-purple-800 p-6 rounded-lg border-2 border-purple-200 dark:border-purple-700 shadow-md">
              <div className="text-sm font-semibold text-gray-600 dark:text-gray-400 mb-2">Rainfall</div>
              <div className="text-3xl font-bold text-gray-900 dark:text-white">{weatherData.rainfall}</div>
            </div>
            <div className="bg-gradient-to-br from-yellow-100 to-yellow-50 dark:from-yellow-900 dark:to-yellow-800 p-6 rounded-lg border-2 border-yellow-200 dark:border-yellow-700 shadow-md">
              <div className="text-sm font-semibold text-gray-600 dark:text-gray-400 mb-2">Forecast</div>
              <div className="text-lg font-bold text-yellow-700 dark:text-yellow-300">{weatherData.forecast}</div>
            </div>
          </div>

          {/* Risk Assessment Map */}
          <div className="bg-gradient-to-br from-sky-50 to-teal-50 dark:from-slate-800 dark:to-slate-700 rounded-lg p-8 mb-8 border-2 border-sky-200 dark:border-teal-700 shadow-lg">
            <h2 className="text-2xl font-bold text-gray-900 dark:text-white mb-6">
              Flood Risk Map
            </h2>
            <div className="aspect-video bg-gradient-to-br from-gray-200 to-gray-300 dark:from-slate-600 dark:to-slate-500 rounded-lg flex items-center justify-center">
              <div className="text-center">
                <div className="text-6xl mb-4">🗺️</div>
                <p className="text-gray-700 dark:text-gray-300 text-lg font-semibold">
                  Interactive map showing flood risk zones
                </p>
                <p className="text-gray-600 dark:text-gray-400 text-sm mt-2">
                  Barangay-level detailed analysis with real-time updates
                </p>
              </div>
            </div>
          </div>

          {/* Barangay Risk Table */}
          <div className="bg-gradient-to-br from-sky-50 to-teal-50 dark:from-slate-800 dark:to-slate-700 rounded-lg p-8 border-2 border-sky-200 dark:border-teal-700 shadow-lg">
            <h2 className="text-2xl font-bold text-gray-900 dark:text-white mb-6">
              Barangay Risk Assessment
            </h2>
            <div className="overflow-x-auto">
              <table className="w-full">
                <thead>
                  <tr className="border-b-2 border-sky-300 dark:border-teal-600">
                    <th className="text-left py-4 px-4 font-bold text-gray-900 dark:text-white">Barangay</th>
                    <th className="text-left py-4 px-4 font-bold text-gray-900 dark:text-white">Status</th>
                    <th className="text-left py-4 px-4 font-bold text-gray-900 dark:text-white">Risk Level</th>
                    <th className="text-left py-4 px-4 font-bold text-gray-900 dark:text-white">Rainfall</th>
                    <th className="text-left py-4 px-4 font-bold text-gray-900 dark:text-white">Action</th>
                  </tr>
                </thead>
                <tbody>
                  {barangays.map((barangay, idx) => (
                    <tr key={idx} className="border-b border-blue-200 dark:border-slate-600 hover:bg-white/50 dark:hover:bg-slate-700/50 transition">
                      <td className="py-4 px-4 text-gray-900 dark:text-white font-semibold">{barangay.name}</td>
                      <td className="py-4 px-4 text-2xl">{barangay.status}</td>
                      <td className="py-4 px-4">
                        <span className={`px-3 py-1 rounded-full text-sm font-bold ${
                          barangay.riskLevel === 'High' ? 'bg-red-200 dark:bg-red-900 text-red-800 dark:text-red-200' :
                          barangay.riskLevel === 'Medium' ? 'bg-yellow-200 dark:bg-yellow-900 text-yellow-800 dark:text-yellow-200' :
                          'bg-green-200 dark:bg-green-900 text-green-800 dark:text-green-200'
                        }`}>
                          {barangay.riskLevel}
                        </span>
                      </td>
                      <td className="py-4 px-4 text-gray-900 dark:text-white font-semibold">{barangay.rainfall}</td>
                      <td className="py-4 px-4">
                        <button className="px-4 py-2 bg-gradient-to-r from-blue-600 to-teal-600 hover:from-blue-700 hover:to-teal-700 text-white font-bold rounded-lg transition text-sm shadow-md">
                          Details
                        </button>
                      </td>
                    </tr>
                  ))}
                </tbody>
              </table>
            </div>
          </div>
        </div>
      </section>

      {/* Stats Section */}
      <section className="py-12 px-6 bg-gradient-to-r from-sky-100 to-teal-100 dark:from-slate-900 dark:to-slate-800">
        <div className="max-w-6xl mx-auto grid md:grid-cols-4 gap-8 text-center">
          <div className="bg-white dark:bg-slate-800 p-6 rounded-lg border-2 border-blue-200 dark:border-blue-700 shadow-md">
            <div className="text-4xl font-black text-blue-600 dark:text-blue-400 mb-2">6</div>
            <p className="text-gray-700 dark:text-gray-300 font-semibold">Barangays Monitored</p>
          </div>
          <div className="bg-white dark:bg-slate-800 p-6 rounded-lg border-2 border-red-200 dark:border-red-700 shadow-md">
            <div className="text-4xl font-black text-red-600 dark:text-red-400 mb-2">2</div>
            <p className="text-gray-700 dark:text-gray-300 font-semibold">High Risk Areas</p>
          </div>
          <div className="bg-white dark:bg-slate-800 p-6 rounded-lg border-2 border-yellow-200 dark:border-yellow-700 shadow-md">
            <div className="text-4xl font-black text-yellow-600 dark:text-yellow-400 mb-2">2</div>
            <p className="text-gray-700 dark:text-gray-300 font-semibold">Medium Risk Areas</p>
          </div>
          <div className="bg-white dark:bg-slate-800 p-6 rounded-lg border-2 border-green-200 dark:border-green-700 shadow-md">
            <div className="text-4xl font-black text-green-600 dark:text-green-400 mb-2">2</div>
            <p className="text-gray-700 dark:text-gray-300 font-semibold">Low Risk Areas</p>
          </div>
        </div>
      </section>

      {/* CTA Section */}
      <section className="py-12 px-6 bg-slate-900 dark:bg-slate-950">
        <div className="max-w-4xl mx-auto text-center">
          <h2 className="text-3xl font-bold text-gray-900 dark:text-white mb-4">
            Want to Monitor Your Area?
          </h2>
          <p className="text-lg text-gray-600 dark:text-gray-400 mb-6">
            Get real-time alerts and join thousands of communities using our system
          </p>
          <a href="/form" className="inline-block px-8 py-4 bg-gradient-to-r from-blue-600 to-teal-600 hover:from-blue-700 hover:to-teal-700 text-white font-bold rounded-lg transition shadow-lg transform hover:scale-105">
            Sign Up for Alerts
          </a>
        </div>
      </section>

      <Footer />
    </div>
  );
}
