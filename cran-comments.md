## Submission

This is a feature and bug-fix release (0.1.3 -> 0.2.0):

* Input validation: invalid inputs now give clear errors instead of silently
  returning a wrong ranking.
* New interactive app `ahp_app()`; 'shiny', 'bslib' and 'DT' are in Suggests
  only, and the app's tests are skipped when they are not installed.
* New helpers `ahp_weights()` and `ahp_ranking()`, a print method and a
  weights plot.

## Test environments

* local Ubuntu 24.04, R 4.3.3
* GitHub Actions: macOS (release), Windows (release),
  Ubuntu (devel, release, oldrel-1)

## R CMD check results

0 errors | 0 warnings | 0 notes

## Reverse dependencies

There are no reverse dependencies on CRAN.
