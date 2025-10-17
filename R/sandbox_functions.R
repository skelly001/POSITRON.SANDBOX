#' Get or set the working directory to the data version of current script's directory
#'
#' @param this_dir The directory containing the script calling this function.
#'    Typically should be \code{this.path::this.dir()}.
#' @param set_wd Whether to set (if TRUE) or get (if FALSE) the working directory.
#'    Defaults to TRUE.
#'
#' @return If set_wd is FALSE, returns the data directory path as a string.
#'    If set_wd is TRUE, sets the working directory and returns NULL invisibly.
#'
#' @examples
#' \dontrun{
#' # Get data directory without changing wd
#' data_dir <- data_wd_positron(this.path::this.dir(), set_wd = FALSE)
#' print(data_dir)
#'
#' # Set working directory to data version
#' data_wd_positron(this.path::this.dir())
#' }
#'
#' @export data_wd_positron
data_wd_positron <- function(this_dir, set_wd = TRUE) {
  .check_env_vars_exist()
  this_dir <- force(this_dir)

  all_pieces <- append(
    Sys.getenv("DATA_PATH"),
    .get_script_sub_dir(this_dir)
  )
  change_to <- paste(all_pieces, collapse = os_sep)

  if (!dir.exists(change_to)) {
    warning(glue::glue(
      "The computed data directory {change_to} does not exist. ",
      "You may need to run synchronize_folder_structure() first."
    ))
  }

  if (set_wd) {
    setwd(change_to)
    message(crayon::green(glue::glue("\u2714 Changed to data directory: {change_to}")))
    invisible(NULL)
  } else {
    return(change_to)
  }
}

#' Get or set the working directory to the script version of current script's directory
#'
#' @param this_dir The directory containing the script calling this function.
#'    Typically should be \code{this.path::this.dir()}.
#' @param set_wd Whether to set (if TRUE) or get (if FALSE) the working directory.
#'    Defaults to TRUE.
#'
#' @return If set_wd is FALSE, returns the script directory path as a string.
#'    If set_wd is TRUE, sets the working directory and returns NULL invisibly.
#'
#' @examples
#' \dontrun{
#' # Get script directory without changing wd
#' script_dir <- script_wd_positron(this.path::this.dir(), set_wd = FALSE)
#' print(script_dir)
#'
#' # Set working directory to script version
#' script_wd_positron(this.path::this.dir())
#' }
#'
#' @export script_wd_positron
script_wd_positron <- function(this_dir, set_wd = TRUE) {
  .check_env_vars_exist()
  this_dir <- force(this_dir)

  all_pieces <- append(
    .get_script_root(this_dir),
    .get_script_sub_dir(this_dir)
  )
  change_to <- paste(all_pieces, collapse = os_sep)

  if (set_wd) {
    setwd(change_to)
    message(crayon::green(glue::glue("\u2714 Changed to script directory: {change_to}")))
    invisible(NULL)
  } else {
    return(change_to)
  }
}

#' Switch between data and script versions of the same directory
#'
#' Automatically detects whether the current working directory is in the script
#' or data sandbox and switches to the corresponding location in the other sandbox.
#'
#' @param this_dir The directory containing the script calling this function.
#'    Typically should be \code{this.path::this.dir()}.
#' @param set_wd Whether to set (if TRUE) or get (if FALSE) the working directory.
#'    Defaults to TRUE.
#'
#' @return If set_wd is FALSE, returns the target directory path.
#'    If set_wd is TRUE, sets the working directory and returns NULL invisibly.
#'
#' @examples
#' \dontrun{
#' # Switch between script and data directories
#' switch_data_script_wd_positron(this.path::this.dir())
#' }
#'
#' @export switch_data_script_wd_positron
switch_data_script_wd_positron <- function(this_dir, set_wd = TRUE) {
  .check_env_vars_exist()
  this_dir <- force(this_dir)

  if (.is_data_wd(getwd())) {
    res <- script_wd_positron(this_dir, set_wd = FALSE)
    if (set_wd) {
      message(crayon::cyan("data \u2192 script"))
      setwd(res)
    } else {
      return(res)
    }
  } else {
    if (.is_script_wd(getwd())) {
      res <- data_wd_positron(this_dir, set_wd = FALSE)
      if (set_wd) {
        message(crayon::cyan("script \u2192 data"))
        setwd(res)
      } else {
        return(res)
      }
    }
  }

  invisible(NULL)
}

#' Returns corresponding data directory for current script
#'
#' Convenience alias for \code{data_wd_positron(this.path::this.dir(), set_wd = FALSE)}
#'
#' @return The data directory path as a string
#'
#' @examples
#' \dontrun{
#' print(dd())
#' }
#'
#' @export dd
dd <- function() {
  return(data_wd_positron(this.path::this.dir(), set_wd = FALSE))
}
