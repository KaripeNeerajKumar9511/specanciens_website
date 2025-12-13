import { motion } from "framer-motion";
import { Link } from "react-router-dom";
import { ArrowRight } from "lucide-react";
import { Button } from "@/components/ui/button";
import SectionHeading from "@/components/shared/SectionHeading";
import TeamCard from "@/components/shared/TeamCard";
import Team1 from "../../images/exebody/team-1.jpg";
import Team2 from "../../images/exebody/team-2.jpg";
import Team3 from "../../images/exebody/team-3.jpg";
import Team4 from "../../images/exebody/team-4.jpg";

const teamMembers = [
  { 
    name: "Shireesh Rammurthy",
    role: "PRESIDENT",
    instagram: "https://www.instagram.com/shireeshrammurthy/",
    linkedin: "https://www.linkedin.com/in/shireeshrammurthy",
    image: Team1
  },
  { 
    name: "Syed Imran",
    role: "VICE PRESIDENT",
    instagram: "https://www.instagram.com/syed.imran__/",
    linkedin: "https://www.linkedin.com/in/syed-imran-3398b610b",
    image: Team2
  },
  { 
    name: "Thakur Akshay Singh",
    role: "GENERAL SECRETARY",
    instagram: "https://www.instagram.com/thakur1810/",
    linkedin: "https://www.linkedin.com/in/thakur-akshay-singh",
    image: Team3
  },
  { 
    name: "Sahithi Vaddalapu",
    role: "JOINT SECRETARY",
    instagram: "https://www.instagram.com/sahithivaddalapu/",
    linkedin: "https://www.linkedin.com/in/sahithi-vaddalapu-247a60237",
    image: Team4
  },
];



const TeamPreview = () => {
  return (
    <section className="section-padding bg-card">
      <div className="container-custom">
        <SectionHeading
          badge="Leadership"
          title="Executive Body"
          subtitle="Meet the dedicated team leading SPECANCIENS forward"
        />

        <div className="grid sm:grid-cols-2 lg:grid-cols-4 gap-6 lg:gap-8">
          {teamMembers.map((member, index) => (
            <TeamCard key={member.name} {...member} index={index} />
          ))}
        </div>

        <motion.div
          initial={{ opacity: 0, y: 20 }}
          whileInView={{ opacity: 1, y: 0 }}
          viewport={{ once: true }}
          className="text-center mt-12"
        >
          <Button variant="royal" size="lg" asChild>
            <Link to="/team">
              View Full Team
              <ArrowRight className="w-4 h-4" />
            </Link>
          </Button>
        </motion.div>
      </div>
    </section>
  );
};

export default TeamPreview;
