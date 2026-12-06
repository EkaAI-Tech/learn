<div align="center">
<img src="https://readme-typing-svg.herokuapp.com?color=45ffaa&size=40&center=true&vCenter=true&width=600&height=80&lines=Welcome-to-Learn"/>
</div>

<div align="center">
  <a href="https://apt.izzysoft.de/packages/vdrs.sappu.lafk.learn"><img src='readme/IzzyOnDroid.png' height='45'/></a>
  <a href="https://github.com/EkaAI-Tech/learn/releases"><img src='readme/GitHub.png' height='45'/></a>
  <a href='https://indusapp.store/yb8ybhhm'><img src='readme/IndusAppstore.png' height='45'/></a>
</div>
<br>

<strong>Learn</strong> is an open-source, offline-first Flutter learning app for children. It provides an interactive, ad-free learning experience with text-to-speech pronunciation, sound effects, quizzes and multi-language support:

### Features

- **A–Z Alphabets:** Letters with illustrated examples, pronunciation.
- **Numbers:** Numbers `0–9` with spoken words.
- **Clock:** Learn to read an analogue clock, then practise with a quiz and a set-the-clock game (3 levels).
- **Animals & Birds:** Real animal/bird sounds alongside pronunciation.
- **Body Parts, Occupations & Solar System:** Interactive cards with descriptions and pronunciation.
- **Colours, Flowers, Fruits & Vegetables, Seasons:** Illustrated exploration modules with audio pronunciation.
- **Shapes & General Quiz:** Interactive shape-matching game and visual counting/sequence quizzes.
- **Drawing Board & Favorites:** Freehand kids drawing canvas (colours & eraser).
- **Multi-language & RTL Support:** Available in **English**, **العربية (Arabic)**, **Français (French)** and **Español (Spanish)** switchable from any screen with localized text-to-speech.
- **Light & Dark Theme:** Adaptive light and dark mode support.

## 🏆 Featured in:

<table>
  <thead>
    <tr>
      <th>Event Logo</th>
      <th>Event Name</th>
      <th>Event Description</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td><img src="readme/Gssoc Label.png" alt="GirlScript Summer of Code 2024 Logo"></td>
      <td>GirlScript Summer of Code 2024</td>
      <td>GirlScript Summer of Code is a three-month-long Open Source Program conducted every summer by GirlScript Foundation. It is an initiative to bring more beginners to Open-Source Software Development.</td>
    </tr>
    <tr>
      <td><img src="readme/vsoc.png" alt="GirlScript Summer of Code 2024 Logo"></td>
      <td>Vinyasa Summer of Code 2024</td>
      <td>Vinyasa Summer of Code represents an exciting opportunity for students in computer science and design to delve into innovative projects and collaborative learning.</td>
    </tr>
  </tbody>
</table>

## Table of Contents

