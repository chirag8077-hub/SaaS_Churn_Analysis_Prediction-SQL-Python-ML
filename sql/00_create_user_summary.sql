-- Create the user_summary table
CREATE TABLE summary AS
WITH subscription_agg AS (
    SELECT 
        account_id,
        MIN(start_date) AS first_subscription_date,
        MAX(end_date) AS last_subscription_date,
        COUNT(subscription_id) AS total_subscriptions,
        SUM(mrr_amount) AS total_mrr,
        SUM(arr_amount) AS total_arr,
        SUM(CASE WHEN is_trial THEN 1 ELSE 0 END) AS trial_count,
        SUM(CASE WHEN NOT is_trial THEN 1 ELSE 0 END) AS paid_count,
        SUM(CASE WHEN upgrade_flag THEN 1 ELSE 0 END) AS upgrade_count,
        SUM(CASE WHEN downgrade_flag THEN 1 ELSE 0 END) AS downgrade_count,
        SUM(CASE WHEN auto_renew_flag THEN 1 ELSE 0 END) AS auto_renew_count
    FROM subscriptions
    GROUP BY account_id
),
tickets_agg AS (
    SELECT
        account_id,
        COUNT(ticket_id) AS total_tickets,
        AVG(resolution_time_hours) AS avg_resolution_hours,
        AVG(first_response_time_minutes) AS avg_first_response_minutes,
        AVG(satisfaction_score) AS avg_satisfaction_score,
        SUM(CASE WHEN escalation_flag THEN 1 ELSE 0 END) AS escalated_ticket_count
    FROM tickets
    GROUP BY account_id
),
usages_agg AS (
    SELECT
        s.account_id,
        COUNT(u.usage_id) AS total_usage_events,
        COUNT(DISTINCT u.feature_name) AS unique_features_used,
        SUM(u.usage_count) AS total_usage_count,
        SUM(u.usage_duration_secs) AS total_usage_duration_secs,
        SUM(u.error_count) AS total_errors,
        SUM(CASE WHEN u.is_beta_feature THEN 1 ELSE 0 END) AS beta_feature_usage_count
    FROM usages u
    JOIN subscriptions s ON u.subscription_id = s.subscription_id
    GROUP BY s.account_id
),
churn_agg AS (
    SELECT
        account_id,
        MAX(churn_date) AS churn_date,
        SUM(refund_amount_usd) AS total_refund_usd,
        MAX(CASE WHEN preceding_upgrade_flag THEN 1 ELSE 0 END)::BOOLEAN AS preceding_upgrade_flag,
        MAX(CASE WHEN preceding_downgrade_flag THEN 1 ELSE 0 END)::BOOLEAN AS preceding_downgrade_flag,
        MAX(CASE WHEN is_reactivation THEN 1 ELSE 0 END)::BOOLEAN AS is_reactivation
    FROM churn_event
    GROUP BY account_id
)

SELECT
    a.account_id,
    a.account_name,
    a.industry,
    a.country,
    a.signup_date,
    a.referral_source,
    a.plan_tier,
    a.seats,
    a.is_trial,
    sa.first_subscription_date,
    sa.last_subscription_date,
    sa.total_subscriptions,
    sa.total_mrr,
    sa.total_arr,
    sa.trial_count,
    sa.paid_count,
    sa.upgrade_count,
    sa.downgrade_count,
    sa.auto_renew_count,
    ua.total_usage_events,
    ua.unique_features_used,
    ua.total_usage_count,
    ua.total_usage_duration_secs,
    ua.total_errors,
    ua.beta_feature_usage_count,
    ta.total_tickets,
    ta.avg_resolution_hours,
    ta.avg_first_response_minutes,
    ta.avg_satisfaction_score,
    ta.escalated_ticket_count,
    ca.churn_date,
    a.churn_flag,
    ca.total_refund_usd,
    ca.preceding_upgrade_flag,
    ca.preceding_downgrade_flag,
    ca.is_reactivation
FROM accounts a
LEFT JOIN subscription_agg sa ON a.account_id = sa.account_id
LEFT JOIN usages_agg ua ON a.account_id = ua.account_id
LEFT JOIN tickets_agg ta ON a.account_id = ta.account_id
LEFT JOIN churn_agg ca ON a.account_id = ca.account_id;