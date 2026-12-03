---
title: "Synthetic generation of case discovery documents grounded on judicial court cases"
paper_title: "InvestigationWorlds: An Agentic Environment for Legal Investigation"
paper_authors:
  - name: "Albert Yu Sun"
    linkedin: "https://www.linkedin.com/in/albertyusun/"
    scholar: "https://scholar.google.com/citations?user=1BNAKBwAAAAJ"
  - name: "Andrew Benard"
    linkedin: "https://www.linkedin.com/in/andrew-benard-074a4b354"
    scholar: "https://scholar.google.com/citations?user=CMQJAqEAAAAJ"
  - name: "Sil Hamilton"
    linkedin: "https://www.linkedin.com/in/srhm/"
    scholar: "https://scholar.google.com/citations?user=dn6wkPAAAAAJ"
  - name: "Anna Teresita A. Marcelo"
    linkedin: "https://www.linkedin.com/in/anna-teresita-marcelo-b06100235/"
  - name: "Yong Jae Kim"
    linkedin: "https://www.linkedin.com/in/yong-jae-kim-935262128/"
  - name: "Carl-Leander Henneking"
    linkedin: "https://www.linkedin.com/in/carlleander-henneking/"
    scholar: "https://scholar.google.com/citations?user=Qte_8GMAAAAJ"
  - name: "Rundong Hu"
    linkedin: "https://www.linkedin.com/in/rundong-hu/"
  - name: "Yuhong Wang"
  - name: "David Mimno"
    linkedin: "https://www.linkedin.com/in/david-mimno-a945268/"
    scholar: "https://scholar.google.com/citations?user=uBFV6SUAAAAJ"
  - name: "Bishan Yang"
    linkedin: "https://www.linkedin.com/in/bishan-yang-92093617"
    scholar: "https://scholar.google.com/citations?user=CWzo9BIAAAAJ"
  - name: "Igor Labutov"
    linkedin: "https://www.linkedin.com/in/igor-labutov-2432b7138/"
    scholar: "https://scholar.google.com/citations?user=L6TpGPMAAAAJ"
venue: "NeurIPS 2026 (Evaluations & Datasets)"
link: "https://arxiv.org/abs/2610.04129"
code_data: ""
area: "Agent evaluation"
date: 2026-11-09
categories: [paper-review]
draft: true
---
<!-- critic grade: L1 Summariser (run 2, 2026-11-12) -->
<!-- critic grade-met: Restates the setup in prose (synthetic documents grounded in court cases, attorney review per §2.4, evaluation of frontier models per §4.1) with little evaluation beyond 'novel, innovative and interesting'. -->
<!-- critic grade-next: L2 not met: headline result misread (§4.1); metric and baseline not stated (§3.1, §4.1); setup and central claim not stated correctly; several claims about the paper not locatable in it (§2.4, App. D.1). -->
<!-- critic #1 (major, blocks L2, §3.1 Hypothesis set and scoring): How does a case count as solved, how is 'do not know' scored, what do the per-class accuracies add, and which choice most affects the headline number? -->
<!-- critic #2 (major, blocks L2, §4.1, Fig. 4 caption): What reference policies are the models compared against, how far above them are the top two, and is the gap statistically significant? How does that bear on your framing of frontier-model performance? -->
<!-- critic #31 (minor, blocks L2, §2.1 Fig. 3; §3.1 Two-turn; §3.2): The review never describes the evaluation setup: how many cases and from which categories, what the agent sees and does in each turn, and which agents and harnesses were evaluated? -->
<!-- critic #5 (minor, toward L3, §6): How do you rate the two limitations the authors name (jurisdiction and case-type scope; attorney-validated, not court-tested), and what limitation would you add? -->
<!-- critic #6 (minor, toward L5, §1 Reproducible pipeline; App. A): What is released and what is held back? Could you reproduce Fig. 4 from what is public, and how many runs per model per case were made (check once you finish the appendix)? -->
<!-- critic #7 (minor, toward L6, Author block; §5 Multi-document reasoning): What do the affiliations, the equal-contribution note and the author overlap with CorporateBench tell you, and does any of it change how you read the novelty claims in §1 and §5? -->
<!-- critic #22 (major, toward L3, §2.3; §4.1; §4.4, App. C, Fig. 8): Sonnet 4.6 generates, Haiku 4.5 judges, and both top the ranking. Could generator-evaluator agreement explain it, and does the 30-case rebuild settle that for you? -->
<!-- critic #24 (major, toward L3, §1 RECAP; §2.1; App. D.4 Turn 1): Cases and opinions are public and the prompt forbids lookup but not prior knowledge. Does the paper test contamination (not found)? What could it explain in §4.2, and how would you test it? -->
<!-- critic #25 (minor, toward L3, §4.1 vs Fig. 4 caption; Fig. 6 caption): §4.1 uses 87 cases (Sonnet 28.7%) while Fig. 4 shows 29.9% on 100; Fig. 6 drops 94 of 600 pairs. Which denominator does the headline use, and how should exclusions affect the Haiku-over-Sonnet ranking? -->
<!-- critic #27 (minor, toward L3, §4.2, Figs. 5 to 6): Which document role in the ablation moves performance and which doesn't? Does the task test long-horizon investigation over a large corpus, or something narrower? -->

