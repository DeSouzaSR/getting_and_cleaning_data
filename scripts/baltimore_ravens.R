library(rvest)

html_txt <- resp_body_string(resp)
doc <- read_html(html_txt)

# Exemplo de inspeção rápida
html_text2(html_elements(doc, "title"))