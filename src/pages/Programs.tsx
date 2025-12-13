import React from "react";
import { motion } from "framer-motion";
import { Helmet } from "react-helmet-async";
import {
  Mic,
  Wrench,
  Users,
  BookOpen,
  GraduationCap,
  Briefcase,
  Award,
  Lightbulb,
} from "lucide-react";

import Navbar from "@/components/layout/Navbar";
import Footer from "@/components/layout/Footer";
import {
  Dialog,
  DialogContent,
  DialogHeader,
  DialogTitle,
} from "@/components/ui/dialog";

// Alumni Talks
import AlumniTalk1 from "../images/programs/alumni_talks/img1.jpg";
import AlumniTalk2 from "../images/programs/alumni_talks/img2.jpg";

// Technical Workshops
import TechnicalWorkshop1 from "../images/programs/technical_workshop/img1.jpg";
import TechnicalWorkshop2 from "../images/programs/technical_workshop/img2.jpg";
import TechnicalWorkshop3 from "../images/programs/technical_workshop/IMG_4454.jpg";
import TechnicalWorkshop4 from "../images/programs/technical_workshop/IMG_20230617_122021.jpg";

// Networking Sessions
import NetworkingSession1 from "../images/programs/networking_sessions/img1.jpg";
import NetworkingSession2 from "../images/programs/networking_sessions/img2.jpg";
import NetworkingSession3 from "../images/programs/networking_sessions/IMG_3463.jpg";
import NetworkingSession4 from "../images/programs/networking_sessions/885ada1d-3ff1-4748-b22a-4dbd64394fb7.jpg";

// Mock Interviews
import MockInterview1 from "../images/programs/mock_interviews/img1.jpg";
import MockInterview2 from "../images/programs/mock_interviews/img2.jpg";

// Mentorship Program
import MentorshipProgram1 from "../images/programs/mentorship_program/img1.jpg";
import MentorshipProgram2 from "../images/programs/mentorship_program/img2.jpg";

// Industry Visits
import IndustryVisit1 from "../images/programs/industrial_visits/img1.jpg";
import IndustryVisit2 from "../images/programs/industrial_visits/img2.jpg";
import IndustryVisit3 from "../images/programs/industrial_visits/20220913_191700.jpg";

// Recognition Programs
import RecognitionProgram1 from "../images/programs/recognition_programs/img1.jpg";
import RecognitionProgram2 from "../images/programs/recognition_programs/img2.jpg";

// Innovation Hub
import InnovationHub1 from "../images/programs/innovation_hub/img1.jpg";
import InnovationHub2 from "../images/programs/innovation_hub/img2.jpg";

