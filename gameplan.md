# The Wizardz Dungeon: game plan

Working document. Each section is marked **Agreed**, **Proposed** or **Open**.
All numbers are starting values for testing.

## 1. The idea in one sentence (Proposed)

A magical orb has shattered, its pieces became monsters, and you and the monsters fight over the same loose magic.

## 2. Words used here

- **Weapon:** an ability stolen from a monster. You get one per stage, by catching the Carrier.
- **Charge:** the fuel for weapons. It comes from killed monsters. Maximum 100.
- **Mastery:** the level of a weapon, 0 to 3. It comes only from kills.
- **Carrier:** the one monster in a stage whose weapon can be stolen.

## 3. Basic gameplay (Agreed)

- The hero has no magic of their own, only a weak dagger that is always free to use. The blaster is removed.
- Each stage has one Carrier. Weaken it, then dash through it to catch it.
- After the catch, choose one of two versions of its weapon: long range or short range.
- A new weapon starts at level 0.
- Killing monsters gives the charge that weapons need.
- Dashing through an attack turns it into charge.
- There are no stat scrolls or similar pickups. All growth comes from killing.

| Carrier | Long range | Short range |
| --- | --- | --- |
| Archer | Feather volley | Ring of feathers around you |
| Spellunky | Fireball | Burrow, then burst out under enemies |
| Swordman | Flying slash | Spinning blade |

### Details (Proposed)

- A Carrier cannot be killed. At low health it is stunned for 4 seconds. If you miss the catch, it recovers 30% of its health.
- The portal opens only after the catch.
- You carry two weapons. From the third stage on, a new one replaces an old one, or you leave it.
- The dash has one charge. A second one is an upgrade for later, see section 6.

## 4. What makes the combat different (Proposed)

**Agreed direction:** fights should feel like Dead Cells, movement and stages like Wizard of Legend. Sections 5 to 7 cover that feel. This section covers what neither game has.

| Game | Its fights are about | Ours are about |
| --- | --- | --- |
| Dead Cells | Finding good gear and raising stats with scrolls | Taking one weapon per stage from a monster you hunted |
| Wizard of Legend | Chaining spells while cooldowns run | Controlling the magic lying on the floor; no cooldowns on weapons |

### Main idea: contested magic

Magic is a thing on the battlefield, and both sides want it.

1. A killed monster drops its charge on the floor as glowing shards.
2. You collect shards by touching them. A dash pulls in all shards near its path.
3. Monsters want them too. A monster that reaches a shard stops for 1.5 seconds to eat it. A dagger hit interrupts it.
4. A monster that eats enough grows: first **Swollen**, then **Elite**. It hits harder and gains a new attack.
5. Weapons put magic back on the floor. A hit drops half of the spent charge where it lands, a miss drops all of it.
6. When you are hit, you lose some charge onto the floor.

So every cast is a question: is it worth it, and who gets the leftovers? Missing feeds the enemy.

### Greed: let them grow

A bigger monster is worth more mastery, so a good player may let one grow on purpose.

| Monster | Mastery | Charge dropped |
| --- | --- | --- |
| Normal | 1 | 10 |
| Swollen | 3 | 25 |
| Elite | 6 | 50 |

### The hunt turns around

Before the catch, you hunt the Carrier. After it, the monsters want their piece back: they notice you from further away and come in groups until you leave. Each stage has a careful half and a wild half.

### Tap or pour

A tap casts the weapon for a small cost. Holding the button pours in more charge for a larger effect, while you move slowly. One button gives two decisions, without combos to memorise.

### Avoiding dead ends

- Dagger hits knock 2 charge out of a monster, so an empty hero can always recover.
- This replaces the constantly spawning orbs, which would reward waiting.
- A monster can grow only twice, and eating is always visible and can be interrupted.

### Ideas kept for later

- Two weapons react to each other, for example a fireball lights feathers lying on the floor.
- Monsters that lost their Carrier can no longer use its attack, but become more aggressive.
- Using one weapon a lot slowly changes how the hero looks and moves.

## 5. Combat feel, inspired by Dead Cells (Proposed)

What we take: weight in every hit, instant response, and rewards for attacking instead of waiting. What we leave out: gear drops, stat scrolls and a large weapon list.

### The dagger becomes a real melee weapon

Today it is a thrown knife without any cooldown, so it fires as fast as you can click. It becomes a three-hit combo in front of the hero.

