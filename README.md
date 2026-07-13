# Orange Money West Africa — Transaction Analysis

## What is this project?

An analysis of 500 mobile money transactions across five West African
countries where Orange Money operates. The goal is to answer a real
business question Orange's leadership would actually care about, using
SQL, and turn the results into recommendations, not just run queries
for practice.

## Why this matters (the business case)

Orange Money's revenue and growth depend on two things: how much
money moves through the platform, and whether customers can reliably
access it when they need to. Both are shaped by decisions leadership
has to make with limited budget :where to put more agents, and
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

## The business question

Orange Money is deciding two things for 2026:

1. Which countries deserve more investment in their agent network
   (the physical/human network that lets customers deposit and
   withdraw cash)

2. Which transaction types and channels (Agent, USSD, Mobile App)
   to prioritize in product strategy

This analysis uses transaction data to inform both decisions.

## The data

`data/orange_money_transactions.csv` — 500 transactions across:
- 5 countries: Senegal, Côte d'Ivoire, Mali, Guinea, Burkina Faso
- 6 transaction types: Deposit, Withdrawal, Transfer, Bill Payment,
  Airtime Topup, Merchant Payment
- 3 channels: Agent, USSD, Mobile App
- 3 customer segments: Individual, Merchant, SME

## The three objectives this analysis answers

**1. Where is the money moving?**
Which countries and transaction types generate the most volume —
this tells Orange where the biggest opportunity already is.

**2. Where is the system failing customers?**
Which countries/channels have the highest transaction failure
rates — this points to where infrastructure or agent network
investment is most urgently needed.

**3. Who are the highest-value customers?**
Do Individual, Merchant, and SME customers behave differently in
transaction size and volume — this tells Orange who to design
products around.

## Key findings

### Objective 1: Volume by market

Senegal drives the largest share of transaction volume (5.65M XOF),
followed by Côte d'Ivoire (4.17M XOF). Burkina Faso trails
significantly, at less than a third of Senegal's volume (1.73M XOF).

**Recommendation:** Prioritize agent network investment in Senegal
to secure and sustain its lead. Before deciding whether to invest
further in Burkina Faso, investigate whether its lower volume stems
from an under-served agent network limiting growth, or genuine low
demand (e.g. stronger competitor presence). This dataset alone
cannot distinguish between the two, resolving it would require
agent-density or market-share data not available here.

### Objective 2: Volume by transaction type

Deposit drives the most total volume (4.74M XOF), driven by a large
average transaction size (43,473 XOF) rather than high frequency 
Transfer actually has more transactions (126 vs 109) but a lower
average size.

Merchant Payment stands out on a per-transaction basis: despite having
the fewest transactions (47), it has by far the highest average size
(53,780 XOF); a low-frequency, high-value segment worth understanding
better (who are these merchants, and is there room to grow their
transaction frequency, not just volume).

Airtime Topup shows the lowest total volume (217,700 XOF), but this is
purely a function of small transaction size (avg 2,864 XOF)  its
transaction count (76) is actually higher than Bill Payment or
Withdrawal. This reflects a high-frequency, low-value usage pattern
typical of airtime top-ups, not low customer engagement, and shouldn't
be read as an underperforming segment.

**Recommendation:** Investigate the Merchant Payment segment
specifically,  understanding who these merchant customers are and
whether transaction frequency (not just size) can be grown could be
a high-value, underexplored opportunity.

### Objective 2: Where is the system failing customers?

Of the 500 transactions, 88.6% succeeded and 7.0% percent (35 transactions) failed. On its own this blended rate looks acceptable. But it masks a real problem: The failure rate is not evenly distributed accross transaction types or channels. Every single failed transaction is a moment of friction that could potentially push customers towards competitors like MTN , or Wave availbale in the countries of operations. This is a potential churn rate source. 
 



### Objective 2: Failure rate by transaction type

Accross all transactions, bill payments show the highest failure rate (10.20%), notably above the 7% baseline. This matters disproportionately : Bill Payment transactions tend to carry higher individual amounts than airtime topups for example. Hence, a failed bill payment is a higher-stakes source of friction for the customer. 
However, with only 49 transactions and 5 failures, the sample is too small to confirm this is a systemic or frequent issue rather than a handful isolated incidents. A larger sample is need before concluding this warrants dedicted engineering action. 


### Objective 3: USSD failure by country

USSD's reliability problem is spread across markets, not concentrated in one. Four of the five countries ( Senegal 12.20%, Mali 11.54%, Côte
d'Ivoire 10.91%, Guinea 10.34%) cluster tightly around USSD's overall 10.91% failure rate. Only Burkina Faso ( 7,14%) sits meaningfulltt lower, though its samll sample (14 transactions) means this should not yet be genuinely better-performing market.
Orange should prioritize a centralized engineering fix over country specific infrastructure investment. 
 
## Files

- `sql/01_volume_by_market.sql` — queries answering Objective 1
- `sql/02_failure_analysis.sql` — queries answering Objective 2
- `sql/03_customer_segments.sql` — queries answering Objective 3
- `data/orange_money_transactions.csv` — the raw dataset

## Limitations

- Synthetic dataset (built to practice realistic patterns, not real
  Orange Money data)
- 500 rows — some subgroups (e.g. specific country + channel
  combinations) are small enough that averages/percentages should
  be read with caution