This paper provides a novel approach for generating sythetic data that is grounded on real life court cases.
One of the challenges with the adoption of LLMs and agentic flows in the Legal domain is the lack of evals to measure the performance of models and/or agents on long horizon legal discovery tasks.
While data for annotation performance is relatively available and robust, the ability for the agent or model to reason about a given set of documents to arrive at a given hypothesis has been largely unexplored.
One key difference that stood out between this task and software engineering is that the there is no "singular" definition of done.
<!-- critic #14 (minor, blocks L2, §1 paragraph 2): Not found in the paper. Is this your view, or a claim from somewhere you should cite? -->
<!-- critic #16 (minor, toward L3, §3.1; §5): How does this fit a metric that scores exactly one hypothesis as correct? Is the tension a strength or a weakness of the benchmark? -->

In software engineering, we can provide explicit requirements for how the system should behave - given an input, what should be the expected output.
The intended behaviour of the system is fixed. There are also relatively mature patterns for verifying that behaviour (e.g. unit tests, integration test, e2e tests etc)

In the case of the legal domain however, there is no one hypothesis that can be derived from the same set of documents. In fact, it is in the very nature of the legal industry that one party argues for one motion and the other party refutes it. A judge or jury would then come to a decision based on the arguments and facts produced. So it is in the best interest of each party to build a strong case for their motion given the same set of documents.

To the uninitiated, a court case typically starts with a stage known as discovery. Both parties hand over all information and documents relevant to the case and each combs through what the other party has submitted. Each party then narrows down a key set of documents that supports their motion and then brings this forward to a judge. Each party then goes back and forth submitting their evidence, offering justification for why it is relevant and refuting the relevance of the other party's evidence. The outcome for this is a curated set of documents/evidence to fight the case. From there, multiple rounds of courtroom battles ensues before a final outcome is produced. Typically, only the final set of approved documents and outcomes are made available to the general public which creates the gap - what did the full set of documents look like?
Another factor that adds to the difficulty off curating a representative dataset is that not all cases make it to the final verdict. Many times, a settlement would be reached before a final verdict is reached (for example due to not wanting certain information to be put on record).
<!-- critic #12 (minor, blocks L2, Abstract; §2.1): Which stage of litigation does the paper take its ground truth from, and which records from that stage does §2.1 say are available and unsealed? -->

