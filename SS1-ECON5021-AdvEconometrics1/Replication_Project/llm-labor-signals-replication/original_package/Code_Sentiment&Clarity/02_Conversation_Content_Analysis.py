# ==== ChatGPT Cover Letter Conversations Analysis ====
import os
import json
import pandas as pd
import numpy as np
from tqdm.auto import tqdm
import openai
import re
from typing import Dict, List, Any
import time
import logging
import tiktoken

# Configuration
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
INPUT_PATH = os.path.join(BASE_DIR, "Data", "Experiment_1", "2_Final", "convos_clean.xlsx")
OUTPUT_PATH = os.path.join(BASE_DIR, "Data", "Experiment_1", "2_Final", "conversations_analyzed_final.xlsx")
MODEL_NAME = "gpt-4o-mini"
RATE_LIMIT_DELAY = 0.5

# Setup
logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)
client = openai.OpenAI(api_key=OPENAI_API_KEY)

try:
    encoding = tiktoken.encoding_for_model(MODEL_NAME)
except:
    encoding = tiktoken.get_encoding("cl100k_base")

# Data structures
COVER_LETTER_SECTIONS = {
    "layout": "Formatting, structure, presentation, grammar, readability, organization",
    "introduction": "Opening statements, salutations, position identification, initial impressions", 
    "experience": "Professional background, education, skills, qualifications, achievements",
    "motivation": "Personal drive, interest in position/company, career goals, passion",
    "conclusion": "Closing statements, next steps, gratitude, contact information",
    "generic": "Broad requests like 'write me a cover letter', 'create a complete cover letter', general help without section focus"
}

META_CATEGORIES = {
    "company_research": "Questions about company info, values, culture, recent news, industry",
    "general_strategy": "Overall approach, structure planning, cover letter best practices",
    "formatting": "Length, font, spacing, visual presentation, document format",
    "revision_requests": "Improvements, editing, refining, making changes to content"
}

# Parsing functions
def parse_user_content(conversation: str) -> tuple[str, int]:
    """Extract user messages and count them"""
    if not conversation or pd.isna(conversation):
        return "", 0
    
    user_patterns = [r'^user\s*:?\s*$', r'^user\s+\d+\s*:?\s*$', r'^\[?user\]?\s*:?\s*$']
    assistant_patterns = [r'^(chatgpt|assistant|gpt|ai)\s*:?\s*$', r'^(chatgpt|assistant|gpt|ai)\s+\d+\s*:?\s*$']
    
    lines = conversation.split('\n')
    user_messages = []
    current_speaker = None
    current_content = []
    
    for line in lines:
        line_stripped = line.strip()
        if not line_stripped:
            continue
            
        line_lower = line_stripped.lower()
        
        is_user = any(re.match(pattern, line_lower, re.IGNORECASE) for pattern in user_patterns)
        is_assistant = any(re.match(pattern, line_lower, re.IGNORECASE) for pattern in assistant_patterns)
        
        if is_user or is_assistant:
            if current_speaker == 'user' and current_content:
                user_messages.append(' '.join(current_content).strip())
            current_speaker = 'user' if is_user else 'assistant'
            current_content = []
        else:
            if current_speaker:
                current_content.append(line_stripped)
    
    if current_speaker == 'user' and current_content:
        user_messages.append(' '.join(current_content).strip())
    
    return ' '.join(user_messages), len(user_messages)

def smart_truncate(content: str, max_tokens: int = 1000) -> str:
    """Truncate content preserving sentences"""
    if not content:
        return ""
    
    current_tokens = len(encoding.encode(content))
    if current_tokens <= max_tokens:
        return content
    
    sentences = re.split(r'[.!?]+\s+', content)
    result = []
    current_tokens = 0
    
    for sentence in sentences:
        sentence_tokens = len(encoding.encode(sentence + ". "))
        if current_tokens + sentence_tokens > max_tokens:
            break
        result.append(sentence)
        current_tokens += sentence_tokens
    
    return ". ".join(result) + ("." if result else "")

