
<!-- README.md is generated from README.Rmd. Please edit that file -->

# nsseReportTemplates

<!-- badges: start -->

<!-- badges: end -->

The goal of nsseReportTemplates is to host templates for PDF and HTML
reports generated via Quarto or R Markdown.

## Installation

You can install the development version of nsseReportTemplates from
[GitHub](https://github.com/) with:

``` r
# install.packages("pak")
pak::pak("bjdugan/nsseReportTemplates")
```

## Set up a new quarto extension

1.  Change package directory to inst/extdata/\_extensions (may not allow
    \_extensions)
2.  quarto create, extension, format = typst

Which should create the following. Files like logo.png can be added
under nsse-pdf. The .typ files are template partials. It also creates a
template.qmd at base level (./extdata) but other
[sources](https://meghan.rbind.io/blog/2024-08-14-quarto-templates/)
with multiple output formats show the QMD files located under
/\_extensions/nsse-pdf.

The template document controls typsetting while typst-show passes thigns
from Quarto and Pandoc to Typst.

``` r
-/extdata
--template.qmd
--/_extensions
----/nsse-pdf
------typst-show.typ
------typst-templat.typ
------_extension.yml
```

Then include a complimentary function that creates the provided
template.

``` r
# usethis::use_r("create_nsse_pdf.r")
create_nsse_pdf()
```

## Example

An example.

## Resources

- <https://meghan.rbind.io/blog/2024-08-14-quarto-templates/>  
- <https://spencerschien.info/post/r_for_nonprofits/quarto_template/>  
- <https://www.emilyriederer.com/post/team-of-packages/>  
- <https://www.cynthiahqy.com/posts/quarto-extensions-explainer/>  
- <https://rfortherestofus.com/2025/11/quarto-typst-pdf>
