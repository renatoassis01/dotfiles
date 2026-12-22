![dotfiles-logo](./assets/logo.png)


### Setup initial

```sh
./setup.sh
```

### Uninstall dotfiles

```
./uninstall.sh
```

### Config git user

```sh
git config --global --add --bool push.autoSetupRemote true
git config -f ~/.gitlocal user.email "email@yoursite.com"
```

```sh
git config -f ~/.gitlocal user.name "Name Lastname"
```


### Sandbox do Claude (sbx)

Template do [Docker Sandboxes](https://docs.docker.com/ai/sandboxes/) com Docker, Go, nvm (Node 18, 20, 22 e 24), uv, gh, jq, kubectl, kubectx, telepresence, AWS CLI, Tesseract, Poppler, Ghostscript e onnxruntime.

```sh
# monta, testa e carrega o template (repita para atualizar)
./sbx/build.sh

# na pasta do projeto
sbx run --pull never -t claude-dev:latest --name meu-projeto claude
```

As credenciais não vão na imagem. Para usar o cluster, copie-as para a sandbox. O Claude roda lá sem pedir permissão, então prefira credenciais que não sejam de produção:

```sh
sbx exec meu-projeto mkdir -p /home/agent/.kube /home/agent/.aws
sbx cp ~/.kube/config meu-projeto:/home/agent/.kube/config
sbx cp ~/.aws/config meu-projeto:/home/agent/.aws/config
sbx cp ~/.aws/credentials meu-projeto:/home/agent/.aws/credentials
sbx exec meu-projeto sudo chown -R agent: /home/agent/.kube /home/agent/.aws
```
