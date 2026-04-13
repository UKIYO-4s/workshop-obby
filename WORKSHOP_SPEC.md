# Workshop Obby Spec

## Summary

Create a simple Roblox obby for workshop use.
The experience should be easy to understand, quick to complete, and give a strong "I made this myself" feeling.

## Workshop Goal

Participants build a small playable obby and test it in Roblox Studio.
The deliverable is a complete mini-game with five floating platforms, a clear goal, and a reward animation.

## Core Experience

1. Start from a spawn area.
2. Jump across five floating platforms.
3. Each platform has a different footprint so the path feels handmade rather than uniform.
4. Reach the goal platform.
5. A 3D reward object appears or activates and rotates as a completion animation.
6. Falling off the course returns the player to the start.

## Required Features

- Five floating platforms.
- Platform sizes are intentionally varied.
- A start point that is easy to identify.
- A goal point that is easy to identify.
- Fall detection that sends the player back to the start.
- A 3D reward object with rotation animation on clear.

## Suggested Platform Plan

- Platform 1: large and safe.
- Platform 2: medium width.
- Platform 3: long and narrow.
- Platform 4: small square.
- Platform 5: medium landing before the goal.

## Visual Direction

- Bright, readable colors.
- Platform colors can use a readable gradient such as light cyan -> blue -> navy -> dark navy -> near-black.
- Strong contrast between platforms and background.
- Goal area should stand out immediately.
- Keep the scene simple so workshop participants can understand the structure quickly.

## Reward Object Options

Default:
- Rotating star object built from simple Parts

Free alternatives to propose in advance:
- Trophy
- Crystal
- Gem
- Crown

If using pre-made objects in Studio, prefer Roblox Creator Store assets or a custom imported mesh.
Useful Studio search keywords:
- `star mesh`
- `low poly star`
- `gold trophy`
- `crystal`
- `gem`

## Technical Direction

- Build with anchored Parts.
- Keep logic lightweight and easy to explain.
- Prefer clear file separation so workshop participants can inspect the structure.
- Keep all gameplay reproducible through the workspace harness.

## Suggested File Ownership

- `src/server`: obby generation, fall reset, goal detection, star animation trigger.
- `src/client`: optional local polish, camera or UI if needed later.
- `src/shared`: shared constants for platform layout and goal settings.

## Success Criteria

- A participant can launch the project and understand the objective quickly.
- The course is playable in one short attempt.
- Falling resets the player reliably.
- Reaching the end triggers an obvious star animation.
- The project is simple enough to use as a workshop starter template.

## Out of Scope For First Pass

- Timers
- Scoreboards
- Multiplayer competition
- Coins or collectibles
- Checkpoints between platforms
- Complex UI

## Workshop Framing

- Session 1 can cover setup, launching, and understanding the project structure.
- Session 2 can cover placing platforms and goal objects.
- Session 3 can cover fall detection, clear logic, and polish.

## Devlog Reminder

When implementation starts, create logs with the harness:

```bash
bin/roblox-harness devlog new workshop-obby "initial obby implementation"
bin/roblox-harness devlog feedback workshop-obby "playtest feedback pass"
bin/roblox-harness devlog result workshop-obby "workshop starter milestone"
bin/roblox-harness devlog index workshop-obby
```
