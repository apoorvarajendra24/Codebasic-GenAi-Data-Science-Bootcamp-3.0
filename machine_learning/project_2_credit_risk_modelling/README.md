# Credit Risk Modelling – Lauki Finance

*A bank's favourite question, answered in one click: Will this person pay us back?*

A machine learning-based credit risk assessment application that predicts the probability of a loan applicant defaulting on a loan. The application uses Logistic Regression to generate a default probability, convert it into a credit score (300–900), and assign a corresponding credit rating.

## Project Overview

This project demonstrates an end-to-end machine learning workflow for credit risk modelling, from data exploration and feature engineering to model development, evaluation, and deployment.

The application is built using **Python, Scikit-learn, and Streamlit**, with Logistic Regression as the primary model and XGBoost as a benchmark.

Users can enter an applicant's financial and personal details and instantly receive a credit risk assessment.

## Key Features

- **Instant Risk Assessment:** Predicts default probability using 11 applicant inputs.
- **Credit Score Generation:** Converts predicted default probability into a score between 300 and 900.
- **Credit Rating:** Categorizes applicants into Poor, Average, Good, or Excellent.
- **Feature Selection:** Uses Weight of Evidence (WoE) and Information Value (IV) for feature evaluation and selection.
- **Model Comparison:** Evaluates Logistic Regression against XGBoost.
- **Request Logging:** Records successful and failed prediction requests, including input details and response time.
- **Error Handling:** Captures exceptions and detailed tracebacks for debugging and monitoring.

## How Credit Scoring Works

The Logistic Regression model estimates the probability of loan default using the sigmoid function:

```python
default_probability = 1 / (1 + e^-(w*x + b))
```

The probability is then converted into a credit score:

```python
credit_score = 300 + (1 - default_probability) * 600
```

### Credit Rating Categories

| Credit Score | Rating |
|---|---|
| 300–499 | Poor |
| 500–649 | Average |
| 650–749 | Good |
| 750–900 | Excellent |

A lower default probability results in a higher credit score.

## Technology Stack

| Technology | Purpose |
|---|---|
| Python | Core programming language |
| Pandas, NumPy | Data manipulation and preprocessing |
| Scikit-learn | Preprocessing, Logistic Regression and evaluation |
| XGBoost | Benchmark machine learning model |
| Seaborn, Matplotlib | Exploratory data analysis and visualization |
| Streamlit | Interactive web application |
| Joblib | Model and preprocessing artifact serialization |

## Project Structure

```text
project_2_credit_risk_modelling/
│
├── app/
│   ├── main.py
│   ├── prediction_helper.py
│   ├── app_logger.py
│   └── logs/
│       ├── app.log
│       └── requests.csv
│
├── artifacts/
│   └── model_data.joblib
│
├── data/
│   ├── raw/
│   ├── interim/
│   └── processed/
│
├── notebooks/
│
├── reports/
│
├── requirements.txt
├── .gitignore
└── README.md
```

## Machine Learning Workflow

**1. Train-Test Split**

The dataset is split into training and testing sets before fitting preprocessing transformations and performing model development. This helps prevent information leakage from the test set.

**2. Exploratory Data Analysis (EDA)**

- Analyzed feature distributions.
- Compared default and non-default borrower characteristics.
- Used histograms, KDE plots and box plots.
- Examined correlations and relationships between variables.

**3. Feature Engineering**

Created additional predictive features, including:

- Loan-to-income ratio.
- Delinquency ratio.
- One-hot encoding for categorical variables such as residence type, loan purpose and loan type.
- Scaling of numerical features.

Preprocessing transformations are fitted using training data and subsequently applied to the test data.

**4. Feature Selection – WoE and IV**

Implemented Weight of Evidence (WoE) and Information Value (IV) to evaluate the predictive strength of individual features.

- Binned features for WoE calculation.
- Calculated Information Value.
- Identified useful predictive variables.
- Removed redundant and highly correlated amount-related features.

**5. Model Development and Hyperparameter Tuning**

Developed and compared two machine learning models:

- Logistic Regression – Primary credit risk model.
- XGBoost – Benchmark model.

Used Randomized Search CV and stratified cross-validation for hyperparameter optimization.

**6. Model Evaluation**

Evaluated model performance using:

