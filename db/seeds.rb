# Questions
questions_data = [
  {
    body: "Do you enjoy working with your hands?",
    question_type: "yes_no",
    options: {},
    position: 1
  },
  {
    body: "Which work environment appeals to you most?",
    question_type: "multiple_choice",
    options: { choices: ["Office", "Outdoors", "Workshop / Lab", "Remote / Home", "Mixed"] },
    position: 2
  },
  {
    body: "How comfortable are you with learning new technology?",
    question_type: "range",
    options: {
      min: 1,
      max: 5,
      labels: {
        "1" => "Not at all",
        "2" => "A little",
        "3" => "Somewhat",
        "4" => "Mostly",
        "5" => "Very comfortable"
      }
    },
    position: 3
  },
  {
    body: "Do you prefer working alone or with a team?",
    question_type: "multiple_choice",
    options: { choices: ["Alone", "Small team (2-5)", "Large team", "Mix of both"] },
    position: 4
  },
  {
    body: "What is the minimum annual salary you need to support yourself and/or your family?",
    question_type: "multiple_choice",
    options: { choices: ["$30,000 - $40,000", "$40,000 - $55,000", "$55,000 - $75,000", "$75,000+"] },
    position: 5
  },
  {
    body: "How many years of training or education are you willing to commit?",
    question_type: "multiple_choice",
    options: { choices: ["None - I want to start now", "Up to 6 months", "6 months to 1 year", "1 to 2 years", "2+ years"] },
    position: 6
  },
  {
    body: "Do you have reliable transportation?",
    question_type: "yes_no",
    options: {},
    position: 7
  },
  {
    body: "What matters most to you in a career?",
    question_type: "multiple_choice",
    options: { choices: ["Job stability", "High earning potential", "Helping others", "Creative expression", "Work-life balance"] },
    position: 8
  },
  {
    body: "Describe any skills or experience you already have that you're proud of.",
    question_type: "free_text",
    options: {},
    position: 9
  },
  {
    body: "How important is it that your career has room for advancement?",
    question_type: "range",
    options: {
      min: 1,
      max: 5,
      labels: {
        "1" => "Not important",
        "2" => "Slightly important",
        "3" => "Nice to have",
        "4" => "Very important",
        "5" => "Essential"
      }
    },
    position: 10
  }
]

questions_data.each do |q|
  question = Question.find_or_initialize_by(body: q[:body])
  question.assign_attributes(q)
  question.save!
end

puts "Created #{Question.count} questions"