// =======================
// Program Data
// =======================
const programs = [
  {
    icon: Mic,
    title: "Alumni Talks",
    description:
      "Interactive sessions where successful alumni share their experiences and insights.",
    moreDetails:
      "Alumni Talks offer students valuable insights into real-world industry experiences directly from experienced alumni. These sessions help bridge the gap between academic learning and workplace expectations. Students gain clarity on career paths, required skills, industry trends, and professional challenges. Alumni also share guidance on interview preparation, resume building, and effective communication. Such interactions help students make informed career decisions with greater confidence. Overall, Alumni Talks foster mentorship, motivation, and readiness for corporate culture.",
    images: [AlumniTalk1, AlumniTalk2],
    highlights: ["Monthly sessions", "Industry experts", "Q&A sessions", "Career guidance"],
  },
  {
    icon: Wrench,
    title: "Technical Workshops",
    description: "Hands-on workshops conducted by industry experts.",
    moreDetails:
      "Workshops provide hands-on training in trending technologies, tools, and practical workflows. Sessions focus on project-based implementation so students learn by building real deliverables. Industry mentors guide participants step-by-step, sharing best practices and shortcuts. Hands-on labs and mini-projects reinforce concepts and improve problem-solving skills. Students gain practical experience that boosts employability and readiness for internships. Overall, workshops bridge theory and practice while fostering confidence and technical competence.",
    images: [TechnicalWorkshop1, TechnicalWorkshop2, TechnicalWorkshop3, TechnicalWorkshop4],
    highlights: ["Hands-on learning", "Latest technologies", "Certification", "Project-based"],
  },
  {
    icon: Users,
    title: "Networking Sessions",
    description: "Connect students with alumni for career opportunities.",
    moreDetails:
      "Networking Sessions create opportunities for students to connect directly with alumni working in top companies. These events encourage meaningful conversations about career growth, industry expectations, and professional journeys. Students gain access to valuable guidance on internships, placements, and skill development. Alumni often share insider tips, company insights, and real hiring experiences. Such interactions help students build long-term professional relationships and mentorships. Overall, Networking Sessions strengthen career readiness by expanding students’ industry connections.",
    images: [
      NetworkingSession1,
      NetworkingSession2,
      NetworkingSession3,
      NetworkingSession4,
    ],
    highlights: ["Industry mixers", "Speed networking", "Alumni meetups", "Career fairs"],
  },
  {
    icon: BookOpen,
    title: "Mock Interviews",
    description: "Practice interviews conducted by alumni and recruiters.",
    moreDetails:
      "Mock Interviews help students strengthen their communication, technical knowledge, and interview confidence. Experienced interviewers simulate real HR and technical rounds to provide an authentic experience. Students receive personalised feedback on body language, clarity, and problem-solving approaches. These sessions help identify strengths, weaknesses, and areas for improvement. They also provide insights into common interview questions and hiring expectations. Overall, Mock Interviews prepare students to perform confidently in actual placement interviews.",
    images: [MockInterview1, MockInterview2],
    highlights: ["One-on-one sessions", "Resume review", "Technical rounds", "HR preparation"],
  },
  {
    icon: GraduationCap,
    title: "Mentorship Program",
    description: "Long-term mentorship support from experienced alumni.",
    moreDetails:
      "The Mentorship Program connects students with mentors based on their goals, skills, and preferred domains. Mentors offer personalised guidance through regular interactions and structured learning support. Students gain clarity on career paths, industry expectations, and essential skill development. The program encourages consistent learning through tasks, feedback, and progress tracking. Mentors also assist with internships, project direction, and professional decision-making. Overall, the Mentorship Program provides long-term support that empowers students to grow confidently.",
    images: [MentorshipProgram1, MentorshipProgram2],
    highlights: ["Long-term guidance", "Personalized advice", "Goal setting", "Progress tracking"],
  },
  {
    icon: Briefcase,
    title: "Industry Visits",
    description: "Company tours for real workplace experience.",
    moreDetails:
      "Industry Visits give students first-hand exposure to how leading organizations function. They observe real workplace environments, workflows, and team structures in action. Students gain clarity on various job roles, responsibilities, and career pathways. These visits help bridge the gap between theoretical learning and practical application. Industry professionals often interact with students and share valuable insights. Overall, Industry Visits broaden understanding, build curiosity, and inspire career-ready learning.",
    images: [IndustryVisit1, IndustryVisit2, IndustryVisit3],
    highlights: ["Company tours", "Employee interaction", "Operations insight", "Networking"],
  },
  {
    icon: Award,
    title: "Recognition Programs",
    description: "Awards celebrating achievements of students & alumni.",
    moreDetails:
      "Recognition Programs are designed to acknowledge and celebrate excellence within the community. They highlight top performers, innovators, leaders, and impactful contributors. This initiative encourages healthy competition and drives individuals to push their limits. Recognised students and alumni gain visibility across events, newsletters, and social platforms. Overall, these programs inspire continuous improvement and build a culture of achievement.",
    images: [RecognitionProgram1, RecognitionProgram2],
    highlights: ["Annual awards", "Hall of fame", "Student recognition", "Achievements showcase"],
  },
  {
    icon: Lightbulb,
    title: "Innovation Hub",
    description: "Platform for startups, innovation & research.",
    moreDetails:
      "The Innovation Hub promotes collaboration between students and alumni to create impactful solutions. It serves as a space for brainstorming, experimenting, and developing innovative ideas. Teams work on startup concepts, technical projects, and real-world problem-solving. The hub also supports prototype building, funded research, and pitch-ready project development. Overall, it nurtures creativity, entrepreneurship, and future-ready skills.",
    images: [InnovationHub1, InnovationHub2],
    highlights: ["Startup incubation", "Research collaboration", "Project funding", "Expert guidance"],
  },
];

