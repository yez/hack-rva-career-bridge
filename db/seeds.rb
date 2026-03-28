# Admin User
User.find_or_create_by!(email: 'yesbeckjs@gmail.com') do |user|
  user.password = 'test1234'
  user.password_confirmation = 'test1234'
  user.admin = true
end

# Questions
Question.destroy_all

questions_data = [
  {
    body: "Where do you like to work?",
    question_type: "multiple_choice",
    options: { choices: ["Always Indoors", "Mostly Indoors", "Indoors & Outdoors", "Mostly Outdoors", "Always Outdoors"] },
    position: 1
  },
  {
    body: "Where are you willing and able to travel?",
    question_type: "multiple_choice",
    options: { choices: ["My Neighborhood", "My Community", "Anywhere in RVA", "Across Virginia", "Across the U.S."] },
    position: 2
  },
  {
    body: "How do you like to work?",
    question_type: "multiple_choice",
    options: { choices: ["All by myself", "Mostly alone", "Both", "Mostly with others", "Always in a group"] },
    position: 3
  },
  {
    body: "How much money would make your life comfortable?",
    question_type: "multiple_choice",
    options: {
      choices: [
        "$19/hr $40,000/year",
        "$24/hr $50,000/year",
        "$29/hr $60,000/year",
        "$34/hr $70,000/year",
        "$38/hr $80,000/year"
      ],
      other: { type: "range", min: 80000, max: 200000, step: 10000, label: "Other" }
    },
    position: 4
  },
  {
    body: "What do you want most in a new career?",
    question_type: "multiselect",
    options: {
      choices: [
        "Stability", "Good Pay", "Opportunity", "Challenge", "Overtime", "Set Schedule",
        "Comfort", "Travel", "Union", "Day Shift", "Help People", "Doing Good"
      ]
    },
    position: 5
  },
  {
    body: "What has stopped you from getting a career in Skilled Trades?",
    question_type: "multiselect",
    options: {
      choices: [
        "Accessibility", "Education", "Finances", "Health", "Language",
        "Reputation", "Time", "Transportation", "Personal Safety Concerns"
      ]
    },
    position: 6
  },
  {
    body: "What job skills and experience do you have?",
    question_type: "free_text",
    options: {},
    position: 7
  }
]

questions_data.each do |q|
  Question.create!(q)
end

puts "Created #{Question.count} questions"

# Careers
Career.destroy_all
CareerResource.destroy_all

