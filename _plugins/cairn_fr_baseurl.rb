# cairn-fr : le site est servi sous un sous-chemin (nanodegauss.github.io/cairn-fr), alors que les pages amont
# écrivent leurs liens internes en absolu ("/second-edition/..."). Ce hook préfixe ces liens par le baseurl dans le
# HTML produit, sans toucher aux sources : les fichiers amont restent identiques, ce qui facilite la synchronisation.
# Sans baseurl (domaine propre), il ne fait rien.
Jekyll::Hooks.register [:pages, :documents], :post_render do |doc|
  base = doc.site.config["baseurl"].to_s.chomp("/")
  next if base.empty? || doc.output_ext != ".html" || doc.output.nil?

  prefixed = %r{\A#{Regexp.escape(base)}(/|\z)}
  # \\? : couvre aussi le HTML sérialisé en JSON (href=\"/...\"), comme celui du générateur de personnage.
  doc.output = doc.output.gsub(/(\s(?:href|src|action)=\\?["'])(\/[^"'\\\/][^"'\\]*|\/)(?=\\?["'])/) do
    attr, path = Regexp.last_match(1), Regexp.last_match(2)
    path.match?(prefixed) ? "#{attr}#{path}" : "#{attr}#{base}#{path}"
  end
end
