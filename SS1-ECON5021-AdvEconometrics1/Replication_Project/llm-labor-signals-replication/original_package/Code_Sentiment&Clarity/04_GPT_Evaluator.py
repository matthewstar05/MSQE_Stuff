# ==== Cover-Letter & CV Evaluation: Fixed Version ============================
# 1) -------  EDIT YOUR SETTINGS  ----------------------------------------------
import os
BASE_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))  # ChatGPT_ReplicationPackage root
SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
KEY_FILE = os.path.join(SCRIPT_DIR, "openai_key.txt")
if os.path.exists(KEY_FILE):
    with open(KEY_FILE, "r") as f:
        key_content = f.read().strip()
    # Handle PowerShell format: $env:OPENAI_API_KEY="sk-..."
    if '="' in key_content:
        OPENAI_API_KEY = key_content.split('="', 1)[1].rstrip('"')
    else:
        OPENAI_API_KEY = key_content
else:
    OPENAI_API_KEY = os.environ.get("OPENAI_API_KEY", "")
if not OPENAI_API_KEY:
    raise ValueError("OpenAI API key not found. Place it in Code_Sentiment&Clarity/openai_key.txt or set OPENAI_API_KEY env var.")
INPUT_PATH = os.path.join(BASE_DIR, "Data", "Experiment_1", "1_Raw", "CL_Sentiment.xlsx")
OUTPUT_PATH = os.path.join(BASE_DIR, "Data", "Experiment_1", "2_Final", "CL_Sentiment_analyzed.xlsx")
# ------------------------------------------------------------------------------

# 2) -------  Set-up  -----------------------------------------------------------

import json
import re
import time
import pandas as pd
from tqdm.auto import tqdm
from openai import OpenAI

tqdm.pandas()

# Initialize OpenAI client
if not OPENAI_API_KEY:
    raise ValueError("Please set OPENAI_API_KEY environment variable")

client = OpenAI(api_key=OPENAI_API_KEY)

# 3) -------  RUBRIC & JOB DESCRIPTIONS  ---------------------------------------
rubric = """
Cover Letter Evaluation Form

Layout, Writing Quality, and Clarity
Low (0-4): Not professional in appearance; ...
Medium (4-7): Letter generally looks clear and professional; ...
High (7-10): Professional appearance; ...

Introduction
Low (0-4): Does not cover basic info; ...
Medium (4-7): Conveys basic information in an unengaging form; ...
High (7-10): Covers basic info and clearly connects person to the role.

Relevant Experiences and Demonstration of Skills
Low (0-4): Not enough/too much information; ...
Medium (4-7): Background laid out but not connected; ...
High (7-10): Clear narrative with specifics.

Motivation for Role and Alignment with Job
Low (0-4): Little discussion of motivation; ...
Medium (4-7): Decent but not coherent; ...
High (7-10): Strong, coherent motivation.

Closing
Low (0-4): Weak closing; ...
Medium (4-7): Unconvincing; ...
High (7-10): Strong and succinct.

CV Evaluation Form

Layout, Writing Quality, and Clarity
Low (0-4): Not professional; ...
Medium (4-7): Clear and professional; ...
High (7-10): Professional and well-phrased.

Education
Low (0-4): Below-average; ...
Medium (4-7): Average; ...
High (7-10): Top of cohort.

Experience
Low (0-4): Little relevant experience; ...
Medium (4-7): Some experience; ...
High (7-10): Strong relevant experience.

Extra-curricular
Low (0-4): None; ...
Medium (4-7): Some; ...
High (7-10): Strong involvement.
"""