# Careers
careers_data = [
  {
    name: "Electrician",
    description: "Install, maintain, and repair electrical systems in homes, businesses, and industrial facilities. Electricians are in high demand as buildings modernize and renewable energy grows.",
    career_attributes: {
      earning_potential: 62000, entry_salary: 35000, mid_salary: 62000, senior_salary: 85000,
      job_growth: "high", trending: true, jobs_added_per_year: 73500,
      schooling_requirements: "Apprenticeship (4-5 years)", apprenticeship_available: true,
      work_style: "hands_on", team_size: "small", environment: "mixed",
      requires_additional_school: true, commitment_level: "high"
    }
  },
  {
    name: "Web Developer",
    description: "Build and maintain websites and web applications. Front-end, back-end, or full-stack roles are available across nearly every industry with strong remote work options.",
    career_attributes: {
      earning_potential: 78000, entry_salary: 50000, mid_salary: 78000, senior_salary: 120000,
      job_growth: "high", trending: true, jobs_added_per_year: 25500,
      schooling_requirements: "Bootcamp or self-taught (3-12 months)", apprenticeship_available: false,
      work_style: "analytical", team_size: "small", environment: "remote",
      requires_additional_school: false, commitment_level: "medium"
    }
  },
  {
    name: "HVAC Technician",
    description: "Install, repair, and maintain heating, ventilation, and air conditioning systems. Essential work with year-round demand, especially in Virginia's climate.",
    career_attributes: {
      earning_potential: 55000, entry_salary: 32000, mid_salary: 55000, senior_salary: 78000,
      job_growth: "high", trending: true, jobs_added_per_year: 38000,
      schooling_requirements: "Trade school (6-12 months) + apprenticeship", apprenticeship_available: true,
      work_style: "hands_on", team_size: "small", environment: "mixed",
      requires_additional_school: true, commitment_level: "medium"
    }
  },
  {
    name: "Dental Hygienist",
    description: "Clean teeth, examine patients for oral diseases, and provide preventive dental care. A stable career with flexible scheduling and good work-life balance.",
    career_attributes: {
      earning_potential: 68000, entry_salary: 52000, mid_salary: 68000, senior_salary: 82000,
      job_growth: "medium", trending: false, jobs_added_per_year: 10100,
      schooling_requirements: "Associate's degree (2 years)", apprenticeship_available: false,
      work_style: "social", team_size: "small", environment: "office",
      requires_additional_school: true, commitment_level: "high"
    }
  },
  {
    name: "CDL Truck Driver",
    description: "Transport goods across the region or country. High demand, quick entry, and immediate earning potential with options for local or long-haul routes.",
    career_attributes: {
      earning_potential: 52000, entry_salary: 40000, mid_salary: 52000, senior_salary: 72000,
      job_growth: "high", trending: true, jobs_added_per_year: 68200,
      schooling_requirements: "CDL training (3-8 weeks)", apprenticeship_available: false,
      work_style: "independent", team_size: "alone", environment: "outdoors",
      requires_additional_school: false, commitment_level: "low"
    }
  },
  {
    name: "Cybersecurity Analyst",
    description: "Protect computer systems and networks from digital attacks. One of the fastest-growing fields with strong remote opportunities and high demand.",
    career_attributes: {
      earning_potential: 85000, entry_salary: 55000, mid_salary: 85000, senior_salary: 130000,
      job_growth: "high", trending: true, jobs_added_per_year: 35000,
      schooling_requirements: "Certifications + self-study (6-18 months)", apprenticeship_available: false,
      work_style: "analytical", team_size: "large", environment: "office",
      requires_additional_school: false, commitment_level: "medium"
    }
  },
  {
    name: "Plumber",
    description: "Install and repair pipes and fixtures for water, gas, and drainage systems. Skilled trade with strong job security and entrepreneurial potential.",
    career_attributes: {
      earning_potential: 60000, entry_salary: 33000, mid_salary: 60000, senior_salary: 90000,
      job_growth: "medium", trending: true, jobs_added_per_year: 21800,
      schooling_requirements: "Apprenticeship (4-5 years)", apprenticeship_available: true,
      work_style: "hands_on", team_size: "small", environment: "mixed",
      requires_additional_school: true, commitment_level: "high"
    }
  },
  {
    name: "Medical Coder",
    description: "Translate healthcare diagnoses, procedures, and equipment into universal codes for billing and records. Fully remote-friendly with steady demand.",
    career_attributes: {
      earning_potential: 48000, entry_salary: 36000, mid_salary: 48000, senior_salary: 65000,
      job_growth: "medium", trending: false, jobs_added_per_year: 9200,
      schooling_requirements: "Certificate program (6-12 months)", apprenticeship_available: false,
      work_style: "analytical", team_size: "alone", environment: "remote",
      requires_additional_school: false, commitment_level: "medium"
    }
  },
  {
    name: "Pharmacy Technician",
    description: "Assist pharmacists in dispensing medication and managing inventory. Quick entry into healthcare with opportunities for advancement.",
    career_attributes: {
      earning_potential: 38000, entry_salary: 30000, mid_salary: 38000, senior_salary: 48000,
      job_growth: "medium", trending: false, jobs_added_per_year: 12600,
      schooling_requirements: "Certificate or on-the-job training (3-12 months)", apprenticeship_available: false,
      work_style: "social", team_size: "small", environment: "office",
      requires_additional_school: false, commitment_level: "low"
    }
  },
  {
    name: "Graphic Designer",
    description: "Create visual content for print, web, and social media. Combine creativity with technology to communicate ideas through design.",
    career_attributes: {
      earning_potential: 52000, entry_salary: 35000, mid_salary: 52000, senior_salary: 75000,
      job_growth: "low", trending: false, jobs_added_per_year: 5500,
      schooling_requirements: "Certificate, bootcamp, or self-taught (3-12 months)", apprenticeship_available: false,
      work_style: "creative", team_size: "small", environment: "remote",
      requires_additional_school: false, commitment_level: "medium"
    }
  },
  {
    name: "CNC Machinist",
    description: "Operate computer-controlled machines to produce precision metal or plastic parts. Essential manufacturing role with growing automation integration.",
    career_attributes: {
      earning_potential: 50000, entry_salary: 34000, mid_salary: 50000, senior_salary: 68000,
      job_growth: "medium", trending: true, jobs_added_per_year: 15200,
      schooling_requirements: "Trade school or community college (6-24 months)", apprenticeship_available: true,
      work_style: "hands_on", team_size: "small", environment: "workshop",
      requires_additional_school: true, commitment_level: "medium"
    }
  },
  {
    name: "Paralegal",
    description: "Assist lawyers with legal research, document preparation, and case management. A professional career path without the cost of law school.",
    career_attributes: {
      earning_potential: 56000, entry_salary: 38000, mid_salary: 56000, senior_salary: 72000,
      job_growth: "medium", trending: false, jobs_added_per_year: 10400,
      schooling_requirements: "Associate's degree or certificate (1-2 years)", apprenticeship_available: false,
      work_style: "analytical", team_size: "small", environment: "office",
      requires_additional_school: true, commitment_level: "medium"
    }
  },
  {
    name: "Solar Panel Installer",
    description: "Install and maintain solar energy systems on rooftops and other structures. One of the fastest-growing occupations as clean energy expands.",
    career_attributes: {
      earning_potential: 47000, entry_salary: 33000, mid_salary: 47000, senior_salary: 63000,
      job_growth: "high", trending: true, jobs_added_per_year: 3800,
      schooling_requirements: "On-the-job training or short course (1-3 months)", apprenticeship_available: true,
      work_style: "hands_on", team_size: "small", environment: "outdoors",
      requires_additional_school: false, commitment_level: "low"
    }
  },
  {
    name: "EMT / Paramedic",
    description: "Provide emergency medical care and transport patients. A meaningful career helping people in critical moments with clear advancement paths.",
    career_attributes: {
      earning_potential: 46000, entry_salary: 30000, mid_salary: 46000, senior_salary: 62000,
      job_growth: "high", trending: true, jobs_added_per_year: 18700,
      schooling_requirements: "EMT certificate (3-6 months), Paramedic (1-2 years)", apprenticeship_available: false,
      work_style: "social", team_size: "small", environment: "mixed",
      requires_additional_school: true, commitment_level: "medium"
    }
  },
  {
    name: "Bookkeeper",
    description: "Manage financial records, process transactions, and maintain accounts for businesses. Remote-friendly with flexible hours and steady demand.",
    career_attributes: {
      earning_potential: 45000, entry_salary: 32000, mid_salary: 45000, senior_salary: 60000,
      job_growth: "low", trending: false, jobs_added_per_year: 4400,
      schooling_requirements: "Certificate or associate's (3-12 months)", apprenticeship_available: false,
      work_style: "analytical", team_size: "alone", environment: "remote",
      requires_additional_school: false, commitment_level: "low"
    }
  },
  {
    name: "IT Support Specialist",
    description: "Help organizations and individuals with computer hardware and software problems. A great entry point into the technology industry.",
    career_attributes: {
      earning_potential: 55000, entry_salary: 36000, mid_salary: 55000, senior_salary: 75000,
      job_growth: "high", trending: true, jobs_added_per_year: 56400,
      schooling_requirements: "Certifications (CompTIA A+, 2-6 months)", apprenticeship_available: false,
      work_style: "analytical", team_size: "large", environment: "office",
      requires_additional_school: false, commitment_level: "low"
    }
  },
  {
    name: "Welder",
    description: "Join metal parts together using heat and pressure. Essential across construction, manufacturing, and infrastructure projects.",
    career_attributes: {
      earning_potential: 48000, entry_salary: 32000, mid_salary: 48000, senior_salary: 72000,
      job_growth: "medium", trending: true, jobs_added_per_year: 16400,
      schooling_requirements: "Trade school (6-12 months) or apprenticeship", apprenticeship_available: true,
      work_style: "hands_on", team_size: "small", environment: "workshop",
      requires_additional_school: true, commitment_level: "medium"
    }
  },
  {
    name: "Licensed Practical Nurse (LPN)",
    description: "Provide basic nursing care under the supervision of registered nurses and doctors. A fast track into healthcare with strong job security.",
    career_attributes: {
      earning_potential: 52000, entry_salary: 38000, mid_salary: 52000, senior_salary: 62000,
      job_growth: "medium", trending: false, jobs_added_per_year: 29500,
      schooling_requirements: "LPN program (1 year)", apprenticeship_available: false,
      work_style: "social", team_size: "large", environment: "office",
      requires_additional_school: true, commitment_level: "medium"
    }
  },
  {
    name: "Real Estate Agent",
    description: "Help people buy, sell, and rent properties. Flexible, entrepreneurial career with uncapped earning potential based on your hustle.",
    career_attributes: {
      earning_potential: 55000, entry_salary: 28000, mid_salary: 55000, senior_salary: 110000,
      job_growth: "medium", trending: false, jobs_added_per_year: 14700,
      schooling_requirements: "Pre-license course (2-4 months)", apprenticeship_available: false,
      work_style: "social", team_size: "alone", environment: "mixed",
      requires_additional_school: false, commitment_level: "low"
    }
  },
  {
    name: "Home Inspector",
    description: "Evaluate the condition of residential properties for buyers and sellers. Independent work with flexible scheduling and growing demand.",
    career_attributes: {
      earning_potential: 50000, entry_salary: 32000, mid_salary: 50000, senior_salary: 72000,
      job_growth: "medium", trending: true, jobs_added_per_year: 5700,
      schooling_requirements: "Training + state license (2-4 months)", apprenticeship_available: false,
      work_style: "independent", team_size: "alone", environment: "mixed",
      requires_additional_school: false, commitment_level: "low"
    }
  }
]

