
pragma circom 2.1.0;

include "poseidon2_tests.circom";

template Test_BLS12_381_single_perm() {

  signal input  inp[3];
  signal output out[3];

  component perm = Permutation();
  perm.inp <== inp;
  perm.out ==> out;

  log(out[0]);
  log(out[1]);
  log(out[2]);
}

component main { public [inp] } = Test_BLS12_381_single_perm();