// =======================
// Component
// =======================
const Programs = () => {
  const [selectedProgram, setSelectedProgram] = React.useState(null);

  return (
    <>
      <Helmet>
        <title>Programs & Initiatives | SPECANCIENS</title>
        <meta
          name="description"
          content="SPECANCIENS programs including Alumni Talks, Workshops, Networking Sessions, Mock Interviews, and more."
        />
      </Helmet>

      <Navbar />

      <main className="pt-20">
        {/* HERO SECTION */}
        <section className="section-padding relative overflow-hidden">
  <div className="absolute inset-0 gradient-hero" />
  <div className="absolute inset-0 bg-[radial-gradient(ellipse_at_bottom_right,_hsl(var(--secondary)/0.2),transparent_60%)]" />

  <div className="container-custom relative z-10 text-center">
    <motion.span
      initial={{ opacity: 0, y: 20 }}
      animate={{ opacity: 1, y: 0 }}
      className="inline-block px-4 py-1.5 rounded-full bg-accent/20 text-accent text-xs sm:text-sm font-medium mb-4"
    >
      Our Programs
    </motion.span>


            <motion.h1
              initial={{ opacity: 0, y: 20 }}
              animate={{ opacity: 1, y: 0 }}
              className="text-4xl md:text-5xl lg:text-6xl font-serif font-bold text-foreground mb-4"
            >
              Programs & <span className="text-gradient-gold">Initiatives</span>
            </motion.h1>

            <motion.p
              initial={{ opacity: 0, y: 20 }}
              animate={{ opacity: 1, y: 0 }}
              className="text-lg md:text-xl text-muted-foreground max-w-2xl mx-auto"
            >
              Empowering students and alumni through knowledge sharing, skill
              development, and professional networking opportunities.
            </motion.p>
          </div>
        </section>

        {/* PROGRAMS GRID */}
        <section className="py-12 px-4 bg-background">
          <div className="max-w-6xl mx-auto">
            <div className="grid grid-cols-1 sm:grid-cols-2 gap-6">
              {programs.map((program, index) => (
                <motion.div
                  key={program.title}
                  initial={{ opacity: 0, y: 30 }}
                  whileInView={{ opacity: 1, y: 0 }}
                  viewport={{ once: true }}
                  transition={{ delay: index * 0.1, duration: 0.5 }}
                  whileHover={{ y: -5 }}
                  onClick={() => setSelectedProgram(program)}
                  className="group p-6 rounded-2xl bg-card border border-border shadow-card hover:shadow-lg transition cursor-pointer"
                >
                  <div className="flex items-start gap-4">
                    <div className="w-14 h-14 rounded-xl bg-secondary/20 flex items-center justify-center shrink-0 group-hover:bg-secondary/30 transition">
                      <program.icon className="w-7 h-7 text-secondary" />
                    </div>

                    <div className="flex-1">
                      <h3 className="text-lg sm:text-xl font-serif font-bold text-foreground mb-2">
                        {program.title}
                      </h3>
                      <p className="text-sm text-muted-foreground mb-3">
                        {program.description}
                      </p>

                      <div className="flex flex-wrap gap-2">
                        {program.highlights.map((highlight) => (
                          <span
                            key={highlight}
                            className="px-3 py-1 rounded-full bg-accent/10 text-accent text-[10px] sm:text-xs font-medium"
                          >
                            {highlight}
                          </span>
                        ))}
                      </div>
                    </div>
                  </div>
                </motion.div>
              ))}
            </div>
          </div>
        </section>

        {/* PROGRAM POPUP MODAL */}
        {selectedProgram && (
          <Dialog open={!!selectedProgram} onOpenChange={() => setSelectedProgram(null)}>
            <DialogContent className="max-w-3xl max-h-[90vh] overflow-y-auto p-4 sm:p-6">
              <DialogHeader>
                <DialogTitle className="text-xl sm:text-2xl font-serif">
                  {selectedProgram.title}
                </DialogTitle>
              </DialogHeader>

              <p className="text-sm sm:text-base text-muted-foreground mb-4">
                {selectedProgram.moreDetails}
              </p>

              <div className="grid grid-cols-1 sm:grid-cols-2 gap-4 mb-4">
                {selectedProgram.images?.map((img, i) => (
                  <img
                    key={i}
                    src={img}
                    alt=""
                    className="rounded-xl object-cover w-full h-40 sm:h-44"
                  />
                ))}
              </div>

              <div className="flex flex-wrap gap-2">
                {selectedProgram.highlights.map((h, i) => (
                  <span
                    key={i}
                    className="px-3 py-1 bg-accent/10 text-accent rounded-full text-[10px] sm:text-xs font-medium"
                  >
                    {h}
                  </span>
                ))}
              </div>
            </DialogContent>
          </Dialog>
        )}
      </main>

      <Footer />
    </>
  );
};

export default Programs;