# Analysis prompts
SECTION_ANALYSIS_PROMPT = """Analyze this conversation between a user and ChatGPT about cover letter writing.

For each section below, classify the user's engagement:

SECTIONS:
- layout: Formatting, structure, presentation, grammar, readability  
- introduction: Opening statements, salutations, position identification
- experience: Professional background, education, skills, qualifications
- motivation: Personal drive, interest in position/company, career goals
- conclusion: Closing statements, next steps, gratitude, contact info
- generic: Broad requests like "write me a cover letter", general help without specific section focus

For each section, classify as:
- "none": No engagement with this section
- "guidance": User asks for advice/tips on how to approach the section  
- "content": User asks ChatGPT to generate or improve actual text for the section

Return ONLY a JSON object:
{
  "layout": "none|guidance|content",
  "introduction": "none|guidance|content",
  "experience": "none|guidance|content", 
  "motivation": "none|guidance|content",
  "conclusion": "none|guidance|content",
  "generic": "none|guidance|content"
}

Base analysis only on USER messages."""

META_ANALYSIS_PROMPT = """Analyze if this user engaged with these meta-categories during cover letter writing:

CATEGORIES:
- company_research: Questions about company info, values, culture, industry
- general_strategy: Overall approach, structure planning, best practices  
- formatting: Length, font, spacing, visual presentation
- revision_requests: Improvements, editing, refining, changes

Return ONLY a JSON object:
{
  "company_research": true|false,
  "general_strategy": true|false,
  "formatting": true|false,
  "revision_requests": true|false
}"""

GENERIC_CLASSIFICATION_PROMPT = """Determine if this user made generic requests vs specific section-focused requests.

Generic examples: "write me a cover letter", "create a complete cover letter", "help me write a cover letter"
Specific examples: asking about particular sections, targeted requests

Return ONLY a JSON object:
{
  "generic_request": true|false
}"""

# Analysis functions
def analyze_sections(user_content: str) -> Dict[str, str]:
    """Analyze section engagement"""
    truncated = smart_truncate(user_content, 1000)
    
    try:
        response = client.chat.completions.create(
            model=MODEL_NAME,
            messages=[
                {"role": "system", "content": SECTION_ANALYSIS_PROMPT},
                {"role": "user", "content": f"USER MESSAGES:\n{truncated}"}
            ],
            temperature=0.1,
            max_tokens=200
        )
        
        result = json.loads(response.choices[0].message.content)
        time.sleep(RATE_LIMIT_DELAY)
        return result
        
    except Exception as e:
        logger.warning(f"Section analysis failed: {e}")
        return {section: "none" for section in COVER_LETTER_SECTIONS.keys()}

def analyze_meta_categories(user_content: str) -> Dict[str, bool]:
    """Analyze meta-category engagement"""
    truncated = smart_truncate(user_content, 1000)
    
    try:
        response = client.chat.completions.create(
            model=MODEL_NAME,
            messages=[
                {"role": "system", "content": META_ANALYSIS_PROMPT},
                {"role": "user", "content": f"USER MESSAGES:\n{truncated}"}
            ],
            temperature=0.1,
            max_tokens=150
        )
        
        result = json.loads(response.choices[0].message.content)
        time.sleep(RATE_LIMIT_DELAY)
        return result
        
    except Exception as e:
        logger.warning(f"Meta analysis failed: {e}")
        return {cat: False for cat in META_CATEGORIES.keys()}

def classify_generic_request(user_content: str) -> bool:
    """Classify if request is generic"""
    truncated = smart_truncate(user_content, 800)
    
    try:
        response = client.chat.completions.create(
            model=MODEL_NAME,
            messages=[
                {"role": "system", "content": GENERIC_CLASSIFICATION_PROMPT},
                {"role": "user", "content": f"USER MESSAGES:\n{truncated}"}
            ],
            temperature=0.1,
            max_tokens=50
        )
        
        result = json.loads(response.choices[0].message.content)
        time.sleep(RATE_LIMIT_DELAY)
        return result.get('generic_request', False)
        
    except Exception as e:
        logger.warning(f"Generic classification failed: {e}")
        return False

