import { Mic, Wrench, Users, BookOpen } from "lucide-react";
import SectionHeading from "@/components/shared/SectionHeading";
import FeatureCard from "@/components/shared/FeatureCard";

const features = [
  {
    icon: Mic,
    title: "Alumni Talks",
    description: "Interactive sessions where successful alumni share their professional journeys, industry insights, and career advice with current students.",
  },
  {
    icon: Wrench,
    title: "Workshops",
    description: "Hands-on technical and soft skills workshops conducted by industry experts and experienced alumni to enhance practical knowledge.",
  },
  {
    icon: Users,
    title: "Networking Sessions",
    description: "Exclusive networking events connecting students with alumni across various industries for mentorship and career guidance.",
  },
  {
    icon: BookOpen,
    title: "Mock Interviews",
    description: "Practice interview sessions with alumni professionals to prepare students for placements and build their confidence.",
  },
];

const WhatWeDoSection = () => {
  return (
    <section className="section-padding bg-background">
      <div className="container-custom">
        <SectionHeading
          badge="Our Programs"
          title="What We Do"
          subtitle="Empowering the next generation through knowledge sharing, mentorship, and community building"
        />

        <div className="grid sm:grid-cols-2 lg:grid-cols-4 gap-6">
          {features.map((feature, index) => (
            <FeatureCard key={feature.title} {...feature} index={index} />
          ))}
        </div>
      </div>
    </section>
  );
};

export default WhatWeDoSection;
