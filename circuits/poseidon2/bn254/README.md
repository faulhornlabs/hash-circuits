
Poseidon2 hash function in circom (for the bn254 aka. alt-bn-128 curve)
-----------------------------------------------------------------------

See the Poseidon2 paper here: <https://eprint.iacr.org/2023/323>

The implementation is hardcoded for the bn254 (aka bn128...) 
curve's scalar field and `t=3`; that is, the state consists of 3 field elements 
of the prime field with 

    p = 21888242871839275222246405745257275088548364400416034343698204186575808495617

### Compatibility note

For Poseidon2, because of a historical accident, there are unfortunately TWO different 
sets of "standard" parameters, which is obviously bad for cross-project compatibility.

The switchover happened in 
[commit #bb476b9ca38198cf5092487283c8b8c5d4317c4e](https://github.com/HorizenLabs/poseidon2/commit/bb476b9ca38198cf5092487283c8b8c5d4317c4e)
in HorizenLab's reference repo. Both versions are safe to use.

This implementation (for BN254) uses the _OLD_ set of constants.

### TODO: 

- implement the [SAFE (Sponge API for Field Elements)](https://hackmd.io/bHgsH6mMStCVibM_wYvb2w)
  version of the sponge construction too
- implement other fields and state sizes

