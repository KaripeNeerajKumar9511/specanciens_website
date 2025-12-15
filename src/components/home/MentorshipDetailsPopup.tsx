import { motion } from "framer-motion";
import { X } from "lucide-react";

const MentorshipDetailsPopup = ({ isOpen, onClose }) => {
  if (!isOpen) return null;

  return (
    <div className="fixed inset-0 bg-black/50 backdrop-blur-sm flex items-center justify-center z-50">
      <motion.div
        initial={{ opacity: 0, scale: 0.9 }}
        animate={{ opacity: 1, scale: 1 }}
        className="bg-background p-8 rounded-2xl shadow-xl max-w-lg w-full"
      >
        <div className="flex justify-between items-center mb-4">
          <h2 className="text-2xl font-bold text-accent">About Mentorship Program</h2>
          <button onClick={onClose}>
            <X className="w-6 h-6 text-muted-foreground" />
          </button>
        </div>

        <p className="text-muted-foreground leading-relaxed">
        Our Alumni Mentorship Program connects students with experienced SPECANCIENS alumni who guide and support them throughout their career journey.
        By joining this program, students receive:
        </p>

        <ul className="list-disc mt-4 ml-5 text-muted-foreground space-y-1">
          <li>1-on-1 mentorship sessions with alumni mentors (conducted on weekends through online meetings)</li>
          <li>Quarterly in-person mentorship meetups, exclusively organized for deeper interaction and networking</li>
          <li>Personalized feedback, guidance, and suggestions to help students improve their skills, career direction, and professional growth</li>
          <li>Support in career planning, interview preparation, skill development, and industry insights</li>
          <li>Become part of a community-driven initiative where alumni help shape the next generation of professionals.</li>
          
        </ul>
      </motion.div>
    </div>
  );
};

export default MentorshipDetailsPopup;
