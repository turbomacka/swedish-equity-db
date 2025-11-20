-- companies
CREATE TABLE `swedish-equity-db.swedish_equity.companies` (
  company_id STRING NOT NULL,
  ticker STRING,
  isin STRING,
  name STRING,
  listing STRING,
  sector STRING,
  first_list_date DATE,
  active_flag BOOL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP(),
  updated_at TIMESTAMP
);

-- reports
CREATE TABLE `swedish-equity-db.swedish_equity.reports` (
  report_id STRING NOT NULL,
  company_id STRING NOT NULL,
  fiscal_year INT64,
  fiscal_period STRING, -- 'Q1', 'Q2', 'Q3', 'Q4', 'FY'
  period_start DATE,
  period_end DATE,
  report_type STRING,   -- 'Annual', 'Interim'
  source_type STRING,   -- 'ESEF_XHTML', 'PDF'
  source_url STRING,
  file_path_raw STRING, -- GCS path
  ingested_at TIMESTAMP,
  parsed_at TIMESTAMP
);

-- facts_raw
CREATE TABLE `swedish-equity-db.swedish_equity.facts_raw` (
  fact_id STRING NOT NULL,
  report_id STRING NOT NULL,
  company_id STRING NOT NULL,
  concept_raw STRING,
  value_raw STRING,
  unit STRING,
  context_ref STRING,
  source_type STRING,    -- 'ESEF_XHTML', 'PDF'
  source_locator STRING, -- e.g. 'page=5;xpath=...'
  extraction_confidence FLOAT64,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP()
);

-- financials_quarterly
CREATE TABLE `swedish-equity-db.swedish_equity.financials_quarterly` (
  company_id STRING NOT NULL,
  report_id STRING NOT NULL,
  fiscal_year INT64,
  fiscal_period STRING,
  period_start DATE,
  period_end DATE,
  revenue NUMERIC,
  operating_income NUMERIC,
  ebitda NUMERIC,
  net_income NUMERIC,
  total_assets NUMERIC,
  equity NUMERIC,
  total_liabilities NUMERIC,
  cash_and_equivalents NUMERIC,
  interest_bearing_debt NUMERIC,
  is_estimated BOOL,
  source_quality_score FLOAT64,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP(),
  updated_at TIMESTAMP
);

-- vd_ord
CREATE TABLE `swedish-equity-db.swedish_equity.vd_ord` (
  company_id STRING NOT NULL,
  report_id STRING NOT NULL,
  fiscal_year INT64,
  fiscal_period STRING,
  language STRING,
  raw_text STRING,
  extraction_method STRING,
  extraction_confidence FLOAT64,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP()
);

-- prices_daily
CREATE TABLE `swedish-equity-db.swedish_equity.prices_daily` (
  company_id STRING NOT NULL,
  date DATE NOT NULL,
  open NUMERIC,
  high NUMERIC,
  low NUMERIC,
  close NUMERIC,
  volume INT64,
  source STRING,
  ingested_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP()
);

-- validation_issues
CREATE TABLE `swedish-equity-db.swedish_equity.validation_issues` (
  issue_id STRING NOT NULL,
  report_id STRING,
  company_id STRING,
  metric STRING,
  severity STRING,         -- 'LOW', 'MEDIUM', 'HIGH'
  issue_type STRING,       -- 'missing_value', 'time_series_outlier', ...
  value NUMERIC,
  reference_value NUMERIC,
  description STRING,
  detected_at TIMESTAMP,
  status STRING,           -- 'OPEN', 'UNDER_REVIEW', 'RESOLVED'
  resolution_note STRING
);

-- pipeline_jobs (job tracking)
CREATE TABLE `swedish-equity-db.swedish_equity.pipeline_jobs` (
  job_id STRING NOT NULL,
  company_id STRING NOT NULL,
  status STRING,           -- 'QUEUED', 'RUNNING', 'SUCCESS', 'FAILED'
  started_at TIMESTAMP,
  finished_at TIMESTAMP,
  message STRING,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP()
);