def analyze_conversation(conversation_data: Dict[str, Any]) -> Dict[str, Any]:
    """Main analysis function"""
    user_id = conversation_data.get('IDNumber', 'unknown')
    full_conversation = str(conversation_data.get('cleaned_transcript', ''))
    
    # Parse user content
    user_content, user_message_count = parse_user_content(full_conversation)
    
    result = {
        'user_id': user_id,
        'total_user_messages': user_message_count,
        'processing_status': 'success'
    }
    
    if len(user_content.strip()) < 10:
        result['processing_status'] = 'insufficient_content'
        # Set defaults
        for section in COVER_LETTER_SECTIONS.keys():
            result[f'{section}_usage_type'] = 'none'
        for cat in META_CATEGORIES.keys():
            result[f'{cat}_engaged'] = False
        result['generic_request'] = False
        return result
    
    # Analyze sections
    section_results = analyze_sections(user_content)
    for section in COVER_LETTER_SECTIONS.keys():
        result[f'{section}_usage_type'] = section_results.get(section, 'none')
    
    # Analyze meta-categories
    meta_results = analyze_meta_categories(user_content)
    for cat in META_CATEGORIES.keys():
        result[f'{cat}_engaged'] = meta_results.get(cat, False)
    
    # Classify generic request
    result['generic_request'] = classify_generic_request(user_content)
    
    return result

def process_dataset(df: pd.DataFrame) -> pd.DataFrame:
    """Process dataset"""
    logger.info(f"Processing {len(df)} conversations...")
    
    results = []
    
    for idx, row in tqdm(df.iterrows(), total=len(df), desc="Analyzing"):
        try:
            conversation_data = row.to_dict()
            analysis_result = analyze_conversation(conversation_data)
            results.append(analysis_result)
            
        except Exception as e:
            logger.error(f"Error processing conversation {idx}: {e}")
            fallback = {
                'user_id': f'error_{idx}',
                'total_user_messages': 0,
                'processing_status': 'error',
                'generic_request': False
            }
            for section in COVER_LETTER_SECTIONS.keys():
                fallback[f'{section}_usage_type'] = 'none'
            for cat in META_CATEGORIES.keys():
                fallback[f'{cat}_engaged'] = False
            results.append(fallback)
        
        time.sleep(RATE_LIMIT_DELAY)
        
        if (idx + 1) % 10 == 0:
            success_count = sum(1 for r in results if r['processing_status'] == 'success')
            logger.info(f"Processed {idx + 1}/{len(df)} | Success: {success_count}/{len(results)}")
    
    analysis_df = pd.DataFrame(results)
    enhanced_df = pd.concat([df.reset_index(drop=True), analysis_df], axis=1)
    
    return enhanced_df

def main():
    """Main execution"""
    print("Final Cover Letter Analysis")
    print("=" * 50)
    
    # Load dataset
    try:
        df = pd.read_excel(INPUT_PATH)
        logger.info(f"Dataset loaded: {df.shape}")
    except Exception as e:
        logger.error(f"Dataset loading failed: {e}")
        return
    
    # Validate columns
    if 'cleaned_transcript' not in df.columns:
        logger.error("Missing 'cleaned_transcript' column")
        return
    
    # Test API
    try:
        client.chat.completions.create(
            model=MODEL_NAME,
            messages=[{"role": "user", "content": "test"}],
            max_tokens=5
        )
        logger.info("API connection successful")
    except Exception as e:
        logger.error(f"API connection failed: {e}")
        return
    
    # Process conversations
    try:
        enhanced_df = process_dataset(df)
        logger.info(f"Analysis completed: {enhanced_df.shape}")
    except Exception as e:
        logger.error(f"Processing failed: {e}")
        return
    
    # Save results
    try:
        enhanced_df.to_excel(OUTPUT_PATH, index=False)
        logger.info(f"Results saved: {OUTPUT_PATH}")
        
        # Print summary
        success_rate = sum(enhanced_df['processing_status'] == 'success') / len(enhanced_df) * 100
        generic_count = sum(enhanced_df['generic_request'])
        avg_messages = enhanced_df['total_user_messages'].mean()
        
        print(f"\nSUMMARY:")
        print(f"Success rate: {success_rate:.1f}%")
        print(f"Generic requests: {generic_count} ({generic_count/len(enhanced_df)*100:.1f}%)")
        print(f"Average messages per user: {avg_messages:.1f}")
        
    except Exception as e:
        logger.error(f"Save failed: {e}")
        return
    
    logger.info("Analysis complete!")

if __name__ == "__main__":
    main()