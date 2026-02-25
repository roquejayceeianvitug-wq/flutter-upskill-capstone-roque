'use client';

import Navigation from '@/components/Navigation';
import Footer from '@/components/Footer';

export default function About() {
  const teamMembers = [
    {
      name: 'John Carlo Paz',
      role: 'Lead Developer & Founder',
      bio: 'Passionate about building technology that saves lives. Expert in real-time data systems.',
      image: '👨‍💼'
    },
    {
      name: 'Dr. Maria Santos',
      role: 'Data Scientist',
      bio: 'Specialized in weather prediction and hydrological analysis with 10+ years of experience.',
      image: '👩‍🔬'
    },
    {
      name: 'Engineer Juan Reyes',
      role: 'Infrastructure Lead',
      bio: 'Ensures our systems run 24/7 with 99.9% uptime and handles complex technical challenges.',
      image: '👨‍🏭'
    },
    {
      name: 'Community Manager Rosa',
      role: 'Community Liaison',
      bio: 'Bridges the gap between our technology and communities. Drives local partnerships and support.',
      image: '👩‍💼'
    },
    {
      name: 'Mobile Dev Lisa Chen',
      role: 'Mobile Developer',
      bio: 'Creates intuitive mobile applications that communities rely on for flood alerts.',
      image: '👩‍💻'
    },
    {
      name: 'UI/UX Designer Alex',
      role: 'Design Lead',
      bio: 'Designs beautiful, accessible interfaces that make flood alerts clear and actionable.',
      image: '👨‍🎨'
    },
  ];

  return (
    <div className="min-h-screen bg-slate-900 dark:bg-slate-950">
      <Navigation />

      {/* Hero Section */}
      <section className="min-h-screen pt-40 pb-20 px-6 flex items-center justify-center bg-gradient-to-br from-sky-50 via-white to-teal-50 dark:from-slate-900 dark:via-slate-950 dark:to-slate-900">
        <div className="max-w-4xl mx-auto text-center">
          <h1 className="text-4xl md:text-5xl lg:text-6xl font-black bg-gradient-to-r from-blue-700 to-teal-700 bg-clip-text text-transparent mb-6 leading-tight">
            About Our Mission
          </h1>
          <p className="text-lg md:text-xl text-gray-700 dark:text-gray-300 mb-8 max-w-2xl mx-auto leading-relaxed">
            We protect communities from flood disasters through real-time monitoring and intelligent alerts
          </p>
        </div>
      </section>

      {/* Mission Section */}
      <section className="py-20 px-6 bg-slate-900 dark:bg-slate-950">
        <div className="max-w-6xl mx-auto">
          <div className="grid md:grid-cols-2 gap-12 items-center">
            <div>
              <h2 className="text-3xl md:text-4xl font-bold text-gray-900 dark:text-white mb-6">
                Our Mission
              </h2>
              <p className="text-lg text-gray-700 dark:text-gray-400 mb-4 leading-relaxed">
                Save lives and protect communities through advanced flood risk management technology. Every person deserves access to real-time information to make informed decisions during natural disasters.
              </p>
              <p className="text-lg text-gray-700 dark:text-gray-400 leading-relaxed">
                By combining weather data, hydrological analysis, and modern technology, we create a comprehensive system that alerts communities before floods occur, giving them precious time to prepare and evacuate safely.
              </p>
            </div>
            <div className="bg-gradient-to-br from-teal-100 to-sky-100 dark:from-teal-900 dark:to-sky-900 rounded-2xl p-12 text-center shadow-lg border-2 border-teal-200 dark:border-teal-700">
              <div className="text-8xl mb-6 animate-bounce">🎯</div>
              <h3 className="text-2xl font-bold text-gray-900 dark:text-white mb-4">
                Zero Preventable Deaths
              </h3>
              <p className="text-gray-700 dark:text-gray-300 text-lg">
                Our ultimate goal is to eliminate preventable flood-related deaths through early warning systems and community preparedness.
              </p>
            </div>
          </div>
        </div>
      </section>

      {/* Vision Section */}
      <section className="py-20 px-6 bg-sky-50 dark:bg-slate-900">
        <div className="max-w-6xl mx-auto">
          <div className="grid md:grid-cols-2 gap-12 items-center">
            <div className="bg-gradient-to-br from-green-100 to-emerald-100 dark:from-green-900 dark:to-emerald-900 rounded-2xl p-12 text-center shadow-lg border-2 border-green-200 dark:border-green-700">
              <div className="text-8xl mb-6 animate-bounce" style={{animationDelay: '0.5s'}}>🌍</div>
              <h3 className="text-2xl font-bold text-gray-900 dark:text-white mb-4">
                Global Impact
              </h3>
              <p className="text-gray-700 dark:text-gray-300 text-lg">
                Flood risk management systems accessible worldwide, protecting millions from disasters.
              </p>
            </div>
            <div>
              <h2 className="text-3xl md:text-4xl font-bold bg-gradient-to-r from-blue-700 to-teal-700 bg-clip-text text-transparent mb-6">
                Our Vision
              </h2>
              <p className="text-lg text-gray-700 dark:text-gray-400 mb-4 leading-relaxed">
                Become the leading flood risk management platform in Southeast Asia and beyond. We want to build a world where communities are prepared, informed, and protected.
              </p>
              <p className="text-lg text-gray-700 dark:text-gray-400 leading-relaxed">
                Through continuous innovation and community partnerships, we'll create a network of flood-resilient communities that can withstand and adapt to climate challenges.
              </p>
            </div>
          </div>
        </div>
      </section>

      {/* Values Section */}
      <section className="py-20 px-6 bg-slate-900 dark:bg-slate-950 border-t border-slate-700 dark:border-slate-800">
        <div className="max-w-6xl mx-auto">
          <h2 className="text-3xl md:text-4xl font-bold bg-gradient-to-r from-blue-700 to-teal-700 bg-clip-text text-transparent text-center mb-16">
            Our Core Values
          </h2>
          <div className="grid md:grid-cols-2 lg:grid-cols-4 gap-8">
            {[
              { 
                title: 'Innovation', 
                description: 'Constantly improving technology to better serve communities', 
                icon: '💡',
                color: 'from-yellow-100 to-orange-100 dark:from-yellow-900 dark:to-orange-900'
              },
              { 
                title: 'Safety First', 
                description: 'Prioritizing lives and community welfare above all else', 
                icon: '🛡️',
                color: 'from-red-100 to-pink-100 dark:from-red-900 dark:to-pink-900'
              },
              { 
                title: 'Transparency', 
                description: 'Open communication and access to real-time data', 
                icon: '📊',
                color: 'from-blue-100 to-cyan-100 dark:from-blue-900 dark:to-cyan-900'
              },
              { 
                title: 'Sustainability', 
                description: 'Building resilient systems for the future', 
                icon: '🌱',
                color: 'from-green-100 to-emerald-100 dark:from-green-900 dark:to-emerald-900'
              },
            ].map((value, idx) => (
              <div 
                key={idx} 
                className={`bg-gradient-to-br ${value.color} p-8 rounded-xl text-center shadow-lg border-2 border-gray-200 dark:border-gray-700`}
              >
                <div className="text-6xl mb-4">{value.icon}</div>
                <h3 className="text-lg font-bold text-gray-900 dark:text-white mb-3">
                  {value.title}
                </h3>
                <p className="text-gray-700 dark:text-gray-300">
                  {value.description}
                </p>
              </div>
            ))}
          </div>
        </div>
      </section>

      {/* Team Section */}
      <section className="py-20 px-6 bg-sky-50 dark:bg-slate-900">
        <div className="max-w-6xl mx-auto">
          <h2 className="text-3xl md:text-4xl font-bold bg-gradient-to-r from-blue-700 to-teal-700 bg-clip-text text-transparent text-center mb-4">
            Meet Our Team
          </h2>
          <p className="text-lg text-gray-700 dark:text-gray-400 text-center max-w-2xl mx-auto mb-16">
            Passionate experts dedicated to protecting communities from flood disasters
          </p>
          <div className="grid md:grid-cols-2 lg:grid-cols-3 gap-8">
            {teamMembers.map((member, idx) => (
              <div 
                key={idx} 
                className="bg-white dark:bg-slate-800 rounded-xl shadow-lg hover:shadow-2xl transition transform hover:scale-105 overflow-hidden border-2 border-blue-200 dark:border-blue-700"
              >
                <div className="bg-gradient-to-br from-blue-100 to-cyan-100 dark:from-blue-900 dark:to-cyan-900 py-12 text-center">
                  <div className="text-7xl mb-4">{member.image}</div>
                </div>
                <div className="p-6">
                  <h3 className="text-xl font-bold text-gray-900 dark:text-white mb-1">
                    {member.name}
                  </h3>
                  <p className="text-sm font-semibold text-blue-600 dark:text-blue-400 mb-4">
                    {member.role}
                  </p>
                  <p className="text-gray-600 dark:text-gray-400 leading-relaxed">
                    {member.bio}
                  </p>
                </div>
              </div>
            ))}
          </div>
        </div>
      </section>

      {/* CTA Section */}
      <section className="py-20 px-6 bg-slate-900 dark:bg-slate-950">
        <div className="max-w-4xl mx-auto text-center">
          <h2 className="text-3xl md:text-4xl font-bold text-gray-900 dark:text-white mb-6">
            Join Us in Making a Difference
          </h2>
          <p className="text-lg text-gray-600 dark:text-gray-400 mb-10">
            Whether you're a community member, partner, or investor, we welcome you to be part of our mission to protect lives.
          </p>
          <a href="/form" className="inline-block px-8 py-4 bg-gradient-to-r from-blue-600 to-blue-700 hover:from-blue-700 hover:to-blue-800 text-white font-bold rounded-lg transition transform hover:scale-105 shadow-lg">
            Join Our Community
          </a>
        </div>
      </section>

      <Footer />
    </div>
  );
}
