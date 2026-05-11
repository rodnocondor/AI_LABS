;;;======================================================
;;;   PC Selection Expert System
;;;
;;;     This expert system helps to choose a
;;;     suitable personal computer based on
;;;     user requirements.
;;;
;;;     CLIPS Version 6.3 Example
;;;
;;;     To execute, merely load, reset and run.
;;;======================================================

;;****************
;;* DEFFUNCTIONS *
;;****************

(deffunction ask-question (?question $?allowed-values)
   (printout t ?question)
   (bind ?answer (read))
   (if (lexemep ?answer) 
       then (bind ?answer (lowcase ?answer)))
   (while (not (member$ ?answer ?allowed-values)) do
      (printout t ?question)
      (bind ?answer (read))
      (if (lexemep ?answer) 
          then (bind ?answer (lowcase ?answer))))
   ?answer)

(deffunction yes-or-no-p (?question)
   (bind ?response (ask-question ?question yes no y n))
   (if (or (eq ?response yes) (eq ?response y))
       then yes 
       else no))

;;;***************
;;;* QUERY RULES *
;;;***************

(defrule determine-usage-purpose ""
   (not (usage-purpose ?))
   (not (pc-selected ?))
   =>
   (assert (usage-purpose
      (ask-question "What is the main purpose of the PC (gaming/office/multimedia/development/design)? "
                    gaming office multimedia development design))))

(defrule determine-budget ""
   (usage-purpose ?)
   (not (budget ?))
   (not (pc-selected ?))
   =>
   (assert (budget
      (ask-question "What is your budget range (budget/mid-range/premium/unlimited)? "
                    budget mid-range premium unlimited))))

(defrule determine-mobility-need ""
   (budget ?)
   (not (needs-mobility ?))
   (not (pc-selected ?))
   =>
   (assert (needs-mobility
      (yes-or-no-p "Do you need a portable computer/laptop (yes/no)? "))))

(defrule determine-upgrade-plans ""
   (needs-mobility ?)
   (not (plans-upgrade ?))
   (not (pc-selected ?))
   =>
   (assert (plans-upgrade
      (yes-or-no-p "Do you plan to upgrade components in the future (yes/no)? "))))

(defrule determine-monitor-need ""
   (needs-mobility no)
   (not (needs-monitor ?))
   (not (pc-selected ?))
   =>
   (assert (needs-monitor
      (yes-or-no-p "Do you need a new monitor (yes/no)? "))))

(defrule determine-peripherals-need ""
   (needs-mobility no)
   (not (needs-peripherals ?))
   (not (pc-selected ?))
   =>
   (assert (needs-peripherals
      (yes-or-no-p "Do you need peripherals (keyboard/mouse/speakers) (yes/no)? "))))

(defrule determine-gaming-intensity ""
   (usage-purpose gaming)
   (not (gaming-intensity ?))
   (not (pc-selected ?))
   =>
   (assert (gaming-intensity
      (ask-question "What level of gaming performance do you need (casual/moderate/hardcore/esports)? "
                    casual moderate hardcore esports))))

(defrule determine-video-editing-need ""
   (or (usage-purpose multimedia) (usage-purpose design))
   (not (needs-video-editing ?))
   (not (pc-selected ?))
   =>
   (assert (needs-video-editing
      (yes-or-no-p "Will you be doing video editing or 3D rendering (yes/no)? "))))

(defrule determine-storage-need ""
   (or (usage-purpose gaming) (usage-purpose multimedia))
   (not (storage-need ?))
   (not (pc-selected ?))
   =>
   (assert (storage-need
      (ask-question "How much storage do you need (minimal/moderate/large/massive)? "
                    minimal moderate large massive))))

(defrule determine-ram-need ""
   (or (usage-purpose development) (usage-purpose design) (needs-video-editing yes))
   (not (ram-need ?))
   (not (pc-selected ?))
   =>
   (assert (ram-need
      (ask-question "How much RAM do you think you need (standard/high/extreme)? "
                    standard high extreme))))

(defrule determine-cpu-preference ""
   (or (budget premium) (budget unlimited) (usage-purpose development) (usage-purpose design))
   (not (cpu-preference ?))
   (not (pc-selected ?))
   =>
   (assert (cpu-preference
      (ask-question "Do you have a CPU brand preference (intel/amd/no-preference)? "
                    intel amd no-preference))))

