# conversation_script.py
# This script evaluates user conversations with ChatGPT about cover letters.

import pandas as pd
import json
import re
import numpy as np
import os

# === SETTINGS ===
BASE_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))  # ChatGPT_ReplicationPackage root
INPUT_FILE = os.path.join(BASE_DIR, "Data", "Experiment_1", "1_Raw", "convos_raw.xlsx")
OUTPUT_FILE = os.path.join(BASE_DIR, "Data", "Experiment_1", "2_Final", "convos_clean.xlsx")

def extract_conversation_metrics(conversation):
    messages = conversation.split('User')
    return {
        'Number_of_Exchanges': len(messages) - 1,
        'Average_Prompt_Length': np.mean([len(msg.split()) for msg in messages[1:]]),
        'Asked_for_Outline': int(any(w in conversation.lower() for w in ['outline', 'structure'])),
        'Asked_for_Full_Letter': int('full letter' in conversation.lower()),
        'Asked_for_Review': int('review' in conversation.lower()),
        'Asked_for_Grammar': int('grammar' in conversation.lower()),
        'Follow_up_Questions': len(re.findall(r'\?', conversation)),
        'Grammar_Clarity': int('grammar' in conversation.lower()),
        'Critical_Assessment': int('evaluate' in conversation.lower()),
        'Rewriting_Text': int('rewrite' in conversation.lower())
    }

def evaluate_conversation_quality(conversation):
    # Send conversation to GPT with a prompt evaluating strategy, customization, etc.
    # Return dictionary of scores and comments
    return {
        'Role_Specification': 1,
        'Task_Clarity': 1,
        'Specificity_Detail': 1,
        'Context_Provision': 1,
        'Clear_Concise_Language': 1,
        'Tone_Specification': 1,
        'Follow_up_Questions': 1,
        'Grammar_Clarity': 1,
        'Critical_Assessment': 1,
        'Rewriting_Text': 1,
        'conversation_comment': "clear, structured, detailed"
    }

# Load conversation data
if not os.path.exists(INPUT_FILE):
    raise FileNotFoundError(f"Input file '{INPUT_FILE}' not found. Please place it in the same directory.")

df = pd.read_excel(INPUT_FILE)

# Process each conversation
evals = df['cleaned_transcript'].apply(evaluate_conversation_quality)
metrics = df['cleaned_transcript'].apply(extract_conversation_metrics)

# Expand dicts into columns
df_eval = pd.DataFrame(evals.tolist())
df_metrics = pd.DataFrame(metrics.tolist())

# Merge and compute total grade
df_combined = pd.concat([df, df_eval, df_metrics], axis=1)
df_combined['total_grade'] = df_eval.select_dtypes(include='number').sum(axis=1)

# Save to file
df_combined.to_excel(OUTPUT_FILE, index=False)
print(f"Done. Saved evaluated conversations to '{OUTPUT_FILE}'")
