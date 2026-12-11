#!/bin/bash

ORIG=`pwd`
CIRCUIT_MAIN="testmain"
PRIME="bls12381"

mkdir build -p >/dev/null
cd build

circom --prime $PRIME --r1cs --wasm --O2 -l.. ../${CIRCUIT_MAIN}.circom

echo "{ \"inp\": [0,1,2] }" >input.json

cd ${CIRCUIT_MAIN}_js
node generate_witness.js ${CIRCUIT_MAIN}.wasm ../input.json ../witness.wtns

cd ${ORIG}