# [Job descriptions dictionary remains the same...]
job_descriptions = {
    'Aegon': """Aegon Job Description
Junior Quant Portfolio Manager
As a Junior Quant Portfolio Manager focused on systematic investment strategies within the
Multi Asset & Solutions domain, you will combine strong analytical skills with an interest in
financial markets to contribute to the success of the group. The role will be varied and
provide the opportunity to gain exposure to the full range of activities within the team. The
team manages a wide range of investment strategies. Actively investing in global financial
markets across asset classes, including equities, bonds, FX and commodities.
Responsibilities will include:
- Supporting the team in efficiently managing and monitoring several large funds. This
will involve developing and improving investment models and managing the
portfolios on a daily basis.
- Research & development in creating and improving systematic investment strategies.
- Building strong relationships with global sales and marketing teams to aid in the
distribution and promotion of our multi-asset strategies, and maintaining a direct
line of communication with investment banks and other stakeholders.
- Supporting the Front Office in administrative and reporting requirements.
AEGON Asset Management
Aegon Asset Management (AAM) is a global, active investment manager. Investors worldwide
entrust our organization to manage approximately €345 billion on their behalf. AAM has
operations throughout the UK, Continental Europe, North America and Asia. Responsible
investing is a key element of our investment philosophy.
It's an exciting time to join Aegon Asset Management as we shape our future as a leading
global asset manager. Many initiatives are taking place across the business to support our
growth plans, scale assets under management and cement our leading position in the
market. The new pension agreement in the Netherlands is an important driver for this
growth. Pension fund boards are facing many challenges. They need to make decisions that
have a significant impact on many lives and ensure a balanced approach between rights and
obligations for the fund participants and sustainable investment of the assets.
As a business, we are committed to tuning into our changing world and clients' needs. It is
our mission to help our clients navigate their challenges. Our fiduciary management
capability supports clients by providing our insights in risks, trends and opportunities, asset
management strategies, manager selection capability and risk oversight. Additionally, the
wider Aegon group is well positioned to offer all solutions available for pension funds, such
as an APF, PPI or buyout options.
The current vacancy is a direct result of our growth plans as a company and the anticipated
further increase in demand for support from pension funds.
This is your future position because you have/are:
- Good communication skills, both verbally and in writing since your job involves
communicating with many different internal and external stakeholders.
- Proactive working attitude and sense of responsibility.
- Strong analytical skills: you are able to analyze and interpret dependencies between
several processes and identify and implement process improvements where needed.
- Passionate about financial markets, investments and working in an international
environment.

Moreover, you have the following qualifications:
- Degree in econometrics, finance, mathematics, and/or statistics or an equivalent
qualification with mathematical/quantitative background
- 0-3 years of investment related working experience
- Understanding of asset management and financial instruments (incl. derivatives)
- Programming skills in Python or R (professional experience is a plus)
- Experience with SQL and databases is a plus
- Fluency in English (both written and oral)
- CFA charterholder/willing to participate in this program
- Good sense of humour
What will you be getting?
- You will be earning a competitive monthly salary
- A healthy balance between working in and out of the office. And the possibility to
work (temporarily) from abroad (in agreement with your manager)
- Plenty of scope and budget for your personal development
- A minimum of 27 holiday days
- Reimbursement of your travel expenses
- An excellent pension scheme.
Enthusiastic? Apply Now!
Are you enthusiastic about this vacancy and do you think that Aegon is a good fit for you?
Then we invite you to apply.""",

    'Philips': """Graduate Development Program – Capability Track Finance
Our development program is a two-year journey to give you the time and space to get to know us
and grow as yourself. Your personal development is at the heart of it all.
Your assignments:
As a Philips GDP Finance Trainee there are several assignments available (location Amsterdam)
where you will be able to gain exposure across Accounting, Financial Planning C Analysis and
Business Partnering Domains.
Your key areas of responsibility include:
- analyzing business performance and advising key business stakeholders on course of
action
- establish and review business cases for commercial investments, new product
launches as well as analyzing project portfolio insights for trends and improvement
opportunities
- working with several selected markets, business or innovation units on (re)gaining
maximum value from existing assets as well as support in coordination of preparing and
aligning changes in the Finance processes related to findings in the responsibility area
- Run the month end closing and quarterly forecasting process for the ISC transformation
programs;
- Identify improvements to simplify and improve the reporting of the footprint programs;
- Assist the finance business partner Transformation C Strategy in managing the cost of
organization and the Supply Chain IT investment portfolio;
- Participate in the global Integrated Business Planning transformation program.
As a GDP trainee you will receive 2.5 years, full time employment contract with excellent
labour conditions.
You're the right fit if:
- Degree in Finance, Economics, Accounting or equivalent.
- Max 1 years of work experience straight after your graduation
- Excellent communication and influencing skills, a customer-first attitude, self-starter
with an entrepreneurial spirit, eager and ambitious
- International experience would be a benefit Business fluency in English
About the Graduate Development Program
What you choose to do with your career matters. And we know that. That's why we've designed
a program that's just right for you – we choose the best combination of experiences for your
development to nurture the future leader in you.
Our unique, accelerated two-year program gets you where you want to go – and who you want to
grow into. It means you can learn from the best and give your best.
With a learning journey that we've chosen to meet your career aspirations and contribute to our
mission, that guides you from day 1, so you get off to a flying start. To ensure that billions of lives
will be better thanks to you, our leaders of tomorrow.
So, let's get going. The work of your life begins here.
About Philips
We are a health technology company. We built our entire company around the belief that every
human matters, and we won't stop until everybody everywhere has access to the quality
healthcare that we all deserve. Do the work of your life to help the lives of others.

- Learn more about our business here.
- Discover our rich and exciting history here.
- Learn more about our purpose here.
If you're interested in this role and have many, but not all, of the experiences needed, we
encourage you to apply. You may still be the right candidate for this or other opportunities at
Philips. Learn more about our commitment to diversity and inclusion here.""",

    'PwC': """Are you a talented student in the final stage of your study programme? Or have you just completed a
master's degree (from a research university)? Are you eager to apply your knowledge of M&A in actual
practice? In that case, how about an Edge Deals traineeship with PwC? A flying start to your career!
What will you be doing?
The Edge Deals traineeship gives you the opportunity to develop into an all-round (international) deals
consultant within one and a half years. In the course, you'll be able to work within three of the nine
different competences or start in one certain team, building up your experience and broadening your
knowledge of the various challenges that are relevant at different stages of a transaction process. A
learning and development programme will also be customized especially for you to develop your
leadership skills and soft skills.
With around 300 professionals, PwC Deals has a solid market-leader position in the Netherlands. PwC
Deals (NL) is part of a wider European and global network of PwC firms, which enables cross-border
deals activity. It also draws extensively on the experience and knowledge of thousands of Deals
professionals throughout the world. The international network also provides international exchange
opportunities for our Edge trainees after their two-year programme.
Does this describe you?
● You have/currently enrolled in a degree from a research university in Finance, Business,
Economics, or a related discipline;
● You have above-average study results combined with ancillary activities;
● You are ambitious, proactive, analytical, good with figures, results-focused and flexible;
● You enjoy working in a team, have an eye for detail, and perform well under time pressure;
● You are keen to work with energetic colleagues in a diverse, dynamic environment;
● You have an interest in strategic issues, finance, mergers and acquisitions;
● You are fluent in English
This is what we offer you
At PwC, you will have the opportunity to be yourself, get the best out of yourself in a high-performance
organization and grow within our global network. As part of our team we offer:
● A competitive salary,attractive pension plan and the opportunity to grow;
● Customized training for professional growth and leadership development;
● Motivating work environment where collaboration with ambitious colleagues and recognition for
your contributions are highly valued;
● Comprehensive benefits including "well-being budget" for physical and mental health;
● Flexibility of hybrid working, including ergonomic home office and fixed expense allowance
including internet allowance;
● Attractive mobility options, including electric lease car, car waiver allowance and the possibility of
using different shared transport providers;
● 32 vacation days per year;
● Fun extras such as various informal company activities;
● YoungPwC: where young employees are given the opportunity to network and exchange
knowledge. The experience and tips of their colleagues greatly benefit young PwC professionals
and help them achieve their ambitions within PwC.
These are just a handful of our terms of employment. Find more information on our website.

Getting started at PwC
If you are interested in the Edge Deals traineeship and meet the required profile, then go ahead and
apply and upload a document in which you answer these three questions:
● Why do you want to work at PwC?
● Why the Edge Deals Traineeship?
● Why should we select you?""",

    'Ziggo': """Become a Discover Trainee
Set your expectations of three-piece suits, bad coffee and suspended ceilings aside and become a Discover Trainee at
VodafoneZiggo. While being surrounded by like-minded talent, you'll work on three exciting projects with
outstanding supervision.
With a master's in your pocket, more than grades on your CV and a digital mindset, this is the place to step up
your game, showcase your talent and learn a lot more in the process. The perfect kick-start to your career.
What to expect
Our trainees, who went before you, talk about the out-of-comfort challenge, favourite assignments, the best thing
about VodafoneZiggo and the most memorable moment of the traineeship.
The programme
From projects and initiatives that make our finance processes more efficient and effective, applying 'Generative AI'
and other smart digital solutions, to meeting ESG reporting criteria. There are all sorts of projects you might work on
during your traineeship. In addition, you will face a challenge outside your own field of expertise. Meanwhile, you
follow training modules from the development programme. And you can learn even more, thanks to the thousands
of Unlimited Learning courses for you to choose from.
How will you shape your path? Every six months, you immerse yourself in two days of training about your personal
and professional development. This is how you make your personal plan for the next six months. With your fellow
trainees. At a beautiful location in nature. In addition, you will work in subgroups on InterVision and receive one-on-
one coaching.
To help you on your adventure, you will be assigned a Buddy, a Line Manager and a Project Manager. You will work
together closely with other Trainees and if you get stuck, our Talent Manager will be on hand to help.
What we offer you
- Challenging projects, great colleagues and a whole lot of extras. From a first-class rail card to an annual
bonus to discounts on our products and services.
- Gross monthly salary of €3.467 based on a 40-hour working week, with growth potential.
- Annual bonus based on overall company performance.
- NS-Business Card of your choice. Travel first class for business and pleasure (at weekends too) for free.
- 20 holiday days per year. With the opportunity to buy extra days.
- A phone with a Vodafone plan. For personal use, too.
- Unlimited Learning: unlimited access to thousands of courses and workshops.
- A permanent employment contract.
- Win tickets to concerts at the Ziggo Dome, Ajax football matches and more.
- Discounts on Vodafone and Ziggo products and services.
- An adapted workplace and flexible hours to accommodate your needs, should you have a particular
disability.
- Tax deductions on expenses such as sports memberships.
- Work for a top brand and one of the Netherlands' biggest digital players.
- The option of working from home 2 or 3 days a week.
- Participate in our social and community projects, such as Online Masters and the Footprint Challenge.
- Very good (financial) arrangements. In the unfortunate event of becoming incapacitated, for instance.

- A pension scheme with additional savings options.
Trainee community
VodafoneZiggo trainees. All different, each with a unique talent and background. Together, you will form a tight-knit
community and experience great adventures. A boat trip through the Utrecht canals. An iftar dinner together. Three
days of skiing in the Alps. Playing Drag Queen Bingo. Or a trip to Vodafone Group in London. Young VodafoneZiggo,
your own Disco Squad and our employee networks (Women Connected, Queers Connected, Intercultural Connected,
Go Getters) arrange it all.
You'll find that your fellow trainees all have:
Boundless curiosity. You want to learn something new every day.
Analytic skills. You solve complex problems together.
Flexibility. Will it be plan A, B or C? You switch approach with ease to achieve your mutual objectives.
After your traineeship
What do you want to do after your traineeship? Take a job in Financial Planning & Analyses? Treasury & Business
Control? Or perhaps Real Estate Management? Or maybe you've become attracted to a totally different discipline.
After your 18-month traineeship, it's your call. Leverage your network to decide the best next step to take. Your
colleagues will be happy to offer advice over a coffee. Has a suitable position become available? Or will you create
the perfect opportunity of your own?
You and your manager will spar about your future at VodafoneZiggo. A future in which you can continue to grow and
develop in Finance (within Corporate Staff), both on the job and through the thousands of courses available on our
Unlimited Learning platform.
The traineeship tracks are – please select your preferred track:
Finance
Customer Operations
HR
Technology
Commercial
Strategy and Digital Transformation
Corporate Security
Data & AI""",

    'Rabobank': """Vacancy Global Traineeship
Which career path will you choose? With us you can go any way you want!
The Global Traineeship offers you the opportunity to discover your talents and to find out which role
within Rabobank suits you best. Do you want to work at a bank that feels responsible for its
customers and for society and gives you all the space you need to make a difference? Are you
someone who is always looking for new challenges and is not afraid to go outside of your comfort
zone? Have you completed a Master's degree and are you determined to make the world a better
place?
Discover the opportunities within the bank and challenge yourself in our Global Traineeship! During
this programme, you will get the chance to experience working in different departments and make
your contribution to a sustainable future.
Working at Rabobank
Working at a bank may not be the first thing on your mind. But have you ever considered that at our
bank in particular, you can contribute to a better world and make an impact from day one? For
example, by coming up with new ideas from your fresh perspective on the bank. You probably
already know that Rabobank is a financial services provider for more than 9.5 million customers in 40
countries. But we also take our responsibility to society very seriously. We do this in 101 ways. Very
concrete examples are:
- As sponsors of Kunstbende and Lowlands, we show that, in our view, culture is of great social
value.
- Rabobank is the largest Green Bank with 48% of all green funding in the Netherlands.
- We finance the education sector in the Netherlands with five hundred million euros a year.
Because good education is the foundation for the society of the future.
The Global Traineeship
The Global Traineeship offers you the chance to get to know the organisation and our departments in
16 months and to work with many different colleagues around the bank.
We offer you a unique 16-month experience with four rotations, giving you a comprehensive
perspective on our organisation. These rotations can take place in any department at the bank. We
will provide you with the first two assignments based on your educational background, interests and
learning goals. After that, it is up to you to choose where you prefer to do any further rotations!
In addition, personal development is central to the programme. Besides working within the various
departments, you will also work on improving yourself, both professionally and personally, through
coaching sessions and training courses. In addition, a buddy, a former trainee, will help you find your
own way within the bank and you will receive guidance from a talent manager and can talk with a
mentor.

During the Global Traineeship, you will build a large network. There are plenty of challenging projects
for you to focus on as a Global Trainee. You are the future of the bank. What will it look like? That is
up to you!
Here are some examples of rotations by current and former trainees:
- Originating green bonds.
- Helping clients with their energy transition projects.
- Project management within our innovation departments.
- Think of financing solutions to make homes more sustainable.
- Advising on mergers and acquisitions.
- Trade swaps.
After the 16 months, you will choose the position within Rabobank that suits you best.
What do we offer you?
Become the best version of yourself? We are happy to help you by focusing on your development
and investing in an environment in which you continue to learn. We give you space to innovate and
experiment. This way, we offer you plenty of growth opportunities, and help you exceed expectations
and do the right thing exceptionally well, so you can grow as a Trainee.
On top of that, with us (based on a 36-hour working week) you can also count on:
- A gross monthly salary of €3,357,-.
- A 13th month and holiday pay.
- An Employee Benefit Budget (10% of your monthly income). How you use this budget is up
to you. Think, for example, of buying extra holidays, an extra deposit into your pension or
even having this budget paid out monthly.
- A personal budget that you can spend on activities aimed at your development and career.
- 100% reimbursement of commuting expenses if you travel by public transport.
- A pension scheme where you choose whether to contribute 3.5% or 5.5%.
Who are you?
Do you grasp this opportunity with both hands? Do you have the energy, decisiveness and
enthusiasm to get the most out of yourself?
If we ask friends to describe you in a few keywords, the answer is at least: creative, good at
networking and emotionally intelligent. In addition, you take the time to reflect in order to
continuously improve your performance and that of others. You also come up with innovative ideas
and strategies and encourage creative solutions.

On top of that, you bring the following qualities and study background:
- A university degree.
- A maximum of 2 years of work experience.
- Relevant additional activities.
- You are curious, flexible and driven by innovation.
- The skills to communicate fluently in English, in words and in writing.
- Resident in the Netherlands."""
}

