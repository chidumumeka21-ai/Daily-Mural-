/**
 * @license
 * SPDX-License-Identifier: Apache-2.0
 */

import { useState, useEffect } from 'react';
import { Settings, Quote, Power, Download, MonitorSmartphone, Code, FolderOutput } from 'lucide-react';
import { motion, AnimatePresence } from 'framer-motion';

const curatedWallpapers = [
  'https://images.unsplash.com/photo-1506748686214-e9df14d4d9d0?auto=format&fit=crop&w=1080&q=80',
  'https://images.unsplash.com/photo-1470770841072-f978cf4d019e?auto=format&fit=crop&w=1080&q=80',
  'https://images.unsplash.com/photo-1433086966358-54859d0ed716?auto=format&fit=crop&w=1080&q=80',
  'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?auto=format&fit=crop&w=1080&q=80',
];

const factsDatabase: Record<string, string[]> = {
  'Motivational': [
    "The secret of getting ahead is getting started.",
    "It’s hard to beat a person who never gives up.",
    "Great things are not done by impulse, but by a series of small things brought together."
  ],
  'Science': [
    "A day on Venus is longer than a year on Venus.",
    "Bananas are radioactive (they contain potassium-40).",
    "Space is completely silent."
  ],
  'History': [
    "Cleopatra lived closer in time to the Moon landing than to the construction of the Great Pyramid.",
    "Oxford University is older than the Aztec Empire.",
    "The Anglo-Zanzibar War of 1896 lasted only 38 minutes."
  ]
};

