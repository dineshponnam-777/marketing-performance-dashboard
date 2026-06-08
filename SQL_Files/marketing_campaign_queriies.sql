USE marketingcampaigndb;
SELECT Platform,
SUM(Revenue_generated) AS Total_Revenue
FROM marketing_campaign_data
GROUP BY Platform;
SELECT Region,
AVG(ROI) AS Avg_ROI
FROM marketing_campaign_data
GROUP BY Region;
SELECT campaign_id,
Marketing_spend,
Revenue_generated,
(Revenue_generated - Marketing_spend) AS Profit
FROM marketing_campaign_data;
SELECT Audience_segment,
SUM(Conversions) AS Total_Conversions
FROM marketing_campaign_data
GROUP BY Audience_segment
ORDER BY Total_Conversions DESC;
SELECT Platform,
AVG(Customer_acquisition_cost) AS Avg_CAC
FROM marketing_campaign_data
GROUP BY Platform;
SELECT Campaign_status,
COUNT(*) AS Total_Campaigns
FROM marketing_campaign_data
GROUP BY Campaign_status;
SELECT Device_type,
AVG(ctr_percentage) AS Avg_CTR
FROM marketing_campaign_data
GROUP BY Device_type;
SELECT campaign_id,
       Marketing_spend,
       Revenue_generated,
       (Revenue_generated - Marketing_spend) AS Profit
FROM marketing_campaign_data
ORDER BY Profit DESC;
SELECT campaign_id,
       Platform,
       ROI
FROM marketing_campaign_data
ORDER BY ROI DESC
LIMIT 5;
SELECT campaign_id,
       Platform,
       ROI
FROM marketing_campaign_data
ORDER BY ROI ASC
LIMIT 5;
SELECT campaign_id,
       Conversion_Rate_percentage
FROM marketing_campaign_data
ORDER BY Conversion_Rate_percentage DESC
LIMIT 10;
SELECT Platform,
       SUM(Clicks) AS Total_Clicks
FROM marketing_campaign_data
GROUP BY Platform
ORDER BY Total_Clicks DESC;
SELECT Region,
       SUM(Marketing_spend) AS Total_Spend
FROM marketing_campaign_data
GROUP BY Region
ORDER BY Total_Spend DESC;
SELECT Platform,
       AVG(CPM) AS Avg_CPM
FROM marketing_campaign_data
GROUP BY Platform;
SELECT campaign_id,
       Revenue_generated,
       Marketing_spend,
       (Revenue_generated - Marketing_spend) AS Profit
FROM marketing_campaign_data
WHERE (Revenue_generated - Marketing_spend) > 10000;
SELECT Campaign_status,
       COUNT(*) AS Total
FROM marketing_campaign_data
GROUP BY Campaign_status;
SELECT Device_type,
       AVG(ctr_percentage) AS Avg_CTR
FROM marketing_campaign_data
GROUP BY Device_type
ORDER BY Avg_CTR DESC;
SELECT MONTH(Campaign_start_date) AS Month_No,
       SUM(Revenue_generated) AS Revenue,
       SUM(Conversions) AS Total_Conversions
FROM marketing_campaign_data
GROUP BY MONTH(Campaign_start_date)
ORDER BY Month_No;