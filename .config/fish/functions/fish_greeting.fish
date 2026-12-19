function fish_greeting
    echo -n " Здравей, "
    set_color 31748f
    echo -n $USER
    set_color normal
    echo -n "@"
    set_color 9ccfd8
    echo (prompt_hostname)
    set_color normal
end
