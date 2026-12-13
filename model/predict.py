"""Load the bundled model and predict pay for one faculty profile."""
import json
from pathlib import Path

import joblib
import pandas as pd

MODEL_DIR = Path(__file__).resolve().parent
RANKS = {'Assistant professor': 'AsstProf', 'Associate professor': 'AssocProf', 'Full professor': 'Prof'}
DEPARTMENTS = {'Theoretical': 'A', 'Applied': 'B'}


def load_assets():
    pipeline = joblib.load(MODEL_DIR / 'salary_pipeline.joblib')
    metadata = json.loads((MODEL_DIR / 'evaluation.json').read_text(encoding='utf-8'))
    return pipeline, metadata


def inference(pipeline, rank, department, years_since_phd, years_of_service):
    profile = {'rank': RANKS[rank], 'discipline': DEPARTMENTS[department],
               'yrs.since.phd': years_since_phd, 'yrs.service': years_of_service}
    return float(pipeline.predict(pd.DataFrame([profile]))[0])
