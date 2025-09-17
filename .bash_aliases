# AzerothCore ~/.bash_aliases

# 1. Start server with helpful hints
alias start='bash -c "
  bash /root/start.sh
  echo
  echo \"[✔] AzerothCore started!\"
  echo \"   Use: wow   → attach to world server\"
  echo \"        auth  → attach to auth server\"
  echo
  echo \"   Inside tmux: Ctrl+b then d → detach safely\"
  echo
"'

# 2. Stop server safely with save + countdown
alias stop='bash -c "
  echo \"[1/3] Sending saveall...\";
  tmux send-keys -t world-session \"saveall\" C-m;
  echo \"[2/3] Waiting 30 seconds...\";
  for i in {30..1}; do
    echo -ne \"\r   Shutting down in \$i seconds...\";
    sleep 1;
  done;
  echo -e \"\r   Shutting down now!            \";
  echo \"[3/3] Killing tmux server...\";
  tmux kill-server;
  echo \"✔ Server stopped cleanly.\"
"'

# 3. Show running tmux sessions and attach hints only if they exist
alias status='bash -c "
  if tmux has-session -t world-session 2>/dev/null || tmux has-session -t auth-session 2>/dev/null; then
    echo \"=== Running AzerothCore sessions ===\"
    tmux list-sessions
    echo
    tmux has-session -t world-session 2>/dev/null && echo \"  wow   → attach to world server\"
    tmux has-session -t auth-session 2>/dev/null && echo \"  auth  → attach to auth server\"
  else
    echo \"No AzerothCore servers are running.\"
  fi
"'

# 4. Attach to world server (with reminder)
alias wow='bash -c "
  cd ~/azerothcore-wotlk
  echo \"(Hint: Ctrl+b then d to detach)\"
  read -p \"Press Enter to continue... \"
  tmux attach -t world-session
"'

# 5. Attach to auth server (with reminder)
alias auth='bash -c "
  cd ~/azerothcore-wotlk
  echo \"(Hint: Ctrl+b then d to detach)\"
  read -p \"Press Enter to continue... \"
  tmux attach -t auth-session
"'

# 6. Update core + playerbots module only, prompt to build
alias update='bash -c "
  cd ~/azerothcore-wotlk && git pull
  cd ~/azerothcore-wotlk/modules/mod-playerbots && git pull
  echo \"✔ Update complete!\"
  read -p \"Run build now? [y/N] \" choice
  if [[ \$choice == [Yy] ]]; then
    cd ~/azerothcore-wotlk && ./acore.sh compiler build && echo \"✔ Build finished!\"
  fi
"'

# 7. Update all modules, prompt to build
alias updatemods='bash -c "
  cd ~/azerothcore-wotlk/modules
  find . -mindepth 1 -maxdepth 1 -type d -print -exec git -C {} pull \;
  echo \"✔ All modules updated!\"
  read -p \"Run build now? [y/N] \" choice
  if [[ \$choice == [Yy] ]]; then
    cd ~/azerothcore-wotlk && ./acore.sh compiler build && echo \"✔ Build finished!\"
  fi
"'

# 8. Logs: show last 10 lines from world, auth, playerbots
alias logs='bash -c "
  echo \"--- Worldserver Log ---\"
  tail -n 10 ~/azerothcore-wotlk/env/dist/bin/Server.log 2>/dev/null || echo \"(No log found)\"
  echo
  echo \"--- Authserver Log ---\"
  tail -n 10 ~/azerothcore-wotlk/env/dist/bin/Auth.log 2>/dev/null || echo \"(No log found)\"
  echo
  echo \"--- Playerbots Log ---\"
  tail -n 10 ~/azerothcore-wotlk/env/dist/bin/Playerbots.log 2>/dev/null || echo \"(No log found)\"
"'

# 9. Edit worldserver.conf
alias world='nano ~/azerothcore-wotlk/env/dist/etc/worldserver.conf'

# 10. Edit playerbots.conf
alias pb='nano ~/azerothcore-wotlk/env/dist/etc/modules/playerbots.conf'

# 11. Edit mod_ahbot.conf
alias ah='nano ~/azerothcore-wotlk/env/dist/etc/modules/mod_ahbot.conf'

# 12. Full compile with confirmation and info (moved to bottom)
alias compile='bash -c "
  echo \"Full compile will rebuild all source files and modules from scratch.\"
  echo \"It may take a long time depending on your system.\"
  read -p \"Proceed with full compile? [y/N] \" choice
  if [[ \$choice == [Yy] ]]; then
    cd ~/azerothcore-wotlk && ./acore.sh compiler all
    echo \"✔ Full compile finished!\"
  else
    echo \"Compile cancelled.\"
  fi
"'

# 13. Build only with confirmation and info (moved to bottom)
alias build='bash -c "
  echo \"Build will rebuild only files that changed since last compile.\"
  echo \"It is faster than full compile and good for incremental changes.\"
  read -p \"Proceed with build? [y/N] \" choice
  if [[ \$choice == [Yy] ]]; then
    cd ~/azerothcore-wotlk && ./acore.sh compiler build
    echo \"✔ Build finished!\"
  else
    echo \"Build cancelled.\"
  fi
"'

# 14. Help: list all AzerothCore shortcuts in exact order
alias achelp='echo "
Available AzerothCore shortcuts:

  start       → start servers
  stop        → save & stop servers
  status      → show running tmux sessions
  wow         → attach to world server
  auth        → attach to auth server
  update      → update core + playerbots (optionally build)
  updatemods  → pull all module repos (optionally build)
  logs        → show last 10 lines of world/auth/playerbots logs
  world       → edit worldserver.conf
  pb          → edit playerbots.conf
  ah          → edit ahbot.conf
  compile     → full recompile (confirmation, may take a long time)
  build       → incremental rebuild (confirmation, faster than compile)
"'
