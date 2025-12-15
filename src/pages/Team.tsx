import { useState, useEffect } from "react";
import { motion, AnimatePresence } from "framer-motion";
import { Helmet } from "react-helmet-async";
import Navbar from "@/components/layout/Navbar";
import Footer from "@/components/layout/Footer";
import SectionHeading from "@/components/shared/SectionHeading";
import TeamCard from "@/components/shared/TeamCard";
import Team1 from "../images/exebody/team-1.jpg";
import Team2 from "../images/exebody/team-2.jpg";
import Team3 from "../images/exebody/team-3.jpg";
import Team4 from "../images/exebody/team-4.jpg";
import Team5 from "../images/exebody/team-5.jpg";
import Team6 from "../images/exebody/team-6.jpg";
import Team9 from "../images/exebody/team-9.jpg";
import Team10 from "../images/teamsimgs/SA_Logo.png";
import TeamImg1 from "../images/teamsimgs/1.jpg";
import TeamImg2 from "../images/teamsimgs/2.jpg";
import TeamImg3 from "../images/teamsimgs/3.jpg";
import TeamImg4 from "../images/teamsimgs/4.jpg";
import TeamImg5 from "../images/teamsimgs/5.jpg";
import TeamImg6 from "../images/teamsimgs/SA_Logo.png";
import Team7 from "../images/exebody/team-7.jpg";
import Team8 from "../images/exebody/team-8.jpg";
// ────────────────────── Executive Body (Passport Size Images) ──────────────────────
const executiveBody = [
  { 
    name: "Shireesh Rammurthy", 
    role: "PRESIDENT",
    email: "",
    instagram: "https://www.instagram.com/shireeshrammurthy/",
    linkedin: "https://www.linkedin.com/in/shireeshrammurthy",
    image: Team1
  },
  { 
    name: "Syed Imran", 
    role: "VICE PRESIDENT",
    email: "",
    instagram: "https://www.instagram.com/syed.imran__/",
    linkedin: "https://www.linkedin.com/in/syed-imran-3398b610b",
    image: Team2
  },
  { 
    name: "Thakur Akshay Singh", 
    role: "GENERAL SECRETARY",
    email: "",
    instagram: "https://www.instagram.com/thakur1810/",
    linkedin: "https://www.linkedin.com/in/thakur-akshay-singh",
    image: Team3
  },
  { 
    name: "Sahithi Vaddalapu", 
    role: "JOINT SECRETARY",
    email: "",
    instagram: "https://www.instagram.com/sahithivaddalapu/",
    linkedin: "https://www.linkedin.com/in/sahithi-vaddalapu-247a60237",
    image: Team4
  },
  { 
    name: "Yash Mittal", 
    role: "TREASURER",
    email: "",
    instagram: "https://www.instagram.com/yash_mittal_21/",
    linkedin: "https://www.linkedin.com/in/yash-mittal-73b631237",
    image: Team5
  },

  // 5 more
  { 
    name: "Farheen Nisha", 
    role: "JOINT TREASURER",
    email: "",
    instagram: "https://www.instagram.com/i.farheen.nisha",
    linkedin: "https://www.linkedin.com/in/farheennisha",
    image: Team6
  },
  { 
    name: "Dhananjay N", 
    role: "EXECUTIVE MEMBER",
    email: "",
    instagram: "https://www.instagram.com/dhananjay_nallam/",
    linkedin: "https://in.linkedin.com/in/dhananjay-nallam-092292254",
    image: Team7
  },
  { 
    name: "Akshitha T", 
    role: "EXECUTIVE MEMBER",
    email: "",
    instagram: "https://www.instagram.com/t.akshi__tha?igsh=aGpkcmZwcjl6eTN3",
    linkedin: "https://www.linkedin.com/in/thirumani-akshitha/",
    image: Team8
  },
  { 
    name: "Maniteja O", 
    role: "ADVISER",
    email: "",
    instagram: "https://www.instagram.com/s.y.m.o.n?igsh=aWNoc2JxOTZydnQ2",
    linkedin: "https://www.linkedin.com/in/sai-mani-teja-oruganti",
    image: Team9
  },

  // ⭐ Leave last one empty as per your instruction
  { 
    name: "",
    role: "",
    email: "",
    instagram: "",
    linkedin: "",
    image: Team10
  }
];


// ────────────────────── Operations Team Gallery (Square Images) ──────────────────────
const operationsGallery = [
  { src: TeamImg1, alt: "Team 1" },
  { src: TeamImg6, alt: "team 6" },
  { src: TeamImg2, alt: "Team 2" },
  { src: TeamImg3, alt: "Team 3" },
  { src: TeamImg4, alt: "Team 4" },
  { src: TeamImg5, alt: "Team 5" },
];

