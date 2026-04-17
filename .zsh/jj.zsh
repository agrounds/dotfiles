# fetch the default branch,
# delete the provided bookmark (including remote bookmarks),
# and abandon all non-default-branch revisions
jjdone() {
  local mb=${DEFAULT_BRANCH:-main}
  jj fetch $mb
  jj new $mb
  jj abandon --retain-bookmarks "(::$1 | $1::) ~ ::$mb"
  jj b forget --include-remotes "$1"
}
# fetch a remote branch and move ahead of it
# use default branch if unspecified
jjpull() {
  local mb=${DEFAULT_BRANCH:-main}
  local b="${1:-$mb}"
  jj fetch "$b"
  jj new "$b"
}

# manually set dynamic completions for jjdone & jjpull
function _jjbookmarks() {
  local -a bookmarks
  bookmarks=($(jj --quiet b list -T 'self.name() ++ " "'))
  _values 'bookmarks' $bookmarks
}
compdef _jjbookmarks jjdone
compdef _jjbookmarks jjpull

