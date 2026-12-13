from pathlib import Path
import subprocess
import sys

import streamlit as st
from model.predict import RANKS, DEPARTMENTS, inference, load_assets

# PyCharm's Run button starts a Python script. Start Streamlit once in that case.
if __name__ == "__main__" and not st.runtime.exists():
    command = [
        sys.executable, "-m", "streamlit", "run", str(Path(__file__).resolve()),
        "--server.address=127.0.0.1", "--browser.serverAddress=127.0.0.1",
        "--server.headless=false", "--server.showEmailPrompt=false",
        "--browser.gatherUsageStats=false",
    ]
    sys.exit(subprocess.call(command, cwd=Path(__file__).resolve().parent))

st.set_page_config(page_title='Faculty salary estimator', layout='centered')
st.title('Faculty salary estimator')
st.write('Estimate nine months of academic pay using faculty records from one U.S. college in 2008–09. All amounts are in U.S. dollars from that academic year.')
pipeline, metadata = st.cache_resource(load_assets)()
with st.form('faculty'):
    left, right = st.columns(2)
    rank = left.selectbox('Academic rank', list(RANKS), index=1)
    department = right.selectbox('Department type', list(DEPARTMENTS), index=1)
    low, high = metadata['ranges']['yrs.since.phd']
    phd = left.number_input('Years since PhD', low, high, 12)
    low, high = metadata['ranges']['yrs.service']
    service = right.number_input('Years of service at the college', low, high, 8)
    submitted = st.form_submit_button('Estimate salary', type='primary')

if submitted:
    estimate = inference(pipeline, rank, department, phd, service)
    st.metric('Estimated nine-month pay', f'${estimate:,.0f}')
    group = next(g for g in metadata['profiles']
                 if g['rank'] == RANKS[rank] and g['discipline'] == DEPARTMENTS[department])
    st.write(f"For comparison, the {group['count']} training records with this rank and department type had a median salary of ${group['median']:,.0f}.")
    if not (group['phd_min'] <= phd <= group['phd_max'] and group['service_min'] <= service <= group['service_max']):
        st.info('At least one experience value is outside the observed range for this rank and department. This estimate involves extrapolation.')
    error = metadata['metrics']['Selected model']['MAE ($)']
    st.caption(f"Across {metadata['test_rows']} held-out faculty records, estimates differed from recorded pay by ${error:,.0f} on average. Individual errors can be larger.")
