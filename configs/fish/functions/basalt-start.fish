function basalt-start --description "Start Basalt LLM server"
    set -l basalt_dir "$HOME/basalt-v0.10.0-linux-x64"
    set -x LD_LIBRARY_PATH /opt/cuda/lib64 $LD_LIBRARY_PATH

    pushd "$basalt_dir"; or return 1
    ./bin/basalt serve --config basalt_config.json $argv
    popd
end
