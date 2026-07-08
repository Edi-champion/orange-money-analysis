/* 
Objective 1: Which markets drive the most volume?
This tells us where to prioritize agent network investment.
*/


 /*Business question: Where does Orange Money's transaction volume actually come from — which countries, and which types of transactions?
Why Orange cares: Leadership has a limited budget for agent network expansion in 2026. Agents are the physical points where customers deposit and withdraw cash — more agents in a country means easier access, which drives more usage. But expanding agents costs money, so Orange needs to know: which countries are already carrying the most transaction volume, and therefore represent either (a) proven markets worth doubling down on, or (b) markets where agent access might be a bottleneck holding back even more volume. Same logic for transaction types — if Transfers dominate volume, marketing and product investment should lean into making transfers even easier/cheaper, not spread evenly across all six transaction types.
What "done" looks like for this objective: by the end, you can say, in one sentence each:

"Country X drives the most volume, followed by Y and Z"
"Transaction type A carries the most volume, while type B has high volume but many small transactions vs type C which has fewer but larger ones"
"Based on this, we'd recommend prioritizing agent expansion in [country] and product investment in [transaction type]"*/




-- Total volume per country, ordered highest to lowest

SELECT country AS country, SUM(amount_xof) AS total_volume
FROM transactions
GROUP BY country
ORDER BY total_volume DESC;


-- Total volume per transaction type, plus average transaction size per type
SELECT transaction_type, SUM(amount_xof), ROUND(AVG(amount_xof),2), COUNT(transaction_type)
FROM transactions
GROUP BY transaction_type
ORDER BY sum DESC;



-- Top 3 transaction types by volume

SELECT SUM(amount_xof) AS volume, transaction_type
FROM transactions
GROUP BY transaction_type
ORDER BY volume DESC
LIMIT 3;








