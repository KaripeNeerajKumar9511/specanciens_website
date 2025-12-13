import { motion } from "framer-motion";
import { Helmet } from "react-helmet-async";
import { Link } from "react-router-dom";
import { ArrowRight } from "lucide-react";
import { Button } from "@/components/ui/button";
import {
  Accordion,
  AccordionContent,
  AccordionItem,
  AccordionTrigger,
} from "@/components/ui/accordion";
import Navbar from "@/components/layout/Navbar";
import Footer from "@/components/layout/Footer";

const faqs = [
  {
    question: "What is SPECANCIENS?",
    answer:
      "SPECANCIENS is the official alumni association of St. Peter's Engineering College. It's a platform for alumni to connect, network, and engage with the college and each other. For more details click the bellow button. about us",
  },
  {
    question: "How can I become a member of SPECANCIENS?",
    answer:
      "Membership as a Life Board Member is usually automatic upon graduation from St. Peter's Engineering College. However, for specific positions of Governing body, intake is based on vacancy and at the discretion of the Governing Body.",
  },
  {
    question: "What are the benefits of being a SPECANCIENS member?",
    answer:
      "Benefits include networking opportunities, access to exclusive events, access to exclusive learning platform, and the chance to give back to the college.",
  },
  {
    question: "When is the next SPECANCIENS reunion?",
    answer:
      "Check the SPECANCIENS website or social media for upcoming reunion dates and locations.",
  },
  {
    question: "How can I register for a reunion?",
    answer:
      "Registration typically involves filling out a form and paying a fee. Details will be provided on the event page.",
  },
  {
    question: "Can I suggest a theme or activity for the next reunion?",
    answer:
      "Yes, you can. Contact the SPECANCIENS committee with your ideas.",
  },
  {
    question: "How can SPECANCIENS help me with my career?",
    answer:
      "SPECANCIENS offers networking opportunities, career advice, and job postings. You can connect with alumni in your field and leverage their expertise.",
  },
  {
    question: "Are there any mentorship programs available through SPECANCIENS?",
    answer: "Yes, many alumni associations offer mentorship programs. Check with SPECANCIENS for specific details.",
  },
  {
    question: "How can I stay updated on news and events at SPECANCIENS?",
    answer:
      "Follow SPECANCIENS on social media, subscribe to their LinkedIn page, or visit the college's website.",
  },
  { 
    question: "Does SPECANCIENS provide career support?", 
    answer: "Yes! We offer various career support services including job referrals through our alumni network, mock interview sessions, resume reviews, and career counseling. Our mentorship program also connects students with experienced alumni in their field of interest.", 
  }, 
  { 
    question: "How does the mentorship program work?", 
    answer: "Our mentorship program pairs current students with experienced alumni mentors based on career interests and goals. Mentors provide guidance on career planning, skill development, and professional growth over a period of 6-12 months.", 
  },
];



const FAQ = () => {
  return (
    <>
      <Helmet>
        <title>FAQ | SPECANCIENS</title>
        <meta 
          name="description" 
          content="Find answers to frequently asked questions about SPECANCIENS alumni association, membership, events, and more."
        />
      </Helmet>

      <Navbar />
      <main className="pt-20">
        {/* Hero */}
        <section className="section-padding relative overflow-hidden">
          <div className="absolute inset-0 gradient-hero" />
          <div className="absolute inset-0 bg-[radial-gradient(ellipse_at_center,_hsl(var(--secondary)/0.15),transparent_60%)]" />
          
          <div className="container-custom relative z-10 text-center">
            <motion.span
              initial={{ opacity: 0, y: 20 }}
              animate={{ opacity: 1, y: 0 }}
              className="inline-block px-4 py-1.5 rounded-full bg-accent/20 text-accent text-sm font-medium mb-6"
            >
              Help Center
            </motion.span>

            <motion.h1
              initial={{ opacity: 0, y: 20 }}
              animate={{ opacity: 1, y: 0 }}
              transition={{ delay: 0.1 }}
              className="text-4xl md:text-5xl lg:text-6xl font-serif font-bold text-foreground mb-6"
            >
              Frequently Asked <span className="text-gradient-gold">Questions</span>
            </motion.h1>

            <motion.p
              initial={{ opacity: 0, y: 20 }}
              animate={{ opacity: 1, y: 0 }}
              transition={{ delay: 0.2 }}
              className="text-lg md:text-xl text-muted-foreground max-w-2xl mx-auto"
            >
              Find answers to common questions about SPECANCIENS, membership, events, and more.
            </motion.p>
          </div>
        </section>

        {/* FAQ Accordion */}
        <section className="section-padding bg-background">
          <div className="container-custom max-w-4xl">
            <Accordion type="single" collapsible className="space-y-4">
              {faqs.map((faq, index) => (
                <motion.div
                  key={index}
                  initial={{ opacity: 0, y: 20 }}
                  whileInView={{ opacity: 1, y: 0 }}
                  viewport={{ once: true }}
                  transition={{ delay: index * 0.05 }}
                >
                  <AccordionItem 
                    value={`item-${index}`}
                    className="border border-border rounded-2xl px-6 bg-card overflow-hidden"
                  >
                    <AccordionTrigger className="text-left font-serif font-semibold text-foreground hover:text-accent transition-colors py-5 text-base md:text-lg">
                      {faq.question}
                    </AccordionTrigger>
                    <AccordionContent className="text-muted-foreground pb-5 leading-relaxed lg:text-lg">
                      {faq.answer}
                    </AccordionContent>
                  </AccordionItem>
                </motion.div>
              ))}
            </Accordion>

            {/* CTA */}
            <motion.div
              initial={{ opacity: 0, y: 30 }}
              whileInView={{ opacity: 1, y: 0 }}
              viewport={{ once: true }}
              className="text-center mt-16 p-8 rounded-2xl bg-card border border-border"
            >
              <h3 className="text-2xl font-serif font-bold text-foreground mb-4">
                Still have questions?
              </h3>
              <p className="text-muted-foreground mb-6">
                Can't find what you're looking for? Reach out to us directly.
              </p>
              <Button variant="gold" size="lg" asChild>
                <Link to="/contact">
                  Contact Us
                  <ArrowRight className="w-4 h-4" />
                </Link>
              </Button>
            </motion.div>
          </div>
        </section>
      </main>
      <Footer />
    </>
  );
};

export default FAQ;
