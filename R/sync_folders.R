#' Synchronize folder structure between script and data sandboxes
#'
#' Mirrors the folder structure from the script sandbox to the data sandbox,
#' ensuring both have identical directory hierarchies. Does NOT copy files,
#' only creates matching directories. Excludes .git, .Rproj.user, and .Rcache
#' directories from synchronization.
#'
#' @return NULL invisibly. Prints progress messages.
#'
#' @examples
#' \dontrun{
#' synchronize_folder_structure()
#' }
#'
#' @export synchronize_folder_structure
synchronize_folder_structure <- function() {
  .check_env_vars_exist()

  setwd(normalizePath(Sys.getenv("SCRIPT_PATH")))
  folder_structure <- list.dirs(".")

  # Do not mirror .git, .Rproj.user, .Rcache directories
  idx_1 <- !grepl("\\.git", folder_structure)
  idx_2 <- !grepl("\\.Rproj\\.user", folder_structure)
  idx_3 <- !grepl("\\.Rcache", folder_structure)
  folder_structure <- folder_structure[idx_1 & idx_2 & idx_3]

  message(".", appendLF = FALSE)
  original_wd <- getwd()

  tryCatch(
    setwd(Sys.getenv("DATA_PATH")),
    error = function(err) {
      cat(
        paste(
          sprintf(
            "There was a problem setting working directory
            \x1b[31m>>> %s\x1b[0m\nDid you set DATA_PATH?",
            sub("\n", "", err)
          ),
          "\n",
          sep = ""
        )
      )
    }
  )

  message(".", appendLF = FALSE)
  cur_data_fs <- list.dirs()

  if ((Sys.info()["sysname"] == "Darwin")) {
    cur_data_fs <- tolower(cur_data_fs)
  }

  dirs_created <- 0
  for (f_i in folder_structure) {
    if (!(f_i %os_in% cur_data_fs)) {
      dir.create(f_i)
      dirs_created <- dirs_created + 1
    }
  }

  setwd(original_wd)

  message(
    crayon::green(
      sprintf(
        "\r\u2714 Sandbox Setup: Script \u2194 data folder synchronization succeeded (%d new directories created)",
        dirs_created
      )
    )
  )

  invisible(NULL)
}

#' Setup function for sandbox environment
#'
#' Main function to handle various tasks including folder synchronization
#' for the startup of sandbox workflow in Positron.
#'
#' @return NULL invisibly
#'
#' @examples
#' \dontrun{
#' setup_sandbox_positron()
#' }
#'
#' @export setup_sandbox_positron
setup_sandbox_positron <- function() {
  if (!"POSITRON.SANDBOX" %in% rownames(utils::installed.packages())) {
    stop(paste(
      "\u001b[34mSandbox Setup: ",
      "\u001b[31mPOSITRON.SANDBOX must be installed for the sandbox workflow to work correctly",
      " \U2717",
      sep = ""
    ))
  }

  # Set options for convenience
  options(scripts_root_folder = Sys.getenv("SCRIPT_PATH"))
  options(data_root_folder = Sys.getenv("DATA_PATH"))

  synchronize_folder_structure()

  message(crayon::green("\u2714 Sandbox environment initialized for Positron"))
  invisible(NULL)
}
