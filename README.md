# Canadian Esports Earnings Analysis

This project explores the presence and performance of Canadian esports teams and players within the global competitive scene, using historical earnings data. The goal was to clean, enrich, and analyze data to uncover Canada's share in global esports prize pools.

## 🎯 Project Goals

- Determine how much of the global esports prize money is earned by Canadian teams and players.
- Compare Canadian esports earnings by game genre.
- Measure Canada’s representation in terms of team and player count.
- Understand the average earnings of Canadian players and teams.
- Visualize insights using Tableau for better communication and stakeholder presentation.

## 🔍 Research Questions

1. **What is Canada’s total and relative share of global esports prize money?**
2. **Which game genres bring the most prize money to Canadian teams and players?**
3. **How many Canadian teams and players are represented in the dataset?**
4. **How do Canadian teams and players compare to global averages in terms of earnings?**
5. **Which genres are more dominated by Canadian players versus globally?**

## 🧹 Data Sources & Cleaning

- **Original Dataset:** [Esports Earnings Dataset on Kaggle](https://www.kaggle.com/datasets/jackdaoud/esports-earnings-for-players-teams-by-game)
- **Files used:**
  - `highest_earning_teams.csv`
  - `highest_earning_players.csv`
  - `team_country_region_mapping.csv` (manually enriched to include country/region info for each team)

### Cleaning & Preparation (via SQL):
- Imported all CSV files into SQLite using `.import`.
- Enriched the teams dataset by joining with the country/region mapping.
- Filtered to only include Canadian teams/players (`country_code = 'CA'`).
- Trimmed whitespaces and handled unknown countries/regions.
- Created aggregate metrics: total earnings, counts, averages, and genre breakdowns.

> All transformation logic is documented in [`canadian_esports_analysis.sql`](canadian_esports_analysis.sql)

## 📊 Dashboard

Built with Tableau Public:

[View Dashboard (https://public.tableau.com/views/CanadianEsportsAnalysis/CanadianEsportsDashboard)

### Key Visualizations:

- Global earnings map with Canada's percentage share
- KPIs for Canadian earnings, team/player counts, and averages
- Bar charts comparing Canada vs global earnings by genre
- Player genre distribution in Canadian scene

## 🛠️ Tools Used

- **SQLite** – for data cleaning, filtering, and aggregation
- **Tableau** – for visualization and dashboard building
- **Excel** – for initial country mapping and formatting

## 📁 Folder Structure

```
project-root/
│
├── data/
│   ├── raw/                     # Original CSV files
│   └── cleaned/                 # Cleaned or filtered data if needed
│
├── scripts/
│   └── canadian_esports_analysis.sql
│
├── README.md
└── dashboard/                   # (Optional) Tableau workbook or exports
```

## 📌 Attribution

Original dataset from [Jack Daoud on Kaggle](https://www.kaggle.com/datasets/jackdaoud/esports-earnings-for-players-teams-by-game).