| Hit | Damage | Time until the next hit | Effect |
| --- | --- | --- | --- |
| 1 | 10 | 0.20 s | Small push |
| 2 | 10 | 0.20 s | Small push |
| 3 | 20 | 0.35 s | Large push and a lot of stagger |

- Each hit moves the hero a small step forward.
- A dash cancels any attack at any moment.
- A button pressed up to 0.12 s too early still counts.

### Stagger

Every hit fills a hidden stagger meter. When it is full, the monster drops its attack and stands helpless for 1.5 s. Swollen monsters need twice as much, Elites three times. This makes heavy monsters beatable by skill, and staggering also stops eating.

### Every weapon has a perfect moment

In the right situation a weapon deals double damage, with its own sound and colour. This gives each weapon a play style without needing more buttons.

| Weapon | Double damage when |
| --- | --- |
| Feather volley | The target is far away |
| Ring of feathers | Three or more monsters are close |
| Fireball | The target is eating |
| Burrow burst | You come up directly under the target |
| Flying slash | It passes through two or more monsters |
| Spinning blade | The target is staggered |

### Win back a fresh wound

After a hit, 60% of the lost health stays marked for 3 seconds. Hitting monsters wins it back, running away loses it. This lets the game be hard without making players passive.

### Feedback for each hit

- Hit pause: 0.03 s for a normal hit, 0.07 s for the third hit or a perfect moment.
- White flash, sparks in the direction of the hit, and a small screen shake that can be turned off.
- A monster's death throws its shards in the direction of the last hit, so you can aim them away from other monsters.

### Attack warnings

Every monster attack has a pose, a flash and a sound: 0.5 s for normal attacks, 0.8 s for heavy ones. Later stages mix attacks but do not make warnings shorter than 0.4 s.

## 6. Movement feel, inspired by Wizard of Legend (Proposed)

What we take: fast, precise movement with dashes that flow into attacks. What is ours: the dash is also how you absorb attacks, pull in shards and catch the Carrier.

| | Before | Plan |
| --- | --- | --- |
| Walking speed | 500, about 41% faster diagonally | 500 in every direction |
| Start and stop | Instant | Full speed after 0.05 s, stops almost at once |
| Dash distance | 300 px, further diagonally | 300 px in every direction |
| Dash time | 0.15 s | 0.15 s |
| Dash limit | None | One charge, back after 0.6 s (a second charge as an upgrade) |
| Protection while dashing | None | The whole dash |
| After a dash | Nothing | An attack within 0.2 s becomes a lunge |
| Swordman speed | 450, slightly slower than you | 450, with a short warned lunge |

**Built** on the branch `movement`, except the pits and the Swordman lunge (steps 3 and 4). Monsters' bodies still do what they did before.

- A dash passes through monsters, but not through the boss.
- An absorbed attack gives the dash charge back at once, at most one per dash. The laser cannot be absorbed, only crossed. A good player can chain dashes through a whole volley.
- Touching a monster's body does no damage. Only attacks hurt.
- The camera looks slightly ahead towards the aim.
- Dashes cross pits. Falling in costs a little health and puts you back at the edge. Monsters pushed into a pit die, but their shards are lost.

## 7. Stages, inspired by Wizard of Legend (Proposed)

What we take: compact themed stages made of strong arena rooms, short paths between them, and a boss after each stage. What is ours: the Carrier hunt and the turn after the catch.

### Flow of one stage, 8 to 10 minutes

1. **Entrance:** a safe room. The map shows roughly where the Carrier is.
2. **Hunt:** three or four arenas. An arena seals when you enter and opens when its two or three waves are beaten.
3. **Choice:** at least one fork. One way is safer, the other has more and larger monsters, so more mastery.
4. **Catch:** the Carrier's own arena, then the choice between two weapon versions.
5. **Wild half:** the catch breaks all seals. No room locks any more, new monsters hunt you, and you fight your way to the portal with the new weapon.
6. **Boss:** then a rest room, where leftover charge becomes health.

The new weapon is therefore tested at once, in the most intense part of the stage.

### Layout

- A 5 x 5 grid instead of 10 x 10, with about 8 to 10 rooms in use and no filler rooms.
- The generator still picks the path. The rooms themselves stay hand-made, as today.
- An arena fits on about one to one and a half screens and has two exits, some cover and one special feature.
- First goal: six new arena rooms. The existing 23 rooms become paths and side rooms.

### Themes

Each stage adds one thing to the floor that players, monsters and shards all react to.

