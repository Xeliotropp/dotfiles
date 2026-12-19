function fish_prompt
    set_color eb6f92
    echo -n "["(date +%H:%M:%S)"] "
    set_color f6c177
    echo $PWD
    echo -n '~ '
    set_color normal
end
