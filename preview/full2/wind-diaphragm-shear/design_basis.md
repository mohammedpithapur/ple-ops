# Design Basis — Building A2 Wind Diaphragm & Shear Walls

## Table 1: Key Parameters
| item | value | source |
| Kzt | 1.19 | TS-2026-02 §4–5 (supersedes 1.00) |
| Ke | 0.867045 | EOR criteria §4.2; ALTA-2025-77 §1 (zg = 3941.02 ft) |
| q_h_psf | 28.745 | EOR criteria §4.2; q(z) at mean roof height 28 ft |
| screen_wall_top_ft | 36 | SR-2026-118 §5.2; IFC governs over PC-S01 |
| asbuilt_opening_panel | N1 screen wall legs ≥ 2 ft | EOR criteria §5.4; IFC as-built |
| asd_combination | 0.6W | EOR criteria §3.3; Spec 01 33 00 §1.7 |
| omega_d | 2.35 | EOR criteria §7.2; CDS-B36 |
| analysis_method | DIAPH-MT semi-rigid | EOR criteria §9 |
| mesh_level | L2 (H = 5 ft) reporting; L1/L3 convergence | EOR criteria §9.1, §9.7 |

## Table 2: Governing Scenario per Wall Line
| line | governing scenario |
| S | W05 |
| N1 | W01 |
| W | W07 |
| E | W01 |
| N2 | W01 |
| E2 | W01 |

## Document Conflicts Resolved
1. **PC-S01 vs IFC (panels):** PC-S01 (2024-11) is superseded (T-204 item 10). The 2026 federated model governs panel marks, lengths, thickness, top elevations and openings. Screen wall N1 is 36 ft top per IFC / SR-2026-118, not 31 ft.
2. **N1 screen wall height:** 2024 schedule shows 31 ft and is not reissued; SR-2026-118 §5.2 and IFC establish 36 ft top. Used 36 ft for q_p.
3. **Criteria Rev 0 vs Rev 2:** Rev 0 (2024-05-03) superseded by Rev 2 (T-204 item 12). Used Rev 2 throughout.
4. **Kzt 1.00 vs 1.19:** TS-2026-02 §4–5 supersedes Kzt=1.00; used Kzt=1.19 all azimuths/elevations.
5. **V 105 vs 115 mph:** AHJ letter supersedes 105 mph/Risk Cat II memo; used V=115 mph, Risk Category III.

## Analysis & Design Summary
- 12 wind scenarios W01-W12 per EOR criteria §4.5, torsion e = ±0.15B per §6.6.
- ASD = 0.6 × strength (0.6W combination); all reported quantities ASD; drawings state ASD.
- Diaphragm deflection limit 0.55 in; pier drift limit h/400; unit shear ≤ deck ASD capacity.
- Installed cost: $182813.60 (deck 141168.00 + chords 6125.60 + embeds 35520.00 + tie-downs 0.00).