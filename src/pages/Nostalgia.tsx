import { motion } from "framer-motion";
import { Helmet } from "react-helmet-async";
import { Calendar, MapPin, Clock, Users, Music, Camera, Utensils, Award, ArrowRight } from "lucide-react";
import { Button } from "@/components/ui/button";
import Navbar from "@/components/layout/Navbar";
import Footer from "@/components/layout/Footer";

const schedule = [
  { time: "09:00 AM", event: "Registration & Welcome", icon: Users },
  { time: "10:00 AM", event: "Inaugural Ceremony", icon: Award },
  { time: "11:30 AM", event: "Campus Tour & Memories Walk", icon: Camera },
  { time: "01:00 PM", event: "Grand Lunch & Networking", icon: Utensils },
  { time: "03:00 PM", event: "Cultural Performances", icon: Music },
  { time: "05:00 PM", event: "Alumni Awards Ceremony", icon: Award },
  { time: "07:00 PM", event: "Gala Dinner & DJ Night", icon: Music },
];

const highlights = [
  { value: "500+", label: "Expected Alumni" },
  { value: "15", label: "Batches Reuniting" },
  { value: "10+", label: "Events Planned" },
  { value: "1", label: "Unforgettable Day" },
];

const Nostalgia = () => {
  return (
    <>
      <Helmet>
        <title>NOSTALGIA'25 | SPECANCIENS Grand Alumni Reunion</title>
        <meta 
          name="description" 
          content="Join NOSTALGIA'25, the grandest alumni reunion event of St. Peter's Engineering College. Register now!"
        />
      </Helmet>

      <Navbar />
      <main className="pt-20">
        {/* Hero */}
        <section className="min-h-screen relative flex items-center overflow-hidden">
          <div className="absolute inset-0 bg-gradient-to-br from-secondary via-royal to-navy" />
          <div className="absolute inset-0 bg-[radial-gradient(ellipse_at_top,_hsl(var(--accent)/0.3),transparent_50%)]" />
          <div className="absolute inset-0 bg-[radial-gradient(ellipse_at_bottom_right,_hsl(var(--secondary)/0.3),transparent_50%)]" />

          {/* Animated Elements */}
          <motion.div
            animate={{ rotate: 360 }}
            transition={{ duration: 30, repeat: Infinity, ease: "linear" }}
            className="absolute top-1/4 -right-40 w-96 h-96 border border-accent/20 rounded-full"
          />
          <motion.div
            animate={{ rotate: -360 }}
            transition={{ duration: 40, repeat: Infinity, ease: "linear" }}
            className="absolute -bottom-20 -left-20 w-72 h-72 border border-foreground/10 rounded-full"
          />

          <div className="container-custom relative z-10 py-20">
            <div className="max-w-4xl mx-auto text-center">
              <motion.div
                initial={{ opacity: 0, scale: 0.8 }}
                animate={{ opacity: 1, scale: 1 }}
                transition={{ duration: 0.6 }}
                className="mb-8"
              >
                <span className="inline-flex items-center gap-2 px-6 py-3 rounded-full bg-accent/20 text-accent text-sm font-medium">
                  <Calendar className="w-4 h-4" />
                  March 15, 2025
                </span>
              </motion.div>

              <motion.h1
                initial={{ opacity: 0, y: 30 }}
                animate={{ opacity: 1, y: 0 }}
                transition={{ delay: 0.2 }}
                className="text-5xl sm:text-6xl md:text-7xl lg:text-8xl font-serif font-bold text-secondary-foreground mb-4"
              >
                NOSTALGIA<span className="text-accent">'25</span>
              </motion.h1>

              <motion.p
                initial={{ opacity: 0, y: 30 }}
                animate={{ opacity: 1, y: 0 }}
                transition={{ delay: 0.3 }}
                className="text-xl md:text-2xl text-secondary-foreground/80 mb-4"
              >
                The Grand Alumni Reunion
              </motion.p>

              <motion.p
                initial={{ opacity: 0, y: 30 }}
                animate={{ opacity: 1, y: 0 }}
                transition={{ delay: 0.4 }}
                className="text-lg text-secondary-foreground/60 max-w-2xl mx-auto mb-10"
              >
                Reconnect with old friends, relive cherished memories, and create new ones. 
                Join us for the most anticipated alumni event of the year.
              </motion.p>

              <motion.div
                initial={{ opacity: 0, y: 30 }}
                animate={{ opacity: 1, y: 0 }}
                transition={{ delay: 0.5 }}
                className="flex flex-col sm:flex-row gap-4 justify-center mb-12"
              >
                <Button variant="gold" size="xl">
                  Register Now
                  <ArrowRight className="w-5 h-5" />
                </Button>
                <Button variant="glass" size="xl">
                  View Schedule
                </Button>
              </motion.div>

              {/* Event Details */}
              <motion.div
                initial={{ opacity: 0, y: 30 }}
                animate={{ opacity: 1, y: 0 }}
                transition={{ delay: 0.6 }}
                className="flex flex-wrap justify-center gap-6 text-secondary-foreground/80"
              >
                <div className="flex items-center gap-2">
                  <MapPin className="w-5 h-5 text-accent" />
                  <span>SPEC Campus, Hyderabad</span>
                </div>
                <div className="flex items-center gap-2">
                  <Clock className="w-5 h-5 text-accent" />
                  <span>9:00 AM Onwards</span>
                </div>
              </motion.div>
            </div>
          </div>

          <div className="absolute bottom-0 left-0 right-0 h-32 bg-gradient-to-t from-background to-transparent" />
        </section>

        {/* Stats */}
        <section className="py-16 bg-background">
          <div className="container-custom">
            <div className="grid grid-cols-2 md:grid-cols-4 gap-6">
              {highlights.map((stat, index) => (
                <motion.div
                  key={stat.label}
                  initial={{ opacity: 0, y: 20 }}
                  whileInView={{ opacity: 1, y: 0 }}
                  viewport={{ once: true }}
                  transition={{ delay: index * 0.1 }}
                  className="text-center p-6 rounded-2xl bg-card border border-border"
                >
                  <p className="text-4xl md:text-5xl font-bold text-accent mb-2">{stat.value}</p>
                  <p className="text-muted-foreground">{stat.label}</p>
                </motion.div>
              ))}
            </div>
          </div>
        </section>

        {/* Schedule */}
        <section className="section-padding bg-card">
          <div className="container-custom">
            <div className="text-center mb-12">
              <span className="inline-block px-4 py-1.5 rounded-full bg-secondary/20 text-secondary text-sm font-medium mb-4">
                Event Schedule
              </span>
              <h2 className="text-3xl md:text-4xl font-serif font-bold text-foreground">
                A Day to Remember
              </h2>
            </div>

            <div className="max-w-3xl mx-auto">
              {schedule.map((item, index) => (
                <motion.div
                  key={item.time}
                  initial={{ opacity: 0, x: index % 2 === 0 ? -30 : 30 }}
                  whileInView={{ opacity: 1, x: 0 }}
                  viewport={{ once: true }}
                  transition={{ delay: index * 0.1 }}
                  className="flex items-center gap-4 md:gap-6 mb-6"
                >
                  <div className="w-24 md:w-28 text-right shrink-0">
                    <span className="text-accent font-semibold">{item.time}</span>
                  </div>
                  <div className="w-12 h-12 rounded-full bg-secondary/20 flex items-center justify-center shrink-0">
                    <item.icon className="w-5 h-5 text-secondary" />
                  </div>
                  <div className="flex-1 p-4 rounded-xl bg-background border border-border">
                    <span className="text-foreground font-medium">{item.event}</span>
                  </div>
                </motion.div>
              ))}
            </div>
          </div>
        </section>

        {/* CTA */}
        <section className="section-padding bg-background">
          <div className="container-custom text-center">
            <motion.div
              initial={{ opacity: 0, y: 30 }}
              whileInView={{ opacity: 1, y: 0 }}
              viewport={{ once: true }}
              className="max-w-2xl mx-auto"
            >
              <h2 className="text-3xl md:text-4xl font-serif font-bold text-foreground mb-6">
                Don't Miss This Reunion!
              </h2>
              <p className="text-lg text-muted-foreground mb-8">
                Early bird registration closes soon. Secure your spot and be part of NOSTALGIA'25.
              </p>
              <Button variant="gold" size="xl">
                Register Now
                <ArrowRight className="w-5 h-5" />
              </Button>
            </motion.div>
          </div>
        </section>
      </main>
      <Footer />
    </>
  );
};

export default Nostalgia;
