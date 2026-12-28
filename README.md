# My NeoVim Config
## dependency
1. nerd-font
2. clangd
3. ripgrep
4. fzf
5. keyd
    - source compile
        ```shell
        git clone https://github.com/rvaiya/keyd
        cd keyd
        make && sudo make install
        sudo systemctl enable --now keyd
        ```
    - config
        ```shell
        cp ./config/example.keyd.conf /etc/keyd/default.conf
        sudo keyd reload
        ```
6. xclip: nvim 和系统的剪切板互通
7. xxd: 查看文件字节布局
