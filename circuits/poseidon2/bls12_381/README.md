
Poseidon2 hash function in circom for the BLS12-381 curve
---------------------------------------------------------

See the Poseidon2 paper here: <https://eprint.iacr.org/2023/323>

The implementation is hardcoded for the BLS12-381 curve's scalar field 
and `t=3`; that is, the state consists of 3 field elements of the prime field with 

    p = 0x73eda753299d7d483339d80809a1d80553bda402fffe5bfeffffffff00000001
      = 52435875175126190479447740508185965837690552500527637822603658699938581184513

### Compatibility note

For Poseidon2, because of a historical accident, there are unfortunately TWO different 
sets of "standard" parameters, which is obviously bad for cross-project compatibility.

The switchover happened in 
[commit #bb476b9ca38198cf5092487283c8b8c5d4317c4e](https://github.com/HorizenLabs/poseidon2/commit/bb476b9ca38198cf5092487283c8b8c5d4317c4e)
in HorizenLab's reference repo. Both versions are safe to use.

This implementation (for BLS12-381) uses the _NEW_ set of constants.

