# ------------------------------------------------------------------------------
# Set the PATH environment variable.
# ------------------------------------------------------------------------------

# Store a copy of the default path.
if test -z "$DEFAULT_PATH"; then
    export DEFAULT_PATH=$PATH
fi

# Start with the dotfiles binaries.
PATH="$HOME/.dotfiles/bin"

# $HOME binaries.
if test -d "$HOME/bin"; then
    PATH="$PATH:$HOME/bin"
fi

# Dev binaries.
if test -d "$HOME/dev/bin"; then
    PATH="$PATH:$HOME/dev/bin"
fi

# $HOME/.local binaries.
if test -d "$HOME/.local/bin"; then
    PATH="$PATH:$HOME/.local/bin"
fi

# Go binaries.
if test -d "$HOME/dev/go/bin"; then
    PATH="$PATH:$HOME/dev/go/bin"
fi

# Rust binaries.
if test -d "$HOME/.cargo/bin"; then
    PATH="$PATH:$HOME/.cargo/bin"
fi

# Python installed from python.org.
if test -d "/Library/Frameworks/Python.framework/Versions/3.15/bin"; then
    PATH="$PATH:/Library/Frameworks/Python.framework/Versions/3.15/bin"
elif test -d "/Library/Frameworks/Python.framework/Versions/3.14/bin"; then
    PATH="$PATH:/Library/Frameworks/Python.framework/Versions/3.14/bin"
elif test -d "/Library/Frameworks/Python.framework/Versions/3.13/bin"; then
    PATH="$PATH:/Library/Frameworks/Python.framework/Versions/3.13/bin"
elif test -d "/Library/Frameworks/Python.framework/Versions/3.12/bin"; then
    PATH="$PATH:/Library/Frameworks/Python.framework/Versions/3.12/bin"
fi

# Homebrew binaries (Apple silicon).
if test -d "/opt/homebrew/bin"; then
    PATH="$PATH:/opt/homebrew/bin:/opt/homebrew/sbin"
fi

# Homebrew coreutils binaries without the 'g' prefix.
if test -d "/opt/homebrew/opt/coreutils/libexec/gnubin"; then
    PATH="$PATH:/opt/homebrew/opt/coreutils/libexec/gnubin"
elif test -d "/usr/local/opt/coreutils/libexec/gnubin"; then
    PATH="$PATH:/usr/local/opt/coreutils/libexec/gnubin"
fi

# Homebrew util-linux binaries (Apple silicon).
if test -d "/opt/homebrew/opt/util-linux/bin"; then
    PATH="$PATH:/opt/homebrew/opt/util-linux/bin"
fi

# Homebrew Postgres installation.
if test -d "/opt/homebrew/opt/postgresql@17/bin"; then
    PATH="$PATH:/opt/homebrew/opt/postgresql@17/bin"
fi

# Homebrew curl installation.
if test -d "/opt/homebrew/opt/curl/bin"; then
    PATH="$PATH:/opt/homebrew/opt/curl/bin"
fi

# Macports binaries.
if test -d "/opt/local/bin"; then
    PATH="$PATH:/opt/local/bin:/opt/local/sbin"
fi

# Snowflake CLI binaries.
if test -d "$HOME/.local/share/snowflake-cli/bin"; then
    PATH="$PATH:$HOME/.local/share/snowflake-cli/bin"
fi

# Add the default system path back on at the end.
PATH="$PATH:$DEFAULT_PATH"

# Make it so.
export PATH
