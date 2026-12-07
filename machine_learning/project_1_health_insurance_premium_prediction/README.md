Health Insurance Premium Predictor

Because "it depends" is not an acceptable answer when someone asks what their insurance will cost.

Enter a few details about yourself, click a button, and a machine learning model tells you roughly how much you'll be paying per year. No sales call. No "let me transfer you to another department."

What this does

A Streamlit web app backed by regression models trained on customer data. You give it your age, dependants, income, BMI category, smoking habits, medical history and a few other things your insurer already judges you for. It returns an estimated annual premium.

It's built end to end: raw data, cleaning, feature engineering, model tuning, evaluation, a UI, and logging of every interaction.

Features
Instant estimates from 12 simple inputs, all dropdowns and number boxes
Two models, not one: customers aged 25 and under get their own model and scaler, because 24-year-olds and 54-year-olds are not the same species (actuarially speaking)
Medical risk scoring: diseases are scored, summed when you have more than one (Diabetes & Heart disease), and normalized
Usage logging: every prediction goes into a CSV and every visit into a log file, so you can see who's been poking at it
Error handling: if something breaks, the user sees a polite message and you see the full traceback in the logs
Tech stack
Thing	Used for
Python, pandas	Data wrangling
scikit-learn	Preprocessing, Elastic Net, evaluation
XGBoost	The model that does the heavy lifting
seaborn, matplotlib	Correlation heatmaps and other plots
Streamlit	The frontend
joblib	Saving and loading models and scalers
Project structure
project/
├── app/
│   ├── main.py                # Streamlit UI
│   ├── prediction_helper.py   # preprocessing + prediction logic
│   ├── app_logger.py          # visit and prediction logging
│   └── logs/                  # created automatically, git-ignored
├── artifacts/                 # trained models and scalers (.joblib)
├── data/
│   ├── raw/                   # original data, never edited
│   ├── interim/               # partly cleaned files
│   └── processed/             # model-ready data
├── notebooks/                 # EDA, training, evaluation
├── reports/                   # plots and error analysis
├── requirements.txt
├── .gitignore
└── README.md
How it works
Clean the data. Messy smoking labels like Does Not Smoke, Not Smoking and Smoking=0 are merged into one category, because they all mean the same thing.
Score the medical history. Each disease gets a risk score, multiple diseases are summed, and the total is normalized to a 0 to 1 range.
Encode categories. Categorical columns are one-hot encoded with drop_first=True to avoid the dummy variable trap.
Split by age. One model for customers 25 and under, another for everyone else, each with its own scaler.
Tune and evaluate. Hyperparameters are tuned with cross-validation on the training set only. The test set is touched at the end, as it should be.
Serve. The Streamlit app rebuilds the exact same features from user input, applies the right scaler, and predicts with the right model.
Results

Fill these in with your own numbers. Hard-coding fake ones is how you get found out.

Model	Train R²	Test R²	Test RMSE
Young (age ≤ 25)	–	–	–
Rest (age > 25)	–	–	–
Run it locally
bash
# 1. Clone
git clone https://github.com/<your-username>/<your-repo>.git
cd <your-repo>

# 2. Create a virtual environment
python -m venv venv
source venv/bin/activate        # Windows: venv\Scripts\activate

# 3. Install dependencies
pip install -r requirements.txt

# 4. Launch (from the project root, not from inside app/)
streamlit run app/main.py

It opens at http://localhost:8501.

Logging

Everything lands in app/logs/:

predictions.csv: one row per prediction, with every input and the result
app.log: one line per visit, prediction and error

Heads up: on hosts with temporary storage (like Streamlit Community Cloud), these files vanish on restart. If you want to keep them, deploy somewhere with a persistent disk or write the logs to a database or cloud storage.

Also, logs can contain IP addresses. That's personal data, so treat it that way.

Known limitations

Let's be honest, since the model won't be:

It's trained on one dataset, so it reflects that dataset's patterns, not the real insurance market
It estimates a premium. It is not a quote, an offer, or financial advice
It can only predict well inside the range of data it has seen. A 100-year-old with 20 dependants is a creative test, not a reliable one
Correlation is not causation, and the model has no idea why smokers pay more. It just knows they do
Ideas for later
Show which factors pushed the estimate up or down (SHAP)
Let users pick several conditions instead of one combined option
Move logs to a proper database
Add automated tests for the preprocessing step
Credits

This project was completed as part of the Codebasics Data Science and AI Bootcamp. Full credit to the Codebasics team and instructors for the project idea, the dataset and the guidance that got it started.

I then made changes of my own where I felt they were needed, including how the app is structured, the logging of visits and predictions, and the way the code is organized and documented. (Add or edit specifics here, e.g. extra models tried, UI changes, bug fixes.)

Author

Built by Apoorva R. Barapatre. If it breaks, it was a feature. If it works, it was always the plan.

License

Add one (MIT is a safe default), or nobody is legally allowed to use any of this.