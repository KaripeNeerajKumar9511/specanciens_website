import { motion } from "framer-motion";
import { Helmet } from "react-helmet-async";
import { Target, Eye, Heart, Compass } from "lucide-react";
import Navbar from "@/components/layout/Navbar";
import Footer from "@/components/layout/Footer";
import SectionHeading from "@/components/shared/SectionHeading";
import FeatureCard from "@/components/shared/FeatureCard";

const values = [
  {
    icon: Target,
    title: "Mission",
    description: "To empower students and alumni through collaboration, mentorship, and innovation for a brighter, purpose-driven future.",
  },
  {
    icon: Eye,
    title: "Vision",
    description: "To create a thriving, global alumni network that actively supports academic excellence, leadership, and social responsibility.",
  },
  {
    icon: Heart,
    title: "Core Values",
    description: "Integrity, collaboration, excellence, and community spirit form the foundation of everything we do at SPECANCIENS.",
  },
  {
    icon: Compass,
    title: "Objectives",
    description: "Bridge the gap between academia and industry, facilitate mentorship programs, and create networking opportunities for career advancement.",
  },
];

const About = () => {
  return (
    <>
      <Helmet>
        <title>About Us | SPECANCIENS Alumni Association</title>
        <meta 
          name="description" 
          content="Learn about SPECANCIENS, the official alumni association of St. Peter's Engineering College, our mission, vision, and values."
        />
      </Helmet>

      <Navbar />
      <main className="pt-20">
        {/* Hero Section */}
        <section className="section-padding relative overflow-hidden">
          <div className="absolute inset-0 gradient-hero" />
          <div className="absolute inset-0 bg-[radial-gradient(ellipse_at_center,_hsl(var(--secondary)/0.2),transparent_60%)]" />
          
          <div className="container-custom relative z-10">
            <div className="max-w-4xl mx-auto text-center">
              <motion.span
                initial={{ opacity: 0, y: 20 }}
                animate={{ opacity: 1, y: 0 }}
                className="inline-block px-4 py-1.5 rounded-full bg-accent/20 text-accent text-sm font-medium mb-6"
              >
                About SPECANCIENS
              </motion.span>

              <motion.h1
                initial={{ opacity: 0, y: 20 }}
                animate={{ opacity: 1, y: 0 }}
                transition={{ delay: 0.1 }}
                className="text-4xl md:text-5xl lg:text-6xl font-serif font-bold text-foreground mb-6"
              >
                Building <span className="text-gradient-gold">Lifelong Connections</span>
              </motion.h1>

              <motion.p
                initial={{ opacity: 0, y: 20 }}
                animate={{ opacity: 1, y: 0 }}
                transition={{ delay: 0.2 }}
                className="text-lg md:text-xl text-muted-foreground leading-relaxed"
              >
                SPECANCIENS, registered under the Societies Registration Act, 1860, is the heartbeat of the alumni community at St. Peter’s Engineering College. We serve as a bridge between past graduates and current students, fostering mentorship, knowledge exchange, and career development.
              </motion.p>
            </div>
          </div>
        </section>

        {/* Values Section */}
        <section className="section-padding bg-background">
          <div className="container-custom">
            <SectionHeading
              badge="Our Foundation"
              title="Mission, Vision & Values"
              subtitle="Guided by purpose, driven by passion"
            />

            <div className="grid sm:grid-cols-2 lg:grid-cols-4 gap-6">
              {values.map((value, index) => (
                <FeatureCard key={value.title} {...value} index={index} />
              ))}
            </div>
          </div>
        </section>

        {/* Story Section */}
        <section className="section-padding bg-card">
          <div className="container-custom">
            <div className="grid lg:grid-cols-2 gap-12 lg:gap-20 items-center">
              <motion.div
                initial={{ opacity: 0, x: -30 }}
                whileInView={{ opacity: 1, x: 0 }}
                viewport={{ once: true }}
                className="relative"
              >
                <div className="aspect-square rounded-3xl bg-gradient-to-br from-secondary to-accent/30 flex items-center justify-center">
                  <div className="text-center">
                    <p className="text-7xl md:text-8xl font-serif font-bold text-accent">10+</p>
                    <p className="text-xl text-foreground/80 font-medium mt-2">Years of Legacy</p>
                  </div>
                </div>
                
                <motion.div
                  animate={{ y: [0, -10, 0] }}
                  transition={{ duration: 4, repeat: Infinity }}
                  className="absolute -top-6 -right-6 px-6 py-4 rounded-2xl bg-accent text-accent-foreground font-bold shadow-gold"
                >
                  Since 2014
                </motion.div>
              </motion.div>

              <motion.div
                initial={{ opacity: 0, x: 30 }}
                whileInView={{ opacity: 1, x: 0 }}
                viewport={{ once: true }}
              >
                <span className="inline-block px-4 py-1.5 rounded-full bg-secondary/20 text-secondary text-sm font-medium mb-4">
                  Our Story
                </span>
                <h2 className="text-3xl md:text-4xl font-serif font-bold text-foreground mb-6">
                  A Journey of Excellence
                </h2>
                <div className="space-y-4 text-muted-foreground">
                  <p>
                    Founded with a vision to create lasting bonds between generations of engineers, 
                    SPECANCIENS has grown into a thriving community of over 5,000 alumni members 
                    spread across the globe.
                  </p>
                  <p>
                    From our humble beginnings to becoming one of the most active alumni associations 
                    in the region, we've consistently focused on what matters most – connecting people, 
                    sharing knowledge, and creating opportunities.
                  </p>
                  <p>
                    Today, we continue to expand our reach, launching new programs, hosting impactful 
                    events, and building bridges between academia and industry.
                  </p>
                </div>
              </motion.div>
            </div>
          </div>
        </section>
      </main>
      <Footer />
    </>
  );
};

export default About;