(defrule determine-os-preference ""
   (not (os-preference ?))
   (not (pc-selected ?))
   =>
   (assert (os-preference
      (ask-question "What operating system do you prefer (windows/macos/linux/no-preference)? "
                    windows macos linux no-preference))))

(defrule determine-aesthetic-preference ""
   (or (usage-purpose gaming) (budget premium) (budget unlimited))
   (not (aesthetic-matters ?))
   (not (pc-selected ?))
   =>
   (assert (aesthetic-matters
      (yes-or-no-p "Does the visual aesthetics/RGB lighting matter to you (yes/no)? "))))

;;;****************
;;;* SELECTION RULES *
;;;****************

(defrule select-gaming-desktop-premium ""
   (usage-purpose gaming)
   (budget premium)
   (needs-mobility no)
   (plans-upgrade yes)
   (gaming-intensity hardcore)
   (not (pc-selected ?))
   =>
   (assert (pc-selected "High-End Custom Gaming Desktop with RTX 4080, Intel Core i9, 32GB RAM, 2TB SSD")))

(defrule select-gaming-desktop-midrange ""
   (usage-purpose gaming)
   (budget mid-range)
   (needs-mobility no)
   (gaming-intensity moderate)
   (not (pc-selected ?))
   =>
   (assert (pc-selected "Mid-Range Gaming Desktop with RTX 4060 Ti, AMD Ryzen 7, 16GB RAM, 1TB SSD")))

(defrule select-gaming-laptop ""
   (usage-purpose gaming)
   (needs-mobility yes)
   (gaming-intensity moderate)
   (not (pc-selected ?))
   =>
   (assert (pc-selected "ASUS ROG Zephyrus Gaming Laptop with RTX 4070, 16GB RAM, 1TB SSD")))

(defrule select-office-desktop ""
   (usage-purpose office)
   (budget budget)
   (needs-mobility no)
   (not (pc-selected ?))
   =>
   (assert (pc-selected "Business Desktop PC with Intel Core i5, 8GB RAM, 512GB SSD, Windows 11 Pro")))

(defrule select-office-laptop ""
   (usage-purpose office)
   (needs-mobility yes)
   (not (pc-selected ?))
   =>
   (assert (pc-selected "Lenovo ThinkPad X1 Carbon Laptop with Intel Core i7, 16GB RAM, 512GB SSD")))

(defrule select-multimedia-pc ""
   (usage-purpose multimedia)
   (needs-video-editing no)
   (not (pc-selected ?))
   =>
   (assert (pc-selected "Multimedia Home PC with Intel Core i7, 16GB RAM, 1TB SSD, NVIDIA GTX 1660")))

(defrule select-video-editing-workstation ""
   (or (needs-video-editing yes) (usage-purpose design))
   (ram-need extreme)
   (not (pc-selected ?))
   =>
   (assert (pc-selected "Professional Workstation with AMD Ryzen 9, 64GB RAM, 4TB Storage, RTX 4080")))

(defrule select-video-editing-standard ""
   (needs-video-editing yes)
   (ram-need high)
   (not (pc-selected ?))
   =>
   (assert (pc-selected "Video Editing PC with Intel Core i9, 32GB RAM, 2TB SSD, RTX 4070 Ti")))

(defrule select-developer-laptop ""
   (usage-purpose development)
   (needs-mobility yes)
   (ram-need standard)
   (not (pc-selected ?))
   =>
   (assert (pc-selected "MacBook Pro 16\" with M3 Pro Chip, 18GB RAM, 512GB SSD")))

(defrule select-developer-desktop ""
   (usage-purpose development)
   (needs-mobility no)
   (ram-need high)
   (not (pc-selected ?))
   =>
   (assert (pc-selected "Developer Desktop with AMD Ryzen 9, 32GB RAM, 2TB NVMe SSD, Dual Monitor Setup")))

(defrule select-esports-pc ""
   (usage-purpose gaming)
   (gaming-intensity esports)
   (not (pc-selected ?))
   =>
   (assert (pc-selected "eSports Gaming PC with RTX 4090, Intel Core i9-14900K, 32GB DDR5, 360Hz Monitor")))

(defrule select-budget-gaming-pc ""
   (usage-purpose gaming)
   (budget budget)
   (gaming-intensity casual)
   (not (pc-selected ?))
   =>
   (assert (pc-selected "Budget Gaming PC with AMD Ryzen 5, GTX 1660 Super, 16GB RAM, 512GB SSD")))

