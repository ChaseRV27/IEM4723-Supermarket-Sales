# System verification and analytical findings

Test date: November 30, 2026. Repository base: c90ab43032bf49a889d65c279c6bec3e8e57971d.
Compose project: zac-fresh-20261130. Configuration changes were local during this test.
Evidence: PowerShell screenshots supplied by Zachary and direct inspection of the running browser dashboard.

## Container and initialization checks

* Dashboard image built; postgres:17 pulled.
* A new project-specific network and postgres\_data volume were created.
* Both services reported running and healthy.
* Direct PostgreSQL counts returned 1,000 sales and 3 branches.
* All five queries in database/analysis.sql returned results without a displayed error.
* The assistant terminal could not access Docker's named pipe, so Zachary executed Docker commands in PowerShell. Browser checks were performed directly by the assistant.

## SQL results

Amounts below include tax; no currency denomination is independently established here.

Total sales: **322966.7490**. Average customer rating: **6.9727**.

|Branch|Sales|
|-|-:|
|Giza|110568.7065|
|Alex|106200.3705|
|Cairo|106197.6720|

|Product line|Sales|
|-|-:|
|Food and beverages|56144.8440|
|Sports and travel|55122.8265|
|Electronic accessories|54337.5315|
|Fashion accessories|54305.8950|
|Home and lifestyle|53861.9130|
|Health and beauty|49193.7390|

|Payment|Transactions|
|-|-:|
|Ewallet|345|
|Cash|344|
|Credit card|311|

Giza has the highest branch sales. Food and beverages has the highest
product-line sales. Ewallet leads Cash by only one transaction; these counts
measure frequency, not the monetary value of payments.

## Browser verification

The application reported a successful PostgreSQL connection.

|Branch filter|Product filter|Displayed sales|Transactions|Average rating|
|-|-|-:|-:|-:|
|All Branches|All Products|322966.75|1000|6.97|
|Giza|All Products|110568.71|328|7.07|
|Giza|Food and beverages|23766.85|66|7.08|
|All Branches|Food and beverages|56144.84|174|7.11|

Three successive interactions changed the displayed metrics. Product and time
charts updated for the combined filter. Baseline, Giza branch sales, and
all-branch Food and beverages sales agree with SQL after display rounding.
The baseline filters were restored after testing.

The preview intentionally still shows the first ten unfiltered source rows;
it is not evidence of filter failure. The dashboard selects six columns from
the database, while the original CSV contains seventeen.

## Remaining reproducibility and submission checks

* Repeat startup from a fresh clone after these configuration changes are pushed,
using a previously unused Compose project name and empty database volume.
* A published dashboard container image has not been verified. Compose builds it
locally; coordinate the required registry publication with the team.
* A backup demo recording, final slides, and root report.pdf are not established
by these tests. Do not describe those deliverables as complete.

\## Fresh-clone follow-up



Tested published commit f30d4b7 using a new GitHub clone and Compose

project zac-clean-check-01.



\- The dashboard image built successfully using cached Docker layers.

\- A new project-specific database volume was created.

\- PostgreSQL became healthy and the dashboard started.

\- Zachary confirmed 1,000 transactions and 3 branches in PostgreSQL.

\- Direct browser inspection confirmed a successful PostgreSQL connection.

\- With All Branches and All Products selected, the dashboard showed

&#x20; 1,000 transactions, total sales of 322,966.75, and average rating 6.97.

\- Both charts were present.



This completes the fresh-clone startup and baseline checks listed above.

The earlier three filter-interaction checks were performed in the first

test deployment. This was not an uncached build or a separate-machine test.

Registry publication, backup recording, slides, and report.pdf remain

outside the verified results recorded here.

