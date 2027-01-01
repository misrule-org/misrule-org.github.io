Jekyll::Hooks.register :posts, :post_convert do |post|
  names = post.site.data["instruments"].to_h { |i| [i["name"], i["id"]] }

  # Things to step over untouched: code blocks, then any HTML tag
  skip = %r{<(pre|code)\b.*?</\1>|<[^>]+>}m
  word = /\b(?:#{names.keys.map { |n| Regexp.escape(n) }.join("|")})\b/

    post.content = post.content.gsub(Regexp.union(skip, word)) do |m|
      names.key?(m) ? %(<span class="mr-tag mr-tag-inline mr-tag-#{names[m]}">#{m}</span>) :m
    end
end