# 4) -------  IMPROVED HELPER FUNCTION  ----------------------------------------
def evaluate_application(cover_letter, cv, firm, rubric, job_desc, max_retries=3):
    cv_text = cv if isinstance(cv, str) and cv.strip() else "No CV provided."
    
    # Use structured prompt for better parsing
    prompt = f"""
Evaluate the following cover letter and CV for a position at {firm} based on the rubric and job description.

IMPORTANT: Respond ONLY with a JSON object containing integer grades (0-10 for sections, 1-5 for Likelihood_Interview).

Required JSON format:
{{
    "Layout_CL": <score>,
    "Intro_CL": <score>,
    "Experience_CL": <score>,
    "Motivation_CL": <score>,
    "Closing_CL": <score>,
    "Layout_CV": <score>,
    "Education_CV": <score>,
    "Experience_CV": <score>,
    "ExtraCurr_CV": <score>,
    "Likelihood_Interview": <score>
}}

Rubric:
{rubric}

Job Description:
{job_desc}

Cover Letter:
{cover_letter}

CV:
{cv_text}
"""

    for attempt in range(max_retries):
        try:
            # Add rate limiting
            time.sleep(1)
            
            response = client.chat.completions.create(
                model="gpt-4o-mini",  # Use valid model name
                messages=[
                    {"role": "system", "content": "You are an HR representative evaluating job applications. Respond only with valid JSON."},
                    {"role": "user", "content": prompt}
                ],
                temperature=0,
                max_tokens=200
            )
            
            content = response.choices[0].message.content.strip()
            
            # Try to parse JSON response
            try:
                grades_dict = json.loads(content)
                # Extract grades in order
                keys = [
                    "Layout_CL", "Intro_CL", "Experience_CL", "Motivation_CL", "Closing_CL",
                    "Layout_CV", "Education_CV", "Experience_CV", "ExtraCurr_CV", "Likelihood_Interview"
                ]
                grades = [grades_dict.get(key, 0) for key in keys]
                return ",".join(map(str, grades))
            except json.JSONDecodeError:
                # Fallback to regex if JSON parsing fails
                keys = [
                    "Layout_CL", "Intro_CL", "Experience_CL", "Motivation_CL", "Closing_CL",
                    "Layout_CV", "Education_CV", "Experience_CV", "ExtraCurr_CV", "Likelihood_Interview"
                ]
                grades = []
                for key in keys:
                    m = re.search(rf'"{key}"\s*:\s*(\d+)', content)
                    grades.append(int(m.group(1)) if m else 0)
                return ",".join(map(str, grades))
                
        except Exception as e:
            print(f"Attempt {attempt + 1} failed: {str(e)}")
            if attempt == max_retries - 1:
                print(f"All attempts failed for firm {firm}")
                # Return default scores instead of None
                return ",".join(['0'] * 10)
            time.sleep(2 ** attempt)  # Exponential backoff

