# markdownlint style for this Jekyll blog, loaded from .mdlrc via: style './.mdlstyle.rb'
#
# Starts from mdl's "default" style (every rule except MD040 fenced-code-language
# and MD041 first-line-h1), then applies blog-specific adjustments:
#
#   MD013 line-length         excluded — posts are soft-wrapped and contain long
#                              URLs plus Liquid templates. Keep the author's
#                              source formatting rather than enforcing a width.
#   MD026 header-punctuation  excluded — headings deliberately end with ? / ...
#   MD033 inline-html         excluded — a post embeds a YouTube <iframe>.
#   MD036 emphasis-as-heading excluded — a standalone italic image caption.
#   MD029 ol-prefix           configured to :ordered so sequential lists
#                              (1. 2. 3.) are valid. The default :one style
#                              insists every item be the literal "1.".
all
exclude_rule 'MD040'
exclude_rule 'MD041'
exclude_rule 'MD013'
exclude_rule 'MD026'
exclude_rule 'MD033'
exclude_rule 'MD036'
rule 'MD029', :style => :ordered