// ─────────────────────────── Component ───────────────────────────
const Team = () => {
  const [selectedImage, setSelectedImage] = useState<string | null>(null);

  // Close popup using ESC key
  useEffect(() => {
    const handler = (e: KeyboardEvent) => e.key === "Escape" && setSelectedImage(null);
    window.addEventListener("keydown", handler);
    return () => window.removeEventListener("keydown", handler);
  }, []);

  return (
    <>
      <Helmet>
        <title>Our Team | SPECANCIENS</title>
        <meta name="description" content="Meet the dedicated Executive Body and Operations Team leading SPECANCIENS." />
      </Helmet>

      <Navbar />

      <main className="pt-20">

        {/* ────────────────────────────── HERO ────────────────────────────── */}
        <section className="section-padding relative overflow-hidden">
          <div className="absolute inset-0 gradient-hero" />
          <div className="absolute inset-0 bg-[radial-gradient(ellipse_at_top_left,_hsl(var(--accent)/0.15),transparent_60%)]" />

          <div className="container-custom relative z-10 text-center">

            <motion.span
              initial={{ opacity: 0, y: 20 }}
              animate={{ opacity: 1, y: 0 }}
              className="inline-block px-4 py-1.5 rounded-full bg-accent/20 text-accent text-sm font-medium mb-6"
            >
              Meet the Team
            </motion.span>

            <motion.h1
              initial={{ opacity: 0, y: 20 }}
              animate={{ opacity: 1, y: 0 }}
              transition={{ delay: 0.1 }}
              className="text-4xl md:text-5xl lg:text-6xl font-serif font-bold text-foreground mb-6"
            >
              Our <span className="text-gradient-gold">Leadership</span>
            </motion.h1>

            <motion.p
              initial={{ opacity: 0, y: 20 }}
              animate={{ opacity: 1, y: 0 }}
              transition={{ delay: 0.2 }}
              className="text-lg md:text-xl text-muted-foreground max-w-2xl mx-auto"
            >
              The passionate individuals driving SPECANCIENS forward with dedication and vision.
            </motion.p>

          </div>
        </section>

        {/* ─────────────────────── Executive Body ─────────────────────── */}
        <section className="section-padding bg-background">
          <div className="container-custom">
            <SectionHeading badge="Leadership" title="Executive Body" subtitle="The core team governing and guiding SPECANCIENS" />

            {/* ✔ EXACT GRID YOU ASKED: 5 PER ROW */}
            <div className="grid grid-cols-2 md:grid-cols-3 lg:grid-cols-5 gap-6 lg:gap-8">
              {executiveBody.map((member, index) => (
                <TeamCard key={index} {...member} index={index} />
              ))}
            </div>
          </div>
        </section>

        {/* ───────────────────── Operations Team Gallery ───────────────────── */}
        <section className="section-padding bg-card">
          <div className="container-custom">
            <SectionHeading
              badge="Behind the Scenes"
              title="Operations Team"
              subtitle="The dedicated group driving SPECANCIENS forward—supporting logistics, events & digital innovation."
            />

            <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
              {operationsGallery.map((img, index) => (
                <motion.div
                  key={index}
                  initial={{ opacity: 0, y: 30 }}
                  whileInView={{ opacity: 1, y: 0 }}
                  whileHover={{ scale: 1.03 }}
                  viewport={{ once: true }}
                  className="rounded-xl overflow-hidden shadow-lg cursor-pointer"
                  onClick={() => setSelectedImage(img.src)}
                >
                  <img src={img.src} alt={img.alt} className="w-full h-64 object-cover" />
                </motion.div>
              ))}
            </div>
          </div>
        </section>

        {/* ─────────────────────── Lightbox Popup ─────────────────────── */}
        <AnimatePresence>
          {selectedImage && (
            <motion.div
              className="fixed inset-0 bg-black/70 backdrop-blur-md flex items-center justify-center z-[999]"
              initial={{ opacity: 0 }}
              animate={{ opacity: 1 }}
              exit={{ opacity: 0 }}
              onClick={() => setSelectedImage(null)}
            >
              <motion.img
                key={selectedImage}
                src={selectedImage}
                className="max-w-[90%] max-h-[90%] rounded-xl shadow-2xl"
                initial={{ scale: 0.6, opacity: 0 }}
                animate={{ scale: 1, opacity: 1 }}
                exit={{ scale: 0.6, opacity: 0 }}
              />
            </motion.div>
          )}
        </AnimatePresence>
      </main>

      <Footer />
    </>
  );
};

export default Team;
