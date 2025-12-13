import { Link } from "react-router-dom";
import { motion } from "framer-motion";
import { 
  Mail, 
  Phone, 
  MapPin, 
  Facebook, 
  Twitter, 
  Linkedin, 
  Instagram,
  Youtube,
  ArrowUpRight
} from "lucide-react";
import SA_Logo from "../../images/teamsimgs/SA_Logo.png";
const footerLinks = {
  quickLinks: [
    { name: "Home", path: "/" },
    { name: "About Us", path: "/about" },
    { name: "Programs", path: "/programs" },
    { name: "Showcase", path: "/showcase" },
  ],
  resources: [
    { name: "Executive Team", path: "/team" },
    // { name: "NOSTALGIA'25", path: "/nostalgia" },
    { name: "FAQ", path: "/faq" },
    { name: "Contact", path: "/contact" },
  ],
};

const socialLinks = [
  { icon: Facebook, href: "https://www.facebook.com/specanciens/", target: "_blank", rel: "noopener noreferrer", label: "Facebook" },
  // { icon: Twitter, href: "#", label: "Twitter" },
  { icon: Linkedin, href: "https://in.linkedin.com/in/specanciens", target: "_blank", rel: "noopener noreferrer", label: "LinkedIn" },
  { icon: Instagram, href: "https://www.instagram.com/specanciens/", target: "_blank", rel: "noopener noreferrer", label: "Instagram" },
  { icon: Youtube, href: "https://www.youtube.com/channel/UC9UAHqxl6zzw5BGH3sobyTg", target: "_blank", rel: "noopener noreferrer", label: "YouTube" },
];

const Footer = () => {
  return (
    <footer className="bg-card border-t border-border">
      {/* Main Footer */}
      <div className="container-custom py-16">
        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-12">
          {/* Brand */}
          <div className="lg:col-span-1">
            <Link to="/" className="flex items-center gap-3 mb-6">
              <div className="w-12 h-12 rounded-xl bg-accent flex items-center justify-center shadow-gold">
                <img src={SA_Logo} alt="Logo" className="w-full h-full object-contain" />
              </div>
              <div> 
                <span className="text-xl font-serif font-bold text-foreground">
                  SPEC<span className="text-accent">ANCIENS</span>
                </span>
                <p className="text-xs text-muted-foreground -mt-1">Alumni Association</p>
              </div>
            </Link>
            <p className="text-muted-foreground text-sm leading-relaxed mb-6">
              Building lifelong connections between alumni, students, and St. Peter's Engineering College.
            </p>
            <div className="flex gap-3">
              {socialLinks.map((social) => (
                <motion.a
                  key={social.label}
                  href={social.href}
                  whileHover={{ scale: 1.1, y: -2 }}
                  whileTap={{ scale: 0.95 }}
                  className="w-10 h-10 rounded-lg bg-muted flex items-center justify-center text-muted-foreground hover:bg-secondary hover:text-secondary-foreground transition-colors"
                  aria-label={social.label}
                >
                  <social.icon className="w-5 h-5" />
                </motion.a>
              ))}
            </div>
          </div>

          {/* Quick Links */}
          <div>
            <h4 className="font-serif font-bold text-foreground mb-6">Quick Links</h4>
            <ul className="space-y-3">
              {footerLinks.quickLinks.map((link) => (
                <li key={link.path}>
                  <Link
                    to={link.path}
                    className="text-muted-foreground hover:text-accent transition-colors inline-flex items-center gap-1 group"
                  >
                    {link.name}
                    <ArrowUpRight className="w-3 h-3 opacity-0 group-hover:opacity-100 transition-opacity" />
                  </Link>
                </li>
              ))}
            </ul>
          </div>

          {/* Resources */}
          <div>
            <h4 className="font-serif font-bold text-foreground mb-6">Resources</h4>
            <ul className="space-y-3">
              {footerLinks.resources.map((link) => (
                <li key={link.path}>
                  <Link
                    to={link.path}
                    className="text-muted-foreground hover:text-accent transition-colors inline-flex items-center gap-1 group"
                  >
                    {link.name}
                    <ArrowUpRight className="w-3 h-3 opacity-0 group-hover:opacity-100 transition-opacity" />
                  </Link>
                </li>
              ))}
            </ul>
          </div>

          {/* Contact */}
          <div>
            <h4 className="font-serif font-bold text-foreground mb-6">Contact Us</h4>
            <ul className="space-y-4">
              <li className="flex items-start gap-3 text-muted-foreground">
                <MapPin className="w-5 h-5 text-accent mt-0.5 shrink-0" />
                <span className="text-sm">St. Peter's Engineering College, Hyderabad, Telangana, India</span>
              </li>
              <li className="flex items-center gap-3 text-muted-foreground">
                <Mail className="w-5 h-5 text-accent shrink-0" />
                <a href="mailto:specanciens@stpetershyd.com" className="text-sm hover:text-accent transition-colors">
                specanciens@stpetershyd.com
                </a>
              </li>
              <li className="flex items-center gap-3 text-muted-foreground">
                <Phone className="w-5 h-5 text-accent shrink-0" />
                <a href="tel:+918977059315" className="text-sm hover:text-accent transition-colors">
                  +91 8977059315
                </a>
              </li>
            </ul>
          </div>
        </div>
      </div>

      {/* Bottom Bar */}
      <div className="border-t border-border">
        <div className="container-custom py-6">
          <div className="flex flex-col md:flex-row items-center justify-between gap-4">
            <p className="text-sm text-muted-foreground text-center md:text-left">
              © {new Date().getFullYear()} SPECANCIENS. All rights reserved.
            </p>
            <p className="text-sm text-muted-foreground text-center md:text-right">
              Designed by <span className="text-accent font-medium">SA Projects</span>. An L&D Initiative.
            </p>
          </div>
        </div>
      </div>
    </footer>
  );
};

export default Footer;
