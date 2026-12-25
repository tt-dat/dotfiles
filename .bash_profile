[[ -f ~/.bashrc ]] && . ~/.bashrc

# autostart X at tty1 login and autologout when the X server is killed
if [ -z "$DISPLAY" ] && [ "$XDG_VTNR" -eq 1 ]; then
	exec startx
fi
