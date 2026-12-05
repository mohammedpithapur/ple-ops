# Method note — frame extension over an occupied floor

## Governing documents
TWP-09 temporary works procedure revision C is issued and in force; it supersedes
revision B (retained in the document set marked SUPERSEDED) and revision C governs
where the two disagree — for example the contract completion date is day 250 under
rev C clause 3.3, not day 310 as in rev B. Revision C adopts 29 CFR 1926.451
(scaffolds), .703 (cast-in-place concrete / strike and reshoring), .250 (storage),
.34 (egress) and .1408 (power lines). Where TWP-09 clauses overlap, the specific
provision governs: clause 5.3 makes the scaffold serving bands E to G heavy duty
because the crane bucket lands at the slab edge, while clause 5.4 makes scaffolds
serving occupied space medium duty; bands E to G are therefore heavy even though
their space below is new work, and bands A to D are medium duty. The design record
set (storey elevations, grid, sections, slab thickness, zone breakdown) derives
from the LivingBIM dataset (DOI 10.5281/zenodo.17934615, CC BY 4.0), and that
attribution is carried with the reproduced dimensions.

## Striking and reshoring method
Every slab is struck at the mix early-strike age (7 days for M40-PUMP pump-placed
slabs, 4 days for M50-HE crane-and-bucket slabs) because each slab is reshored as
the original shores are removed, permitted by TWP-09 clause 6.3 and
1926.703(e)(1)(i). Reshoring is RS-16 posts on 8 ft centres in both directions
(TWP-09 6.4 / 1926.703(e)(2)); reshores stay in place until the slab reaches full
strength at pour + 28 days. Striking at 28 days without reshoring was considered
and rejected: it would hold the full shoring area in the yard for roughly three
extra weeks per zone-lift and blow the 3600 sf yard stock. Original shores are
SP-16 posts on a 3.5 ft grid in every zone (the 4.0 ft grid was checked and fails:
387.6 psf × 4.0² = 6201.6 lb > 6000 lb). Post load = design load × grid²:
4748.1 lb for pump-placed zones (312.6 + 10 + 50 + 15 = 387.6 psf) and 5054.35 lb
for bucket-placed zones (312.6 + 10 + 75 + 15 = 412.6 psf), i.e. 79–84% of the
6000 lb SP-16 rating. Required extension = soffit − lift base − 0.75 ft ≈ 13.83 ft
on all three lifts, covered by the 16 ft SP-16 (SP-13 at 13 ft is too short).

## Constraint that governs each zone
The yard shoring stock (3600 sf of soffit) is the package-wide governor: it sets
the phasing of every zone-lift, so shoring starts are staggered and no day exceeds
3600 sf (reshoring occupies 25% of zone area until pour + 28 days). Scaffold face
stock (120 ft) and laydown (16 units) are checked per day; the three stair-core
zones (Z-A-N, Z-B-S, Z-E-S) are never shored on the same day (limit 1). One tower
crane at 10 hours per shift and eight gangs are levelled by the earliest-start
scheduler, with omitted-work charging applied at the busiest declared day.

## Margins applied
Shoring posts run at 79–84% of rated capacity (headroom 545–1252 lb per post).
Scaffold ties are snapped to frame lifts (6.5 ft), starting at the closest member
to the 4:1 height and repeated every 20 ft (narrow, 3 ft base) or 26 ft (wide,
5 ft base), with the top tie within one 4:1 height of the scaffold top; platforms
are 28.5 in wide against the 18 in minimum, front edge 12 in with guardrail where
closer than 14 in, guardrails 42 in (within 38–45 in), mud-sill bearing under
2000 psf. Crane rated capacity at the working radius exceeds the heaviest pick by
at least 870 lb; power-line Option 3 uses the Table A 10 ft min approach and a
demarcated radius no greater than 145 ft. Programme makespan is day 229 against
the day-250 deadline, leaving 21 days of float. All hard constraint families are
registered in constraint_register.csv (citing in-force documents only): 34 hard
and 1 soft requirement.
