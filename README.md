# Game

A cooperative expedition game for 1 to 4 players, drawn in 3D with colored ASCII characters. It is set in a post-apocalyptic world that blends fantasy and science fiction, where old technology passes for magic.

> **Status:** early development. There is nothing to play yet.

## Planned features

- Real-time combat, with cooldowns on dodge and special abilities
- Loot, exploration and playing together
- An angled camera that each player can rotate
- Jumping, stacked floors and bridges
- Handmade map pieces, assembled differently each time
- Characters and gear kept between expeditions
- A dedicated server

## Technology

- C
- SDL3
- Makefiles
- Linux and Windows

## Roadmap

- [ ] 1. Open a window and close it cleanly
- [ ] 2. Draw a grid of colored ASCII characters
- [ ] 3. Draw 3D blocks and a bridge, with a rotating camera
- [ ] 4. Walk, jump and collide, including under the bridge
- [ ] 5. Split into server and game, with two players
- [ ] 6. Combat: one monster, attacks, dodge and reviving

Later: loot, assembled maps, checkpoints and bosses.

## Workflow

- Each task is a GitHub issue.
- Feature branches carry the issue number, such as `feature/5-open-window`.
- Branches merge into `develop` through a pull request.
- `develop` merges into `main` when a roadmap step is stable.

## Building

Build instructions will be added once there is something to build.
