# RGX | Better Level-Up! (Forever)

## Support development

**Support development:** these addons are a one-person project, funded entirely by the community. Times are tight right now — if they make your game better, a one-time tip genuinely helps keep them maintained.

Scan a code to leave a one-time tip, or use [Buy Me a Coffee](https://www.buymeacoffee.com/donniedice) or [GitHub Sponsors](https://github.com/sponsors/donniedice).

| Chime | Cash App | Venmo | PayPal |
|---|---|---|---|
| <img src="https://raw.githubusercontent.com/RGXMods/RGX-Framework/main/docs/donation/chime.png" alt="Chime QR code" width="160"> | <img src="https://raw.githubusercontent.com/RGXMods/RGX-Framework/main/docs/donation/cash-app.png" alt="Cash App QR code" width="160"> | <img src="https://raw.githubusercontent.com/RGXMods/RGX-Framework/main/docs/donation/venmo.png" alt="Venmo QR code" width="160"> | <img src="https://raw.githubusercontent.com/RGXMods/RGX-Framework/main/docs/donation/paypal.png" alt="PayPal QR code" width="160"> |

BLU Forever gives combat, progression, and Hardcore moments their own audio cues. Choose what plays, preview it in `/blu`, and leave unwanted events quiet. This edition is built for WoW Forever and requires [RGX-Framework](https://github.com/RGXMods/RGX-Framework).

## Features

- **Level-Up sounds** — a sound of your choice when you ding, with queueing, volume, and channel control.
- **Quest sounds** — accept, complete, progress, and turn-in triggers.
- **Legacy task sounds** — Task Complete and Task Progress subscribe to the
  framework's achievement/criteria owner. Their selections, `None`, module
  switches and sound-volume policies use the normal BLU sound registry.
- **Reputation sounds** — rank-up triggers for faction grinds.
- **Honor and PvP** — assign sounds to Honor milestones, Honor gains, or a supported PvP victory.
- **Combat action sounds** — centered subcategory pills above the description: **Combat**, **Offensive**, **Defensive**, **Targets**, **Raid/Dungeon**, and **Music**. Assign sounds for combat transitions, Bloodlust/Heroism, Power Infusion, procs, health/resource alerts, critical hits/heals, target loss, interrupts, and encounter results. Music has its own page.
- **Profession triggers** — profession skill-up and newly learned recipe/pattern sounds.
- **Collections tab** — collectible milestone triggers (mounts, pets, toys, transmog) are reserved for the Forever client's Collections system.
- **Hardcore** — set distinct reactions for your own death, a party member, a raid member, or another player. Group and other-player reactions require the client to expose the relevant combat event.
- **Minimap button** — left-click opens the options panel; drag to reposition; Ctrl+Right-click hides it (`/blu icon on` restores).
- **Full options panel** — cut-corner main buttons with complete active/hover outlines. General, Profiles, Debug, and Sounds occupy two management columns and two rows; the divider separates four event columns and three rows, including Professions and reserved slots.
- **Your sound library** — preview Blizzard cues, bundled game sounds, compatible shared-media packs, or custom `.ogg`, `.mp3`, and `.wav` files.

## Removed vs Retail BLU

Forever's Legacy tasks use the achievement/criteria event interface; they are
not a claim that Retail achievement content exists in Forever. Unavailable
Retail systems remain excluded rather than reintroduced by this adapter.

## Installation

1. Install [RGX-Framework](https://github.com/RGXMods/RGX-Framework) (required dependency).
2. Copy the `BLU_Forever` folder to `World of Warcraft\_forever_\Interface\AddOns\`.
3. `/reload` or restart the client, and enable both addons.

## Commands

| Command | Effect |
|---|---|
| `/blu` | Open the options panel |
| `/blu debug` | Toggle debug mode |
| `/blu status` | Show addon status |
| `/blu icon on/off` | Show or hide the minimap button |
| `/blu addcustom <file> \| <name>` | Register a custom sound file |
| `/blu removecustom <path>` | Remove a custom sound |
| `/blu refresh` | Rescan user custom sounds |

## Your own sounds

BLU Forever also ships an empty `sounds\user` folder inside its own folder, beside its built-in `sounds\wow_default` (the game's own sounds) and `sounds\game` (sounds from other games). Files you put in `sounds\user` work the same way, but a BLU Forever update replaces that folder, so keep a copy or use `BLU_Sounds`.

Create a folder named `BLU_Sounds` in `Interface\AddOns\`, beside the BLU Forever folder and not inside it, and put your sound files (`.ogg`, `.mp3`, `.wav`) there. BLU Forever updates replace everything inside their own folder, but never touch `BLU_Sounds`. Name files `custom01` to `custom99` and they appear in the sound lists on their own; any other name is added from `/blu` > Sounds > Add Custom Sound (`myfile` or `myfile.ogg`) or with `/blu addcustom myfile`. Type the name however you remember it: the extension can be left off or wrong (a file that Windows shows as `boop.ogg` but is really `boop.ogg.ogg` is found too), spaces, underscores and hyphens count as the same, and a sound in a subfolder of `BLU_Sounds` (such as `sounds`, `media\sounds`, or `BLU_Sounds` unzipped inside itself) is found by its name alone. You can also paste the full path.

WoW only sees files that existed when the game started, so fully restart after adding files (a `/reload` is not enough). `/blu folder` shows the folder and how many custom sounds BLU Forever found. When a name is not found, BLU Forever says where to put the file. Files you put in BLU Forever's own `user\sounds` folder with earlier versions still work, but move them to `BLU_Sounds`: anything inside the BLU Forever folder is deleted when BLU Forever updates.

Settings are stored in `BLUForeverDB` with full profile support (Profiles tab).

## Compatibility

- WoW Forever beta (Interface 16001). Choose [Retail BLU](https://www.curseforge.com/wow/addons/betterlevelup) or [BLU Classic](https://www.curseforge.com/wow/addons/blu-classic) on those clients.

## Support

Part of the [RealmGX](https://realmgx.com) community project. Join us at discord.gg/N7kdKAHVVF.

## Development

Development on this addon is framework-first: run the RGX-Framework MCP tool loop and honor the declarative contract before writing code. See [docs/AGENT-DIRECTIVES.md](docs/AGENT-DIRECTIVES.md) for the workflow and [AGENTS.md](AGENTS.md) for the runtime facts and validation rules it enforces.
