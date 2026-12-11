pragma circom 2.1.0;

include "poseidon2_sponge.circom";

//------------------------------------------------------------------------------
// Hash `n` field elements into 1, with approximately 255 bits of preimage security (?)
// (assuming BLS12-381 scalar field. We use capacity=2, rate=1, t=3).

template Poseidon2_hash(n) {
  signal input  inp[n];
  signal output out;

  component sponge = PoseidonSponge(3,2,n,1);
  sponge.inp    <== inp;
  sponge.out[0] ==> out;
}

//------------------------------------------------------------------------------
