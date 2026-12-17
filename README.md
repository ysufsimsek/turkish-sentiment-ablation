# The Impact of Surface-Level Textual Features on Turkish Sentiment Analysis

## Overview

This project investigates the effects of emojis, punctuation,
character repetition, and capitalization on Turkish sentiment
classification through controlled ablation experiments.

The study compares a character-level TF-IDF and Logistic
Regression baseline with an emoji-extended BERTurk model.

## Dataset

Three Turkish product review datasets were used:

- [TRSAv1](https://huggingface.co/datasets/maydogan/Turkish_SentimentAnalysis_TRSAv1)
- [Trendyol Turkish Product Reviews](https://huggingface.co/datasets/Doukan/trendyol-turkish-product-reviews)
- [TurkReviews](https://huggingface.co/datasets/kulliyat/TurkReviews)

A total of 8,586,760 raw reviews were processed. Following
data cleaning, deduplication, and quality filtering,
54,000 reviews were selected to construct a balanced dataset.

| Sentiment | With Emoji | Without Emoji | Total |
|---|---:|---:|---:|
| Positive | 9,000 | 9,000 | 18,000 |
| Negative | 9,000 | 9,000 | 18,000 |
| Neutral | 9,000 | 9,000 | 18,000 |
| Total | 27,000 | 27,000 | 54,000 |

The dataset was divided into training (80%), validation (10%),
and test (10%) subsets using a fixed random seed of 42.

## Experimental Design

Six experimental conditions were evaluated for both models.

| Experiment | Description |
|---|---|
| E0 | Original reviews |
| E1 | Emoji removal |
| E2 | Punctuation removal |
| E3 | Character repetition normalization |
| E4 | Turkish-aware lowercasing |
| E5 | Full normalization |

A total of 12 independently trained model configurations
were evaluated on the same test instances.

## Models

### TF-IDF + Logistic Regression

- Character-level TF-IDF
- Character n-grams: 1–5
- Maximum features: 100,000
- Minimum document frequency: 2
- Regularization parameter: C = 1.0

### BERTurk

- Base model: dbmdz/bert-base-turkish-cased
- Full fine-tuning
- Epochs: 3
- Learning rate: 2e-5
- Effective batch size: 32
- Maximum sequence length: 256

The original tokenizer produced unknown tokens for 51.26%
of independently tokenized emoji occurrences in the training set.
A total of 550 training-set emoji sequences were registered,
increasing the vocabulary from 32,000 to 32,484 tokens.
The unknown emoji rate on these training-set sequences was
reduced to 0%.

## Results

| Experiment | TF-IDF + LR Macro-F1 | BERTurk Macro-F1 |
|---|---:|---:|
| Baseline | 74.13% | **77.38%** |
| No Emoji | 73.35% | 76.69% |
| No Punctuation | 74.07% | 76.82% |
| No Repetition | 74.12% | 76.97% |
| Lowercase | **74.34%** | 77.35% |
| Full Normalization | 73.56% | 76.62% |

![Model Comparison](figures/model_comparison.png)

![Ablation Effects](figures/ablation_effects.png)

## Key Findings

- BERTurk outperformed TF-IDF + Logistic Regression across
  all six experimental conditions.
- Emoji removal produced the largest observed performance
  reduction among individual feature ablations in both models.
- On emoji-containing test reviews, emoji removal reduced
  Macro-F1 by 1.46 and 1.67 percentage points for TF-IDF
  and BERTurk, respectively.
- Punctuation and repetition normalization produced larger
  overall performance reductions for BERTurk.
- Full normalization reduced performance for both models.
- Neutral sentiment was the most challenging class.

## Data Engineering

The project implements a Bronze, Silver, and Gold data pipeline
with Parquet storage and an SQLite database for the selected
54,000-review dataset.

SQL queries and the data dictionary are provided in the repository.

## Limitations

A blind LLM-assisted audit of 540 reviews found 72.59% agreement
with the original source labels. Agreement was particularly low
for the neutral class. This audit does not constitute human-
validated ground truth.

The experiments retain the source labels. Results therefore
measure agreement with these labels rather than independently
verified sentiment judgments.

The models were trained with a single random seed. Statistical
significance was not established. Rare character repetitions,
potential near-duplicates, and sequence truncation may also
affect the findings.

## Data Availability

Raw reviews, sampled review texts, and model weights are not
redistributed in this repository. Please consult the original
dataset repositories for access requirements and licenses.

Aggregated experimental results, figures, SQL queries, and
the data dictionary are provided for inspection.

## Author

**Yusuf Şimşek**

Artificial Intelligence and Data Engineering, Fırat University

Course Project — Natural Language Processing (DDI-23)
