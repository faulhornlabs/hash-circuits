
// these are only wrappers to be compatible with right now very hackish
// and limited test framework

pragma circom 2.1.0;

include "poseidon2_perm.circom";

//------------------------------------------------------------------------------

template Test_BLS12_381_Poseidon2_permutation(dummy) {

  signal input  inp[3];
  signal output out;

  signal tmp[3];

  component perm = Permutation();
  perm.inp <== inp;
  perm.out ==> tmp;

  out <== tmp[0] + tmp[1] + tmp[2];
}

//------------------------------------------------------------------------------

template Test_BLS12_381_Poseidon2_compression(dummy) {

  signal input  inp[2];
  signal output out;

  component comp = Compression();
  comp.inp <== inp;
  comp.out ==> out;
}

//------------------------------------------------------------------------------

template Test_BLS12_381_Poseidon2_KAT(dummy) {

  signal output out;

  component perm = Permutation();
  perm.inp <== [0,1,2];
  perm.out ==> out;

  log(out[0]);
  log(out[1]);
  log(out[2]);
}

//------------------------------------------------------------------------------

