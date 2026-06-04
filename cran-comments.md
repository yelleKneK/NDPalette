## R CMD check results

0 errors | 0 warnings | 0 notes

* This is a new submission.

## Notes for the CRAN team

* NDPalette provides color palettes that approximate the publicly
  documented University of Notre Dame brand colors. It is an independent
  project, is not affiliated with or endorsed by the University, and says
  so in the DESCRIPTION, the package documentation, the README, and the
  vignette. The hexadecimal values approximate the published brand guidance
  and are not an official color specification.

* The examples and the vignette use the suggested packages 'ggplot2' and
  'rmarkdown'. The package checks cleanly without them: the vignette skips
  its figures when 'ggplot2' is absent, and html_nd_document() errors with
  an informative message if 'rmarkdown' is not installed.

* The reverse-dependency footprint is empty (new package).
