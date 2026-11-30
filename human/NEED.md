# Employer Pension Order Validation (B2B QDRO)

## Who administers a pension, and why?

An employer offers retirement benefits as part of employee compensation. A **plan administrator** is the person or organisation legally designated to administer that benefit plan: for example, the employer itself or its benefits committee. If the plan names nobody, the employer sponsoring a single-employer plan is normally the administrator. [29 USC §1002(16)(A)–(B)](https://uscode.house.gov/us/usc/119-118/t29/s1002/).

The work includes benefit records, claims and payment decisions. An employer can hire a **third-party administrator (TPA)**, recordkeeper or QDRO specialist to perform particular tasks. A hired service provider is not automatically the legally designated administrator. For QDRO responsibilities, see [PROBLEM_FRAMING.md](PROBLEM_FRAMING.md).

**Retirement benefits are common; this particular pension type is narrower.** In March 2026, 72% of private-industry workers had access to employer retirement benefits, but only 14% had access to defined-benefit pensions—the monthly pensions targeted here. These are worker percentages, not percentages of companies. We should not describe this as a product for “most US companies”. [BLS](https://www.bls.gov/news.release/ebs2.htm).

**Target buyer:** an administration firm or QDRO review specialist serving multiple employers with defined-benefit plans. **User:** its benefits analyst reviewing proposed orders and payment instructions.

## Existing software: YES

| Product/provider | Existing coverage | Verified limitation |
| --- | --- | --- |
| [FreeQDRO Scrutinizer](https://www.freeqdro.com/scrutinizer) | Fixed-rule checks and optional AI review of uploaded order text, including survivor/valuation issues. | Its public interface exposes no dedicated structured plan-and-prior-awards ledger. This does not establish that it cannot analyse supplied supporting information; no failing benchmark has been demonstrated. |
| [QDRO Consultants](https://qdros.com/about/qdro-consultants-difference.html) | Specialist review using proprietary qualification software, case database and implementation instructions. | No demonstrated software deficiency. This is a direct existing competitor, including to the idea of checking nonstandard orders. |
| [Empower approval-service guide, p.1, undated](https://www.empower.com/psc/plan-resources/resources/docs/QDRO-Processing.pdf) | Model-order qualification and subsequent processing. | The guide excludes plans offering joint-and-survivor annuities or restrictive QDRO distribution provisions. This is a **provider-specific service exclusion**; confirm the current offer with Empower. |

**Proposed extension:** validate a candidate against an authoritative plan profile, benefit records and prior awards together. An industry-wide unmet software gap remains unproved.

## How demanded is that gap?

Paid review demand exists: [QDRO Consultants advertises thousands of plan sponsors](https://qdros.com/about/qdro-consultants-difference.html), an undated vendor claim. A [2024 Fidelity–Zions contract](https://www.sec.gov/Archives/edgar/data/109380/000010938024000134/exh101restated401kandesopt.htm), “QDRO Qualifications”, prices nonstandard single-plan manual review at **$1,200**. That fee concerns defined-contribution plans; it does not price our pension niche.

**Unmet demand for our extension: unmeasured.** We have no reliable count of excluded cases, existing-tool errors or customers willing to switch. Existing paid services may already satisfy them.

**Decision gate:** obtain recurring cases a reviewer's current tools cannot handle, with measured manual effort. Until then, this case has not met our unmet-software-need requirement.

Mistakes can cause benefits litigation ([§1132(a)](https://uscode.house.gov/us/usc/119-118/t29/s1132/)); fiduciary breaches causing plan losses can require repayment ([§1109(a)](https://uscode.house.gov/us/usc/119-118/t29/s1109/)). Neither establishes demand for another validator.

- **H1:** selected rules can be formalised faithfully. Test official examples and unseen specialist-labelled decisions, including cases the validator must refer for review.
- **H2:** checking the actual plan and existing awards saves enough review work to buy. Examine a reviewer's recent cases, reasons existing tools were insufficient, review minutes and errors; then test a paid pilot.