What the researchers did instead is to use the publicly available data to generate highly probable synthetic documents that would have been submitted alongside the accepted set of documents. The methodolody for document generation was verified with an experienced attorney. A set of documents from sampled cases were also submitted for review to check for realism and whether the generated documents would have affected the outcome of the case to which the answer was satisfactory.
<!-- critic #10 (major, blocks L2, §2.4 last paragraph; App. B Table 2): The only outcome check gave one attorney merits evidence only (10/10 agreed). What reconciles that with your sentence, and what does that check tell you about the augmented corpus, and not tell you? -->
<!-- critic #11 (major, blocks L2, §2.3; Table 1): Is the pipeline reconstructing what discovery produced, or building something else (larger corpus, controllable alternative hypotheses)? How does that change the problem you say the paper solves? -->
<!-- critic #13 (minor, blocks L2, §2.4; App. B Table 2): §2.4 describes three attorneys, a 100-case audit (one per case) and a 55-case stage review. Which numbers and which Table 2 rows matter for how much you trust the corpus? -->

A secondary outcome from the paper was to measure the performance of models against this new benchmark. The results were that even the frontier models were not able to reach the correct outcome for a third of the cases. Even when they were able to correctly identify the relevant documents, it was not able to accurately come to the correct conclusion.
<!-- critic #3 (major, blocks L2, Abstract; §1 contributions; title): What do the title, the abstract's last sentence and the §1 contributions ask the reader to believe, and do your one-line summary and post title match that central claim? -->
<!-- critic #9 (major, blocks L2, §4.1; Abstract): The paper says the best model SOLVES one-third of cases (Haiku 4.5, 33.3%). Which fraction did you mean, and does the paragraph hold once it is settled? -->
<!-- critic #21 (major, toward L3, Abstract; §4.3, Fig. 7): Agents open 0.7 to 10% of the corpus, top signal recall is 24.7%, and strategy differences don't predict accuracy. What per-case evidence links finding the right documents to a wrong verdict? Are six model averages enough? -->

This is the first academic research paper that I have done more than a cursory read into. So far, I do find the topic to be novel, innovative and interesting. Where it breaks from the mold of what I am familiar with is how AI/LLMs would fit outside of the software engineering space. I do find that the entire case of AI adoption and frontier model benchmarks are overindexed on software engineers while there is a whole other world of non-software engineering professions waiting for their steam engine moment with AI. I would be keen to explore further the topic of eval creation and on pushing AI performance in other domains including Legal. I do intend to read more papers published by these researchers and by Harvey LAB.
<!-- critic #4 (major, blocks L3, Passes 3 to 4; §4.1 to 4.4): Which result in §4 convinces you most, which least, and do the conclusions go beyond the evidence anywhere? -->


Here are some other thoughts that came to mind while reading this paper which I couldn't quite fit into the review.

## Systemic bias and stereotypes
There is a risk that by creating these evals, we are enshrining systemic bias and stereotypes into future models. Without having looked into the exact details of each case and the people/context behind them, there is a risk that there may have been stereotypes and prejudices in play which could have influenced the final outcome of the case. If true, we would only be creating an eval and benchmark which would only further replicate and propagate such biases.
<!-- critic #19 (minor, toward L4, §1; §3.1): Which outcome is the ground truth here? Does the paper discuss bias in the rulings it uses (not found), and what evidence would show whether your concern applies? -->

## Attorney review
Specifically, what attributes of the generation pipeline and the synthetic documents were reviewed by the expert attorney?

## Further reading
The introduction references several other benchmarks for legal question answering, precedent retrieval, hallucination in commercial research tools and bar-exam-style reasoning. Each of these papers are worth exploring for how they created said benchmarks and which piece of the legal process does it aim to solve.

Also everything in "5 Related Work" especially by Harvey LAB.
<!-- critic #20 (minor, toward L6, §5 Legal AI benchmarks): What is Harvey LAB according to §5, and which group's work did you mean to follow? -->

