# ---( toys )--------------------------------------------------
alias trend="curl -s -H \"Accept: application/vnd.github.mercy-preview+json\" \"https://api.github.com/search/repositories?q=stars:%3E1&s=stars&type=Repositories\" | jq -r '.items[] | \"\(.stargazers_count|tostring)|\(.language)|\(.name)|\(.description[:50])...\"' | column -s='|' -t | cat -n"

# ---( util )--------------------------------------------------
alias m="make"
alias pw="ruby -e 'puts Array.new((ARGV[0] || 16).to_i){ rand(63) }.pack(%q!C*!).tr(%Q!\x00-\x3f!, %q!A-Za-z0-9_!)'"

# ---( alias )-------------------------------------------------
alias l="ls -vGlhF"
alias ll="ls -vaGlhF"
alias h="history -ir | uniq -f 4"
alias ag="ag -W 90"
#alias au="sudo apt update && sudo apt upgrade"
alias gp="git pull"
alias gf="git fetch --prune"
alias ga="git add"
alias gb="git branch"
alias gd="git diff"
alias gdc="git diff --cached"
alias gdn="git diff --name-only"
alias gs="git status --short --branch"
alias gc="git checkout"
alias gl="git log --no-merges --pretty=format:'%h %ad %Cgreen(%an)%Creset %s' --date=short"
alias gll='git log --no-merges --graph --decorate -p --date=iso --pretty=format:"%C(yellow)%h%Creset %ce %cd %s"'
function gg {
    git grep -n "$*"
}
function ww {
    (
        grep "$*" /usr/share/dict/words | wc -l
        grep "$*" /usr/share/dict/words
    ) | less -F
}

# ---( export )-------------------------------------------------
# git
export GIT_AUTHOR_NAME=`whoami`
export GIT_COMMITTER_NAME=`whoami`

# shell path
export PATH=/usr/sbin:/usr/local/sbin:$HOME/git/dotfile/bin:$PATH
export PATH=$HOME/local/bin:$PATH
export PATH=$HOME/.rbenv/shims:$PATH
export PATH=$HOME/.vim/bin:$PATH
export PATH=$HOME/.cabal/bin:$PATH
export PATH=$HOME/git/moa/bin:$PATH
export PATH=$HOME/.cargo/bin:$PATH
export PATH=/opt/homebrew/opt/llvm/bin:$PATH
export EDITOR=vi
export SHELL=`which zsh`

# gpg+vim
export GPG_TTY=$(tty)

# pager
export LESSCHARSET=utf-8

# python
export PYTHONDONTWRITEBYTECODE=1 # disable .pyc create

# go
# http://golang.org/doc/install/source
export GOPATH=$HOME/go
export PATH=$PATH:$GOPATH/bin
export PATH=$PATH:/usr/local/go/bin

# --( Git )-----------------------------------------------
autoload -Uz vcs_info
zstyle ':vcs_info:*' formats '%b '
zstyle ':vcs_info:*' actionformats '%b|%a '
precmd () {
    psvar=()
    LANG=en_US.UTF-8 vcs_info
    [[ -n "$vcs_info_msg_0_" ]] && psvar[1]="$vcs_info_msg_0_"
}
# ---( console )-------------------------------------------------
autoload colors
colors
case "$TERM" in
xterm*|kterm*|rxvt*|screen*)
    PROMPT=$'%{${fg[green]}%}| %{${reset_color}%}'
    [ -n "${REMOTEHOST}${SSH_CONNECTION}" ] &&
        PROMPT=$'%{${fg[white]}%}${HOST%%.*}| %{${reset_color}%}'
    setopt prompt_subst
    RPROMPT=$'%{${fg[green]}%}%~ %1v%{${reset_color}%}'
    ;;
*)
    PROMPT='%m:%c%# '
    ;;
esac
TIMEFMT=$'\nreal\t%E\nuser\t%U\nsys\t%S'

