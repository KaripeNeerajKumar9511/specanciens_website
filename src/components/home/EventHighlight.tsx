import { motion } from "framer-motion";
import { Link } from "react-router-dom";
import { Calendar, MapPin, ArrowRight, Sparkles } from "lucide-react";
import { Button } from "@/components/ui/button";

const EventHighlight = () => {
  return (
    <section className="section-padding bg-card">
      <div className="container-custom">
        <div className="relative rounded-3xl overflow-hidden">
          {/* Background */}
          <div className="absolute inset-0 bg-gradient-to-br from-secondary via-secondary/80 to-navy" />
          <div className="absolute inset-0 bg-[radial-gradient(ellipse_at_top_right,_hsl(var(--accent)/0.3),transparent_60%)]" />
          
          {/* Decorative Elements */}
          <motion.div
            animate={{ rotate: 360 }}
            transition={{ duration: 20, repeat: Infinity, ease: "linear" }}
            className="absolute -top-20 -right-20 w-64 h-64 border border-accent/30 rounded-full"
          />
          <motion.div
            animate={{ rotate: -360 }}
            transition={{ duration: 25, repeat: Infinity, ease: "linear" }}
            className="absolute -bottom-10 -left-10 w-48 h-48 border border-foreground/10 rounded-full"
          />

          <div className="relative z-10 p-8 md:p-12 lg:p-16">
            <div className="grid lg:grid-cols-2 gap-10 items-center">
              {/* Content */}
              <div className="text-center lg:text-left">
                <motion.div
                  initial={{ opacity: 0, y: 20 }}
                  whileInView={{ opacity: 1, y: 0 }}
                  viewport={{ once: true }}
                  className="inline-flex items-center gap-2 px-4 py-2 rounded-full bg-accent/20 text-accent text-sm font-medium mb-6"
                >
                  <Sparkles className="w-4 h-4" />
                  Upcoming Event
                </motion.div>

                <motion.h2
                  initial={{ opacity: 0, y: 20 }}
                  whileInView={{ opacity: 1, y: 0 }}
                  viewport={{ once: true }}
                  transition={{ delay: 0.1 }}
                  className="text-4xl md:text-5xl lg:text-6xl font-serif font-bold text-secondary-foreground mb-6"
                >
                  NOSTALGIA<span className="text-accent">'25</span>
                </motion.h2>

                <motion.p
                  initial={{ opacity: 0, y: 20 }}
                  whileInView={{ opacity: 1, y: 0 }}
                  viewport={{ once: true }}
                  transition={{ delay: 0.2 }}
                  className="text-lg text-secondary-foreground/80 mb-8 max-w-lg mx-auto lg:mx-0"
                >
                  Join us for the grandest alumni reunion event of the year. Reconnect with old friends, 
                  celebrate memories, and create new ones together.
                </motion.p>

                <motion.div
                  initial={{ opacity: 0, y: 20 }}
                  whileInView={{ opacity: 1, y: 0 }}
                  viewport={{ once: true }}
                  transition={{ delay: 0.3 }}
                  className="flex flex-col sm:flex-row gap-4 justify-center lg:justify-start mb-8"
                >
                  <div className="flex items-center gap-2 text-secondary-foreground/80">
                    <Calendar className="w-5 h-5 text-accent" />
                    <span>March 15, 2025</span>
                  </div>
                  <div className="flex items-center gap-2 text-secondary-foreground/80">
                    <MapPin className="w-5 h-5 text-accent" />
                    <span>SPEC Campus</span>
                  </div>
                </motion.div>

                <motion.div
                  initial={{ opacity: 0, y: 20 }}
                  whileInView={{ opacity: 1, y: 0 }}
                  viewport={{ once: true }}
                  transition={{ delay: 0.4 }}
                >
                  <Button variant="gold" size="xl" asChild>
                    <Link to="/nostalgia">
                      Register Now
                      <ArrowRight className="w-5 h-5" />
                    </Link>
                  </Button>
                </motion.div>
              </div>

              {/* Visual */}
              <motion.div
                initial={{ opacity: 0, scale: 0.9 }}
                whileInView={{ opacity: 1, scale: 1 }}
                viewport={{ once: true }}
                transition={{ delay: 0.3, duration: 0.6 }}
                className="relative hidden lg:block"
              >
                <div className="aspect-square rounded-3xl bg-gradient-to-br from-accent/30 to-secondary/50 backdrop-blur-xl border border-foreground/10 flex items-center justify-center">
                  <div className="text-center">
                    <p className="text-8xl font-serif font-bold text-accent mb-2">25</p>
                    <p className="text-2xl text-secondary-foreground/80 font-medium">Years of Excellence</p>
                  </div>
                </div>
                
                {/* Floating Badge */}
                <motion.div
                  animate={{ y: [0, -10, 0] }}
                  transition={{ duration: 3, repeat: Infinity, ease: "easeInOut" }}
                  className="absolute -top-4 -right-4 px-6 py-3 rounded-2xl bg-accent text-accent-foreground font-bold shadow-gold"
                >
                  Don't Miss It!
                </motion.div>
              </motion.div>
            </div>
          </div>
        </div>
      </div>
    </section>
  );
};

export default EventHighlight;
