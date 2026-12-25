<!-- export-addons-octowow -->
# Auctionator — OctoWoW Forever

Auctionator adds its own tabs to the auction house so that searching, buying, posting and cancelling take far fewer clicks, and it remembers prices so it can show what items are worth.

Target client: OctoWoW Forever (interface 16001).

## How it works

Open the auction house and use the extra tabs added by the addon.

### Shopping (buying)
- Keep **shopping lists** of items you buy regularly and search a whole list at once, or type a single search.
- Lists can be imported and exported, and recent searches are kept.
- Optionally a list is scanned as soon as you select it, and terms with no result can be shown with "0 available".

### Selling (posting)
- Your sellable items are shown in **groups**; click one to prepare the auction.
- The current listings for that item are displayed so the price can be set relative to them.
- Posting history is stored per item.
- `Source_Forever/TurtlePosting.lua` records a sale only once the server confirms the auction was created and it appears in your owned auctions, so the history and chat log stay accurate on this server.

### Cancelling
- Lists your own auctions, can scan them for **undercuts** and cancel the undercut ones one after another.

### Price database and tooltips
- Prices seen at the auction house are saved. A **full scan** can be started by hand, or automatically when the auction house opens (with a minimum delay between scans).
- Item tooltips can show the auction value, how many days ago the price was seen, the vendor sell price and an estimated disenchant value. Stack values can be limited to when Shift is held.

## Commands

`/auctionator` or `/atr`, followed by:

| Command | Effect |
|---|---|
| `p`, `post` | Post the item selected in the Selling tab |
| `cu`, `cancelundercut` | Cancel the next undercut auction |
| `c`, `config` | Show configuration values; `c <name>` toggles one |
| `npd`, `nopricedb` | Stop recording auction prices |
| `rt`, `resettimer` | Reset the full scan timer |
| `rc`, `resetconfig` | Reset the configuration |
| `rdb`, `resetdatabase` | Reset the database |
| `ra`, `resetall` | Reset database and full scan timer |
| `d`, `debug` | Toggle the authors' debug messages (off by default) |
| `v`, `version` / `h`, `help` | Version / help |

## Saved data

Configuration, shopping lists, price database, posting history, vendor price cache, recent searches and selling groups are stored in the game's SavedVariables.

## Installation

1. On GitHub, use **Code → Download ZIP** and unzip it.
2. Copy `Auctionator` into `_forever_\Interface\AddOns` inside your game folder.
3. Restart the game completely (a `/reload` is not enough for new files).

## Credits

plusmouse and Borjamacare — version 357 ([CurseForge](https://www.curseforge.com/wow/addons/auctionator)).

## Licence

All Rights Reserved (see `Auctionator/LICENSE`).

See [CHANGELOG.md](CHANGELOG.md) for the history of this repository.
