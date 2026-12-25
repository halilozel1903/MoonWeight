# Moon Weight

[![CI](https://github.com/halilozel1903/MoonWeight/actions/workflows/ci.yml/badge.svg)](https://github.com/halilozel1903/MoonWeight/actions/workflows/ci.yml)

![The Earth and the Moon](world.jpg)

Enter your weight and see what a scale would show on the Moon and on the planets. Written in SwiftUI.

| Moon Weight |
| :---: |
| <img src="docs/screenshots/weight.png" width="220" alt="Moon Weight"> |

## How it works

- [`World.swift`](MoonWeight/World.swift) has the surface gravity of each world compared with the Earth, from the [planetary fact sheet](https://nssdc.gsfc.nasa.gov/planetary/factsheet/planet_table_ratio.html) of NASA. The weight is multiplied by it.
- The same file reads the number the way people type it, with a comma or a point. Text and zero are refused.
- [`WeightView.swift`](MoonWeight/WeightView.swift) is the screen. The results change while you type.

Your mass stays the same everywhere. Only the pull changes, and with it what the scale shows.

The first version of this app is explained in Turkish on Medium: [Aydaki Ağırlığımız Ne Kadar?](https://medium.com/@halilozel1903/swift-4-ile-ios-uygulamas%C4%B1-aydaki-k%C3%BCtlemiz-ne-kadar-73084561f838)

## Build

Open `MoonWeight.xcodeproj` in Xcode 27 and run the app on iOS 17 or later. There are no dependencies.

## License

[MIT](LICENSE)
