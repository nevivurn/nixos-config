let
  lines = builtins.filter (l: builtins.isString l && l != "") (
    builtins.split "\n" (builtins.readFile ../../allowed_signers)
  );
  # allowed_signers: <principal> <options> <keytype> <key> [comment]
  keyParts = builtins.filter (m: m != null) (map (builtins.match "[^ ]+ [^ ]+ (.*)") lines);
in
map (m: ''cert-authority,principals="nevivurn" ${builtins.head m}'') keyParts
