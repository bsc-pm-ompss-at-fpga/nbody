#!/bin/bash -el

RES_FILE=$(pwd -P)/test_results.json

NUM_PARTICLES=(${NUM_PARTICLES-1024 2048 4096})
TIMESTEPS=(${TIMESTEPS-50 1 32})

# Do not override NANOS6_CONFIG_OVERRIDE, as it might contain node-specific default values

echo "=== Check ${NUM_PARTICLES[0]}_${NBODY_BLOCK_SIZE}_${TIMESTEPS[0]}_debug ==="
RUNTIME_MODE="debug" NANOS6_CONFIG_OVERRIDE="$NANOS6_CONFIG_OVERRIDE,version.debug=true" ./build/nbody-d -p ${NUM_PARTICLES[0]} -t ${TIMESTEPS[0]} -c -S
cat test_result.json >>$RES_FILE
echo "," >>$RES_FILE

echo "=== Check ${NUM_PARTICLES[1]}_${NBODY_BLOCK_SIZE}_${TIMESTEPS[1]}_debug ==="
RUNTIME_MODE="debug" NANOS6_CONFIG_OVERRIDE="$NANOS6_CONFIG_OVERRIDE,version.debug=true" ./build/nbody-d -p ${NUM_PARTICLES[1]} -t ${TIMESTEPS[1]} -c -S
cat test_result.json >>$RES_FILE
echo "," >>$RES_FILE

echo "=== No check ${NUM_PARTICLES[2]}_${NBODY_BLOCK_SIZE}_${TIMESTEPS[2]}_perf ==="
RUNTIME_MODE="perf" ./build/nbody-p -p ${NUM_PARTICLES[2]} -t ${TIMESTEPS[2]} -S
cat test_result.json >>$RES_FILE
echo "," >>$RES_FILE

