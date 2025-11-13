# --- Welcome Message ---
# This runs every time a new terminal is opened
local_green='\033[0;32m'
local_cyan='\033[0;36m'
local_nc='\033[0m'
echo -e "\n${local_green}Tip:${local_nc} Type ${local_cyan}showcommands${local_nc} to see all your custom commands.\n"
unset local_green local_cyan local_nc

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="robbyrussell"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(git)

source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='nvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch $(uname -m)"

# Set personal aliases, overriding those provided by Oh My Zsh libs,
# plugins, and themes. Aliases can be placed here, though Oh My Zsh
# users are encouraged to define aliases within a top-level file in
# the $ZSH_CUSTOM folder, with .zsh extension. Examples:
# - $ZSH_CUSTOM/aliases.zsh
# - $ZSH_CUSTOM/macos.zsh
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"



showcommands() {
    # Define colors for nicer output
    local GREEN='\033[0;32m'
    local CYAN='\033[0;36m'
    local NC='\033[0m' # No Color

    echo -e "\n${GREEN}🚀 Available Custom Commands:${NC}\n"

    # Helper function to keep alignment perfect
    # Usage: print_cmd "command_name" "description"
    print_cmd() {
        printf "${CYAN}%-25s${NC} %s\n" "$1" "$2"
    }

    # --- LIST OF COMMANDS ---
    print_cmd "onepagecode-notebook" "AI explainer for Jupyter Notebooks (Code & Markdown)."
    print_cmd "pushgit"              "Automates 'git add', 'commit', and 'push'."
    print_cmd "screenshotpdf"        "Converts screenshots (code/text) into a PDF."
    print_cmd "rotatecd"             "Creates a rotating CD video with audio."
    print_cmd "autoreel"             "Runs the auto-reel generation script."
    print_cmd "instaprofiledownload" "Downloads Instagram profile pictures and reels."
    print_cmd "showcommands"         "Lists this help menu."
    
    echo "" # Final blank line
}


alias python3.10='/opt/homebrew/bin/python3.10'
alias python3.12='/opt/homebrew/bin/python3.12'
alias python3.13='/opt/homebrew/bin/python3.13'

eval "$(pyenv init --path)"

