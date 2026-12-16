---
episode: 0037
date: 2026-12-07
libsynId: 44136762
summary: |
  A better model can't make up for the wrong data. Carl and Brandon explore
  how retrieval, permissions, and freshness shape AI systems you can trust
  beyond the demo.
---

# Data Architecture for AI

## Summary

A language model can make sense of an invoice, but it doesn't know whether your
team is reimbursing an employee or chasing a late payment unless you give it
that context. Carl and Brandon separate what the model learns during training
from what the application supplies at runtime. An approved policy is a better
source than the email thread that debates it, and even something as small as a
missing time zone or a lost strikethrough in Excel can change the answer.

Getting the right context to the model is familiar data engineering with a new
consumer. The hosts trace the path from ingesting and enriching documents to
chunking, embedding, ranking, and evaluating what comes back. They compare
retrieval-augmented generation, hybrid search, and graph-style retrieval, and
explain how a semantic model gives terms like "customer" a consistent meaning
across data sources. A citation still has to support the claim, and the model
can explain an expense limit without being the thing that enforces it.

A system can keep answering long after its data feed stops updating. That's why
production needs clear ownership, monitoring for stale data and drifting
indexes, and checks on whether the system still retrieves useful evidence. The
architecture depends on what the system is allowed to do and how current its
information needs to be: an overnight summary and an agent that makes changes
don't need the same safeguards or the same access to live data.

## Links

### Retrieval and context

- [Retrieval-augmented generation in Azure AI Search](https://learn.microsoft.com/en-us/azure/search/retrieval-augmented-generation-overview)
- [Chunking documents for vector search](https://learn.microsoft.com/en-us/azure/search/vector-search-how-to-chunk-documents)
- [Hybrid search: combining keyword and vector queries](https://learn.microsoft.com/en-us/azure/search/hybrid-search-overview)

### Data access and governance

- [Model Context Protocol overview](https://modelcontextprotocol.io/docs/getting-started/intro)
- [Semantic models in Power BI](https://learn.microsoft.com/en-us/power-bi/connect-data/service-datasets-understand)
- [DirectQuery in Power BI](https://learn.microsoft.com/en-us/power-bi/connect-data/desktop-directquery-about)
- [Microsoft Purview sensitivity labels](https://learn.microsoft.com/en-us/purview/sensitivity-labels)