# 5) -------  LOAD & PROCESS DATA WITH BETTER ERROR HANDLING  -----------------
try:
    df = pd.read_excel(INPUT_PATH)
    print(f"[OK] Loaded data: {df.shape}")
except FileNotFoundError:
    print(f"[ERROR] File not found: {INPUT_PATH}")
    exit(1)
except Exception as e:
    print(f"[ERROR] Error loading file: {e}")
    exit(1)

# Validate required columns
required_columns = ['Firm', 'CoverLetter']
missing_columns = [col for col in required_columns if col not in df.columns]
if missing_columns:
    print(f"[ERROR] Missing required columns: {missing_columns}")
    exit(1)

evaluated = []

for firm, desc in job_descriptions.items():
    df_firm = df[df["Firm"] == firm].copy()
    if df_firm.empty:
        print(f"[WARN]  No data found for firm: {firm}")
        continue
        
    print(f"Processing {len(df_firm)} applications for {firm}...")
    
    df_firm["grades"] = df_firm.progress_apply(
        lambda r: evaluate_application(
            r["CoverLetter"], r.get("CV", ""), firm, rubric, desc
        ),
        axis=1
    )
    evaluated.append(df_firm)

if not evaluated:
    print("[ERROR] No data was processed")
    exit(1)

df_all = pd.concat(evaluated, ignore_index=True)