| Stage | Theme | Floor feature | Boss |
| --- | --- | --- | --- |
| 1 | Dungeon | Pits | Viggi |
| 2 | Goblin camp | Barrels that explode and scatter shards | Goblin King |
| 3 | Slime caves | Slime that slows walking but not dashing | Slime King |
| 4 | Crypt | Graves that use up nearby shards to raise skeletons | Skeleton King |
| Finale | Throne | None, only the fight | Dungeon Master |

Themes 2 to 4 and the finale use the unused art in the project. Its licence must be confirmed first.

A full run would take about 45 minutes.

## 8. Mastery (Proposed)

Kills made with a weapon raise that weapon. Normal kills count 1, larger monsters count more.

| Level | Total mastery | Effect |
| --- | --- | --- |
| 0 | 0 | Works, but weak and expensive |
| 1 | 10 | Costs less |
| 2 | 30 | Choose one of two changes |
| 3 | 60 | Signature effect |

## 9. Difficulty (Proposed)

### Rule: later stages ask more of the player, not more hits per monster

Monsters with much more health make a game slow, not hard. Health therefore rises only a little, and difficulty comes from behaviour, combinations and the fight for shards.

| | Stage 1 | Stage 2 | Stage 3 | Stage 4 |
| --- | --- | --- | --- | --- |
| Monster health | 100% | 120% | 140% | 160% |
| Normal hits you survive | 8 | 7 | 6 | 5 |
| Monster types in one room | 1 to 2 | 2 | 3 | 3 to 4 |
| Attackers at the same time | 2 | 3 | 3 | 4 |
| Time to eat a shard | 1.5 s | 1.3 s | 1.1 s | 0.9 s |
| Already Swollen at the start | None | A few | Some | Many |
| New behaviour | Basic attacks | One extra attack each | Monsters protect those who eat | Monsters eat together |

Monsters from earlier stages return with their new behaviour, so old knowledge stays useful but is not enough.

### The player also sets the difficulty

Clean play keeps monsters small. Missed casts and ignored shards make the room harder. Greedy play makes it harder on purpose, for more mastery.

### Bosses

A boss follows the same rule: it pulls shards towards itself to heal or to prepare its big attack. You win by starving it, not only by damaging it.

### Hard but fair

- Every attack has a visible and audible warning.
- Nothing hits you from outside the screen.
- The limit on simultaneous attackers is never broken.
- Healing is rare: winning back a fresh wound (section 5), and turning leftover charge into health between stages.
- After death, a new run starts within a few seconds.

## 10. Story (Proposed)

The orb was stolen and shattered, and its pieces want to become whole again. That is why monsters eat shards, and why they chase you after a catch. Each piece you carry makes you more like them. At the end you restore the orb and lose your weapons, or keep them and become the next boss.

## 11. Build order (Proposed)

Each step has a test. The next step starts only when the test is passed.

| Step | Build | Passed when |
| --- | --- | --- |
| 1. Movement (built, not playtested) | Walking, dash with a recharge, camera | Running through an empty dungeon is fun for two minutes |
| 2. Dagger | Three-hit combo, stagger, hit pause, dash cancel | Hitting a monster that never fights back feels good |
| 3. Fair monsters | Warnings for Archer and Swordman, attacker limit | Testers can say why they were hit, every time |
| 4. One arena | A sealed room with two waves, plus one pit | Testers want to play the same room again |
| 5. Contested magic | Shards, eating and growing, the Archer as Carrier, both weapon versions | See below |
| 6. One full stage | Map, hunt, wild half, exit, Viggi | A complete stage takes 8 to 10 minutes and feels different each time |
| 7. More | Mastery, second stage, story | Only after step 6 works |

Step 5 works if testers:

- rush to shards before monsters reach them,
- think about where a missed shot lands,
- sometimes let a monster grow on purpose.

If the floor becomes unreadable, use fewer and larger shards. If one mistake ruins every fight, slow down the eating. If contested magic is not fun, steps 1 to 4 are still useful for any other idea.

## 12. Open questions

- [ ] Is contested magic the identity of the game?
- [ ] Is the Carrier one special monster per stage (assumed here) or a whole monster type?
- [ ] Do weapons stay for the whole run (assumed here) or only for their stage?
- [ ] Is dashing through attacks for charge still wanted, now that kills are the main source?
- [ ] Is a full run of about 45 minutes right?
- [ ] Should arenas seal until they are beaten (assumed here), or can you always walk away?
- [ ] Is the dagger as a close-range combo right, or should it stay a thrown knife?
