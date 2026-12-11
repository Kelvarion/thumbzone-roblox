# ThumbZone

A free Roblox Studio plugin that draws where the mobile controls sit over your viewport, so you can place buttons where thumbs are not already busy.

![Phone overlay](media/thumbzone-01-phone.png)

One toolbar button shows:

- the jump button and thumbstick at their real size and place
- danger zones around them, and the Roblox top-left buttons
- the area where a stray touch moves the player

Phones and tablets differ: tablet controls are much bigger and sit higher. The overlay follows the viewport size, so turn on the Studio Device Emulator to see a real device. It draws in `CoreGui` only and adds nothing to your game.

Sizes follow the default controls in Roblox's PlayerModule (read December 2026) and are close approximations.

## Get it

- Install from the Creator Store (free): <https://create.roblox.com/store/asset/116591576391762>
- Or build it yourself with [Rojo](https://rojo.space): `rojo build -o ThumbZone.rbxmx`, then put the file in your Studio `Plugins` folder.

## How it works

`src/Zones.luau` is plain Luau with no Roblox services: give it a width and height, get the control rectangles, the zones around them and the touch area. `src/Overlay.luau` draws them. Run the geometry tests with [Lune](https://lune-org.github.io/docs): `lune run tests/zones`.

## Want your UI checked for you?

ThumbZone only shows you the zones. **ThumbSafe** ($4.99, Creator Store) checks your own UI against them and flags small buttons, covered controls and tiny text: <https://create.roblox.com/store/asset/127236627274008>

More free Roblox guides, calculators and checklists: <https://kelvarionworks.com/roblox/>

## License

MIT, see [LICENSE](LICENSE). Made by Kelvarion Works. Not affiliated with Roblox Corporation.