- ROC-AUC.
- Kolmogorov-Smirnov (KS) statistic.
- Decile-based rank ordering.
- Training and testing performance comparison.

**7. Deployment**

Developed a Streamlit application that:

- Accepts applicant details.
- Recreates the required model features.
- Applies the saved preprocessing transformations.
- Generates default probability and credit score.
- Displays the final credit rating.

The trained model, scaler and feature information are saved using Joblib and reused during inference.

## Model Performance

The following table is intended to document the actual evaluation results obtained during model development.

| Model | Train ROC-AUC | Test ROC-AUC | Test KS | Rank Ordered |
|---|---|---|---|---|
| Logistic Regression | To be added | To be added | To be added | To be added |
| XGBoost | To be added | To be added | To be added | To be added |

*Note: Evaluation metrics should be populated using actual experimental results.*

## Running the Project Locally

**1. Clone the repository**

```bash
git clone https://github.com/<your-username>/<your-repo>.git

cd <your-repo>
```

**2. Create and activate a virtual environment**

```bash
python -m venv .venv

# Windows PowerShell
.\.venv\Scripts\Activate.ps1

# macOS/Linux
source .venv/bin/activate
```

**3. Install dependencies**

```bash
pip install -r requirements.txt
```

**4. Run the Streamlit application**

```bash
cd app

streamlit run main.py
```

The application will be accessible at:

`http://localhost:8501`

**5. Test the prediction logic independently**

```bash
python prediction_helper.py
```

## Logging and Monitoring

Implemented a request-logging mechanism to track application usage and prediction activity.

Logs are automatically stored inside `app/logs/`.

**app.log**

- Application visits.
- Successful prediction requests.
- Failed requests.
- Error details and traceback information.

**requests.csv**

Stores individual prediction requests, including:

- Timestamp.
- Session ID.
- Request status.
- Applicant input details.
- Predicted outputs.
- Error messages, if any.
- Prediction response time.

Example:

```python
import pandas as pd

log = pd.read_csv("app/logs/requests.csv")

print(log["status"].value_counts())
```

For real-time log monitoring in PowerShell:

```powershell
Get-Content logs\app.log -Wait -Tail 20
```

**Note:** Local log files may be lost when deployed on platforms with temporary storage. Persistent storage or a database should be used for long-term logging. Any personal information recorded in logs must be handled securely.

## Limitations

- The model is trained on a specific dataset and may not generalize to real-world lending portfolios.
- The generated credit score is intended for educational and demonstration purposes, not as a replacement for an actual credit bureau score.
- Some preprocessing columns use placeholder values because they are not collected through the application interface. These columns are not used by the final selected model.
- Good rank ordering does not necessarily imply well-calibrated default probabilities.
- Logistic Regression assumes a linear relationship between the log-odds of default and the input features, potentially missing complex nonlinear relationships.

## Future Improvements

- Implement SHAP or coefficient-based explanations to understand individual predictions.
- Introduce probability calibration.
- Implement a more standardized score-to-odds conversion.
- Move request logs to a database.
- Develop a monitoring dashboard.
- Add automated tests for preprocessing and prediction pipelines.
- Implement data and model drift monitoring.

## Credits and Acknowledgements

This project was developed by **Apoorva Barapatre** as part of the **Codebasics Data Science and AI Bootcamp**.

I would like to acknowledge Codebasics and its instructors for providing the project idea, dataset, learning resources and guidance throughout the development process.

Alongside the core project implementation, I introduced additional improvements based on my understanding and requirements, including:

- A structured project directory separating raw, interim and processed datasets.
- Request-level logging to track successful and failed predictions.
- Application-level error handling with detailed traceback logging.
- Additional documentation covering the project architecture, workflow and deployment.

These additions helped me better understand the practical aspects of developing, organizing, debugging and deploying a machine learning application.

## Author

**Apoorva Barapatre**

Data Science | Machine Learning | Python | Generative AI

- GitHub: [GitHub Profile](https://github.com/<your-username>)
- LinkedIn: [LinkedIn Profile](<your-linkedin-url>)

## License

This project is intended for educational and learning purposes.

A license should be added to the repository before granting others permission to reuse or distribute the code. An MIT License is an option, subject to the dataset and source-material licensing terms.

---

*If it breaks, it was a feature. If it works, it was always the plan.*