import CompactSearch
namespace OMA.CompactOdd

private def digit (c : Nat) : Option Nat :=
  if 48≤c && c≤57 then some (c-48) else if 65≤c && c≤90 then some (c-55)
  else if 97≤c && c≤122 then some (c-61) else if c=45 then some 62 else if c=95 then some 63 else none

private def readDigits : List Char → Nat → Nat → List Nat → Option (List Nat)
  | [], _, scale, out => if scale=1 then some out.reverse else none
  | c::cs, n, scale, out => do
    let d ← digit c.toNat
    let v := n + scale*(d%32)
    if d<32 then readDigits cs 0 1 (v::out) else readDigits cs v (32*scale) out

def unpack (s : String) := readDigits s.toList 0 1 []

def parseTree (primes : Array Nat) (tokens : List Nat) : Option Tree := do
  let stack ← tokens.foldlM (fun (stack : List Tree) v => if v%2=0 then pure (.leaf (v/2)::stack) else do
    let p ← primes[v/2]?
    match stack with
    | no::yes::rest => pure (.split p yes no::rest)
    | _ => none) []
  match stack with | [t] => some t | _ => none

def decodeTree (primes : Array Nat) (s : String) : Option Tree := do parseTree primes (←unpack s)

/-- Both a missing child and an extra root invalidate a record. -/
example : (parseTree #[11] [1]).isNone && (parseTree #[11] [0,0]).isNone &&
    (parseTree #[11] [0,0,3]).isNone && (unpack "W").isNone := by decide +kernel
end OMA.CompactOdd
