--Question A:_________________________________________

SELECT salary
FROM employee
ORDER BY salary ASC
LIMIT 3 OFFSET 1;






--Question B:__________________________________________


SELECT EMP_ID , salary  
FROM  employee
WHERE salary = ( SELECT salary
FROM employee
ORDER BY salary ASC
LIMIT 1 OFFSET 1); 


--Question C:___________________________________________


SELECT OPEN_BRANCH_ID,  AVG(PENDING_BALANCE) AS avg_pending_balance
FROM account
WHERE status = 'active'
GROUP BY OPEN_BRANCH_ID
HAVING AVG(PENDING_BALANCE < 4300);





--Question D:______________________________________________
--Pagination query:

SELECT * 
FROM account 
LIMIT 10 OFFSET 10;

--Explain:
This will skip ﬁrst 10 value then will pick next 10 value.




-- Quesion E:_______________________________________________  

SELECT COUNT(DISTINCT OPEN_BRANCH_ID) AS Total_Branches 
FROM account;