(defrule select-mac-for-design ""
   (or (usage-purpose design) (usage-purpose multimedia))
   (os-preference macos)
   (needs-mobility yes)
   (not (pc-selected ?))
   =>
   (assert (pc-selected "MacBook Pro 14\" with M3 Max Chip, 36GB RAM, 1TB SSD")))

(defrule select-linux-developer ""
   (usage-purpose development)
   (os-preference linux)
   (not (pc-selected ?))
   =>
   (assert (pc-selected "System76 Thelio Desktop with AMD Threadripper, 64GB RAM, 2TB SSD, Ubuntu Linux")))

(defrule select-unlimited-gaming ""
   (usage-purpose gaming)
   (budget unlimited)
   (needs-mobility no)
   (not (pc-selected ?))
   =>
   (assert (pc-selected "Ultimate Gaming Rig: Custom Water-Cooled Dual RTX 4090, Intel Core i9-14900KS, 128GB DDR5, 8TB Storage")))

(defrule select-portable-gaming-casual ""
   (usage-purpose gaming)
   (needs-mobility yes)
   (gaming-intensity casual)
   (budget mid-range)
   (not (pc-selected ?))
   =>
   (assert (pc-selected "MSI Katana 15 Gaming Laptop with RTX 4060, 16GB RAM, 512GB SSD")))

(defrule select-minimalist-office ""
   (usage-purpose office)
   (needs-mobility no)
   (needs-monitor no)
   (needs-peripherals no)
   (not (pc-selected ?))
   =>
   (assert (pc-selected "Intel NUC Mini PC with Core i5, 8GB RAM, 256GB SSD")))

(defrule select-all-in-one ""
   (usage-purpose office)
   (needs-mobility no)
   (aesthetic-matters yes)
   (not (pc-selected ?))
   =>
   (assert (pc-selected "Apple iMac 24\" with M3 Chip, 8GB RAM, 256GB SSD")))

(defrule select-creator-laptop ""
   (or (usage-purpose design) (needs-video-editing yes))
   (needs-mobility yes)
   (budget premium)
   (not (pc-selected ?))
   =>
   (assert (pc-selected "Dell XPS 17 Creator Laptop with Intel Core i9, RTX 4070, 32GB RAM, 1TB SSD")))

(defrule select-home-basic ""
   (usage-purpose office)
   (budget budget)
   (needs-mobility yes)
   (not (pc-selected ?))
   =>
   (assert (pc-selected "Apple MacBook Air 13\" with M2 Chip, 8GB RAM, 256GB SSD")))

(defrule select-budget-desktop ""
   (usage-purpose office)
   (budget budget)
   (needs-mobility no)
   (needs-monitor yes)
   (needs-peripherals yes)
   (not (pc-selected ?))
   =>
   (assert (pc-selected "Budget Desktop Bundle: Intel Core i3 PC with 8GB RAM, 256GB SSD, 21.5\" Monitor, Keyboard & Mouse")))

(defrule no-specific-pc-found ""
   (declare (salience -10))
   (not (pc-selected ?))
   =>
   (assert (pc-selected "Please consult with a PC specialist for custom configuration based on your specific needs.")))

;;;********************************
;;;* STARTUP AND CONCLUSION RULES *
;;;********************************

(defrule system-banner ""
  (declare (salience 10))
  =>
  (printout t crlf crlf)
  (printout t "The PC Selection Expert System")
  (printout t crlf)
  (printout t "====================================")
  (printout t crlf crlf)
  (printout t "This system will help you choose the right")
  (printout t crlf)
  (printout t "personal computer based on your requirements.")
  (printout t crlf crlf))

(defrule system-instructions ""
  (declare (salience 9))
  =>
  (printout t "Please answer the following questions to receive")
  (printout t crlf)
  (printout t "a personalized computer recommendation.")
  (printout t crlf crlf))

(defrule print-recommendation ""
  (declare (salience 10))
  (pc-selected ?item)
  =>
  (printout t crlf crlf)
  (printout t "====================================")
  (printout t crlf)
  (printout t "RECOMMENDED COMPUTER:")
  (printout t crlf)
  (printout t "====================================")
  (printout t crlf crlf)
  (format t " %s%n%n" ?item)
  (printout t crlf crlf))