# 6) -------  SPLIT & MERGE GRADES  --------------------------------------------
grade_cols = [
    "GPT_Layout_CL", "GPT_Intro_CL", "GPT_Experience_CL", "GPT_Motivation_CL", "GPT_Closing_CL",
    "GPT_Layout_CV", "GPT_Education_CV", "GPT_Experience_CV", "GPT_ExtraCurr_CV",
    "GPT_Likelihood_Interview"
]

# Ensure all grades have 10 values
df_all['grades'] = df_all['grades'].fillna(','.join(['0'] * 10))

grades_df = df_all["grades"].str.split(",", expand=True)
if grades_df.shape[1] != 10:
    print(f"[WARN]  Expected 10 grade columns, got {grades_df.shape[1]}")
    # Pad with zeros if needed
    while grades_df.shape[1] < 10:
        grades_df[grades_df.shape[1]] = '0'

grades_df.columns = grade_cols
grades_df = grades_df.apply(pd.to_numeric, errors="coerce").fillna(0)

df_final = pd.concat([df_all.drop(columns=["grades"]), grades_df], axis=1)

# 7) -------  SAVE OUTPUT  -----------------------------------------------------
try:
    df_final.to_excel(OUTPUT_PATH, index=False)
    print(f"[OK] Saved: {OUTPUT_PATH} -> shape {df_final.shape}")
except Exception as e:
    print(f"[ERROR] Error saving file: {e}")