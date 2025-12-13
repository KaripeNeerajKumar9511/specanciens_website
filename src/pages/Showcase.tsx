import { motion } from "framer-motion";
import { Helmet } from "react-helmet-async";
import { Link } from "react-router-dom";
import { Folder, Newspaper, Podcast, ExternalLink, Calendar, User } from "lucide-react";
import { Button } from "@/components/ui/button";
import Navbar from "@/components/layout/Navbar";
import Footer from "@/components/layout/Footer";
import SectionHeading from "@/components/shared/SectionHeading";

const projects = [
  {
    title: "DITAC (Digital Academy)",
    author: "SA-Projects24",
    description: "Transforming education through personalized, immersive learning experiences.",
    tags: ["E-books", "Learning", "Education"],
  },
  {
    title: "Parichay",
    author: "SA-Projects25",
    description: "Parichay is SPECANCIENS’ ERP, streamlining internal operations in one platform.",
    tags: ["ERP", "Management", "Software"],
  },
  {
    title: "Sangam",
    author: "SA-Projects25",
    description: "Sangam is a platform dedicated to guiding students by providing a clear career roadmap and personalized support for their future.",
    tags: ["Career", "Guidance", "Support"],
  },
];

const Showcase = () => {
  return (
    <>
      <Helmet>
        <title>Showcase | SPECANCIENS</title>
        <meta 
          name="description" 
          content="Explore projects, newsletters, and podcasts from the SPECANCIENS alumni community."
        />
      </Helmet>

      <Navbar />
      <main className="pt-20">
        
        {/* Hero */}
        <section className="section-padding relative overflow-hidden">
          <div className="absolute inset-0 gradient-hero" />
          <div className="absolute inset-0 bg-[radial-gradient(ellipse_at_bottom_right,_hsl(var(--secondary)/0.2),transparent_60%)]" />
          
          <div className="container-custom relative z-10 text-center">
            <motion.span
              initial={{ opacity: 0, y: 20 }}
              animate={{ opacity: 1, y: 0 }}
              className="inline-block px-4 py-1.5 rounded-full bg-accent/20 text-accent text-sm font-medium mb-6"
            >
              Our Work
            </motion.span>

            <motion.h1
              initial={{ opacity: 0, y: 20 }}
              animate={{ opacity: 1, y: 0 }}
              transition={{ delay: 0.1 }}
              className="text-4xl md:text-5xl lg:text-6xl font-serif font-bold text-foreground mb-6"
            >
              Community <span className="text-gradient-gold">Showcase</span>
            </motion.h1>

            <motion.p
              initial={{ opacity: 0, y: 20 }}
              animate={{ opacity: 1, y: 0 }}
              transition={{ delay: 0.2 }}
              className="text-lg md:text-xl text-muted-foreground max-w-2xl mx-auto"
            >
              Discover the amazing work, stories, and content created by our talented community.
            </motion.p>
          </div>
        </section>

        {/* Projects Section */}
        <section className="section-padding bg-background">
          <div className="container-custom">
            <SectionHeading
              badge="Innovation"
              title="Featured Projects"
              subtitle="Innovative solutions built by our students and alumni"
            />

            <div className="grid md:grid-cols-3 gap-6">
              {projects.map((project, index) => (
                <motion.div
                  key={project.title}
                  initial={{ opacity: 0, y: 30 }}
                  whileInView={{ opacity: 1, y: 0 }}
                  viewport={{ once: true }}
                  transition={{ delay: index * 0.1 }}
                  whileHover={{ y: -8 }}
                  className="group p-6 rounded-2xl bg-card border border-border shadow-card card-hover"
                >
                  <div className="w-14 h-14 rounded-xl bg-gradient-to-br from-secondary to-royal flex items-center justify-center mb-6">
                    <Folder className="w-7 h-7 text-secondary-foreground" />
                  </div>
                  <h3 className="text-lg font-serif font-bold text-foreground mb-2">{project.title}</h3>
                  <p className="text-sm text-accent mb-3 flex items-center gap-2">
                    <User className="w-3 h-3" />
                    {project.author}
                  </p>
                  <p className="text-muted-foreground text-sm mb-4">{project.description}</p>
                  <div className="flex flex-wrap gap-2">
                    {project.tags.map((tag) => (
                      <span key={tag} className="px-2 py-1 rounded-md bg-muted text-muted-foreground text-xs">
                        {tag}
                      </span>
                    ))}
                  </div>
                </motion.div>
              ))}
            </div>
          </div>
        </section>

        {/* OUR SHOWCASE (NEW SECTION) */}
<section className="section-padding bg-card">
  <div className="container-custom text-center">
    <SectionHeading
      badge="Our Showcase"
      title="Explore More"
      subtitle="Dive deeper into community creativity and content"
    />

    <div className="grid md:grid-cols-3 gap-8 mt-10">

      {/* Projects Card */}
      <motion.div
        initial={{ opacity: 0, y: 30 }}
        whileInView={{ opacity: 1, y: 0 }}
        viewport={{ once: true }}
        whileHover={{ y: -8 }}
        className="group p-8 rounded-2xl bg-background border border-border shadow-card transition-all"
      >
        <Folder className="w-10 h-10 text-accent mb-4 mx-auto" />
        <h3 className="text-2xl font-serif font-bold text-foreground mb-3">Projects</h3>
        <p className="text-muted-foreground mb-5">
          Discover fresh projects and dive into creative alumni work.
        </p>
        <Button asChild variant="ghost">
          <a href="/projectportal/index1.php" target="_blank" rel="noopener noreferrer">
            Explore
          </a>
        </Button>
      </motion.div>

      {/* Newsletters Card */}
      <motion.div
        initial={{ opacity: 0, y: 30 }}
        whileInView={{ opacity: 1, y: 0 }}
        viewport={{ once: true }}
        whileHover={{ y: -8 }}
        className="group p-8 rounded-2xl bg-background border border-border shadow-card transition-all"
      >
        <Newspaper className="w-10 h-10 text-accent mb-4 mx-auto" />
        <h3 className="text-2xl font-serif font-bold text-foreground mb-3">Newsletters</h3>
        <p className="text-muted-foreground mb-5">
          Catch the latest newsletters filled with exciting updates.
        </p>
        <Button asChild variant="ghost">
          <a href="/SA_newsletter_Portal/index.php" target="_blank" rel="noopener noreferrer">
            Explore
          </a>
        </Button>
      </motion.div>

      {/* Podcasts Card */}
      <motion.div
        initial={{ opacity: 0, y: 30 }}
        whileInView={{ opacity: 1, y: 0 }}
        viewport={{ once: true }}
        whileHover={{ y: -8 }}
        className="group p-8 rounded-2xl bg-background border border-border shadow-card transition-all"
      >
        <Podcast className="w-10 h-10 text-accent mb-4 mx-auto" />
        <h3 className="text-2xl font-serif font-bold text-foreground mb-3">Podcasts</h3>
        <p className="text-muted-foreground mb-5">
          Tune in to our new podcasts for inspiring conversations.
        </p>
        <Button asChild variant="ghost">
          <a href="https://www.youtube.com/@SPECANCIENS/podcasts" target="_blank" rel="noopener noreferrer">
            YouTube
          </a>
        </Button>
      </motion.div>

    </div>
  </div>
</section>


      </main>
      <Footer />
    </>
  );
};

export default Showcase;
