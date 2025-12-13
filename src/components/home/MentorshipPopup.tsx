import React, { useState, useEffect } from "react";
import { motion } from "framer-motion";
import { X } from "lucide-react";
import { Button } from "@/components/ui/button";
import { useForm } from "react-hook-form";

type FormValues = {
  name: string;
  graduationYear: string;
  mobile: number;
  whatsapp: number;
  organization?: string;
  designation?: string;
  about?: string;
  primarySkills?: string;
  secondarySkills?: string;
  photo?: FileList;
};

interface Props {
  isOpen: boolean;
  onClose: () => void;
}

const MentorshipPopup: React.FC<Props> = ({ isOpen, onClose }) => {
  const { register, handleSubmit, watch, setValue } = useForm<FormValues>();
  const [sameAsMobile, setSameAsMobile] = useState(false);
  const [submitted, setSubmitted] = useState(false);

  const mobileValue = watch("mobile");

  useEffect(() => {
    if (sameAsMobile) {
      setValue("whatsapp", mobileValue);
    }
  }, [sameAsMobile, mobileValue, setValue]);

  useEffect(() => {
    if (submitted) {
      const timer = setTimeout(onClose, 3000);
      return () => clearTimeout(timer);
    }
  }, [submitted, onClose]);

  if (!isOpen) return null;

  const onSubmit = async (data: FormValues) => {
    const formData = new FormData();

    for (const key in data) {
      if (data[key as keyof FormValues]) {
        if (key === "photo" && data.photo) {
          formData.append("photo", data.photo[0]);
        } else {
          formData.append(key, data[key as keyof FormValues] as any);
        }
      }
    }

    try {
      const response = await fetch(
        "http://localhost/specanciens_backend/mentorship_submit.php",
        {
          method: "POST",
          body: formData,
        }
      );

      const result = await response.json();

      if (result.status === "success") {
        setSubmitted(true);
      } else {
        alert("Error: " + result.message);
      }
    } catch (error) {
      console.error(error);
      alert("Failed to submit form.");
    }
  };

  return (
    <div className="fixed inset-0 bg-black/50 backdrop-blur-sm flex items-center justify-center z-[999] p-3 sm:p-4 overflow-y-auto">
      <motion.div
        initial={{ scale: 0.92, opacity: 0 }}
        animate={{ scale: 1, opacity: 1 }}
        transition={{ duration: 0.2 }}
        className="bg-background p-5 sm:p-6 md:p-8 rounded-2xl w-full max-w-xl shadow-xl relative 
                   max-h-[90vh] overflow-y-auto"
      >
        {/* Close Button */}
        <button
          type="button"
          className="absolute top-3 right-3 p-2 hover:bg-accent/10 rounded-full"
          onClick={onClose}
        >
          <X className="w-5 h-5" />
        </button>

        {/* Form */}
        {!submitted ? (
          <>
            <h2 className="text-xl sm:text-2xl md:text-3xl font-bold mb-4 text-accent">
              Mentorship Registration
            </h2>

            <form
  onSubmit={handleSubmit(onSubmit)}
  className="grid grid-cols-1 sm:grid-cols-2 gap-3"
>
  <input
    {...register("name")}
    placeholder="Full name"
    className="input-field"
    required
  />

  <input
    {...register("graduationYear")}
    placeholder="Year of graduation"
    className="input-field"
    required
  />

  <input
    {...register("mobile")}
    placeholder="Mobile number"
    className="input-field"
    required
  />

  <input
    {...register("whatsapp")}
    placeholder="WhatsApp number"
    className="input-field"
    disabled={sameAsMobile}
    required
  />

  {/* Checkbox */}
  <div className="flex items-center gap-2 sm:col-span-2 -mt-1 mb-1">
    <input
      type="checkbox"
      id="sameAsMobile"
      checked={sameAsMobile}
      onChange={(e) => setSameAsMobile(e.target.checked)}
      className="w-4 h-4"
    />
    <label
      htmlFor="sameAsMobile"
      className="text-sm text-muted-foreground"
    >
      same for WhatsApp number
    </label>
  </div>

  <input
    {...register("organization")}
    placeholder="Current organization"
    className="input-field"
  />

  <input
    {...register("designation")}
    placeholder="Current designation"
    className="input-field"
  />

  <input
    {...register("primarySkills")}
    placeholder="Primary skills"
    className="input-field"
  />

  <input
    {...register("secondarySkills")}
    placeholder="Secondary skills"
    className="input-field"
  />

  <textarea
    {...register("about")}
    placeholder="Describe yourself (few lines)"
    className="input-field sm:col-span-2"
    rows={3}
  />

  {/* FIXED PHOTO UPLOAD FIELD */}
  <div className="sm:col-span-2">
    <label className="text-sm text-muted-foreground mb-1 block">
      Upload your photo
    </label>

    <input
      {...register("photo")}
      type="file"
      accept="image/*"
      className="input-field"
    />
  </div>

  {/* Buttons */}
  <div className="sm:col-span-2 flex flex-col sm:flex-row gap-3 mt-4">
    <Button type="submit" variant="hero" className="w-full">
      Submit
    </Button>
    <Button
      type="button"
      variant="ghost"
      className="w-full"
      onClick={onClose}
    >
      Cancel
    </Button>
  </div>
</form>

          </>
        ) : (
          <div className="flex flex-col items-center justify-center py-10 fade-in px-3">
            <h3 className="text-xl sm:text-2xl font-bold text-accent mb-4 text-center">
              Thank you for registering!
            </h3>
            <p className="text-muted-foreground text-center mb-6 text-sm sm:text-base">
              Your mentorship registration has been successfully submitted.
              Our members will get back to you soon. 
              <br />
              This popup will close automatically.
            </p>
            <Button variant="hero" onClick={onClose} className="w-full sm:w-auto">
              Close Now
            </Button>
          </div>
        )}
      </motion.div>
    </div>
  );
};

export default MentorshipPopup;
