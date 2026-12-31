function hermes-up --description "Start Basalt server and Hermes Webapp together"
    set -l basalt_pid ""
    if not curl -sf http://127.0.0.1:8082/v1/models >/dev/null 2>&1
        echo "Starting Basalt (qwen4-hermes) in background..."
        /home/diamonddreng/basalt/bin/basalt serve /home/diamonddreng/basalt/models/Qwen4-35B-A3B-Uncensored-NVFP4.basalt --alias qwen4-hermes --kv nvfp4 --max-context 65536 --vram-reserve-mib 4800 --ram-reserve-mib 16384 --ple-io ram --vision dynamic --port 8082 >/tmp/basalt.log 2>&1 &
        set basalt_pid $last_pid

        echo -n "Waiting for Basalt to load model"
        while not curl -sf http://127.0.0.1:8082/v1/models >/dev/null 2>&1
            if not kill -0 $basalt_pid 2>/dev/null
                echo ""
                echo "Basalt exited early. Last lines of /tmp/basalt.log:"
                tail -n 20 /tmp/basalt.log
                return 1
            end
            sleep 1
            echo -n "."
        end
        echo " ready!"
    else
        echo "Basalt is already running on port 8082."
    end

    hermes webapp $argv

    if test -n "$basalt_pid"
        echo "Stopping Basalt..."
        kill $basalt_pid 2>/dev/null
    end
end
