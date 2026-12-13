# Salary Prediction
Route AI & ML final project 3.1 · Individual project

Enter a faculty member's academic rank, department type, years since PhD and years at the college. The Streamlit app estimates a nine-month salary in 2008–09 U.S. dollars and compares it with the training median for the same rank and department.

## Windows quick start

Right-click the downloaded ZIP, choose **Extract All**, then double-click **OPEN IN PYCHARM.cmd** in the extracted project folder. Keep the command window open. The launcher creates a local .venv, looks for PyCharm, installs the required packages and starts the app. The first run needs internet access. Use 64-bit Python 3.12 if you need to install Python.

The browser displays the app. PyCharm displays its source. If PyCharm asks for an interpreter, choose the existing interpreter at `.venv\Scripts\python.exe` in the extracted folder. You can use the green Run button on app.py with this interpreter. Close the first running copy with Ctrl+C before starting another.

If the launcher cannot find PyCharm, select **File → Open** in PyCharm and choose the folder that contains app.py. The browser demo in **Offline_Test.html** works independently of Python. It uses the included model's predictions for every supported whole-year input combination. It reflects the model bundled with this download, even if you retrain the model later.

## Run the app manually (Windows)
Install Python 3.12, extract the complete ZIP and open a terminal in the folder containing app.py. The included trained model is ready to use.

```powershell
py -3.12 -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
.\.venv\Scripts\python.exe -m streamlit run app.py
```

Open the local URL printed in the terminal. For macOS or Linux, create the environment with `python3.12 -m venv .venv` and replace the Windows Python path in each command with `.venv/bin/python`.

## Classroom demo
Select **Associate professor**, **Applied**, **12** years since PhD, and **8** years at the college. Click **Estimate salary**. The included model gives **$101,037**. Compare that estimate with the group median shown below it. Then choose **Full professor**, **Theoretical**, **30** and **20**. The estimate changes to **$138,137**. Several inputs changed, so this comparison does not isolate the effect of rank.

## Data and scope
The [carData Salaries documentation](https://search.r-project.org/CRAN/refmans/carData/html/Salaries.html) describes 397 faculty records at one U.S. college. [Rdatasets CSV](https://vincentarelbundock.github.io/Rdatasets/csv/carData/Salaries.csv). The CSV, source attribution and dataset license are in `data/`. The survey records nine-month pay in 2008–09 USD. It has no varying education-level or location field. Pay in other places, industries and years requires separate data.

## Notebook and results
The executed Salary_Prediction.ipynb includes data inspection, plots, grouped splitting, preprocessing, tuning, a baseline, held-out evaluation, error analysis and export. To rerun it, stay in the project directory:

```powershell
.\.venv\Scripts\python.exe -m pip install -r requirements-notebook.txt
.\.venv\Scripts\python.exe -m jupyterlab Salary_Prediction.ipynb
```

Choose the environment's Python kernel and **Run All Cells**. The final cell regenerates the pipeline and its companion evaluation file in `model/`. Restart Streamlit after retraining to reload cached assets.

Five-fold cross-validation on 307 training rows compared ridge regression and a random forest. Records with identical predictor values were kept together within the splits. The winning random forest was refit on those training rows and evaluated on the remaining 90 observations.

| Test metric | Training median | Random forest |
|---|---:|---:|
| Mean absolute error (USD) | 23,367 | 12,140 |
| Root mean squared error (USD) | 28,131 | 16,533 |
| R² | −0.009 | 0.652 |

MAE measures a typical error in the original currency by averaging absolute deviations. The forest reduced MAE by approximately 48% in this split. The average describes a group of predictions and does not give a guaranteed interval for any individual.

## Files
- `app.py` defines the Streamlit input form and displays predictions.
- `model/predict.py` loads the exported pipeline and passes a profile through it.
- `model/salary_pipeline.joblib` contains both preprocessing and regression.
- `model/evaluation.json` contains test metrics and the reference values shown in the app.
- `Salary_Prediction.ipynb` contains the training code and saved outputs.
- `requirements.txt` installs the app dependencies. `requirements-notebook.txt` adds the tools for rerunning the notebook.

## Contribution
This is a single-member project. The individual scope covers dataset review, exploratory analysis, preprocessing, model comparison and evaluation, app integration, testing and documentation. AI assistance was used to prepare the code, analyses, and initial documentation. Before submission, add your name and describe the parts you personally reviewed, ran, or changed.

## Submission
Publish the contents of this folder in a public GitHub repository, with app.py at the repository root, and submit the repository URL. A public Streamlit deployment is optional. If you deploy, select Python 3.12, set app.py as the entry point, and add the live URL here.