# ---( zsh )-------------------------------------------------
HISTFILE=$HOME/.zsh-history     # 履歴をファイルに保存する
HISTSIZE=10000                  # メモリ内の履歴の数
SAVEHIST=10000                  # 保存される履歴の数
setopt extended_history         # 履歴ファイルに時刻を記録
setopt share_history            # 履歴の共有
setopt append_history           # 複数の zsh を同時に使う時など history ファイルに上書きせず追加する
#setopt hist_no_store            # history (fc -l) コマンドをヒストリリストから取り除く。
bindkey -e                      # emacsライクなキーバインド
autoload -U compinit; compinit  # 入力補助
setopt nolistbeep               # 補完時にビープ音を鳴らさない
setopt auto_cd                  # 指定したコマンド名がなく、ディレクトリ名と一致した場合 cd する
setopt auto_list                # 補完候補が複数ある時に、一覧表示する
setopt auto_menu                # 補完キー（Tab, Ctrl+I) を連打するだけで順に補完候補を自動で補完する
setopt auto_param_keys          # カッコの対応などを自動的に補完する
setopt auto_param_slash         # ディレクトリ名の補完で末尾の / を自動的に付加し、次の補完に備える
setopt auto_resume              # サスペンド中のプロセスと同じコマンド名を実行した場合はリジュームする
setopt NO_beep                  # ビープ音を鳴らさないようにする
setopt brace_ccl                # {a-c} を a b c に展開する機能を使えるようにする
setopt correct                  # コマンドのスペルチェックをする
setopt equals                   # =command を command のパス名に展開する
setopt extended_glob            # ファイル名で #, ~, ^ の 3 文字を正規表現として扱う
setopt NO_flow_control          # Ctrl+S/Ctrl+Q によるフロー制御を使わないようにする
setopt hist_ignore_dups         # 直前と同じコマンドラインはヒストリに追加しない
setopt hist_ignore_space        # コマンドラインの先頭がスペースで始まる場合ヒストリに追加しない
setopt hist_verify              # ヒストリを呼び出してから実行する間に一旦編集できる状態になる
setopt NO_hup                   # シェルが終了しても裏ジョブに HUP シグナルを送らないようにする
setopt ignore_eof               # Ctrl+D では終了しないようになる（exit, logout などを使う）
setopt interactive_comments     # コマンドラインでも # 以降をコメントと見なす
setopt list_types               # auto_list の補完候補一覧で、ls -F のようにファイルの種別をマーク表示
setopt long_list_jobs           # 内部コマンド jobs の出力をデフォルトで jobs -l にする
setopt magic_equal_subst        # コマンドラインの引数で --prefix=/usr などの = 以降でも補完できる
setopt mark_dirs                # ファイル名の展開でディレクトリにマッチした場合末尾に / を付加する
setopt multios                  # 複数のリダイレクトやパイプなど、必要に応じて tee や cat の機能が使われる
setopt numeric_glob_sort        # ファイル名の展開で、辞書順ではなく数値的にソートされるようになる
setopt print_eightbit           # 8 ビット目を通すようになり、日本語のファイル名などを見れるようになる
setopt short_loops              # for, repeat, select, if, function などで簡略文法が使えるようになる
setopt prompt_subst             # 色を使う
unsetopt promptcr               # 文字列末尾に改行コードが無い場合でも表示する
setopt transient_rprompt        #コピペの時rpromptを非表示する
setopt autopushd                # cd -[tab] でpushd
#setopt auto_remove_slash       # 最後がディレクトリ名で終わっている場合末尾の / を自動的に取り除く
#setopt bsd_echo                # 内部コマンドの echo を BSD 互換にする
#setopt chase_links             # シンボリックリンクは実体を追うようになる
#setopt clobber                 # 既存のファイルを上書きしないようにする
#setopt correct_all             # コマンドライン全てのスペルチェックをする
setopt extended_history        # zsh の開始・終了時刻をヒストリファイルに書き込む
#setopt hash_cmds               # 各コマンドが実行されるときにパスをハッシュに入れる
#setopt single_line_zle         # デフォルトの複数行コマンドライン編集ではなく、１行編集モードになる
#setopt xtrace                  # コマンドラインがどのように展開され実行されたかを表示するようになる
#setopt mail_warning            # メールスプール $MAIL が読まれていたらワーニングを表示する
#setopt menu_complete           # 補完候補が複数ある時、一覧表示 (auto_list) せず、すぐに最初の候補を補完する
#setopt path_dirs               # コマンド名に / が含まれているとき PATH 中のサブディレクトリを探す
setopt print_exit_value        # 戻り値が 0 以外の場合終了コードを表示する
setopt pushd_ignore_dups       # ディレクトリスタックに同じディレクトリを追加しないようになる
#setopt pushd_to_home           # pushd を引数なしで実行した場合 pushd $HOME と見なされる
#setopt rm_star_silent          # rm * などの際、本当に全てのファイルを消して良いかの確認しないようになる
#setopt rm_star_wait            # rm_star_silent の逆で、10 秒間反応しなくなり、頭を冷ます時間が与えられる
# 補完候補をカラーリング
#eval `dircolors`
export ZLS_COLORS=$LS_COLORS
autoload -Uz compinit; compinit # 補完の利用設定
zstyle ':completion:*:default' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*:default' menu select=1

