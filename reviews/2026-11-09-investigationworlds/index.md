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
categories: [paper-review, Agent evaluation]
---



# Summary

In this paper, the authors introduce a method for creating a benchmark for the Legal domain using synthetically generated data grounded in real case outcomes.

Based on this new benchmark, the authors then measured the performance of several LLMs and the results were shared at the end of the paper. It is important to point out that the crux of the paper focuses on the method of developing the benchmark with the model performance evaluation being a secondary outcome.

The paper was easy to comprehend and follow. It provided sufficient background on the Legal domain and the function being evaluated for someone without any prior knowledge of the matter.

The interesting insight for me is how the definition of done for a task can vary across different domains outside of software engineering. While I am used to the paradigm of a goal being achieved when a checklist of behaviours is met by the system, the legal domain is far more ambiguous. As this paper rightfully puts it, given the same set of documents and evidence, multiple valid hypotheses can be derived from it.

The paper also rightfully addressed the need to identify the key entities in the case filings and to ensure that they are represented consistently.

In summary, I did find the paper interesting and a much needed contribution in the literature on methods for evaluating model performance in different domains. Many new model launches are overhyped on SWE-related benchmarks despite the high adoption of AI tools in other fields.

# What I would like to know more about
While the paper did a good job presenting the information without getting into too much detail, I wish the paper had addressed or discussed in further detail the following:
- The paper mentions that certain case filings were omitted such as those which would have provided ground truth answers. I wish they had gone into more detail as to why they required removal and what other case filings were omitted. (s/n: the method for detecting and omitting this was just part of the system prompt which already introduces that information into the context, poisoning it)
- On the model performance results themselves, I wish the paper had also evaluated on the intermediate steps instead of the final outcome and to even draw more conclusions and hypotheses from the results such as model performance generally failing or succeeding on certain cases over others.

# Concerns that come to mind
- **Systemic bias**. The evals that are generated from these cases reflect the existing biases present at the time of the proceedings up to the final judgement. Discovering the bias would be difficult. Claiming that a case's outcome was biased would be challenging. But it is important that we keep this in mind as we train new models and agents to excel in this benchmark lest it also reflects and perpetuates the bias present in the benchmark.
- **Survivorship bias**. The paper highlights that the source of their ground truth is cases with summary judgement but that is not the only possible outcome of a case. A case may be terminated for several reasons including inability to pay legal fees or settlement. This heavily biases the benchmark in favour of David vs David or Goliath vs Goliath type cases. And is unlikely to account for David vs Goliath cases.
- **Non-representative**. The cases are also not demonstrated to be representative of the population of cases in the real world in terms of the type and diversity of cases.

All that said, as mentioned above, the key breakthrough and finding this paper represents is the method for generating a benchmark which on its own is not guaranteed to carry the above gaps and issues.


# Possible follow-ups from here
- Different generator setups
- Different agent flows for achieving the task
- Synthetically generated documents for OCR. Using something like Blender to introduce controlled noise/transformations on a deterministically generated invoice document.
- Read up on the other papers mentioned which introduced their own Legal related benchmarks.