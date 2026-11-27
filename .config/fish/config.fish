function __fish_user_login
    __fish_user_set_path
    __fish_user_set_envars
end

function __fish_user_interactive
    __fish_user_key_bindings
    fish_config theme choose "coolbeans"
    set -g fish_greeting

    ### Variables ####################################################
    set -gx A "$HOME/Sync/Documents/Housing/03 midvale towers"
    set -gx D "$HOME/Downloads"
    set -gx N "$HOME/Sync/Notes"
    set -gx O "$HOME/Sync/Research/quantum/08_qir"
    set -gx OA "$HOME/Sync/Research/quantum/08_qir"
    set -gx OB "$HOME/Sync/Research/quantum/07_symbolic_execution"
    set -gx Q "$HOME/Sync/Documents/UCLA/26-27/Fall"
    set -gx R "$HOME/Sync/Research/quantum"
    set -gx S "$HOME/Sync"
    set -gx T "$HOME/Sync/Documents/UCLA/TA/181/2026-summer"

    ### Host-dependent ###############################################
    switch $_HOSTNAME
        case 'biquando-v'
            set -l ARCHIVE_BASE "$HOME/Archive"
            set -g ARCHIVE (date "+$ARCHIVE_BASE"'/%y/%m')
            test -d "$ARCHIVE"; or mkdir -p $ARCHIVE
            if ! test -d "$ARCHIVE"
                mkdir -p $ARCHIVE
            end
            rm -f "$ARCHIVE_BASE/current"
            ln -s (date "+%y/%m") "$ARCHIVE_BASE/current"
    end
end

status is-login; and __fish_user_login
status is-interactive; and __fish_user_interactive

# direnv hook
which direnv 1>/dev/null 2>&1 && direnv hook fish | source