export default function App() {
  const [activeTab, setActiveTab] = useState<'home' | 'settings'>('home');
  const [isEnabled, setIsEnabled] = useState(true);
  const [category, setCategory] = useState("Motivational");
  const [wallpaperIndex, setWallpaperIndex] = useState(0);
  const [factIndex, setFactIndex] = useState(0);

  useEffect(() => {
    const list = factsDatabase[category];
    const newIdx = Math.floor(Math.random() * list.length);
    setFactIndex(newIdx);
    setWallpaperIndex(prev => (prev + 1) % curatedWallpapers.length);
  }, [category, isEnabled]);

  const currentFact = factsDatabase[category][factIndex];
  const currentWall = curatedWallpapers[wallpaperIndex];

  return (
    <div className="min-h-screen bg-neutral-950 font-sans flex flex-col items-center py-12 px-4 sm:px-8">
      <div className="max-w-4xl w-full flex flex-col md:flex-row gap-12 items-start justify-center">
        
        {/* INFO PANEL */}
        <div className="flex-1 space-y-6 pt-4 text-neutral-300">
          <div>
            <span className="inline-block py-1 px-3 rounded-full bg-blue-500/10 text-blue-400 text-xs font-semibold uppercase tracking-wider mb-4 border border-blue-500/20">Flutter Project Auto-Generated</span>
            <h1 className="text-4xl text-white font-bold leading-tight mb-2">DailyMural<br />Android App</h1>
            <p className="text-lg text-neutral-400">
              The complete Flutter source code for your Lock Screen Wallpaper Changer app has been generated and placed in the project directory.
            </p>
          </div>

          <div className="space-y-4 pt-4 border-t border-neutral-800">
            <h3 className="text-white font-semibold flex items-center gap-2"><FolderOutput className="w-5 h-5 text-neutral-400" /> Generated Files</h3>
            <ul className="grid grid-cols-1 sm:grid-cols-2 gap-2 text-sm font-mono text-neutral-500">
              <li className="flex items-center gap-2"><Code className="w-4 h-4"/> lib/main.dart</li>
              <li className="flex items-center gap-2"><Code className="w-4 h-4"/> lib/home_screen.dart</li>
              <li className="flex items-center gap-2"><Code className="w-4 h-4"/> lib/onboarding_screen.dart</li>
              <li className="flex items-center gap-2"><Code className="w-4 h-4"/> lib/settings_screen.dart</li>
              <li className="flex items-center gap-2"><Code className="w-4 h-4"/> lib/wallpaper_service.dart</li>
              <li className="flex items-center gap-2"><Code className="w-4 h-4"/> lib/facts_data.dart</li>
              <li className="flex items-center gap-2"><Code className="w-4 h-4"/> pubspec.yaml</li>
              <li className="flex items-center gap-2"><Code className="w-4 h-4"/> AndroidManifest.xml</li>
            </ul>
          </div>

          <div className="pt-4 border-t border-neutral-800">
            <p className="text-sm bg-neutral-900 border border-neutral-800 rounded-lg p-4">
              <strong className="text-white">How to use:</strong> To run the Android app, use the <strong>Export as ZIP</strong> button in the settings menu (⚙️) of AI Studio. Extract the ZIP locally, open the <code className="bg-black px-1 py-0.5 rounded text-xs">flutter_app</code> folder in Android Studio, run <code className="bg-black px-1 py-0.5 rounded text-xs">flutter pub get</code>, and install it on an Android device!
            </p>
            <p className="text-sm mt-4 text-neutral-500">
              Below is an interactive web mockup of what the resulting Flutter UI looks like.
            </p>
          </div>
        </div>

        {/* PHONE MOCKUP */}
        <div className="relative w-[320px] h-[650px] shrink-0 bg-black rounded-[40px] border-[10px] border-neutral-900 shadow-2xl overflow-hidden self-center">
          
          <AnimatePresence mode="wait">
            {activeTab === 'home' ? (
              <motion.div 
                key="home"
                initial={{ opacity: 0 }} animate={{ opacity: 1 }} exit={{ opacity: 0 }}
                className="absolute inset-0 flex flex-col"
              >
                {/* Wallpaper background */}
                <div 
                  className="absolute inset-0 bg-cover bg-center transition-all duration-1000 ease-in-out"
                  style={{ backgroundImage: `url(${currentWall})` }}
                />
                {/* Dark Vignette Overlay */}
                <div className="absolute inset-0 bg-gradient-to-t from-black/90 via-black/40 to-black/30 pointer-events-none" />

                <div className="relative z-10 flex flex-col h-full">
                  {/* Top Bar */}
                  <div className="flex justify-between items-center p-6">
                    <h2 className="text-2xl font-bold text-white tracking-wide">DailyMural</h2>
                    <button onClick={() => setActiveTab('settings')} className="p-2 bg-black/20 backdrop-blur-md rounded-full border border-white/10 hover:bg-white/20 transition">
                      <Settings className="text-white w-5 h-5" />
                    </button>
                  </div>

                  <div className="flex-1 flex flex-col justify-center px-6">
                    <div className="flex flex-col items-center text-center space-y-4 mt-12 drop-shadow-xl">
                      <Quote className="text-white/60 w-10 h-10 rotate-180" />
                      <p className="text-white text-lg font-medium leading-relaxed">
                        "{currentFact}"
                      </p>
                    </div>
                  </div>

                  {/* Bottom Toggle */}
                  <div className="p-6">
                    <div className="bg-white/10 backdrop-blur-xl border border-white/10 rounded-2xl p-5 flex items-center justify-between shadow-lg">
                      <div>
                        <p className="text-white font-bold text-lg">{isEnabled ? 'Active' : 'Paused'}</p>
                        <p className="text-white/60 text-xs mt-1 w-32">{isEnabled ? 'Wallpaper changing periodically' : 'Turn on to start updating'}</p>
                      </div>
                      <button 
                        onClick={() => setIsEnabled(!isEnabled)}
                        className={`w-14 h-8 flex items-center rounded-full p-1 transition-colors duration-300 ${isEnabled ? 'bg-white' : 'bg-white/20'}`}
                      >
                        <motion.div 
                          className={`w-6 h-6 rounded-full bg-black shadow-md`}
                          animate={{ x: isEnabled ? 24 : 0 }}
                          transition={{ type: "spring", stiffness: 500, damping: 30 }}
                        />
                      </button>
                    </div>
                  </div>
                </div>
              </motion.div>
            ) : (
              <motion.div 
                key="settings"
                initial={{ opacity: 0, x: 20 }} animate={{ opacity: 1, x: 0 }} exit={{ opacity: 0, x: -20 }}
                className="absolute inset-0 flex flex-col bg-[#121212]"
              >
                <div className="flex items-center p-6">
                  <button onClick={() => setActiveTab('home')} className="text-white/60 hover:text-white mr-4">
                    ←
                  </button>
                  <h2 className="text-xl font-bold text-white">Settings</h2>
                </div>

                <div className="p-6 space-y-8 flex-1 overflow-y-auto">
                  
                  <div className="space-y-3">
                    <label className="text-sm font-semibold text-white/50 uppercase tracking-wider">Fact Category</label>
                    <div className="bg-white/5 border border-white/5 rounded-xl overflow-hidden divide-y divide-white/5">
                      {['Motivational', 'Science', 'History'].map(cat => (
                        <button 
                          key={cat}
                          onClick={() => setCategory(cat)}
                          className="w-full text-left px-4 py-4 flex items-center justify-between hover:bg-white/5 transition"
                        >
                          <span className="text-white text-sm">{cat}</span>
                          {category === cat && <div className="w-2 h-2 rounded-full bg-white" />}
                        </button>
                      ))}
                    </div>
                  </div>

                  <div className="space-y-3">
                    <label className="text-sm font-semibold text-white/50 uppercase tracking-wider">Update Frequency</label>
                    <div className="bg-white/5 border border-white/5 rounded-xl overflow-hidden divide-y divide-white/5">
                      {['Every unlock', 'Every hour', 'Daily'].map(freq => (
                        <button 
                          key={freq}
                          className="w-full text-left px-4 py-4 flex items-center justify-between hover:bg-white/5 transition opacity-50 cursor-not-allowed"
                        >
                          <span className="text-white text-sm">{freq}</span>
                          {freq === 'Daily' && <div className="w-2 h-2 rounded-full bg-white" />}
                        </button>
                      ))}
                    </div>
                    <p className="text-xs text-white/30 px-2 leading-relaxed">
                      *Note: 'Every unlock' utilizes WorkManager which operates at a minimum 15 minute frequency due to OS battery constraints.
                    </p>
                  </div>
                </div>
              </motion.div>
            )}
          </AnimatePresence>

          {/* Phone notch mockup */}
          <div className="absolute top-0 inset-x-0 h-6 flex justify-center z-50 pointer-events-none">
            <div className="w-32 h-6 bg-neutral-900 rounded-b-2xl" />
          </div>

        </div>

      </div>
    </div>
  );
}

