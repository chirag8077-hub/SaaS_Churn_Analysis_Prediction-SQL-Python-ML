# 🛡️ SaaS Churn Analytics & Prediction – RavenStack Case Study

*Analyzing customer behavior and predicting churn risk through an end-to-end data pipeline involving SQL engineering, statistical analysis, and machine learning.*

---

## 📌 Table of Contents

* <a href="#overview">Overview</a>
* <a href="#business-problem">Business Problem</a>
* <a href="#dataset">Dataset</a>
* <a href="#tools--technologies">Tools & Technologies</a>
* <a href="#data-engineering-sql">Data Engineering (SQL)</a>
* <a href="#eda--feature-engineering-python">EDA & Feature Engineering (Python)</a>
* <a href="#predictive-modeling--evaluation">Predictive Modeling & Evaluation</a>
* <a href="#key-insights">Key Insights</a>
* <a href="#visual-insights">Visual Insights</a>
* <a href="#how-to-run-this-project">How to Run This Project</a>
* <a href="#final-recommendations">Final Recommendations</a>
* <a href="#author--contact">Author & Contact</a>

---

<h2><a class="anchor" id="overview"></a>Overview</h2>

This project provides a comprehensive framework for analyzing and predicting customer churn in a SaaS environment. By integrating siloed relational data—ranging from subscription logs to product usage—I developed a unified analytical view that identifies high-risk customers before they exit, enabling data-driven retention strategies.

> 📑 **Note:** Access the full **[End-to-End SaaS Churn Analytics & Prediction Report](./reports/End-to-End_SaaS_Churn_Analytics_&_Prediction_Report.pdf)** for a detailed technical breakdown and business interpretation.

---

<h2><a class="anchor" id="business-problem"></a>Business Problem</h2>

For a growing SaaS company like RavenStack, the cost of customer acquisition is significantly higher than retention. This project addresses:

* **Identifying At-Risk Customers:** Predicting who will churn based on behavioral signals.
* **Understanding Drivers:** Determining if support volume, plan tier, or usage intensity is the primary cause of churn.
* **Strategic Intervention:** Providing actionable insights to reduce the current ~70% churn rate.

---

<h2><a class="anchor" id="dataset"></a>Dataset</h2>

* **Relational Tables:** Five CSV files (Accounts, Subscriptions, Usages, Tickets, Churn Events).
* **Consolidated Master:** A unified `user_summary` table (500 records, 36 features) created through SQL aggregation, representing the total customer lifecycle.

---

<h2><a class="anchor" id="tools--technologies"></a>Tools & Technologies</h2>

* **Data Engineering:** SQL (CTEs, Joins, Window Functions).
* **Analysis & Machine Learning:** Python (Pandas, NumPy, Scikit-Learn, SciPy).
* **Visualization:** Matplotlib, Seaborn.
* **Version Control:** GitHub.
* **Environment:** Jupyter Notebooks.

---

<h2><a class="anchor" id="data-engineering-sql"></a>Data Engineering (SQL)</h2>

The foundation of the project involved consolidating raw event-level data from 5 relational tables into a single customer-centric view.

* **Aggregation:** Used **Common Table Expressions (CTEs)** to transform daily usage and subscription logs into lifecycle metrics.
* **Revenue Logic:** Calculated MRR, ARR, and identified Trial-to-Paid conversion statuses.
* **Outcome:** Created the `user_summary` table, ensuring data integrity and consistency for downstream analysis.

---

<h2><a class="anchor" id="eda--feature-engineering-python"></a>EDA & Feature Engineering (Python)</h2>

In this part, I conducted statistical deep dives to uncover the drivers of churn and engineered predictive features.

* **Behavioral Signals:** Engineered metrics such as `usage_per_day`, `support_intensity` (tickets relative to usage), and `upgrade_to_tenure_ratio`.
* **Statistical Validation:** Performed **T-tests** which confirmed that **Usage Intensity** is a statistically significant differentiator between churners and retained users.
* **Lifecycle Mapping:** Segmented users into stages (Active, Early Churn, End of Subscription) to identify critical drop-off points.

---

<h2><a class="anchor" id="predictive-modeling--evaluation"></a>Predictive Modeling & Evaluation</h2>

The final part focused on building a classification model to predict churn flags.

* **Algorithm:** Logistic Regression with **Balanced Class Weights** to manage the high-churn distribution.
* **Performance Metrics:** - **Recall: 73%** (Ensuring we catch the majority of at-risk users).
* **Precision: 88%** (Ensuring high confidence in predicted churners).
* **Accuracy: 74%** (meaning the model correctly predicts a customer's status in about 3 out of every 4 cases).


* **Evaluation:** Utilized Confusion Matrices and ROC curves to validate the business reliability of the model.

---

<h2><a class="anchor" id="key-insights"></a>Key Insights</h2>

* **Usage is the #1 Predictor:** Active users have significantly higher usage intensity than churned users. Low usage is the strongest "red flag."
* **The Upgrade Effect:** Customers who upgrade their plan even once are significantly more likely to stay long-term; growth actions signal commitment.
* **The Support Paradox:** High ticket volume only correlates with churn when combined with low usage. High usage + high tickets often indicates a "power user."
* **Silent Churn:** Satisfaction scores (CSAT) are often misleading. Churners frequently disengage (stop using the product) without ever leaving a negative review.

---

<h2><a class="anchor" id="visual-insights"></a>Visual Insights</h2>

**1. Cohort Churn Trends** 

  ![cohort_churn_trend](images/cohort_churn_trend.png)

**2. Confusion Matrix**

  ![confusion_matrix](images/confusion_matrix.png)

**3. Lifecycle Distribution** 

  ![lifecycle_distribution](images/lifecycle_distribution.png)

---

<h2><a class="anchor" id="how-to-run-this-project"></a>How to Run This Project</h2>

1. **Clone the repository:**

```bash
git clone https://github.com/chirag8077-hub/SaaS_Churn_Analytics.git

```

2. **Data Pipeline:** Run the SQL script in `sql/00_create_user_summary.sql` to generate the master dataset.
3. **Execute Analysis:** Open and run the notebooks in order:
* `notebooks/01_SaaS_Churn_EDA_and_Feature_Engineering.ipynb`
* `notebooks/02_Churn_Prediction_Model_and_Evaluation.ipynb`



---

<h2><a class="anchor" id="final-recommendations"></a>Final Recommendations</h2>

* **First 60 Days Focus:** Implement automated re-engagement email flows for users whose usage_per_day drops below the 25th percentile in their first month.
* **Incentivize Upgrades:** Since upgrades are a high-retention signal, offer trial users a "limited-time discount" to move to a paid/higher tier.
* **Support Optimization:** Reduce resolution times for high-value accounts, as technical friction is a primary driver of Enterprise churn.
* **Predictive Intervention:** Use the ML model to generate a weekly "At-Risk List" for the Customer Success team to contact personally.

---

<h2><a class="anchor" id="author--contact"></a>Author & Contact</h2>

**Chirag Sharma**

* [GitHub](https://github.com/chirag8077-hub)
* [LinkedIn](https://www.linkedin.com/in/chirag-sharma-10607a247)
* [Email](mailto:chiri8077@gmail.com)