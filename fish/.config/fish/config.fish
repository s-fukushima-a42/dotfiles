if status is-interactive
    # Commands to run in interactive sessions can go here
    # zoxide
    zoxide init fish | source
    #
    #starship
    starship init fish | source

    #zenhan
    fish_add_path ~/.local/bin

    abbr -a zj zellij
    abbr -a lmk "latexmk; latexmk -pvc"

end
