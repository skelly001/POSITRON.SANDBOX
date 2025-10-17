os_sep <- .Platform$file.sep

#' Check if required environment variables exist
#' @keywords internal
.check_env_vars_exist <- function() {
  dp <- Sys.getenv("DATA_PATH")
  if (dp == "" || is.null(dp)) {
    stop(
      paste(
        "The environment variable DATA_PATH was never set.",
        "Set it in your VSCode settings.json or in .Renviron with",
        "DATA_PATH='your/data/path'"
      )
    )
  }

  sp <- Sys.getenv("SCRIPT_PATH")
  if (sp == "" || is.null(sp)) {
    stop(
      paste(
        "========================================\n",
        "The environment variable SCRIPT_PATH was never set.\n\n",
        "You can set it in VSCode settings.json under",
        "'positron.sandbox.scriptPath' or in your .Renviron file.\n",
        "Typically, it should point to your git-tracked R scripts directory.\n",
        "Example: SCRIPT_PATH='C:/Users/username/dev/r_script_sandbox'\n",
        "========================================\n",
        sep = ""
      )
    )
  }
}

#' Get path parts by splitting on OS-appropriate separator
#' @keywords internal
.get_path_parts <- function(path) {
  if (is.null(path)) {
    return(NULL)
  }
  if (grepl("\\\\", path)) {
    sep <- "\\\\"
  } else {
    sep <- os_sep
  }

  return(
    unlist(
      strsplit(
        path, sep
      )
    )
  )
}

#' Check if path is in script working directory
#' @keywords internal
.is_script_wd <- function(path) {
  .check_env_vars_exist()
  return(grepl(gsub("\\\\", "/", Sys.getenv("SCRIPT_PATH")), path))
}

#' Check if path is in data working directory
#' @keywords internal
.is_data_wd <- function(path) {
  .check_env_vars_exist()
  return(grepl(gsub("\\\\", "/", Sys.getenv("DATA_PATH")), path))
}

#' Get subdirectory path relative to script or data root
#' @keywords internal
.get_script_sub_dir <- function(path) {
  .check_env_vars_exist()
  if (.is_script_wd(path)) {
    root <- Sys.getenv("SCRIPT_PATH")
  } else {
    root <- Sys.getenv("DATA_PATH")
  }
  path_parts <- .get_path_parts(path)
  root_parts <- .get_path_parts(root)
  sub_dir_parts <- setdiff(path_parts, root_parts)
  ret <- paste(sub_dir_parts, collapse = os_sep)
  return(ret)
}

#' Get the script root path
#' @keywords internal
.get_script_root <- function(path) {
  .check_env_vars_exist()
  return(Sys.getenv("SCRIPT_PATH"))
}

#' Case-insensitive path matching for macOS
#' @keywords internal
`%os_in%` <- function(element, collection) {
  if ((Sys.info()["sysname"] == "Darwin")) {
    element <- tolower(element)
  }
  return(element %in% collection)
}