# ---( Claude Code )--------------------------------------
ccrm() {
  rm -rf ~/.claude/projects/
  mkdir ~/.claude/projects/
  echo "" > ~/.claude/history.jsonl
}
ccusage() {
  find ~/.claude/projects -name '*.jsonl' -type f -exec perl \
    -MJSON::PP -MTime::Local=timegm,timelocal -ne '
    BEGIN {
      $start = timelocal(0, 0, 0, (localtime)[3..5]);
      %rates = (
        "claude-opus-4-8"   => [5, 25, 6.25, 10, .5],
        "claude-opus-5"     => [5, 25, 6.25, 10, .5],
        "claude-opus-5-5"   => [4, 20, 5, 8, .2],
        "claude-sonnet-5-5" => [2, 10, 2.5, 4, .2],
        "claude-fable-5-1"  => [10, 50, 12.5, 20, .25],
        "claude-fable-5-2"  => [8, 40, 10, 16, .2],
        "anthropic.claude-haiku-4-5-20251001-v1:0" => [1, 5, 1.25, 2, .1],
      );
    }

    my $j = eval { decode_json($_) } or next;
    my $u = $j->{message}{usage} or next;
    ($j->{timestamp} // "") =~ /^(\d+)-(\d+)-(\d+)T(\d+):(\d+):(\d+)/ or next;
    my $t = timegm($6, $5, $4, $3, $2 - 1, $1);
    next unless $t >= $start && $t < $start + 86400;

    my $s = $j->{sessionId} // $j->{session_id} // next;
    my $m = $j->{message}{model} // "";
    next if $m eq "<synthetic>";
    $branch{$s} = $j->{gitBranch} if $j->{gitBranch};
    my $r = $rates{$m} or do { $unknown{$m} = 1; next };

    my $c = $u->{cache_creation};
    my @tok = (
      $u->{input_tokens}, $u->{output_tokens},
      $c->{ephemeral_5m_input_tokens}, $c->{ephemeral_1h_input_tokens},
      $u->{cache_read_input_tokens},
    );
    $tok[2] ||= $u->{cache_creation_input_tokens} unless $tok[3];
    $cost{$s} += ($tok[$_] // 0) * $r->[$_] / 1e6 for 0 .. 4;

    END {
      printf "%-12s %s\n", "COST", "GIT_BRANCH";
      printf "\$%-11.4f %s\n", $cost{$_}, $branch{$_} // "-"
        for sort { $cost{$b} <=> $cost{$a} } keys %cost;
      warn "UNKNOWN MODEL: $_\n" for sort keys %unknown;
    }
  ' {} +
}


# ---( docker with lima )--------------------------------------
export DOCKER_HOST=unix://$HOME/.lima/docker/sock/docker.sock

# --( 環境依存 )-----------------------------------------------
[ -f ~/.zshrc.local ] && source ~/.zshrc.local
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
export FZF_DEFAULT_COMMAND='ag --nocolor -g ""'
export VOLTA_HOME="$HOME/.volta"
export PATH="$VOLTA_HOME/bin:$PATH"