careers_data = [
  {
    name: "Electrician",
    description: "Install, maintain, and repair electrical systems in homes, businesses, and industrial facilities. Electricians are in high demand as buildings modernize and renewable energy grows.",
    career_attributes: {
      earning_potential: 60820, entry_salary: 47460, mid_salary: 60820, senior_salary: 72790,
      job_growth: "high", trending: true, jobs_added_per_year: 73500,
      schooling_requirements: "Apprenticeship (4-5 years)", apprenticeship_available: true,
      work_style: "hands_on", team_size: "small", environment: "mixed",
      requires_additional_school: true, commitment_level: "high",
      rva_employment: 3300, rva_median_wage: 60820, rva_location_quotient: 1.05,
      growth_rate_percent: 9.5, annual_openings: 81,
      education_level: "apprenticeship", demand_outlook: "strong_now",
      rva_demand_note: "Virginia's electrical workforce is aging out. IBEW Local 666 actively recruiting. Renewable energy mandates adding demand."
    }
  },
  {
    name: "Web Developer",
    description: "Build and maintain websites and web applications. Front-end, back-end, or full-stack roles are available across nearly every industry with strong remote work options.",
    career_attributes: {
      earning_potential: 105850, entry_salary: 82690, mid_salary: 105850, senior_salary: 122320,
      job_growth: "high", trending: true, jobs_added_per_year: 25500,
      schooling_requirements: "Bootcamp or self-taught (3-12 months)", apprenticeship_available: false,
      work_style: "analytical", team_size: "small", environment: "remote",
      requires_additional_school: false, commitment_level: "medium",
      rva_employment: 450, rva_median_wage: 105850, rva_location_quotient: 1.34,
      growth_rate_percent: 7.5, annual_openings: 5,
      education_level: "certificate", demand_outlook: "strong_now",
      rva_demand_note: "Richmond pays well above national average for web developers. Capital One and CarMax HQs drive tech demand. Strong remote work market."
    }
  },
  {
    name: "HVAC Technician",
    description: "Install, repair, and maintain heating, ventilation, and air conditioning systems. Essential work with year-round demand, especially in Virginia's climate.",
    career_attributes: {
      earning_potential: 59490, entry_salary: 48130, mid_salary: 59490, senior_salary: 67460,
      job_growth: "high", trending: true, jobs_added_per_year: 38000,
      schooling_requirements: "Trade school (6-12 months) + apprenticeship", apprenticeship_available: true,
      work_style: "hands_on", team_size: "small", environment: "mixed",
      requires_additional_school: true, commitment_level: "medium",
      rva_employment: 2430, rva_median_wage: 59490, rva_location_quotient: 1.45,
      growth_rate_percent: 8.1, annual_openings: 40,
      education_level: "postsecondary_nondegree", demand_outlook: "strong_now",
      rva_demand_note: "Richmond has 45% more HVAC jobs per capita than the national average. Virginia's hot summers and cold winters mean year-round demand."
    }
  },
  {
    name: "Dental Hygienist",
    description: "Clean teeth, examine patients for oral diseases, and provide preventive dental care. A stable career with flexible scheduling and good work-life balance.",
    career_attributes: {
      earning_potential: 97570, entry_salary: 94380, mid_salary: 97570, senior_salary: 103530,
      job_growth: "medium", trending: false, jobs_added_per_year: 10100,
      schooling_requirements: "Associate's degree (2 years)", apprenticeship_available: false,
      work_style: "social", team_size: "small", environment: "office",
      requires_additional_school: true, commitment_level: "high",
      rva_employment: 550, rva_median_wage: 97570, rva_location_quotient: 0.59,
      growth_rate_percent: 7.0, annual_openings: 15,
      education_level: "associate", demand_outlook: "stable",
      rva_demand_note: "Richmond dental hygienists earn significantly above the national median of $94K. Fewer positions locally but high pay and flexible hours."
    }
  },
  {
    name: "CDL Truck Driver",
    description: "Transport goods across the region or country. High demand, quick entry, and immediate earning potential with options for local or long-haul routes.",
    career_attributes: {
      earning_potential: 62140, entry_salary: 47300, mid_salary: 62140, senior_salary: 70760,
      job_growth: "high", trending: true, jobs_added_per_year: 68200,
      schooling_requirements: "CDL training (3-8 weeks)", apprenticeship_available: false,
      work_style: "independent", team_size: "alone", environment: "outdoors",
      requires_additional_school: false, commitment_level: "low",
      rva_employment: 13080, rva_median_wage: 62140, rva_location_quotient: 1.49,
      growth_rate_percent: 4.0, annual_openings: 238,
      education_level: "postsecondary_nondegree", demand_outlook: "strong_now",
      rva_demand_note: "Richmond is a major logistics hub with I-95 and I-64 corridors. 13,000+ truck drivers employed locally with 238 openings per year — the highest volume career in the region."
    }
  },
  {
    name: "Cybersecurity Analyst",
    description: "Protect computer systems and networks from digital attacks. One of the fastest-growing fields with strong remote opportunities and high demand.",
    career_attributes: {
      earning_potential: 123680, entry_salary: 91310, mid_salary: 123680, senior_salary: 151920,
      job_growth: "high", trending: true, jobs_added_per_year: 35000,
      schooling_requirements: "Certifications + self-study (6-18 months)", apprenticeship_available: false,
      work_style: "analytical", team_size: "large", environment: "office",
      requires_additional_school: false, commitment_level: "medium",
      rva_employment: 1550, rva_median_wage: 123680, rva_location_quotient: 2.04,
      growth_rate_percent: 28.5, annual_openings: 16,
      education_level: "certificate", demand_outlook: "invest_for_growth",
      rva_demand_note: "Richmond has DOUBLE the national concentration of cybersecurity jobs. Capital One, federal agencies, and defense contractors drive demand. 28.5% growth means investing in certs now pays off big."
    }
  },
  {
    name: "Plumber",
    description: "Install and repair pipes and fixtures for water, gas, and drainage systems. Skilled trade with strong job security and entrepreneurial potential.",
    career_attributes: {
      earning_potential: 58810, entry_salary: 48180, mid_salary: 58810, senior_salary: 66230,
      job_growth: "medium", trending: true, jobs_added_per_year: 21800,
      schooling_requirements: "Apprenticeship (4-5 years)", apprenticeship_available: true,
      work_style: "hands_on", team_size: "small", environment: "mixed",
      requires_additional_school: true, commitment_level: "high",
      rva_employment: 2060, rva_median_wage: 58810, rva_location_quotient: 1.07,
      growth_rate_percent: 4.5, annual_openings: 44,
      education_level: "apprenticeship", demand_outlook: "strong_now",
      rva_demand_note: "Richmond's growing suburbs and aging infrastructure keep plumbers in steady demand. UA Local 540 offers paid apprenticeships."
    }
  },
  {
    name: "Medical Coder",
    description: "Translate healthcare diagnoses, procedures, and equipment into universal codes for billing and records. Fully remote-friendly with steady demand.",
    career_attributes: {
      earning_potential: 53860, entry_salary: 42590, mid_salary: 53860, senior_salary: 62750,
      job_growth: "medium", trending: false, jobs_added_per_year: 9200,
      schooling_requirements: "Certificate program (6-12 months)", apprenticeship_available: false,
      work_style: "analytical", team_size: "alone", environment: "remote",
      requires_additional_school: false, commitment_level: "medium",
      rva_employment: 1160, rva_median_wage: 53860, rva_location_quotient: 1.46,
      growth_rate_percent: 7.1, annual_openings: 14,
      education_level: "postsecondary_nondegree", demand_outlook: "strong_now",
      rva_demand_note: "Richmond has 46% more medical records jobs per capita than average. VCU Health system and multiple hospital networks create steady demand for coders."
    }
  },
  {
    name: "Pharmacy Technician",
    description: "Assist pharmacists in dispensing medication and managing inventory. Quick entry into healthcare with opportunities for advancement.",
    career_attributes: {
      earning_potential: 42980, entry_salary: 37270, mid_salary: 42980, senior_salary: 46940,
      job_growth: "medium", trending: false, jobs_added_per_year: 12600,
      schooling_requirements: "Certificate or on-the-job training (3-12 months)", apprenticeship_available: false,
      work_style: "social", team_size: "small", environment: "office",
      requires_additional_school: false, commitment_level: "low",
      rva_employment: 2120, rva_median_wage: 42980, rva_location_quotient: 1.02,
      growth_rate_percent: 6.4, annual_openings: 49,
      education_level: "hs_diploma", demand_outlook: "strong_now",
      rva_demand_note: "Over 2,100 pharmacy techs employed locally with 49 openings per year. Quick entry — many employers train on the job."
    }
  },
  {
    name: "Graphic Designer",
    description: "Create visual content for print, web, and social media. Combine creativity with technology to communicate ideas through design.",
    career_attributes: {
      earning_potential: 68450, entry_salary: 49030, mid_salary: 68450, senior_salary: 84060,
      job_growth: "low", trending: false, jobs_added_per_year: 5500,
      schooling_requirements: "Certificate, bootcamp, or self-taught (3-12 months)", apprenticeship_available: false,
      work_style: "creative", team_size: "small", environment: "remote",
      requires_additional_school: false, commitment_level: "medium",
      rva_employment: 960, rva_median_wage: 68450, rva_location_quotient: 1.06,
      growth_rate_percent: 2.1, annual_openings: 20,
      education_level: "certificate", demand_outlook: "stable",
      rva_demand_note: "Richmond's advertising and marketing agencies sustain above-average graphic designer employment. Pay is $16K above the national median."
    }
  },
  {
    name: "CNC Machinist",
    description: "Operate computer-controlled machines to produce precision metal or plastic parts. Essential manufacturing role with growing automation integration.",
    career_attributes: {
      earning_potential: 66980, entry_salary: 51030, mid_salary: 66980, senior_salary: 81240,
      job_growth: "medium", trending: true, jobs_added_per_year: 15200,
      schooling_requirements: "Trade school or community college (6-24 months)", apprenticeship_available: true,
      work_style: "hands_on", team_size: "small", environment: "workshop",
      requires_additional_school: true, commitment_level: "medium",
      rva_employment: 710, rva_median_wage: 66980, rva_location_quotient: 0.56,
      growth_rate_percent: 0.0, annual_openings: 30,
      education_level: "hs_diploma", demand_outlook: "stable",
      rva_demand_note: "Fewer machinist positions in RVA than average, but those that exist pay $17K above the national median. Quality over quantity."
    }
  },
  {
    name: "Paralegal",
    description: "Assist lawyers with legal research, document preparation, and case management. A professional career path without the cost of law school.",
    career_attributes: {
      earning_potential: 61770, entry_salary: 48060, mid_salary: 61770, senior_salary: 72660,
      job_growth: "medium", trending: false, jobs_added_per_year: 10400,
      schooling_requirements: "Associate's degree or certificate (1-2 years)", apprenticeship_available: false,
      work_style: "analytical", team_size: "small", environment: "office",
      requires_additional_school: true, commitment_level: "medium",
      rva_employment: 1930, rva_median_wage: 61770, rva_location_quotient: 1.24,
      growth_rate_percent: 0.2, annual_openings: 39,
      education_level: "associate", demand_outlook: "stable",
      rva_demand_note: "Richmond's state government, federal courts, and law firms create 24% more paralegal jobs per capita than average. Nearly 2,000 employed locally."
    }
  },
  {
    name: "Solar Panel Installer",
    description: "Install and maintain solar energy systems on rooftops and other structures. The single fastest-growing occupation in America as clean energy expands.",
    career_attributes: {
      earning_potential: 51560, entry_salary: 48280, mid_salary: 51560, senior_salary: 54900,
      job_growth: "high", trending: true, jobs_added_per_year: 3800,
      schooling_requirements: "On-the-job training or short course (1-3 months)", apprenticeship_available: true,
      work_style: "hands_on", team_size: "small", environment: "outdoors",
      requires_additional_school: false, commitment_level: "low",
      rva_employment: 340, rva_median_wage: 51560, rva_location_quotient: 2.88,
      growth_rate_percent: 42.1, annual_openings: 4,
      education_level: "hs_diploma", demand_outlook: "invest_for_growth",
      rva_demand_note: "Richmond has nearly TRIPLE the national concentration of solar jobs. Virginia Clean Economy Act mandates massive renewable buildout. 42% growth rate — the fastest of any career. Start now, ride the wave."
    }
  },
  {
    name: "EMT / Paramedic",
    description: "Provide emergency medical care and transport patients. A meaningful career helping people in critical moments with clear advancement paths.",
    career_attributes: {
      earning_potential: 45730, entry_salary: 38610, mid_salary: 45730, senior_salary: 48630,
      job_growth: "high", trending: true, jobs_added_per_year: 18700,
      schooling_requirements: "EMT certificate (3-6 months), Paramedic (1-2 years)", apprenticeship_available: false,
      work_style: "social", team_size: "small", environment: "mixed",
      requires_additional_school: true, commitment_level: "medium",
      rva_employment: 540, rva_median_wage: 45730, rva_location_quotient: 0.71,
      growth_rate_percent: 5.1, annual_openings: 14,
      education_level: "postsecondary_nondegree", demand_outlook: "strong_now",
      rva_demand_note: "Richmond Ambulance Authority and county fire departments are actively hiring. Gateway career that can lead to nursing or physician assistant paths."
    }
  },
  {
    name: "Bookkeeper",
    description: "Manage financial records, process transactions, and maintain accounts for businesses. Remote-friendly with flexible hours and steady demand.",
    career_attributes: {
      earning_potential: 50610, entry_salary: 41130, mid_salary: 50610, senior_salary: 58780,
      job_growth: "low", trending: false, jobs_added_per_year: 4400,
      schooling_requirements: "Certificate or associate's (3-12 months)", apprenticeship_available: false,
      work_style: "analytical", team_size: "alone", environment: "remote",
      requires_additional_school: false, commitment_level: "low",
      rva_employment: 6420, rva_median_wage: 50610, rva_location_quotient: 1.04,
      growth_rate_percent: -5.8, annual_openings: 170,
      education_level: "certificate", demand_outlook: "stable",
      rva_demand_note: "Despite declining growth, Richmond still has 6,400+ bookkeepers and 170 openings per year due to turnover. Remote-friendly and low-barrier entry."
    }
  },
  {
    name: "IT Support Specialist",
    description: "Help organizations and individuals with computer hardware and software problems. A great entry point into the technology industry.",
    career_attributes: {
      earning_potential: 61650, entry_salary: 47010, mid_salary: 61650, senior_salary: 73440,
      job_growth: "high", trending: true, jobs_added_per_year: 56400,
      schooling_requirements: "Certifications (CompTIA A+, 2-6 months)", apprenticeship_available: false,
      work_style: "analytical", team_size: "large", environment: "office",
      requires_additional_school: false, commitment_level: "low",
      rva_employment: 2520, rva_median_wage: 61650, rva_location_quotient: 0.85,
      growth_rate_percent: -3.7, annual_openings: 41,
      education_level: "certificate", demand_outlook: "strong_now",
      rva_demand_note: "2,500+ IT support specialists in Richmond. Gateway to cybersecurity, cloud, and other high-paying tech careers. Per Scholas offers free training locally."
    }
  },
  {
    name: "Welder",
    description: "Join metal parts together using heat and pressure. Essential across construction, manufacturing, and infrastructure projects.",
    career_attributes: {
      earning_potential: 59500, entry_salary: 46930, mid_salary: 59500, senior_salary: 65860,
      job_growth: "medium", trending: true, jobs_added_per_year: 16400,
      schooling_requirements: "Trade school (6-12 months) or apprenticeship", apprenticeship_available: true,
      work_style: "hands_on", team_size: "small", environment: "workshop",
      requires_additional_school: true, commitment_level: "medium",
      rva_employment: 1240, rva_median_wage: 59500, rva_location_quotient: 0.69,
      growth_rate_percent: 2.2, annual_openings: 46,
      education_level: "hs_diploma", demand_outlook: "stable",
      rva_demand_note: "Richmond has fewer welders per capita than average, but pays $11K above the national median. Newport News Shipbuilding offers paid apprenticeships within driving distance."
    }
  },
  {
    name: "Licensed Practical Nurse (LPN)",
    description: "Provide basic nursing care under the supervision of registered nurses and doctors. A fast track into healthcare with strong job security.",
    career_attributes: {
      earning_potential: 64010, entry_salary: 57630, mid_salary: 64010, senior_salary: 71060,
      job_growth: "medium", trending: false, jobs_added_per_year: 29500,
      schooling_requirements: "LPN program (1 year)", apprenticeship_available: false,
      work_style: "social", team_size: "large", environment: "office",
      requires_additional_school: true, commitment_level: "medium",
      rva_employment: 2720, rva_median_wage: 64010, rva_location_quotient: 1.01,
      growth_rate_percent: 2.6, annual_openings: 54,
      education_level: "postsecondary_nondegree", demand_outlook: "strong_now",
      rva_demand_note: "2,700+ LPNs employed in Richmond with steady openings. VCU Health and Bon Secours are major employers. Stepping stone to RN or nurse practitioner."
    }
  },
  {
    name: "Real Estate Agent",
    description: "Help people buy, sell, and rent properties. Flexible, entrepreneurial career with uncapped earning potential based on your hustle.",
    career_attributes: {
      earning_potential: 72700, entry_salary: 48730, mid_salary: 72700, senior_salary: 83150,
      job_growth: "medium", trending: false, jobs_added_per_year: 14700,
      schooling_requirements: "Pre-license course (2-4 months)", apprenticeship_available: false,
      work_style: "social", team_size: "alone", environment: "mixed",
      requires_additional_school: false, commitment_level: "low",
      rva_employment: 630, rva_median_wage: 72700, rva_location_quotient: 0.78,
      growth_rate_percent: 3.1, annual_openings: 37,
      education_level: "hs_diploma", demand_outlook: "stable",
      rva_demand_note: "Richmond's real estate market is active with steady growth in suburbs. Commission-based income means your earnings reflect your effort."
    }
  },
  {
    name: "Home Inspector",
    description: "Evaluate the condition of residential properties for buyers and sellers. Independent work with flexible scheduling and growing demand.",
    career_attributes: {
      earning_potential: 72750, entry_salary: 59580, mid_salary: 72750, senior_salary: 79800,
      job_growth: "medium", trending: true, jobs_added_per_year: 5700,
      schooling_requirements: "Training + state license (2-4 months)", apprenticeship_available: false,
      work_style: "independent", team_size: "alone", environment: "mixed",
      requires_additional_school: false, commitment_level: "low",
      rva_employment: 850, rva_median_wage: 72750, rva_location_quotient: 1.46,
      growth_rate_percent: 3.0, annual_openings: 10,
      education_level: "hs_diploma", demand_outlook: "stable",
      rva_demand_note: "Richmond has 46% more building inspectors per capita than average. Older housing stock in the city means steady inspection demand."
    }
  },
  # ── NEW CAREERS BASED ON DEMAND ANALYSIS ──────────────────────────────
  {
    name: "Medical Assistant",
    description: "Take vital signs, prepare patients for exams, and handle clinical and administrative tasks in doctors' offices and clinics. The fastest on-ramp into healthcare above a living wage.",
    career_attributes: {
      earning_potential: 40900, entry_salary: 37350, mid_salary: 40900, senior_salary: 44030,
      job_growth: "high", trending: true, jobs_added_per_year: 112300,
      schooling_requirements: "Certificate program (6-12 months)", apprenticeship_available: false,
      work_style: "social", team_size: "small", environment: "office",
      requires_additional_school: false, commitment_level: "low",
      rva_employment: 2740, rva_median_wage: 40900, rva_location_quotient: 0.82,
      growth_rate_percent: 12.5, annual_openings: 112,
      education_level: "postsecondary_nondegree", demand_outlook: "invest_for_growth",
      rva_demand_note: "2,700+ medical assistants in Richmond across VCU Health, HCA, and Bon Secours. 12.5% growth rate with 112 openings per year nationally. Lowest-barrier healthcare career above $40K."
    }
  },
  {
    name: "Industrial Machinery Mechanic",
    description: "Maintain, troubleshoot, and repair factory equipment and production machinery. High-skill hands-on work with excellent pay and no degree required.",
    career_attributes: {
      earning_potential: 68650, entry_salary: 57960, mid_salary: 68650, senior_salary: 81700,
      job_growth: "high", trending: true, jobs_added_per_year: 45700,
      schooling_requirements: "High school diploma + on-the-job training (1-2 years)", apprenticeship_available: true,
      work_style: "hands_on", team_size: "small", environment: "workshop",
      requires_additional_school: false, commitment_level: "medium",
      rva_employment: 1900, rva_median_wage: 68650, rva_location_quotient: 1.06,
      growth_rate_percent: 16.1, annual_openings: 46,
      education_level: "hs_diploma", demand_outlook: "invest_for_growth",
      rva_demand_note: "16% growth rate — automation creates MORE mechanic jobs, not fewer. Richmond's manufacturing corridor in Henrico and Chesterfield drives demand. Best wage-to-barrier ratio of any trade."
    }
  },
  {
    name: "Carpenter",
    description: "Build, install, and repair structures and fixtures made of wood and other materials. From framing houses to custom finish work, a versatile trade with multiple specializations.",
    career_attributes: {
      earning_potential: 51780, entry_salary: 45140, mid_salary: 51780, senior_salary: 58710,
      job_growth: "medium", trending: true, jobs_added_per_year: 74100,
      schooling_requirements: "Apprenticeship (3-4 years) or on-the-job training", apprenticeship_available: true,
      work_style: "hands_on", team_size: "small", environment: "outdoors",
      requires_additional_school: false, commitment_level: "medium",
      rva_employment: 2910, rva_median_wage: 51780, rva_location_quotient: 0.99,
      growth_rate_percent: 4.5, annual_openings: 74,
      education_level: "hs_diploma", demand_outlook: "strong_now",
      rva_demand_note: "Nearly 3,000 carpenters employed in Richmond with 74 openings per year. Residential construction booming in Chesterfield, Henrico, and Hanover counties."
    }
  },
  {
    name: "Automotive Service Technician",
    description: "Diagnose, repair, and maintain cars and light trucks. Modern vehicles need technicians who can work with computers and electronics as much as wrenches.",
    career_attributes: {
      earning_potential: 57620, entry_salary: 39200, mid_salary: 57620, senior_salary: 65190,
      job_growth: "medium", trending: true, jobs_added_per_year: 70000,
      schooling_requirements: "Trade school or employer training (6-12 months)", apprenticeship_available: true,
      work_style: "hands_on", team_size: "small", environment: "workshop",
      requires_additional_school: false, commitment_level: "medium",
      rva_employment: 2830, rva_median_wage: 57620, rva_location_quotient: 0.97,
      growth_rate_percent: 4.2, annual_openings: 70,
      education_level: "postsecondary_nondegree", demand_outlook: "strong_now",
      rva_demand_note: "2,800+ auto technicians in Richmond. EV transition is creating demand for technicians with electrical and computer skills. Dealerships and independent shops both hiring."
    }
  },
  {
    name: "Construction Laborer",
    description: "Perform physical tasks on construction sites — loading, digging, scaffolding, demolition, and cleanup. The fastest entry into a $40K+ career with zero education requirements.",
    career_attributes: {
      earning_potential: 41260, entry_salary: 36860, mid_salary: 41260, senior_salary: 45560,
      job_growth: "high", trending: true, jobs_added_per_year: 129400,
      schooling_requirements: "No formal education — on-the-job training", apprenticeship_available: false,
      work_style: "hands_on", team_size: "large", environment: "outdoors",
      requires_additional_school: false, commitment_level: "low",
      rva_employment: 4740, rva_median_wage: 41260, rva_location_quotient: 1.06,
      growth_rate_percent: 7.3, annual_openings: 129,
      education_level: "none", demand_outlook: "strong_now",
      rva_demand_note: "4,700+ construction laborers in Richmond — the largest accessible workforce pipeline. No education required. Often a stepping stone to electrician, plumber, or carpenter apprenticeships."
    }
  },
  {
    name: "Physical Therapist Assistant",
    description: "Help patients recover from injuries and manage chronic conditions through exercises and therapeutic techniques, under the direction of a physical therapist.",
    career_attributes: {
      earning_potential: 73170, entry_salary: 61740, mid_salary: 73170, senior_salary: 83160,
      job_growth: "high", trending: true, jobs_added_per_year: 19800,
      schooling_requirements: "Associate's degree (2 years)", apprenticeship_available: false,
      work_style: "social", team_size: "small", environment: "office",
      requires_additional_school: true, commitment_level: "high",
      rva_employment: 430, rva_median_wage: 73170, rva_location_quotient: 0.95,
      growth_rate_percent: 22.0, annual_openings: 20,
      education_level: "associate", demand_outlook: "invest_for_growth",
      rva_demand_note: "22% growth rate — one of the fastest-growing healthcare careers. Two-year degree for a $73K career. Aging population and Medicare expansion driving explosive demand."
    }
  },
  {
    name: "Respiratory Therapist",
    description: "Treat patients with breathing difficulties — from premature infants to adults with chronic lung disease. Work in hospitals, clinics, and home health settings.",
    career_attributes: {
      earning_potential: 80550, entry_salary: 71940, mid_salary: 80550, senior_salary: 90990,
      job_growth: "high", trending: true, jobs_added_per_year: 8800,
      schooling_requirements: "Associate's degree (2 years)", apprenticeship_available: false,
      work_style: "social", team_size: "large", environment: "office",
      requires_additional_school: true, commitment_level: "high",
      rva_employment: 560, rva_median_wage: 80550, rva_location_quotient: 0.97,
      growth_rate_percent: 12.1, annual_openings: 9,
      education_level: "associate", demand_outlook: "invest_for_growth",
      rva_demand_note: "12% growth rate with $80K median pay for just a 2-year degree — one of the best returns on education investment. VCU Health and HCA hospitals are major employers."
    }
  },
  {
    name: "Diesel / Heavy Vehicle Mechanic",
    description: "Inspect, repair, and maintain diesel engines and heavy vehicles — trucks, buses, and construction equipment. Critical infrastructure role with strong job security.",
    career_attributes: {
      earning_potential: 59390, entry_salary: 48020, mid_salary: 59390, senior_salary: 67480,
      job_growth: "medium", trending: true, jobs_added_per_year: 26500,
      schooling_requirements: "High school diploma + on-the-job training (6-12 months)", apprenticeship_available: true,
      work_style: "hands_on", team_size: "small", environment: "workshop",
      requires_additional_school: false, commitment_level: "medium",
      rva_employment: 1380, rva_median_wage: 59390, rva_location_quotient: 1.13,
      growth_rate_percent: 2.4, annual_openings: 27,
      education_level: "hs_diploma", demand_outlook: "strong_now",
      rva_demand_note: "Richmond has 13% more diesel mechanics per capita than average — driven by the I-95 trucking corridor. Pairs naturally with CDL driving for career flexibility."
    }
  },
  {
    name: "Psychiatric Technician",
    description: "Provide care and support to people with mental illness or developmental disabilities in hospitals, residential facilities, and community programs.",
    career_attributes: {
      earning_potential: 45950, entry_salary: 38210, mid_salary: 45950, senior_salary: 48060,
      job_growth: "high", trending: true, jobs_added_per_year: 15900,
      schooling_requirements: "Postsecondary certificate (3-12 months)", apprenticeship_available: false,
      work_style: "social", team_size: "large", environment: "office",
      requires_additional_school: false, commitment_level: "medium",
      rva_employment: 760, rva_median_wage: 45950, rva_location_quotient: 1.31,
      growth_rate_percent: 20.0, annual_openings: 16,
      education_level: "postsecondary_nondegree", demand_outlook: "invest_for_growth",
      rva_demand_note: "20% growth rate with Richmond having 31% more psych tech jobs than average. Behavioral health crisis is driving massive expansion. Quick entry with meaningful work helping people."
    }
  },
  {
    name: "Data Scientist",
    description: "Analyze complex data to help organizations make better decisions. Use statistics, programming, and machine learning to find patterns and solve problems.",
    career_attributes: {
      earning_potential: 127090, entry_salary: 96060, mid_salary: 127090, senior_salary: 153730,
      job_growth: "high", trending: true, jobs_added_per_year: 23400,
      schooling_requirements: "Bootcamp or self-taught (6-18 months) with portfolio", apprenticeship_available: false,
      work_style: "analytical", team_size: "small", environment: "remote",
      requires_additional_school: false, commitment_level: "high",
      rva_employment: 880, rva_median_wage: 127090, rva_location_quotient: 0.89,
      growth_rate_percent: 33.5, annual_openings: 23,
      education_level: "bachelor", demand_outlook: "invest_for_growth",
      rva_demand_note: "33.5% growth rate — the second-fastest growing career. Capital One, CarMax, and other Richmond employers pay $127K median. Bootcamp pathways exist like Web Developer. Invest in learning Python and SQL now."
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
  ],
  "Medical Assistant" => [
    { name: "Reynolds CC Medical Assisting Certificate", resource_type: "community_college",
      details: { provider: "J. Sargeant Reynolds Community College", description: "Certificate program in medical assisting with clinical externships at local healthcare facilities. Prepares for CMA certification.", url: "https://reynolds.edu", cost: "~$4,000 (financial aid available)" } },
    { name: "Virginia Workforce Credential Grant", resource_type: "tuition_assistance",
      details: { provider: "State Council of Higher Education for Virginia", description: "Covers up to two-thirds of tuition for approved healthcare workforce training programs at Virginia community colleges.", url: "https://www.schev.edu", cost: "Pays up to 2/3 of tuition" } }
  ],
  "Industrial Machinery Mechanic" => [
    { name: "Brightpoint CC Industrial Maintenance Certificate", resource_type: "community_college",
      details: { provider: "Brightpoint Community College", description: "Certificate in industrial maintenance technology covering hydraulics, pneumatics, electrical systems, and PLCs. Evening classes available.", cost: "~$5,000/year (financial aid available)" } },
    { name: "Virginia Registered Apprenticeship", resource_type: "apprenticeship",
      details: { provider: "Virginia Department of Labor and Industry", description: "State-registered industrial mechanic apprenticeship programs with local manufacturers. Earn wages from day one while learning.", url: "https://www.doli.virginia.gov", cost: "Free (paid apprenticeship)" } }
  ],
  "Carpenter" => [
    { name: "Carpenters Union Local 210 Apprenticeship", resource_type: "apprenticeship",
      details: { provider: "United Brotherhood of Carpenters Local 210", description: "4-year paid apprenticeship combining classroom instruction with on-the-job training. Full benefits from day one.", cost: "Free (paid apprenticeship)" } },
    { name: "Habitat for Humanity Richmond - Volunteer to Career", resource_type: "apprenticeship",
      details: { provider: "Habitat for Humanity of Greater Richmond", description: "Gain hands-on construction experience through volunteer builds. Build your skills and network while helping the community.", cost: "Free" } }
  ],
  "Automotive Service Technician" => [
    { name: "Reynolds CC Automotive Technology", resource_type: "community_college",
      details: { provider: "J. Sargeant Reynolds Community College", description: "ASE-certified automotive technology program with hands-on training on modern vehicles. Day and evening schedules.", url: "https://reynolds.edu", cost: "~$5,000/year (financial aid available)" } },
    { name: "Employer-Sponsored ASE Training", resource_type: "apprenticeship",
      details: { provider: "Major dealerships and chains", description: "Many Richmond-area dealerships and auto chains offer paid training programs. Get your ASE certifications while earning a paycheck.", cost: "Free (employer-sponsored)" } }
  ],
  "Construction Laborer" => [
    { name: "Laborers' International Union Training", resource_type: "apprenticeship",
      details: { provider: "LIUNA Mid-Atlantic Region", description: "Union training programs for construction laborers covering safety, equipment operation, and specialty skills. No experience required.", cost: "Free (union membership)" } },
    { name: "Virginia Ready Initiative", resource_type: "tuition_assistance",
      details: { provider: "Virginia Ready", description: "Free workforce training and credential programs for Virginians entering construction and skilled trades. Includes job placement assistance.", url: "https://virginiaready.org", cost: "Free for eligible participants" } }
  ],
  "Physical Therapist Assistant" => [
    { name: "Reynolds CC Physical Therapist Assistant Program", resource_type: "community_college",
      details: { provider: "J. Sargeant Reynolds Community College", description: "CAPTE-accredited associate degree program with clinical rotations at Richmond-area hospitals and rehab centers.", url: "https://reynolds.edu", cost: "~$5,000/year (financial aid available)" } },
    { name: "Virginia Nursing and Allied Health Scholarships", resource_type: "tuition_assistance",
      details: { provider: "Virginia Department of Health", description: "Scholarships for Virginia residents pursuing allied health education including physical therapy assisting.", cost: "Up to $5,000 per year" } }
  ],
  "Respiratory Therapist" => [
    { name: "Reynolds CC Respiratory Therapy Program", resource_type: "community_college",
      details: { provider: "J. Sargeant Reynolds Community College", description: "CoARC-accredited associate degree program with clinical rotations at VCU Health and other Richmond hospitals.", url: "https://reynolds.edu", cost: "~$5,000/year (financial aid available)" } },
    { name: "Virginia Healthcare Workforce Scholarship", resource_type: "tuition_assistance",
      details: { provider: "Virginia Department of Health", description: "Financial assistance for Virginia residents entering high-demand healthcare fields including respiratory therapy.", cost: "Full or partial tuition coverage" } }
  ],
  "Diesel / Heavy Vehicle Mechanic" => [
    { name: "Reynolds CC Diesel Technology Certificate", resource_type: "community_college",
      details: { provider: "J. Sargeant Reynolds Community College", description: "Hands-on diesel technology training covering engine repair, electrical systems, and diagnostics. ASE prep included.", cost: "~$5,000/year (financial aid available)" } },
    { name: "Virginia Apprenticeship Council - Diesel Mechanic", resource_type: "apprenticeship",
      details: { provider: "Virginia Department of Labor", description: "State-registered diesel mechanic apprenticeship programs with trucking companies and fleet operators along the I-95 corridor.", url: "https://www.doli.virginia.gov", cost: "Free (paid apprenticeship)" } }
  ],
  "Psychiatric Technician" => [
    { name: "Virginia Community College Behavioral Health Certificate", resource_type: "community_college",
      details: { provider: "Virginia Community College System", description: "Certificate programs in behavioral health and human services. Prepares you for psychiatric technician and mental health aide positions.", cost: "~$3,000 (financial aid available)" } },
    { name: "Virginia DBHDS Training Programs", resource_type: "tuition_assistance",
      details: { provider: "Virginia Dept. of Behavioral Health and Developmental Services", description: "Free training and certification for individuals entering behavioral health careers through state facilities.", url: "https://dbhds.virginia.gov", cost: "Free for state facility employees" } }
  ],
  "Data Scientist" => [
    { name: "Google Data Analytics Certificate", resource_type: "remote_learning",
      details: { provider: "Google / Coursera", description: "Online certificate program covering data analysis, SQL, R, and Tableau. No experience required. Self-paced.", url: "https://www.coursera.org", cost: "~$49/month (financial aid available)" } },
    { name: "DataCamp / freeCodeCamp", resource_type: "remote_learning",
      details: { provider: "DataCamp / freeCodeCamp", description: "Free and affordable online courses in Python, SQL, statistics, and machine learning. Build a portfolio while you learn.", url: "https://www.freecodecamp.org", cost: "Free tier available" } },
    { name: "Virginia New Economy Workforce Credential Grant", resource_type: "tuition_assistance",
      details: { provider: "State Council of Higher Education for Virginia", description: "Covers up to two-thirds of tuition for approved data analytics and technology workforce training programs.", url: "https://www.schev.edu", cost: "Pays up to 2/3 of tuition" } }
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