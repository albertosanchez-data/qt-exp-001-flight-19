# QT-EXP-001 — Flight 19: The Lost Squadron

## Overview

QT-EXP-001 is an independent data investigation focused on the disappearance of Flight 19, a U.S. Navy training flight that disappeared on December 5, 1945.

The project was developed as an end-to-end data analysis case study, combining relational database design, SQL analysis, evidence organization, hypothesis evaluation, and Power BI visualization.

The objective was to transform historical information from multiple sources into a structured analytical model that could be queried, analyzed, and visualized systematically.

## Analytical Question

What can the available historical evidence tell us about the disappearance of Flight 19?

Rather than starting with a predetermined conclusion, the project organizes documented events, evidence, sources, locations, and hypotheses into a relational structure that allows different explanations to be evaluated.

## Tools & Technologies

- PostgreSQL
- SQL
- DBeaver
- Power BI
- Relational Data Modeling
- Git & GitHub

## Database Model

The PostgreSQL database contains 10 related tables:

- `expediente`
- `caso`
- `evento`
- `tipo_evento`
- `evidencia`
- `fuente`
- `hipotesis`
- `hipotesis_evidencia`
- `ubicacion`
- `multimedia`

The model uses primary keys, foreign keys, identity columns, constraints, and relationships between events, evidence, sources, hypotheses, and locations.

## Data Analysis

The analysis uses SQL techniques including:

- SELECT and filtering
- Aggregations
- GROUP BY
- JOINs
- Window Functions
- ROW_NUMBER()
- RANK()
- DENSE_RANK()
- Conditional aggregation with COUNT(*) FILTER

These techniques were used to explore the case, organize evidence, analyze events, compare hypotheses, and generate analytical metrics from the relational database.

## Hypothesis Analysis

Evidence is explicitly associated with hypotheses through the `hipotesis_evidencia` relationship.

Each relationship can be classified as:

- A favor
- En contra

This allows the analysis to distinguish between evidence supporting and challenging a particular hypothesis.

## Power BI

## Power BI

Power BI was used to transform the analytical results into interactive visualizations designed to communicate:

- Case overview
- Chronological events
- Evidence
- Hypotheses
- Supporting and opposing evidence
- Geographic information
- Analytical findings

### Case Overview

![Flight 19 — Case Overview](images/01_expediente.png)

### Hypothesis Analysis

![Flight 19 — Hypothesis Analysis](images/02_analisis_hipotesis.png)

### Timeline Analysis

![Flight 19 — Timeline Analysis](images/03_linea_temporal.png)

## Analytical Approach

The project follows an end-to-end analytical workflow:

PostgreSQL Database  
→ SQL Queries  
→ Data Analysis  
→ Evidence Evaluation  
→ Power BI Visualization  
→ Findings

The goal is not to present speculation as fact, but to separate documented evidence from interpretation and evaluate hypotheses using a structured analytical process.

## Portfolio Purpose

This project demonstrates practical skills in:

- SQL
- PostgreSQL
- Data Analysis
- Relational Data Modeling
- Data Visualization
- Analytical Problem Solving
- Communicating findings from structured data

## Project Status

The analytical and visualization components of the project have been completed.

The public repository contains selected technical materials intended to demonstrate the analytical workflow while keeping the broader documentary production and original research materials separate.

## Author

**Alberto Sanchez**

Systems Engineer | Junior Data Analyst

[LinkedIn](https://www.linkedin.com/in/alberto-sanchez-00098b430/)
