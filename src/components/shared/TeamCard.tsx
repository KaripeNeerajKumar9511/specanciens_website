import { motion } from "framer-motion";
import { Linkedin, Mail, Instagram, FacebookIcon } from "lucide-react";

interface TeamCardProps {
  name: string;
  role: string;
  image?: string;
  linkedin?: string;
  email?: string;
  instagram?: string;
  facebook?: string;
  index?: number;
}

const TeamCard = ({
  name,
  role,
  image,
  linkedin,
  email,
  instagram,
  facebook,
  index = 0,
}: TeamCardProps) => {
  return (
    <motion.div
      initial={{ opacity: 0, y: 30 }}
      whileInView={{ opacity: 1, y: 0 }}
      viewport={{ once: true }}
      transition={{ delay: index * 0.1, duration: 0.5 }}
      whileHover={{ y: -8 }}
      className="group relative rounded-2xl overflow-hidden bg-card border border-border shadow-card card-hover"
    >
      {/* Image */}
      <div className="aspect-[3/4] overflow-hidden">
        <div className="w-full h-full bg-gradient-to-br from-secondary/30 to-accent/20 flex items-center justify-center">
          {image ? (
            <img
              src={image}
              alt={name}
              className="w-full h-full object-cover group-hover:scale-110 transition-transform duration-500"
            />
          ) : (
            <div className="w-24 h-24 rounded-full bg-secondary/30 flex items-center justify-center">
              <span className="text-4xl font-serif font-bold text-secondary">
                {name.charAt(0)}
              </span>
            </div>
          )}
        </div>
      </div>

      {/* Content */}
      <div className="p-6 text-center">
        <h3 className="text-lg font-serif font-bold text-foreground mb-1">
          {name}
        </h3>
        <p className="text-accent font-medium text-sm mb-4">{role}</p>

        {/* Social Links */}
        <div className="flex justify-center gap-3">
          {linkedin && (
            <motion.a
              href={linkedin}
              whileHover={{ scale: 1.1 }}
              whileTap={{ scale: 0.95 }}
              className="w-9 h-9 rounded-lg bg-muted flex items-center justify-center text-muted-foreground hover:bg-secondary hover:text-secondary-foreground transition-colors"
              target="_blank"
              rel="noopener noreferrer"
            >
              <Linkedin className="w-4 h-4" />
            </motion.a>
          )}

          {instagram && (
            <motion.a
              href={instagram}
              whileHover={{ scale: 1.1 }}
              whileTap={{ scale: 0.95 }}
              className="w-9 h-9 rounded-lg bg-muted flex items-center justify-center text-muted-foreground hover:bg-secondary hover:text-secondary-foreground transition-colors"
              target="_blank"
            >
              <Instagram className="w-4 h-4" />
            </motion.a>
          )}

{facebook && (
  <motion.a
    href={facebook}
    whileHover={{ scale: 1.1 }}
    whileTap={{ scale: 0.95 }}
    className="w-9 h-9 rounded-lg bg-muted flex items-center justify-center text-muted-foreground hover:bg-secondary hover:text-secondary-foreground transition-colors"
    target="_blank"
  >
    <FacebookIcon className="w-4 h-4" />
  </motion.a>
)}


          {email && (
            <motion.a
              href={`mailto:${email}`}
              whileHover={{ scale: 1.1 }}
              whileTap={{ scale: 0.95 }}
              className="w-9 h-9 rounded-lg bg-muted flex items-center justify-center text-muted-foreground hover:bg-secondary hover:text-secondary-foreground transition-colors"
            >
              <Mail className="w-4 h-4" />
            </motion.a>
          )}
        </div>
      </div>

      {/* Accent Line */}
      <div className="absolute bottom-0 left-0 right-0 h-1 bg-gradient-to-r from-secondary to-accent transform scale-x-0 group-hover:scale-x-100 transition-transform duration-500 origin-left" />
    </motion.div>
  );
};

export default TeamCard;
