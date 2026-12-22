_default:
	@just -l

format:
	find nix -name "*.nix" -type f -exec nixfmt -w 200 {} \;

update: nix-update

nix-update:
	cd nix && sudo nix flake update

nvim-update:
	nvim --headless "+Lazy! update" +qa

apply-local +PROFILE:
	#cd nix && sudo nixos-rebuild switch --flake path:.#{{PROFILE}}
	nh os switch ./nix -H {{PROFILE}} --ask

apply-to +HOST:
	rsync -a --delete $(pwd)/* {{HOST}}:~/dotfiles
	ssh -t {{HOST}} "cd ~/dotfiles/nix && sudo nixos-rebuild switch --flake path:.#{{HOST}}"

copy-nix-pkg pkg host:
    #!/usr/bin/env bash
    set -euo pipefail
    mapfile -t matches < <(find /nix/store -maxdepth 1 -name "*{{pkg}}" -print)
    count=${#matches[@]}
    if [[ "$count" -eq 0 ]]; then
        echo "No matches found for {{pkg}}"
        exit 1
    fi
    nix copy --to ssh://{{host}} "${matches[@]}"

gc:
	sudo nix profile wipe-history --profile /nix/var/nix/profiles/system --older-than 3d
	sudo nix-store --gc
