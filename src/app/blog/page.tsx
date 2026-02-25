'use client';

import { useState } from 'react';
import Navigation from '@/components/Navigation';
import Footer from '@/components/Footer';

export default function Blog() {
  const [selectedCategory, setSelectedCategory] = useState('all');

  const articles = [
    {
      id: 1,
      title: 'Understanding Flood Risk: A Guide to Predictions',
      category: 'education',
      date: 'Dec 28, 2025',
      excerpt: 'Learn how our advanced algorithms analyze weather patterns and terrain data to predict flood risks accurately.',
      image: '📚',
    },
    {
      id: 2,
      title: 'Success Story: How Barangay Saved Lives with Flood Alerts',
      category: 'case-study',
      date: 'Dec 20, 2025',
      excerpt: 'A real-world example of how early flood warnings helped evacuate 500+ residents before disaster struck.',
      image: '✅',
    },
    {
      id: 3,
      title: 'Climate Change and Increasing Flood Risks',
      category: 'news',
      date: 'Dec 15, 2025',
      excerpt: 'Understanding the connection between global climate patterns and local flood occurrences in Southeast Asia.',
      image: '🌍',
    },
    {
      id: 4,
      title: 'Top 5 Flood Preparedness Tips for Families',
      category: 'education',
      date: 'Dec 10, 2025',
      excerpt: 'Essential actions every family should take to prepare for potential flood events in their area.',
      image: '👨‍👩‍👧‍👦',
    },
    {
      id: 5,
      title: 'Platform 2.0 Launch: New Features and Improvements',
      category: 'news',
      date: 'Dec 5, 2025',
      excerpt: 'Discover the latest enhancements to our platform including improved accuracy and faster alerts.',
      image: '🚀',
    },
    {
      id: 6,
      title: 'Partnership with Local Government Units',
      category: 'case-study',
      date: 'Nov 30, 2025',
      excerpt: 'How our system is working with government agencies to create comprehensive flood management strategies.',
      image: '🤝',
    },
  ];

  const categories = [
    { id: 'all', label: 'All Articles' },
    { id: 'news', label: 'News' },
    { id: 'education', label: 'Education' },
    { id: 'case-study', label: 'Case Studies' },
  ];

  const filteredArticles = selectedCategory === 'all' 
    ? articles 
    : articles.filter(article => article.category === selectedCategory);

  return (
    <div className="min-h-screen bg-slate-900 dark:bg-slate-950">
      <Navigation />

      {/* Hero Section */}
      <section className="min-h-[50vh] pt-40 pb-20 px-6 flex items-center justify-center bg-gradient-to-br from-sky-50 via-white to-teal-50 dark:from-slate-900 dark:via-slate-950 dark:to-slate-900">
        <div className="max-w-4xl mx-auto text-center">
          <h1 className="text-4xl md:text-5xl lg:text-6xl font-black bg-gradient-to-r from-blue-700 to-teal-700 bg-clip-text text-transparent mb-6 leading-tight">
            Blog & Resources
          </h1>
          <p className="text-lg md:text-xl text-gray-700 dark:text-gray-300 mb-8 max-w-2xl mx-auto">
            Insights, updates, and stories about flood risk management and community protection
          </p>
        </div>
      </section>

      {/* Category Filter */}
      <section className="py-8 px-6 bg-slate-900 dark:bg-slate-950 border-b border-slate-700 dark:border-slate-800">
        <div className="max-w-6xl mx-auto">
          <div className="flex gap-4 flex-wrap justify-center">
            {categories.map(category => (
              <button
                key={category.id}
                onClick={() => setSelectedCategory(category.id)}
                className={`px-6 py-2 rounded-lg font-bold transition ${
                  selectedCategory === category.id
                    ? 'bg-gradient-to-r from-blue-600 to-teal-600 text-white shadow-lg'
                    : 'bg-gray-100 dark:bg-slate-800 text-gray-900 dark:text-white hover:bg-sky-50 dark:hover:bg-slate-700'
                }`}
              >
                {category.label}
              </button>
            ))}
          </div>
        </div>
      </section>

      {/* Articles Grid */}
      <section className="py-20 px-6 bg-slate-900 dark:bg-slate-950">
        <div className="max-w-6xl mx-auto">
          <div className="grid md:grid-cols-2 lg:grid-cols-3 gap-8">
            {filteredArticles.map(article => (
              <article 
                key={article.id} 
                className="bg-gradient-to-br from-sky-50 to-teal-50 dark:from-slate-800 dark:to-slate-700 rounded-xl overflow-hidden hover:shadow-xl transition cursor-pointer border-2 border-sky-200 dark:border-teal-700 transform hover:scale-105"
              >
                <div className="p-8">
                  <div className="text-5xl mb-4">{article.image}</div>
                  <div className="flex justify-between items-start mb-4">
                    <span className="inline-block px-3 py-1 bg-gradient-to-r from-blue-600 to-teal-600 text-white text-xs font-bold rounded-full shadow-md">
                      {article.category.replace('-', ' ').toUpperCase()}
                    </span>
                    <span className="text-sm font-semibold text-gray-700 dark:text-gray-400">{article.date}</span>
                  </div>
                  <h3 className="text-xl font-bold text-gray-900 dark:text-white mb-3 leading-tight">
                    {article.title}
                  </h3>
                  <p className="text-gray-700 dark:text-gray-300 mb-6 leading-relaxed">
                    {article.excerpt}
                  </p>
                  <a href="#" className="inline-block text-teal-600 dark:text-teal-400 font-bold hover:text-teal-700 dark:hover:text-teal-300 transition">
                    Read More →
                  </a>
                </div>
              </article>
            ))}
          </div>
        </div>
      </section>

      {/* Newsletter Section */}
      <section className="py-20 px-6 bg-gradient-to-r from-sky-50 to-teal-50 dark:from-slate-900 dark:to-slate-800">
        <div className="max-w-2xl mx-auto text-center">
          <h2 className="text-3xl md:text-4xl font-bold bg-gradient-to-r from-blue-700 to-teal-700 bg-clip-text text-transparent mb-4">
            Subscribe to Our Newsletter
          </h2>
          <p className="text-lg text-gray-700 dark:text-gray-400 mb-8">
            Get the latest flood management insights and safety updates delivered to your inbox.
          </p>
          <div className="flex gap-3 max-w-md mx-auto">
            <input
              type="email"
              placeholder="Enter your email"
              className="flex-1 px-6 py-3 bg-white dark:bg-slate-700 border-2 border-sky-200 dark:border-teal-600 rounded-lg text-gray-900 dark:text-white placeholder-gray-500 focus:outline-none focus:ring-2 focus:ring-teal-500"
            />
            <button className="px-6 py-3 bg-gradient-to-r from-blue-600 to-teal-600 hover:from-blue-700 hover:to-teal-700 text-white font-bold rounded-lg transition shadow-lg">
              Subscribe
            </button>
          </div>
        </div>
      </section>

      <Footer />
    </div>
  );
}
