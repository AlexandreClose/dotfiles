alias edit="open -a CotEditor"
alias memos='cd ~/Library/Group\ Containers/group.com.apple.VoiceMemos.shared/Recordings'
alias ai!="aicmd"
alias aimodels="ollama list"
alias on='gh workflow run "Set ON daily" --repo ToulouseMetropole/iadata-ms-healthcheck --ref develop'
alias off='gh workflow run "Set OFF daily" --repo ToulouseMetropole/iadata-ms-healthcheck --ref develop'
alias kall="pkill -u $USER"
alias dclocal='docker context use default'
alias dcdev='docker context use dev'
alias dcprod='docker context use prod'
alias dcdev1='docker context use dev1'
alias dcprod1='docker context use prod1'
alias dcdev2='docker context use dev2'
alias dcprod2='docker context use prod2'
alias dcdev3='docker context use dev3'
alias dcprod3='docker context use prod3'
alias ktopic="$HOME/scripts/ktopic.sh"
alias updatedb="SSH_TARGET=dev1 MYSQL_USER=tm-iadata-sql MYSQL_PASSWORD=SVZsaUjMd4mMx4wrFB8cM8z3 ~/scripts/update-iadata-dump.sh"
