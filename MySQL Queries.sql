#cross sell target_achieve_new
CREATE VIEW cross_sell_target_achieve_new AS
SELECT 
    sum(budgets.Cross_sell_bugdet) AS Target,
    (
        IFNULL((
            SELECT SUM(brokerage.Amount)
            FROM brokerage
            WHERE 
                brokerage.income_class = 'Cross Sell'
                group by budgets.branch
        ), 0)
        +
        IFNULL((
            SELECT SUM(fees.Amount)
            FROM fees
            WHERE 
                fees.income_class = 'Cross Sell'
                group by budgets.branch
        ), 0)
    ) AS Achieve,
     IFNULL((
            SELECT SUM(invoice.amount)
            FROM invoice
            WHERE 
                invoice.income_class = 'Cross Sell'
                group by budgets.branch
        ), 0) as Invoice
    
FROM 
    budgets
    group by budgets.Branch;
    select * from cross_sell_target_achieve_new;
    drop view cross_sell_target_achieve_new;
    
    
------#New_Target_Achieve_New 
CREATE VIEW new_target_achieve_new AS
SELECT 
    sum(`budgets`.`New_Budget`) AS Target,
    round((
        IFNULL((
            SELECT SUM(`brokerage`.`Amount`)
            FROM `brokerage`
            WHERE 
                `brokerage`.`income_class` = 'New'
			
        ), 0)
        +
        IFNULL((
            SELECT SUM(`fees`.`Amount`)
            FROM `fees`
            WHERE 
                `fees`.`income_class` = 'New'
			
        ), 0)
    ),1) AS Achieve,
     IFNULL((
            SELECT SUM(`invoice`.`Amount`)
            FROM `invoice`
            WHERE 
                `invoice`.`income_class` = 'New'
			
        ), 0 )as Invoice
FROM 
    `budgets`;
    select * from new_target_achieve_new;
    drop view new_target_achieve_new;

----#Renewal Target Achieve New
CREATE VIEW renewal_target_achieve_new AS
SELECT 
    sum(`budgets`.`Renewal_Budget`) AS Target,
   round((
        IFNULL((
            SELECT SUM(`brokerage`.`Amount`)
            FROM `brokerage`
            WHERE 
                `brokerage`.`income_class` = 'Renewal'
               
        ), 0)
        +
        IFNULL((
            SELECT SUM(`fees`.`Amount`)
            FROM `fees`
            WHERE 
                `fees`.`income_class` = 'Renewal'
              
        ), 0)
    ),1) AS Achieve,
     IFNULL((
            SELECT SUM(`invoice`.`Amount`)
            FROM `invoice`
            WHERE 
                `invoice`.`income_class` = 'Renewal'
              
        ), 0) as Invoice
FROM 
    `budgets`;
    select * from renewal_target_achieve_new;
    drop view renewal_target_achieve_new;
    
    ----#cross sell achv%
CREATE VIEW cross_sell_achv AS
SELECT 
   
 concat( round(  (
        IFNULL((
            SELECT SUM(brokerage.Amount)
            FROM brokerage
            WHERE 
                brokerage.income_class = 'Cross Sell'
                group by budgets.branch
        ), 0)
        +
        IFNULL((
            SELECT SUM(fees.Amount)
            FROM fees
            WHERE 
                fees.income_class = 'Cross Sell'
                group by budgets.branch
        ), 0)
    ) /  sum(budgets.Cross_sell_bugdet) * 100,2),"%") AS 'Cross_sell_Plcd_Achv%',
   concat(round(  IFNULL((
            SELECT SUM(invoice.amount)
            FROM invoice
            WHERE 
                invoice.income_class = 'Cross Sell'
                group by budgets.branch
        ), 0) /  sum(budgets.Cross_sell_bugdet) *100,2),"%") as 'Cross_sell_Invoice_Achv%'
    
FROM 
    budgets
    group by budgets.Branch;
    select * from cross_sell_achv;
    drop view cross_sell_achv;

--  Percentage of Achievement_New
CREATE VIEW percentage_of_achievement AS
SELECT 
    
    
  concat( round((
        IFNULL((
            SELECT SUM(`brokerage`.`Amount`)
            FROM `brokerage`
            WHERE 
                `brokerage`.`income_class` = 'New'
               
        ), 0)
        +
        IFNULL((
            SELECT SUM(`fees`.`Amount`)
            FROM `fees`
            WHERE 
                `fees`.`income_class` = 'New'
              
        ), 0)
    )/   sum(`budgets`.`New_budget`) *100,2),"%") AS 'New_Plcd_Achv%',
   concat( round( IFNULL((
            SELECT SUM(`invoice`.`Amount`)
            FROM `invoice`
            WHERE 
                `invoice`.`income_class` = 'New'
              
        ), 0)/sum(`budgets`.`New_budget`)*100 ,2),"%") as 'New_Invoice_Achv%'
FROM 
    `budgets`;
    select * from percentage_of_achievement;
    drop view percentage_of_achievement;
    
 ---#Percentage of achievement_renewal
    CREATE VIEW renewal_achv AS
SELECT 
  
  concat( round((
        IFNULL((
            SELECT SUM(`brokerage`.`Amount`)
            FROM `brokerage`
            WHERE 
                `brokerage`.`income_class` = 'Renewal'
               
        ), 0)
        +
        IFNULL((
            SELECT SUM(`fees`.`Amount`)
            FROM `fees`
            WHERE 
                `fees`.`income_class` = 'Renewal'
              
        ), 0)
    )/   sum(`budgets`.`Renewal_Budget`) *100,2),"%") AS 'Renewal_Plcd_Achv%',
   concat( round( IFNULL((
            SELECT SUM(`invoice`.`Amount`)
            FROM `invoice`
            WHERE 
                `invoice`.`income_class` = 'Renewal'
              
        ), 0)/sum(`budgets`.`Renewal_Budget`)*100 ,2),"%") as 'Renewal_Invoice_Achv%'
FROM 
    `budgets`;
    select * from renewal_achv;
    drop view renewal_achv;

---#no.of meetings by accnt exce
select account_executive as Exceutive_Name,count(*) as Meetings_count
from meeting
group by Account_Executive
order by meetings_count desc;

----#invoice_count
CREATE VIEW kpi_invoice_count AS
SELECT 
    `invoice`.`Account_Executive` AS Account_Executive,
    COUNT(0) AS invoice_count
FROM 
    `invoice`
GROUP BY 
    `invoice`.`Account_Executive`
order by invoice_count desc;
    select * from kpi_invoice_count;
    drop view kpi_invoice_count;
    
#Stage Funnel By Revenue  
CREATE VIEW stage_funnel_by_revenue AS
SELECT 
    `opportunity`.`stage` AS stage,
    SUM(`opportunity`.`revenue_amount`) AS total_revenue
FROM 
    `opportunity`
GROUP BY 
    `opportunity`.`stage`;
    select * from stage_funnel_by_revenue;
    
----#oppty product 
select product_group,count(product_group) as count_of_group from opportunity
group by product_group
order by count_of_group desc;

----#oppty by revenue
select opportunity_name,sum(revenue_amount) as revenue from opportunity
group by opportunity_name
order by revenue desc
limit 5;

    



   

