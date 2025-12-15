import { motion } from "framer-motion";
import { ArrowRight, Users, Calendar, Award } from "lucide-react";
import { Button } from "@/components/ui/button";
import { useState } from "react";
import MentorshipPopup from "./MentorshipPopup";
import MentorshipDetailsPopup from "./Mentorshipdetailspopup";

const stats = [
  { icon: Users, value: "5000+", label: "Alumni Members" },
  { icon: Calendar, value: "50+", label: "Events Hosted" },
  { icon: Award, value: "10+", label: "Years of Legacy" },
];

const HeroSection = () => {
  const [popupOpen, setPopupOpen] = useState(false);
  const [learnMoreOpen, setLearnMoreOpen] = useState(false);

  return (
    <section className="relative min-h-screen flex items-center overflow-hidden">

      {/* BG */}
      <div className="absolute inset-0 gradient-hero" />
      <div className="absolute inset-0 bg-[radial-gradient(ellipse_at_top_right,_hsl(var(--secondary)/0.15),transparent_50%)]" />
      <div className="absolute inset-0 bg-[radial-gradient(ellipse_at_bottom_left,_hsl(var(--accent)/0.1),transparent_50%)]" />

      <div className="container-custom relative z-10 pt-24 md:pt-32 pb-20 px-4">

        <div className="grid lg:grid-cols-2 gap-10 lg:gap-20 items-center">

          {/* LEFT SIDE CONTENT */}
          <div className="text-center lg:text-left space-y-4">

            <motion.div
              initial={{ opacity: 0, y: 30 }}
              animate={{ opacity: 1, y: 0 }}
              transition={{ duration: 0.6 }}
            >
              <span className="inline-block px-4 py-1.5 rounded-full bg-secondary/25 text-muted-foreground text-xs sm:text-sm font-medium mb-4">
                🎓 Official Alumni Association
              </span>
            </motion.div>

            <motion.h1
              initial={{ opacity: 0, y: 30 }}
              animate={{ opacity: 1, y: 0 }}
              transition={{ duration: 0.6, delay: 0.1 }}
              className="text-3xl sm:text-4xl md:text-5xl lg:text-6xl font-serif font-bold text-foreground leading-tight"
            >
              Welcome to <span className="text-gradient-gold">SPECANCIENS</span>
            </motion.h1>

            <motion.p
              initial={{ opacity: 0, y: 30 }}
              animate={{ opacity: 1, y: 0 }}
              transition={{ duration: 0.6, delay: 0.2 }}
              className="text-sm sm:text-base text-muted-foreground max-w-xl mx-auto lg:mx-0"
            >
              SPECANCIENS, the official Alumni Association of St. Peter’s Engineering College,
              fosters lifelong connections between alumni, students, and the institution.
            </motion.p>

            {/* STATS GRID – FIXED FOR MOBILE */}
            <motion.div
              initial={{ opacity: 0, y: 30 }}
              animate={{ opacity: 1, y: 0 }}
              transition={{ duration: 0.6, delay: 0.3 }}
              className="grid grid-cols-3 gap-3 sm:gap-4 max-w-sm mx-auto lg:mx-0 mt-6"
            >
              {stats.map((stat) => (
                <div
                  key={stat.label}
                  className="p-3 sm:p-4 rounded-xl glass-card border border-accent/30 text-center"
                >
                  <stat.icon className="w-5 h-5 sm:w-6 sm:h-6 mx-auto mb-2 text-accent" />
                  <p className="text-base sm:text-xl font-bold text-foreground">{stat.value}</p>
                  <p className="text-[10px] sm:text-xs text-muted-foreground">{stat.label}</p>
                </div>
              ))}
            </motion.div>
          </div>

          {/* RIGHT SIDE CARD */}
          <motion.div
            initial={{ opacity: 0, x: 40 }}
            animate={{ opacity: 1, x: 0 }}
            transition={{ duration: 0.7, delay: 0.4 }}
            className="p-6 sm:p-8 rounded-2xl glass-card border border-blue-400/30 mx-4 lg:mx-0"
          >
          <h2 className="text-2xl sm:text-3xl font-bold mb-3 text-accent flex items-center gap-2">
            Mentorship Program<span className="text-2xl sm:text-3xl">🤝</span>
          </h2>


            <p className="text-sm sm:text-lg text-muted-foreground mb-6">
            Join our exclusive mentorship initiative, where alumni support students with real industry insights. receive guidance in project development, skill building, and workplace readiness. build meaningful connections that shape your career and professional growth.
            </p>

            <div className="flex flex-col sm:flex-row gap-3">
              <Button
                variant="hero"
                size="lg"
                onClick={() => setPopupOpen(true)}
                className="w-full sm:w-auto"
              >
                Join Mentorship
                <ArrowRight className="w-4 h-4 sm:w-5 sm:h-5 ml-2" />
              </Button>

              <Button
                variant="glass"
                size="lg"
                className="w-full sm:w-auto"
                onClick={() => setLearnMoreOpen(true)}
              >
                Learn More
              </Button>
            </div>
          </motion.div>

        </div>
      </div>

      {/* Popups */}
      <MentorshipPopup isOpen={popupOpen} onClose={() => setPopupOpen(false)} />
      <MentorshipDetailsPopup isOpen={learnMoreOpen} onClose={() => setLearnMoreOpen(false)} />
    </section>
  );
};

export default HeroSection;
