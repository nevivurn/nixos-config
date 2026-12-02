let
  keyPart = builtins.match "[^ ]+ [^ ]+ ([^\n]*)\n?" (builtins.readFile ../../allowed_signers);
in
[ ''cert-authority,principals="nevivurn" ${builtins.head keyPart}'' ]