- [Features](#features)
- [Code of Conduct](#code-of-conduct)
- [Contributing Guidelines](#contributing-guidelines)
- [Getting Started](#getting-started)
- [Translations](#translations)
- [Screenshots](#screenshots)
- [License](#license)

## Code of Conduct

Please note that this project is released with a [Contributor Code of Conduct](CODE_OF_CONDUCT.md). By participating in this project you agree to abide by its terms.

## Contributing Guidelines

We believe in the power of collaboration. If you have ideas to improve **Learn**, feel free to contribute! Check out our [Contribution Guidelines](CONTRIBUTING.md) and [Setup Guide](SETUP.md) to get started.

## Getting Started

To get started with the **Learn** app locally, follow these steps:

### Clone the Git Repository

```bash
git clone https://github.com/EkaAI-Tech/learn.git
cd learn
```

### Flutter Version Setup

This project uses **Flutter 3.19.0** and **Dart 3.3.0** to ensure compatibility and stability. We highly recommend using the exact same version to avoid any issues.

#### Option 1: Using FVM (Recommended)

[FVM (Flutter Version Management)](https://fvm.app/) helps you manage multiple Flutter versions easily.

1. Install FVM:
```bash
# On macOS/Linux
brew tap leoafarias/fvm
brew install fvm

# On Windows (using Chocolatey)
choco install fvm

# Or using Dart pub
dart pub global activate fvm
```

2. Install and run with Flutter 3.19.0:
```bash
fvm install 3.19.0
fvm use 3.19.0
```

3. Run Flutter commands with FVM:
```bash
fvm flutter pub get
fvm flutter run
```

#### Option 2: Manual Flutter Installation

If you prefer not to use FVM, install Flutter 3.19.0 manually from the [Flutter SDK Archive](https://docs.flutter.dev/release/archive), add it to your `PATH` and verify:

```bash
flutter --version
# Should show: Flutter 3.19.0 • Dart 3.3.0
flutter pub get
flutter run
```

### Building Release APKs

To build split-per-ABI release APKs:

```bash
flutter build apk --release --split-per-abi
```

## Translations

All texts are in `assets/lang/<code>.json` (`en`, `ar`, `fr`, `es`) and are read with
[easy_localization](https://pub.dev/packages/easy_localization) (`'key'.tr()`).
The A-Z section has its own cards for each language (`AppConstants.alphabetFor`): Arabic letters,
French A-Z and Spanish A-Z with Ñ, each with words and pictures in that language.
Other learning content keeps its English name in `lib/utils/constants.dart`; its translation is under
`words.<group>.<English name>` and `descriptions.<group>.<English name>` in each language file.
To add a language: copy `en.json`, translate it, add the locale to `AppLang.supported` in
`lib/utils/localization.dart` and to `CFBundleLocalizations` in `ios/Runner/Info.plist`.

## Screenshots

<img src='readme/one.png' width='200'/> <img src='readme/two.png' width='200'/> <img src='readme/three.png' width='200'/> <img src='readme/four.png' width='200'/><img src='readme/five.png' width='200'/> <img src='readme/six.png' width='200'/>


**Note:** If you encounter any issues or have suggestions for improvement, please feel free to [create an issue](https://github.com/EkaAI-Tech/learn/issues/new/choose) on our GitHub repository. We appreciate your feedback!

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
<br>

<h2 align = "center">Our Contributors ❤️</h2>
<div align = "center">
 <h3>Thank you for contributing to our repository</h3>

![Contributors](https://contrib.rocks/image?repo=EkaAI-Tech/learn)


</div>
<br>

<div style="text-align: center;">
  <p>Made with ❤️ by <a href="https://github.com/sapatevaibhav">sapatevaibhav</a>.</p>
</div>


Don't forget to star ⭐ the repository if you find it useful!
<!-- Hits since 10 May 2024 00:20 IST -->
![visitors](https://hits.sh/github.com/sapatevaibhav.learn/hits.svg)
[![IzzyOnDroid](https://img.shields.io/endpoint?url=https://apt.izzysoft.de/fdroid/api/v1/shield/vdrs.sappu.lafk.learn)](https://apt.izzysoft.de/packages/vdrs.sappu.lafk.learn) &nbsp;
[![made-with-flutter](https://img.shields.io/badge/Made%20with-Flutter-1f425f.svg)](https://flutter.dev/) &nbsp;
![Release](https://img.shields.io/github/v/release/EkaAI-Tech/learn) &nbsp; ![Open Source Love](https://badges.frapsoft.com/os/v2/open-source.svg?v=103)
&nbsp;
![PRs Welcome](https://img.shields.io/badge/PRs-welcome-green.svg) &nbsp;
<a href="https://github.com/EkaAI-Tech/learn"><img src="https://sloc.xyz/github/EkaAI-Tech/learn" alt="Lines of Code"/></a>
&nbsp;
<a href="https://github.com/EkaAI-Tech/learn/stargazers"><img src="https://img.shields.io/github/stars/EkaAI-Tech/learn" alt="Stars Badge"/></a>
&nbsp;<a href="https://github.com/EkaAI-Tech/learn/network/members"><img src="https://img.shields.io/github/forks/EkaAI-Tech/learn" alt="Forks Badge"/></a>
&nbsp; <br>
![GitHub contributors](https://img.shields.io/github/contributors/EkaAI-Tech/learn?color=blue)
&nbsp;
![GitHub last commit](https://img.shields.io/github/last-commit/EkaAI-Tech/learn?color=red&style=plastic)
&nbsp;
![Repo. Size](https://img.shields.io/github/repo-size/EkaAI-Tech/learn?color=white)
&nbsp;
<a href="https://github.com/EkaAI-Tech/learn/blob/master/LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue.svg?v=103"></a>
&nbsp;
<a href="https://github.com/EkaAI-Tech/learn/issues"><img src="https://img.shields.io/github/issues/EkaAI-Tech/learn?color=0059b3"></a>
&nbsp;
<a href="https://github.com/EkaAI-Tech/learn/issues?q=is%3Aissue+is%3Aclosed"><img src="https://img.shields.io/github/issues-closed-raw/EkaAI-Tech/learn?color=yellow"></a>
&nbsp;
<a href="https://github.com/EkaAI-Tech/learn/pulls"><img src="https://img.shields.io/github/issues-pr/EkaAI-Tech/learn?color=brightgreen"></a>
&nbsp;
<a href="https://github.com/EkaAI-Tech/learn/pulls?q=is%3Apr+is%3Aclosed"><img src="https://img.shields.io/github/issues-pr-closed-raw/EkaAI-Tech/learn?color=0059b3"></a>
&nbsp;
