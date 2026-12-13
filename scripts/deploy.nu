# Deploy the cyberia.meme site → front-primary:/var/www/html/cyberia.meme/
#
# the ssh alias front-primary logs in as root and the docroot belongs to the sites' user
# cyber: the remote side runs as cyber, so a deploy never changes the owner of a file.
#
#   nu scripts/deploy.nu

def main [] {
  let root = (
    if ($"($env.PWD)/index.html" | path exists) { $env.PWD }
    else { error make {msg: "run from cyberia-meme root"} }
  )
  print "→ rsync → front-primary:/var/www/html/cyberia.meme/"
  ^ssh front-primary "sudo -u cyber mkdir -p /var/www/html/cyberia.meme"
  ^rsync -az --delete --rsync-path "sudo -u cyber rsync" --exclude ".git" --exclude "scripts" --exclude "README.md" $"($root)/" "front-primary:/var/www/html/cyberia.meme/"
  print "✓ deployed → https://cyberia.meme/"
}
