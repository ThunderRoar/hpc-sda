alias build-image='mkdir -p ~/logs && sudo build-comp-node-image 2>&1 | tee ~/logs/build-comp-node-image_$(date +%Y-%m-%d_%H-%M-%S).log'
export PDSH_RCMD_TYPE=ssh
export PATH=$HOME/hpc_cluster/bin:$PATH
