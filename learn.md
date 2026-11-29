## Table of Contents

1. [What is the repo all about?](#what-is-the-repo-all-about)
2. [What is the solution trying to solve?](#what-is-the-solution-trying-to-solve)
3. [Contributing Guidelines 📄](#contributing-guidelines-)
4. [Need some help regarding the basics? 🤔](#need-some-help-regarding-the-basics-)
5. [Alternatively Contribute Using GitHub Desktop](#alternatively-contribute-using-github-desktop)
6. [Issue Report Process 📌](#issue-report-process-)
7. [Pull Request Process 🚀](#pull-request-process-)
8. [To Whom Should I Reach Out?](#to-whom-should-i-reach-out)
9. [Tech Stack Used](#tech-stack-used)
10. [How to Set Up on a Local System](#how-to-set-up-on-a-local-system)


## What is the repo all about?

Learn is an open-source, offline-first learning app built using Flutter for kids. It provides an engaging learning experience for children across interactive modules, audio pronunciation, quizzes, a drawing board and multi-language support (**English**, **العربية (Arabic, RTL)**, **Français**, and **Español**).

## What is the solution trying to solve?

For children aged 2–5 years old, the app addresses the need for foundational knowledge of their surroundings in a single ad-free, offline resource. Topics and modules include:

- **A–Z Alphabets** (with Arabic alphabet support in Arabic mode)
- **Numbers** (`0–9`, with Arabic-Indic numerals in Arabic mode)
- **Animals** & **Birds** (with real sounds and quizzes)
- **Body Parts**, **Occupations**, & **Solar System** (with descriptions and quizzes)
- **Colours**, **Flowers** (with quiz), **Fruits & Vegetables**, & **Seasons**
- **Shapes** (interactive game) & **General Quiz**
- **Drawing Board** & **Favorites**

In addition to learning cards, the app offers spoken text-to-speech pronunciation, sound playback, interactive quizzes and light/dark themes.

## Contributing Guidelines 📄

This documentation contains a set of guidelines to help you during the contribution process. We welcome contributions from anyone looking to improve features, fix bugs, add translations or enhance documentation. Thank you for helping out and remember, no contribution is too small.

Please note that we have a [Code of Conduct](https://github.com/EkaAI-Tech/learn/blob/master/CODE_OF_CONDUCT.md) which we ask you to follow in all your interactions with the project.

## Need some help regarding the basics? 🤔

You can refer to the following articles on the basics of Git and GitHub if you are getting started:

- [Forking a Repo](https://help.github.com/en/github/getting-started-with-github/fork-a-repo)
- [Cloning a Repo](https://help.github.com/en/desktop/contributing-to-projects/creating-an-issue-or-pull-request)
- [How to Create a Pull Request](https://opensource.com/article/19/7/create-pull-request-github)
- [Getting Started with Git and GitHub](https://towardsdatascience.com/getting-started-with-git-and-github-6fcd0f2d4ac6)
- [Learn GitHub from Scratch](https://docs.github.com/en/get-started/start-your-journey/git-and-github-learning-resources)

## Alternatively Contribute Using GitHub Desktop

1. *Open GitHub Desktop:*
   - Launch GitHub Desktop and log in to your GitHub account if you haven't already.

2. *Clone the Repository:*
   - If you haven't cloned the repository yet, click on the "File" menu and select "Clone Repository."
   - Choose the repository from the list of repositories on GitHub and clone it to your local machine.

3. *Switch to the Correct Branch:*
   - Ensure you are on the branch that you want to submit a pull request for.
   - If you need to switch branches, click on the "Current Branch" dropdown menu and select the desired branch.

4. *Make Changes:*
   - Make your changes to the code or files in the repository using your preferred code editor.

5. *Commit Changes:*
   - In GitHub Desktop, you'll see a list of the files you've changed. Check the box next to each file you want to include in the commit.
   - Enter a summary and description for your changes in the "Summary" and "Description" fields, respectively. Click the "Commit to" button to commit your changes to the local branch.

6. *Push Changes to GitHub:*
   - After committing your changes, click the "Push origin" button in the top right corner of GitHub Desktop to push your changes to your forked repository on GitHub.

7. *Create a Pull Request:*
   - Go to the GitHub website and navigate to your fork of the repository.
   - You should see a button to "Compare & pull request" between your fork and the original repository. Click on it.

8. *Review and Submit:*
   - On the pull request page, review your changes and add any additional information, such as a title and description, that you want to include with your pull request.
   - Once you're satisfied, click the "Create pull request" button to submit your pull request.

9. *Wait for Review:*
   - Your pull request will now be available for review by the project maintainers. They may provide feedback or ask for changes before merging your pull request into the main branch of the repository.

## Issue Report Process 📌

1. Go to the project's issues.
2. Provide a proper description for the issue.
3. Avoid spamming to get the assignment of the issue 😀.
4. Wait until someone is looking into it.
5. Start working on the issue only after you are assigned to it 🚀.

## Pull Request Process 🚀

1. Ensure that you have self-reviewed your code 😀.
2. Make sure you have added a proper description for the functionality of the code.
3. Comment your code, particularly in hard-to-understand areas.
4. Add screenshots to help in the review.
5. Submit your PR by providing the necessary information in the PR template and hang tight; we will review it really soon 🚀.

## To Whom Should I Reach Out?

For inquiries, you can reach out to:
- [Vaibhav Sapate](https://github.com/sapatevaibhav)
- Email: sapatevaibhav@duck.com

## Tech Stack Used

- **Framework & Language:** Flutter `3.19.0` & Dart `3.3.0`
- **State & Storage:** `flutter_bloc`, `provider`, `shared_preferences`, `adaptive_theme`
- **Localization:** `easy_localization` (`assets/lang/{en,ar,fr,es}.json`)
- **Media & UI:** `flutter_tts`, `just_audio`, `flutter_svg`, `flutter_card_swiper`, `google_fonts`, `font_awesome_flutter`

## How to Set Up on a Local System

1. *Clone the Repository:*
   ```bash
   git clone https://github.com/EkaAI-Tech/learn.git
   cd learn
   ```

2. *Install Flutter `3.19.0` (FVM recommended — see [SETUP.md](SETUP.md)):*
   ```bash
   fvm install 3.19.0
   fvm use 3.19.0
   ```

3. *Fetch Dependencies:*
   ```bash
   fvm flutter pub get
   ```

4. *Run the App:*
   ```bash
   fvm flutter run
   ```

That's it! The app should now be running on your device/emulator.
