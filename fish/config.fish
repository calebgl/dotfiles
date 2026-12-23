set fish_greeting

if status is-interactive
	if test -z $(pgrep ssh-agent)
		eval $(ssh-agent -c) >/dev/null
		set -Ux SSH_AUTH_SOCK $SSH_AUTH_SOCK
		set -Ux SSH_AGENT_PID $SSH_AGENT_PID
		set -Ux SSH_AUTH_SOCK $SSH_AUTH_SOCK
	end
end

fish_add_path "$HOME/opt/bun-linux-x64"
fish_add_path "$HOME/opt/jacket-linux-x64"
