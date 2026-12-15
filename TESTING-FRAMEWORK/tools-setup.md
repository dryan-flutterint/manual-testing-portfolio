# Tools Setup

The tools this framework uses, what each is for, and how to check that
it is ready. This page is part of the [Testing Framework](./README.md).

## Tools at a glance

| Tool | Used for | Needed for |
|---|---|---|
| Web browser and its developer tools | Running manual scenarios; viewing requests in the Network tab; setting a viewport size | All website and manual API checks |
| Git and GitHub | Keeping a history of changes and publishing the portfolio | Everything |
| Visual Studio Code | Writing documents, feature files and code | Everything |
| Postman | Sending API requests and running their test scripts | API tests |
| PowerShell | Running a scripted API check | Optional |
| Node.js, TypeScript and Playwright | Running automated website tests | Optional, automation only |

## Check your setup

Run each command in a new terminal.

| Tool | Command | Found on 14 December 2026 |
|---|---|---|
| Git | `git --version` | 2.56.1 |
| Visual Studio Code | `code --version` | 1.149.0 |
| Node.js | `node --version` | 26.15.0 |
| PowerShell | `$PSVersionTable.PSVersion` | 5.1 |
| Microsoft Edge | Open `edge://version` in the browser | 159 |
| Postman | Open the application | Desktop application and VS Code extension both installed |

On a managed work machine, install software only through the approved
route, and do not change security settings to make a tool work.

## 1. Web browser

No installation is needed. For each test session:

1. Record the browser name and version in the execution record.
2. Press `F12` to open the developer tools.
3. Use the **Network** tab to see each request, its status code and its
   response.
4. Use the device toolbar (`Ctrl+Shift+M` in Edge and Chrome) to set an
   exact viewport, such as 375 by 812 pixels.

## 2. Git and GitHub

1. Install Git from <https://git-scm.com/>.
2. Set your name and email once:

   ```powershell
   git config --global user.name "Your Name"
   git config --global user.email "you@example.com"
   ```

3. Use these commands for everyday work:

   | Command | What it does |
   |---|---|
   | `git status` | Shows which files have changed |
   | `git add <file>` | Chooses a file for the next commit |
   | `git commit -m "Message"` | Saves the chosen changes with a message |
   | `git push` | Sends your commits to GitHub |
   | `git pull` | Brings down changes from GitHub |

## 3. Visual Studio Code

1. Install it from <https://code.visualstudio.com/>.
2. Open the portfolio folder with **File > Open Folder**.
3. Press `Ctrl+Shift+V` to preview a Markdown file.

| Extension | Purpose | Status on 14 December 2026 |
|---|---|---|
| PowerShell (`ms-vscode.powershell`) | Editing PowerShell scripts | Installed |
| Postman (`postman.postman-for-vscode`) | Sending API requests inside VS Code | Installed |
| A Gherkin or Cucumber extension | Colouring `.feature` files | Not installed; optional |

## 4. Postman

1. Install the desktop application from
   <https://www.postman.com/downloads/>, or use the VS Code extension.
2. Select **Import** and choose the collection file.
3. Open a request, select **Send**, then read **Test Results**.

The portfolio's steps are in the
[API tests README](../07-api-testing/README.md).

## 5. PowerShell

PowerShell is built into Windows. Single commands, such as those in the
table above, run normally.

Script files are different. On the machine used for this portfolio, a
machine-wide policy (`AllSigned`) allows only digitally signed scripts.
[test-api.ps1](../07-api-testing/test-api.ps1) is not signed, so it was
refused when run on 14 December 2026. Do not try to work around the
policy. Run the same check by hand instead: it is API-001 in the
[API test cases](../07-api-testing/api-test-cases.md).

## 6. Node.js, TypeScript and Playwright

Needed only for automated tests.

1. Install Node.js from <https://nodejs.org/>.
2. Open a new terminal so that it can find `node`.
3. Follow the setup and commands in the
   [automation README](../09-test-automation/README.md). It installs
   Playwright and TypeScript for that folder only, and drives the
   installed Microsoft Edge.

## Troubleshooting

| Symptom | Likely cause | What to do |
|---|---|---|
| `node` is not recognised | The terminal was opened before Node.js was installed | Open a new terminal and try again |
| `npm` is refused in PowerShell | Only signed scripts are allowed | Use `npm.cmd` and `npx.cmd`, as the automation README describes |
| A `.ps1` file "is not digitally signed" | Only signed scripts are allowed | Do not bypass the policy; run the check by hand |
| A page shows "Web Page Blocked" | A web filter blocks the address | Request access through the block page; record affected tests as Blocked |
| A script receives status 429 or a challenge page | The site challenges automated clients | Stop, record it, and run the check in a browser |
| Postman will not import a collection | The file is not valid JSON | Check that nothing follows the final closing brace |