## Performance measurement
Besides the final outcome, what other intermediate steps could have been measured? Would it have revealed meaningful gaps in the model's ability? Is this also a reflection of how we have not been able to fully capture an attorney's ability to reason about a set of documents?
<!-- critic #23 (major, toward L3, App. A Resource budgets; §3.1; §1.1; §2.4): Could the 30-call budget or summary loss in Turn 2 explain wrong commitments rather than reasoning? Is there a human or unbudgeted baseline (not found)? What experiment would separate these? Later: how does App. D.2 Alternative Fact DAGs bear on it? -->

The appendix also mentioned using self-hosted OSS models but did not mention if full-weight or quantized models were used. Either way, it is worth exploring the performing impact when using quantized models on these tasks

## Case filing omissions
In the paper, it mentions that certain filings were discarded from the case documents such as those which would have provided ground truth answers to the agent such as expert opinions. In this case, what impact would it have made if it were included? wouldn't it have had a similar impact on a judge? what other types of filings were omitted? additionally, how was it determined whether to be included or excluded? i believe that it might have been LLM based.
<!-- critic #18 (minor, toward L4, §2.1 paragraph 3): The paper doesn't say who or what decided (not found). What is your belief based on, and how would you mark its confidence for a reader? -->

## Entity extraction and singularity
The paper describes a process of extracting entities and collapsing the same entity described differently across documents into a single entity. At this point, I have not read the appendix but how did they achieve identifying and collapsing a single entity? also, has there been any prior precedent for a model's ability to perform this task? In what ways would a low performance in entity extraction and collapse have impacted the outcome of the main task?
<!-- critic #30 (minor, toward L5, §2.2; App. D.1): Once you finish App. D: does any prompt cover entity disambiguation? If not, what does that mean for reproducing it and for its downstream impact? -->

## Agent setup proposal
Given the opportunity to approach this task, the steps I had in mind would have been: annotate document, setup a DAG between documents to capture the relationship between them, carve out the noise, group related documents together, identify which hypothesis each cluster supports.
<!-- critic #8 (minor, toward L5, Your Agent setup and Generator setup sections): These are approaches, not experiments against the paper. For each, which claim would it test, and what result would raise or lower your trust in it? -->

## Model performance
- Were there any overlaps between solved cases across models? 
- What evidence is there for the claim that Sonnet 4.6 is more deliberate than Haiku and its impact on the task performance?
<!-- critic #26 (minor, toward L3, §4.1 Commitment behavior): Do the commitment rates and conditional accuracies answer this? Is 'more deliberate' tested, or a label for the abstention rate? -->
- Does the entire setup accurately capture a real life case and the personas involved i.e. 2 opposing attorneys and a presiding judge. Instead of coming to a final conclusion from a set of documents, shouldn't our objective have been: Given a set of documents AND a hypothesis to defend, what is the strong argument I can present to defend it?
<!-- critic #29 (minor, toward L5, §1.1; §3.1): What would the ground truth and metric be, and would it measure the capability the paper targets? -->
- is the investigator agent strategy bounded by how a group of agents would have done it? i.e are we handholding the agent on how the task should be done as opposed to giving the agent more freedom in terms of how the task can be executed?
<!-- critic #28 (minor, toward L3, §3.2; App. D.4 Turn 1): After reading D.4, how much structure does the harness impose? Does the evidence support your handholding concern? -->

## Paper extensions
Weaving in forensic-style realism
<!-- critic #17 (minor, toward L3, §6): Is this your proposal or the authors' own stated future work, and how would a reader tell which? -->


## Generator setup
- what about a time-based, random walk document generator anchored by the ground truth case filings?
- The prompt in Opinion pass 1 includes the following "Exclude post hoc expert opinions...". I find that this is a deeply flawed approach as said information would have already made its way into the model's context. What should have been done instead would have been to do a filter pass first to identify if the document is in fact post-hoc expert opinion before introducing it to the model.
<!-- critic #15 (major, blocks L2, App. D.1 Opinion Pass 1; §2.1; App. D.2): Which model reads that prompt: the extractor or the agent under evaluation (§2.1 removes expert opinions from what the agent sees)? Does the leakage concern hold for both? -->