careers_data.each do |c|
  Career.find_or_create_by!(name: c[:name]) do |career|
    career.assign_attributes(c)
  end
end

puts "Created #{Career.count} careers"

# Career Resources
resources_data = {
  "Electrician" => [
    { name: "IBEW Local 666 Apprenticeship", resource_type: "apprenticeship",
      details: { provider: "IBEW Local 666 - Richmond", description: "5-year paid apprenticeship program combining classroom instruction with on-the-job training. Earn while you learn with full benefits.", url: "https://ibew666.org", cost: "Free (paid apprenticeship)" } },
    { name: "J. Sargeant Reynolds CC - Electrical Technology", resource_type: "community_college",
      details: { provider: "J. Sargeant Reynolds Community College", description: "Associate degree and certificate programs in electrical technology. Financial aid and evening classes available.", url: "https://reynolds.edu", cost: "~$5,000/year (financial aid available)" } }
  ],
  "Web Developer" => [
    { name: "The Odin Project", resource_type: "remote_learning",
      details: { provider: "The Odin Project", description: "Free, open-source full-stack curriculum. Self-paced with an active community of learners.", url: "https://www.theodinproject.com", cost: "Free" } },
    { name: "Virginia New Economy Workforce Credential Grant", resource_type: "tuition_assistance",
      details: { provider: "State Council of Higher Education for Virginia", description: "Covers up to two-thirds of tuition for approved workforce training programs at Virginia community colleges.", url: "https://www.schev.edu", cost: "Pays up to 2/3 of tuition" } },
    { name: "Richmond Code Camp", resource_type: "remote_learning",
      details: { provider: "Community-organized", description: "Free local coding meetups and workshops in the Richmond area. Great for networking and building portfolio projects.", cost: "Free" } }
  ],
  "HVAC Technician" => [
    { name: "Fortis College HVAC Program", resource_type: "community_college",
      details: { provider: "Fortis College - Richmond", description: "Hands-on HVAC training program with EPA certification prep. Day and evening schedules available.", cost: "~$15,000 (financial aid available)" } },
    { name: "Virginia Apprenticeship Council", resource_type: "apprenticeship",
      details: { provider: "Virginia Department of Labor", description: "State-registered HVAC apprenticeship programs with area employers. Earn wages from day one.", url: "https://www.doli.virginia.gov", cost: "Free (paid apprenticeship)" } }
  ],
  "Dental Hygienist" => [
    { name: "J. Sargeant Reynolds CC - Dental Hygiene", resource_type: "community_college",
      details: { provider: "J. Sargeant Reynolds Community College", description: "Associate of Applied Science in Dental Hygiene. Includes clinical rotations at community health centers.", url: "https://reynolds.edu", cost: "~$5,000/year (financial aid available)" } },
    { name: "Virginia Dental Association Foundation Scholarships", resource_type: "tuition_assistance",
      details: { provider: "Virginia Dental Association", description: "Scholarships for Virginia residents pursuing dental hygiene education.", cost: "Up to $2,500 per year" } }
  ],
  "CDL Truck Driver" => [
    { name: "Company-Sponsored CDL Training", resource_type: "remote_learning",
      details: { provider: "Various trucking companies", description: "Company-sponsored CDL training with job placement guarantee. Many programs are free if you commit to driving for the sponsor.", cost: "Free with employment commitment" } },
    { name: "Virginia CDL Training Grant", resource_type: "tuition_assistance",
      details: { provider: "Virginia Workforce Development", description: "Financial assistance for CDL training through Virginia's workforce development programs.", cost: "Covers most or all tuition" } }
  ],
  "Cybersecurity Analyst" => [
    { name: "CompTIA Security+ Prep - Reynolds CC", resource_type: "community_college",
      details: { provider: "J. Sargeant Reynolds Community College", description: "Short-term certification prep courses for CompTIA Security+ and other cybersecurity credentials.", url: "https://reynolds.edu", cost: "~$1,500 (workforce credential grant eligible)" } },
    { name: "CyberVetsUSA", resource_type: "tuition_assistance",
      details: { provider: "SANS Institute", description: "Free cybersecurity training for veterans transitioning to civilian careers. Available to Richmond-area veterans.", cost: "Free for eligible veterans" } },
    { name: "Cybrary Free Training", resource_type: "remote_learning",
      details: { provider: "Cybrary", description: "Free and affordable online cybersecurity training courses from beginner to advanced levels.", url: "https://www.cybrary.it", cost: "Free tier available" } }
  ],
  "Plumber" => [
    { name: "UA Local 540 Plumber Apprenticeship", resource_type: "apprenticeship",
      details: { provider: "UA Local 540 - Richmond", description: "5-year apprenticeship with classroom and hands-on training. Full wages and benefits from day one.", cost: "Free (paid apprenticeship)" } },
    { name: "J. Sargeant Reynolds CC - Plumbing Technology", resource_type: "community_college",
      details: { provider: "J. Sargeant Reynolds Community College", description: "Certificate programs in plumbing fundamentals with hands-on lab experience.", url: "https://reynolds.edu", cost: "~$5,000/year (financial aid available)" } }
  ],
  "Medical Coder" => [
    { name: "AAPC Medical Coding Certification", resource_type: "remote_learning",
      details: { provider: "AAPC", description: "Online medical coding certification program. Self-paced study with exam preparation included.", url: "https://www.aapc.com", cost: "~$2,500-$3,000" } },
    { name: "Reynolds CC Health Information Management", resource_type: "community_college",
      details: { provider: "J. Sargeant Reynolds Community College", description: "Certificate and associate programs in health information management including medical coding.", cost: "~$5,000/year (financial aid available)" } }
  ],
  "Pharmacy Technician" => [
    { name: "Employer-Sponsored Pharmacy Tech Training", resource_type: "apprenticeship",
      details: { provider: "Major pharmacy chains", description: "On-the-job training programs offered by major pharmacy employers. Get paid while earning your certification.", cost: "Free (employer-sponsored)" } },
    { name: "Reynolds CC Pharmacy Technician Certificate", resource_type: "community_college",
      details: { provider: "J. Sargeant Reynolds Community College", description: "Short-term certificate program preparing you for the PTCB exam.", cost: "~$2,000 (workforce credential grant eligible)" } }
  ],
  "Graphic Designer" => [
    { name: "Canva Design School", resource_type: "remote_learning",
      details: { provider: "Canva", description: "Free online design courses covering fundamentals, branding, and digital design.", url: "https://www.canva.com/designschool", cost: "Free" } },
    { name: "Virginia Museum of Fine Arts Continuing Education", resource_type: "community_college",
      details: { provider: "VMFA - Richmond", description: "Art and design courses for adults, including digital media and graphic design workshops.", cost: "Varies ($100-$500 per course)" } }
  ],
  "CNC Machinist" => [
    { name: "Goodwill Industries CNC Training", resource_type: "apprenticeship",
      details: { provider: "Goodwill of Central and Coastal Virginia", description: "Free CNC machining training program for eligible Richmond residents. Includes job placement assistance.", cost: "Free for eligible participants" } },
    { name: "Brightpoint CC Manufacturing Technology", resource_type: "community_college",
      details: { provider: "Brightpoint Community College (formerly John Tyler)", description: "Certificate and degree programs in manufacturing technology with CNC focus.", cost: "~$5,000/year (financial aid available)" } }
  ],
  "Paralegal" => [
    { name: "J. Sargeant Reynolds CC Paralegal Studies", resource_type: "community_college",
      details: { provider: "J. Sargeant Reynolds Community College", description: "ABA-approved associate degree in paralegal studies. Evening classes available for working adults.", url: "https://reynolds.edu", cost: "~$5,000/year (financial aid available)" } },
    { name: "Richmond Paralegal Association Mentorship", resource_type: "apprenticeship",
      details: { provider: "Richmond Paralegal Association", description: "Mentorship program connecting aspiring paralegals with experienced professionals in the Richmond legal community.", cost: "Free (membership required)" } }
  ],
  "Solar Panel Installer" => [
    { name: "NABCEP Solar Training", resource_type: "remote_learning",
      details: { provider: "NABCEP", description: "Industry-standard certification for solar installers. Online study with hands-on exam components.", url: "https://www.nabcep.org", cost: "~$500-$1,000" } },
    { name: "Virginia Clean Energy Jobs Initiative", resource_type: "tuition_assistance",
      details: { provider: "Virginia Energy", description: "Workforce development funding for clean energy training programs, including solar installation.", cost: "Subsidized or free for eligible residents" } }
  ],
  "EMT / Paramedic" => [
    { name: "Richmond Ambulance Authority EMT Training", resource_type: "apprenticeship",
      details: { provider: "Richmond Ambulance Authority", description: "EMT training with pathway to employment. Richmond's primary EMS provider offers training and immediate job opportunities.", cost: "Varies (employer assistance available)" } },
    { name: "Reynolds CC Emergency Medical Services", resource_type: "community_college",
      details: { provider: "J. Sargeant Reynolds Community College", description: "EMT and Paramedic certification programs with clinical rotations at local hospitals.", cost: "~$3,000-$8,000 (financial aid available)" } }
  ],
  "Bookkeeper" => [
    { name: "QuickBooks Online Certification", resource_type: "remote_learning",
      details: { provider: "Intuit", description: "Free QuickBooks certification program. Learn the most widely used bookkeeping software and earn a recognized credential.", url: "https://quickbooks.intuit.com", cost: "Free" } },
    { name: "SCORE Richmond Mentorship", resource_type: "tuition_assistance",
      details: { provider: "SCORE Richmond", description: "Free business mentoring and workshops. Connect with experienced professionals who can guide your bookkeeping career.", url: "https://www.score.org", cost: "Free" } }
  ],
  "IT Support Specialist" => [
    { name: "Google IT Support Professional Certificate", resource_type: "remote_learning",
      details: { provider: "Google / Coursera", description: "Online certificate program covering troubleshooting, networking, security, and system administration. No experience required.", url: "https://www.coursera.org", cost: "~$49/month (financial aid available)" } },
    { name: "Per Scholas Richmond", resource_type: "tuition_assistance",
      details: { provider: "Per Scholas", description: "Free IT training and professional development for underserved communities. Includes CompTIA certification and job placement.", url: "https://perscholas.org", cost: "Free" } },
    { name: "Capital One Tech Training Partnership", resource_type: "apprenticeship",
      details: { provider: "Capital One (Richmond HQ)", description: "Technology apprenticeship and training programs through Capital One's Richmond headquarters campus.", cost: "Paid opportunity" } }
  ],
  "Welder" => [
    { name: "Reynolds CC Welding Certificate", resource_type: "community_college",
      details: { provider: "J. Sargeant Reynolds Community College", description: "Welding technology certificate with AWS certification prep. Hands-on training with modern equipment.", cost: "~$4,000 (workforce credential grant eligible)" } },
    { name: "Virginia Shipbuilding Apprenticeship", resource_type: "apprenticeship",
      details: { provider: "Newport News Shipbuilding / HII", description: "Paid welding apprenticeship at one of the largest shipbuilders in the US. Includes full benefits and advancement opportunities.", cost: "Free (paid apprenticeship)" } }
  ],
  "Licensed Practical Nurse (LPN)" => [
    { name: "J. Sargeant Reynolds CC Practical Nursing", resource_type: "community_college",
      details: { provider: "J. Sargeant Reynolds Community College", description: "One-year practical nursing program with clinical rotations at VCU Health and other Richmond hospitals.", url: "https://reynolds.edu", cost: "~$6,000 (financial aid available)" } },
    { name: "Virginia Nursing Scholarship Program", resource_type: "tuition_assistance",
      details: { provider: "Virginia Department of Health", description: "Scholarships for Virginia residents pursuing nursing education in exchange for service commitment.", cost: "Full tuition coverage available" } }
  ],
  "Real Estate Agent" => [
    { name: "Moseley Real Estate Schools", resource_type: "remote_learning",
      details: { provider: "Moseley Real Estate Schools", description: "Virginia-approved pre-license real estate courses available online and in-person in Richmond.", url: "https://www.moseley.org", cost: "~$400-$600" } },
    { name: "Richmond Association of REALTORS Mentorship", resource_type: "apprenticeship",
      details: { provider: "Richmond Association of REALTORS", description: "New agent mentorship program pairing you with experienced Richmond real estate professionals.", cost: "Free (membership required)" } }
  ],
  "Home Inspector" => [
    { name: "AHIT Home Inspection Training", resource_type: "remote_learning",
      details: { provider: "American Home Inspectors Training", description: "Online and field training for home inspection certification. Self-paced with hands-on components.", url: "https://www.ahit.com", cost: "~$700-$1,500" } },
    { name: "Virginia DPOR Licensing Support", resource_type: "tuition_assistance",
      details: { provider: "VA Department of Professional and Occupational Regulation", description: "Guidance and resources for obtaining your Virginia Home Inspector license. Includes approved training provider list.", url: "https://www.dpor.virginia.gov", cost: "License fee: ~$200" } }
  ]
}

childcare_resource = {
  name: "Virginia Child Care Subsidy Program",
  resource_type: "childcare_support",
  details: {
    provider: "Virginia Department of Social Services",
    description: "Financial assistance for childcare while you attend training or start a new career. Available to eligible Virginia families.",
    url: "https://www.dss.virginia.gov",
    cost: "Income-based (may be free)"
  }
}

resources_data.each do |career_name, resources|
  career = Career.find_by!(name: career_name)
  resources.each do |r|
    CareerResource.find_or_create_by!(career: career, name: r[:name]) do |cr|
      cr.assign_attributes(r)
    end
  end
  CareerResource.find_or_create_by!(career: career, name: childcare_resource[:name]) do |cr|
    cr.assign_attributes(childcare_resource)
  end
end

puts "Created #{CareerResource.count} career resources"