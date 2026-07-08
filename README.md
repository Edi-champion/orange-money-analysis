\# Orange Money West Africa — Transaction Analysis



\## What is this project?



An analysis of 500 mobile money transactions across five West African

countries where Orange Money operates. The goal is to answer a real

business question Orange's leadership would actually care about, using

SQL, and turn the results into recommendations — not just run queries

for practice.



\## The business question



Orange Money is deciding two things for 2026:

1\. Which countries deserve more investment in their agent network

&#x20;  (the physical/human network that lets customers deposit and

&#x20;  withdraw cash)

2\. Which transaction types and channels (Agent, USSD, Mobile App)

&#x20;  to prioritize in product strategy



This analysis uses transaction data to inform both decisions.



\## The data



`data/orange\_money\_transactions.csv` — 500 transactions across:

\- 5 countries: Senegal, Côte d'Ivoire, Mali, Guinea, Burkina Faso

\- 6 transaction types: Deposit, Withdrawal, Transfer, Bill Payment,

&#x20; Airtime Topup, Merchant Payment

\- 3 channels: Agent, USSD, Mobile App

\- 3 customer segments: Individual, Merchant, SME



\## The three questions this analysis answers



\*\*1. Where is the money moving?\*\*

Which countries and transaction types generate the most volume —

this tells Orange where the biggest opportunity already is.



\*\*2. Where is the system failing customers?\*\*

Which countries/channels have the highest transaction failure

rates — this points to where infrastructure or agent network

investment is most urgently needed.



\*\*3. Who are the highest-value customers?\*\*

Do Individual, Merchant, and SME customers behave differently in

transaction size and volume — this tells Orange who to design

products around.



\## Files



\- `sql/01\_volume\_by\_market.sql` — queries answering question 1

\- `sql/02\_failure\_analysis.sql` — queries answering question 2

\- `sql/03\_customer\_segments.sql` — queries answering question 3

\- `data/orange\_money\_transactions.csv` — the raw dataset



\## Key findings


### Objective 1: Volume by transaction type

Deposit drives the most total volume (4.74M XOF), driven by a large
average transaction size (43,473 XOF) rather than high frequency —
Transfer actually has more transactions (126 vs 109) but a lower
average size.

Merchant Payment stands out on a per-transaction basis: despite having
the fewest transactions (47), it has by far the highest average size
(53,780 XOF) — a low-frequency, high-value segment worth understanding
better (who are these merchants, and is there room to grow their
transaction frequency, not just volume).

Airtime Topup shows the lowest total volume (217,700 XOF), but this is
purely a function of small transaction size (avg 2,864 XOF) — its
transaction count (76) is actually higher than Bill Payment or
Withdrawal. This reflects a high-frequency, low-value usage pattern
typical of airtime top-ups, not low customer engagement, and shouldn't
be read as an underperforming segment.

**Recommendation:** Investigate the Merchant Payment segment
specifically — understanding who these merchant customers are and
whether transaction frequency (not just size) can be grown could be
a high-value, underexplored opportunity.



\## Limitations



\- Synthetic dataset (built to practice realistic patterns, not

&#x20; real Orange Money data)



## Why this matters (the business case)

Orange Money's revenue and growth depend on two things: how much
money moves through the platform, and whether customers can reliably
access it when they need to. Both are shaped by decisions leadership
has to make with limited budget — where to put more agents, and
which products to push in marketing and partnerships.

Right now, those decisions risk being made on intuition or anecdote
("Senegal feels like our biggest market") rather than evidence. This
analysis exists to replace that guesswork with numbers: which
countries and transaction types are actually carrying the volume,
where the platform is failing customers most often (a direct driver
of churn and trust), and which customer segments are worth building
dedicated products around.

The stakes of getting this wrong: investing in agent expansion in a
market that isn't actually driving volume wastes budget that could
have grown a bigger market further. Ignoring a high-failure channel
means customers keep hitting friction and may switch to a competitor
like MTN Mobile Money or Wave.

\- 500 rows — some subgroups (e.g. specific country + channel

&#x20; combinations) are small enough that averages should be read

&#x20; with caution

