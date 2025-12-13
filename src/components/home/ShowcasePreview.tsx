import { motion } from "framer-motion";
import { Link } from "react-router-dom";
import { Folder, Newspaper, Podcast, ArrowRight } from "lucide-react";
import { Button } from "@/components/ui/button";
import SectionHeading from "@/components/shared/SectionHeading";

const showcaseItems = [
  {
    icon: Folder,
    title: "Projects",
    description: "Explore innovative projects by our talented alumni and SA members across various domains.",
    link: "/showcase",
    color: "from-secondary to-royal",
  },
  {
    icon: Newspaper,
    title: "Newsletters",
    description: "Stay updated with our monthly newsletters featuring achievements, events, and community news.",
    link: "/showcase",
    color: "from-accent to-gold-light",
  },
  {
    icon: Podcast,
    title: "Podcasts",
    description: "Listen to inspiring conversations with successful alumni sharing their career journeys.",
    link: "/showcase",
    color: "from-royal to-secondary",
  },
];

const ShowcasePreview = () => {
  return (
    <section className="section-padding bg-background">
      <div className="container-custom">
        <SectionHeading
          badge="Featured"
          title="Our Showcase"
          subtitle="Discover the amazing work and content created by our community"
        />

        <div className="grid md:grid-cols-3 gap-6 lg:gap-8">
          {showcaseItems.map((item, index) => (
            <motion.div
              key={item.title}
              initial={{ opacity: 0, y: 30 }}
              whileInView={{ opacity: 1, y: 0 }}
              viewport={{ once: true }}
              transition={{ delay: index * 0.1, duration: 0.5 }}
              whileHover={{ y: -8 }}
              className="group relative rounded-2xl overflow-hidden bg-card border border-border shadow-card card-hover"
            >
              {/* Gradient Header */}
              <div className={`h-32 bg-gradient-to-br ${item.color} flex items-center justify-center`}>
                <div className="w-16 h-16 rounded-2xl bg-foreground/10 backdrop-blur-sm flex items-center justify-center">
                  <item.icon className="w-8 h-8 text-foreground" />
                </div>
              </div>

              {/* Content */}
              <div className="p-6">
                <h3 className="text-xl font-serif font-bold text-foreground mb-3">{item.title}</h3>
                <p className="text-muted-foreground mb-6">{item.description}</p>
                <Link 
                  to={item.link}
                  className="inline-flex items-center gap-2 text-secondary font-medium hover:text-accent transition-colors group/link"
                >
                  View All
                  <ArrowRight className="w-4 h-4 group-hover/link:translate-x-1 transition-transform" />
                </Link>
              </div>

              {/* Bottom Accent */}
              <div className={`absolute bottom-0 left-0 right-0 h-1 bg-gradient-to-r ${item.color} transform scale-x-0 group-hover:scale-x-100 transition-transform duration-500 origin-left`} />
            </motion.div>
          ))}
        </div>

        <motion.div
          initial={{ opacity: 0, y: 20 }}
          whileInView={{ opacity: 1, y: 0 }}
          viewport={{ once: true }}
          className="text-center mt-12"
        >
          <Button variant="outline" size="lg" asChild>
            <Link to="/showcase">
              Explore All
              <ArrowRight className="w-4 h-4" />
            </Link>
          </Button>
        </motion.div>
      </div>
    </section>
  );
};

export default ShowcasePreview;
