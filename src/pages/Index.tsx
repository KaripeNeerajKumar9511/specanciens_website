import { Helmet } from "react-helmet-async";
import Navbar from "@/components/layout/Navbar";
import Footer from "@/components/layout/Footer";
import HeroSection from "@/components/home/HeroSection";
import WhatWeDoSection from "@/components/home/WhatWeDoSection";
import EventHighlight from "@/components/home/EventHighlight";
import ShowcasePreview from "@/components/home/ShowcasePreview";
import TeamPreview from "@/components/home/TeamPreview";
import CTASection from "@/components/home/CTASection";

const Index = () => {
  return (
    <>
      <Helmet>
        <title>SPECANCIENS | Official Alumni Association of St. Peter's Engineering College</title>
        <meta 
          name="description" 
          content="SPECANCIENS is the official Alumni Association of St. Peter's Engineering College, building lifelong connections between alumni, students, and the institution."
        />
      </Helmet>
      
      <Navbar />
      <main>
        <HeroSection />
        <WhatWeDoSection />
        {/* <EventHighlight /> */}
        <ShowcasePreview />
        <TeamPreview />
        <CTASection />
      </main>
      <Footer />
    </>
  );
};

export default Index;
