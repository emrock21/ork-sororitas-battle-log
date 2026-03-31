# Ork Sororitas Battle Log

An on-chain ledger of Ork descriptions of battles against the Adepta Sororitas.  
Each entry records which Order fought, how the Sisters behaved, what actions they took,  
and how the battle ended. The community votes whether the battle was  
**WAAAGH-approved** or **not proppa'.**

---

## Contract

Deployed on Base:  
`0xd2d53b5c929f2f32197799ef2082dd1d6182f574`  
https://basescan.org/address/0xd2d53b5c929f2f32197799ef2082dd1d6182f574#code

Main file: `contracts/OrkSororitasBattleLog.sol`

---

## How it works

Each entry stores:

- `orderName` – Sororitas Order or detachment  
- `behavior` – How the Sisters behaved in battle  
- `actions` – What they did during the fight  
- `outcome` – How the battle ended  
- `remark` – Short factual note from the Orks  
- `approved` / `rejected` – Community votes  

Entry **0** is a built-in example.

---

## Example Entry

```solidity
recordBattle(
  "Adepta Sororitas – Order of the Bloody Rose",
  "Da sisters charged straight at da boyz wiv flamers an' chainswords.",
  "Dey kept pushin' forward even while takin' heavy fire an' losin' squads.",
  "Da battle turned into a close-range melee full o' flames, bolter shells, an' constant clashin'.",
  "Da fight lasted until both sides had piles o' bodies on da field."
);

Voting
voteBattle(1, true);   // WAAAGH-approved
voteBattle(1, false);  // Not proppa'

true → Community decides the battle was loud, intense, and worthy of a proppa’ scrap
false → Community decides the battle ended too early, was too cautious, or not Orky enough


Closing Note
A brutal, factual chronicle of Sororitas clashes —
the Orders that turned warzones into holy infernos, and the ones that shut the gates before the WAAAGH was done.
