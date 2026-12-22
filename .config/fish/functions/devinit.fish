function devinit --description 'Create a devenv in the current dir using languages from ~/.config/devenv/langs'
    set -l langs_dir (realpath ~/.config/devenv/langs)
    set -l available (path basename $langs_dir/*)

    if test (count $argv) -eq 0; or contains -- $argv[1] -h --help
        echo "usage: devinit LANG..."
        echo "available: $available"
        return 1
    end
    for l in $argv
        if not contains -- $l $available
            echo "devinit: unknown language '$l' (available: $available)" >&2
            return 1
        end
    end
    if test -e devenv.yaml; or test -e devenv.nix
        echo "devinit: devenv.yaml/devenv.nix already exists here" >&2
        return 1
    end

    begin
        echo '# yaml-language-server: $schema=https://devenv.sh/devenv.schema.json'
        echo 'inputs:'
        echo '  nixpkgs:'
        echo '    url: github:cachix/devenv-nixpkgs/rolling'
        echo '  langs:'
        echo "    url: path:$langs_dir"
        echo '    flake: false'
        echo 'allow_unfree: true'
        echo 'imports:'
        for l in $argv
            echo "  - langs/$l"
        end
    end >devenv.yaml

    printf '%s\n' \
        '{ pkgs, ... }:' \
        '{' \
        '  # Languages come from devenv.yaml imports. Project-specific stuff goes here.' \
        '  # packages = [ pkgs.jq ];' \
        '  # env.FOO = "bar";' \
        '  # services.postgres.enable = true;' \
        '}' >devenv.nix

    if not test -e .gitignore; or not grep -q '^\.devenv' .gitignore
        printf '%s\n' '# devenv' '.devenv*' 'devenv.local.nix' 'devenv.local.yaml' '.pre-commit-config.yaml' >>.gitignore
    end

    devenv allow
    echo "devenv ready with: $argv  (cd out and back in, or run: devenv shell)"
end
