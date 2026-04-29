create_nsse_pdf <- function(file_name = NULL,
                            ext_name = "nsse-pdf",
                            interactive = FALSE
                            ) {

  if (is.null(file_name)) stop("Must provide proper filename.")

  # create folder and copy from internals to
  if(!file.exists(paste0("_extensions/", ext_name))) dir.create(paste0("_extensions/", ext_name))

  file.copy(
    from = system.file(paste0("extdata/_extensions/", ext_name),
                       package = "nsseReportTemplates"),
    to = paste0("_extensions/"),
    overwrite = TRUE,
    recursive = TRUE,
    copy.mode = TRUE
  )

  # create new report from template; may not be necessary in this case
  file.copy("_extentions/nsse-pdf/nsse-pdf-report-template.qmd",
            paste0(file_name, "qmd")
            )

  # open in new editor if using interactively
  if (interactive) file.edit(paste0(file_name, "qmd"))

}
