# Lido por todo bash da sandbox (BASH_ENV)
unset NPM_CONFIG_PREFIX
export NVM_DIR="$HOME/.nvm"
. "$NVM_DIR/nvm.sh" --no-use
# Só no primeiro shell, para os filhos herdarem o `nvm use` do pai
if [ -z "${NVM_BIN:-}" ]; then
  export NVM_BIN="$NVM_DIR/default/bin"
  export PATH="$NVM_BIN:$PATH"
fi
# O telepresence precisa do TUN, e o /dev é recriado a cada início da sandbox
[ -e /dev/net/tun ] || sudo -n sh -c 'mkdir -p /dev/net && mknod -m 666 /dev/net/tun c 10 200' 2>/dev/null || true
