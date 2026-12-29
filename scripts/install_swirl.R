library(swirl)

instalar_curso_swirl <- function(
    curso = "Getting and Cleaning Data",
    destino_cursos = file.path(Sys.getenv("USERPROFILE"), "Documents", "swirl_courses"),
    urls = c(
      "https://codeload.github.com/swirldev/swirl_courses/zip/refs/heads/master",
      "https://github.com/swirldev/swirl_courses/archive/refs/heads/master.zip",
      "https://codeload.github.com/swirldev/swirl_courses/zip/refs/heads/main"
    )
) {
  dir.create(destino_cursos, recursive = TRUE, showWarnings = FALSE)
  swirl_options(swirl_courses_dir = destino_cursos)
  
  zip_tmp <- tempfile(fileext = ".zip")
  on.exit(unlink(zip_tmp), add = TRUE)
  
  # Tenta diferentes métodos de rede caso o libcurl padrão sofra bloqueio TLS/proxy
  metodos <- intersect(c("libcurl", "wininet", "curl", "wget"), c("libcurl", "wininet", "curl", "wget"))
  baixou <- FALSE
  
  for (u in urls) {
    for (m in metodos) {
      unlink(zip_tmp)
      status <- tryCatch(
        suppressWarnings(
          download.file(
            url = u,
            destfile = zip_tmp,
            method = m,
            mode = "wb",
            quiet = TRUE
          )
        ),
        error = function(e) 1L
      )
      
      if (identical(status, 0L) && file.exists(zip_tmp)) {
        tamanho <- file.info(zip_tmp)$size
        # Assinatura padrão de arquivo ZIP: "PK" (0x50 0x4b)
        cabecalho <- readBin(zip_tmp, what = "raw", n = 2L)
        zip_valido <- !is.na(tamanho) && tamanho > 10000L && identical(cabecalho, as.raw(c(0x50, 0x4b)))
        
        if (zip_valido) {
          message("Download válido via ", m, " (", tamanho, " bytes) em: ", u)
          baixou <- TRUE
          break
        } else {
          primeiras_linhas <- tryCatch(paste(readLines(zip_tmp, n = 3L, warn = FALSE), collapse = " | "), error = function(e) "")
          warning("Resposta não é ZIP válido (", m, ", ", tamanho, " bytes): ", substr(primeiras_linhas, 1L, 160L))
        }
      }
    }
    if (baixou) break
  }
  
  if (!baixou) {
    stop(
      "Não foi possível baixar um ZIP válido do swirl_courses. ",
      "Verifique proxy/firewall/certificados TLS ou baixe o ZIP manualmente no navegador.",
      call. = FALSE
    )
  }
  
  install_course_zip(
    path = zip_tmp,
    multi = TRUE,
    which_course = curso
  )
  
  message("Curso instalado em: ", destino_cursos)
  invisible(destino_cursos)
}

# Execução
instalar_curso_swirl("Getting and Cleaning Data")
swirl()