export NVM_DIR="$HOME/.nvm"
[ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && . "/opt/homebrew/opt/nvm/nvm.sh"
[ -s "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" ] && . "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm"


# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$('/opt/homebrew/Caskroom/miniconda/base/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "/opt/homebrew/Caskroom/miniconda/base/etc/profile.d/conda.sh" ]; then
        . "/opt/homebrew/Caskroom/miniconda/base/etc/profile.d/conda.sh"
    else
        export PATH="/opt/homebrew/Caskroom/miniconda/base/bin:$PATH"
    fi
fi
unset __conda_setup
# <<< conda initialize <<<

function screenshotpdf() { 
  # Save the current directory
  local original_dir=$(pwd)

  # Change to the desired directory
  cd /Users/sauravtripathi/Downloads/screenshot-pdf || return

  # Activate the virtual environment
  source .venv/bin/activate

  # Ask the user for input
  echo "Is this for code or text? (Enter 'code' or 'text')"
  read -r input_choice

  # Run the appropriate script based on user input
  if [[ "$input_choice" == "code" ]]; then
    python3 code-screenshot.py
  else
    python3 screenshot-book.py
  fi

  # Deactivate the virtual environment
  deactivate

  # Return to the original directory
  cd "$original_dir" || return
}



# Custom command for running the Python script in a virtual environment
rotatecd() {
    # Save the current directory
    local current_dir=$(pwd)
    
    # Navigate to the target directory
    cd /Users/sauravtripathi/Downloads/Create-auto-podcast || return
    
    # Activate the virtual environment
    if [ -f ".venv/bin/activate" ]; then
        source .venv/bin/activate
    else
        echo "Virtual environment not found. Exiting."
        return 1
    fi

    # Run the Python script
    python3 rotating_cd_with_audio.py

    # Deactivate the virtual environment
    deactivate

    # Return to the home directory
    cd ~
}


instaprofiledownload() {
    # Store the current directory
    local original_dir=$(pwd)
    
    # Change to the target directory
    cd /Users/sauravtripathi/Downloads/auto-reel-video-gen/insta-download
    
    # Check if directory change was successful
    if [[ $? -ne 0 ]]; then
        echo "Error: Could not change to target directory"
        return 1
    fi
    
    # Activate virtual environment
    source .insta/bin/activate
    
    # Check if activation was successful
    if [[ $? -ne 0 ]]; then
        echo "Error: Could not activate virtual environment"
        cd "$original_dir"
        return 1
    fi
    
    # Run the Python script
    python3 insta-download.py
    
    # Deactivate virtual environment
    deactivate
    
    # Return to original directory
    cd "$original_dir"
    
    echo "Returned to: $(pwd)"
}



autoreel() {
    local original_dir=$(pwd)  # Store the current directory
    cd /Users/sauravtripathi/Downloads/auto-reel-video-gen || { echo "Failed to change directory"; return 1; }
    
    source .venv/bin/activate || { echo "Failed to activate virtual environment"; return 1; }
    
    python3 main.py
    
    deactivate  # Deactivate virtual environment

    cd "$original_dir"  # Return to the original directory
}

export PATH=$PATH:/usr/local/bin


# Zsh function to automate git add, commit, and push
pushgit() {
  # --- Add all changes ---
  echo "Running 'git add .'..."
  git add .
  if [ $? -ne 0 ]; then
    echo "Error: 'git add .' failed. Aborting."
    return 1 # Exit the function with an error status
  fi
  echo "Successfully added files."
  echo # Add a blank line for better readability

  # --- Get commit message from user ---
  echo -n "Enter commit message: " # -n keeps the cursor on the same line
  read commit_message # Read user input into the commit_message variable

  # Check if the commit message is empty
  if [ -z "$commit_message" ]; then
    echo "Error: Commit message cannot be empty. Aborting."
    return 1 # Exit the function
  fi

  echo "Running 'git commit -m \"$commit_message\"'..."
  git commit -m "$commit_message"
  if [ $? -ne 0 ]; then
    echo "Error: 'git commit' failed. Aborting."
    # Optionally, you might want to unstage files here if commit fails
    # git reset
    return 1
  fi
  echo "Successfully committed changes."
  echo # Add a blank line

  # --- Get branch name from user ---
  # Try to detect current branch, otherwise default to 'main'
  current_branch=$(git rev-parse --abbrev-ref HEAD 2>/dev/null)
  default_branch=${current_branch:-main} # Use current branch if found, else 'main'

  echo -n "Enter branch name to push to (default: '$default_branch'): "
  read branch_name

  # If the user doesn't enter anything, use the default branch
  if [ -z "$branch_name" ]; then
    branch_name="$default_branch"
  fi

  echo "Running 'git push origin $branch_name'..."
  git push origin "$branch_name"
  if [ $? -ne 0 ]; then
    echo "Error: 'git push origin $branch_name' failed."
    return 1
  fi

  echo # Add a blank line
  echo "Successfully pushed to origin $branch_name!"
  echo "Git workflow complete."
}

# You can also add an alias for convenience if you prefer a shorter command
# alias pg='pushgit'


# Function to run the Jupyter Notebook Explainer
onepagecode-notebook() {
    # 1. Define the path to your Python script
    local script_path="/Users/sauravtripathi/Downloads/Terminal-Process/notebook_explainer.py"

    echo "--- Jupyter Notebook Explainer ---"
    
    # 2. Prompt for the notebook file path
    echo -n "Enter the path to the .ipynb notebook file: "
    read notebook_path

    # 3. Validate the notebook path
    if [ -z "$notebook_path" ]; then
        echo "\nError: No notebook path provided. Aborting."
        return 1 # Exit the function
    fi
    
    # Check if the file exists. [[ -f ... ]] is robust in zsh.
    if [[ ! -f "$notebook_path" ]]; then
        echo "\nError: File not found at '$notebook_path'. Aborting."
        return 1
    fi

    # 4. Prompt for the project name
    echo -n "Enter the project name (e.g., 'Data Analysis Tutorial'): "
    read project_name

    # 5. Validate the project name
    if [ -z "$project_name" ]; then
        echo "\nError: Project name cannot be empty. Aborting."
        return 1
    fi

    echo "" # Add a newline for clean output
    echo "Running explainer..."
    echo "  Script:   $script_path"
    echo "  Notebook: $notebook_path"
    echo "  Project:  $project_name"
    echo "-----------------------------------"
    
    # 6. Execute the command
    # We quote the variables to handle paths/names with spaces
    python3 "$script_path" --notebook "$notebook_path" --project "$project_name"
    
    echo "-----------------------------------"
    echo "Explainer process finished."
}
