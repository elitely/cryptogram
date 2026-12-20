# Cryptogram Puzzle Generator V16.1

**Based on Mamunur Rashid's V15 single-file application.**

## V16.1 mobile playing update

- **Play Mode** is the default view on phones and tablets (screen widths up to 1000px). The desktop default remains **Puzzle Pages**.
- In Play Mode, one puzzle fills the available screen width. Words wrap naturally, including very long words, so there is no need to shrink an entire print sheet.
- Choose **Medium**, **Large**, or **Extra large** in the Letter size selector. This setting affects the playing view only.
- The optional on-screen keyboard lets you select a cipher-letter box and tap A–Z or Clear. Matching cipher letters update automatically. Choose Device keyboard to use your phone's normal keyboard or your PC keyboard.
- The arrow buttons change puzzles rather than printed pages in Play Mode. Puzzle Pages and Solution Pages still display the paper layout and can be used for print/export.
- When printing from Play Mode, the application generates original formatted puzzle pages instead of printing the playing interface. Current Page PNG exports the formatted page containing the selected puzzle.
- The quote library, workspace backups, saved settings, guesses, and Supabase schema remain compatible with V16.0. Playing preferences are local to each browser.
- To update an existing GitHub Pages deployment, replace only the repository's root index.html with the updated one from this ZIP. Commit the replacement and reload the existing published site after deployment. No new Supabase project or SQL changes are needed. Keep the same published URL to retain browser-local data; making a workspace backup beforehand is recommended.

## V16.0 features retained

- Import multiple quotations from UTF-8 TXT, CSV or TSV files, using **Load TXT / CSV**.
- Choose whether to replace the current batch list or append another set of quotes.
- Shuffle the entire quote list before generating puzzles.
- Export the quote list in an import-compatible TXT format.
- Save batch quotes, single-quotation inputs, the generated cipher puzzles and solving progress automatically in this browser.
- Export and restore a complete workspace JSON backup (including layout settings and generated ciphers).
- Open the same responsive single-file application on desktop or mobile.
- Optionally synchronize quotes, puzzle data, guesses and settings through a private, authenticated Supabase workspace.
- Use mobile jump buttons to reach the quote editor, preview, or sync settings quickly.

V15's cipher and difficulty controls, page sizing, typography, puzzle/solution previews, printing, and PNG/TXT/JSON exports are retained. Custom font files are stored separately on each device, as before.

## Files in this package

| File | Purpose |
| --- | --- |
| index.html | The complete application, including CSS and JavaScript; no build step or runtime dependency required. |
| .nojekyll | Tells GitHub Pages to serve the static file as-is. |
| supabase-setup.sql | Creates the optional private per-user sync table and security policies. |
| sample-quotes.txt | Example of the original pipe-delimited format. |
| sample-quotes.csv | Example of conventional CSV with a header. |
| README.md | Setup and operating instructions. |

## 1. Run locally (no GitHub or Supabase required)

Open `index.html` in a recent desktop browser. The application works without an internet connection when you open the downloaded HTML file. The browser must allow local storage to remember your workspace.

If you used V15, export its saved settings using V15's **Export Settings** and import them in V16 via **Import Settings**. Copy any existing unsaved batch lines from V15 to V16. Local storage for a downloaded file and a published HTTPS site is not necessarily the same: use **Backup Workspace** and **Restore Workspace** when switching between them.

### Quote files

Text sample (one quotation per line):

```text
Small steps lead to great journeys. | | MOTIVATION | Progress
Patience makes difficult things easier. | | WISDOM | A virtue
```

The original field order remains:

```text
Quote | Author | Category | Hint
```

Only the quote is required. Leave the other columns empty when not needed. Blank lines are ignored. A recognized header is optional. TXT uses the pipe format. CSV files may use comma, semicolon, tab, or pipe separators; TSV uses tabs. Standard double-quoted cells and doubled quotation marks are supported. For example, a quote containing a comma should be wrapped in double quotes in a CSV file.

```csv
Quote,Author,Category,Hint
"Be gentle, but remain determined.",,WISDOM,Determination
```

1. Choose **Replace existing quote list** or **Append to existing quote list**.
2. Click **Load TXT / CSV** and select a file.
3. Review the quote count and batch text.
4. Optionally select **Shuffle Quotes**.
5. Click **Generate Batch**.

Importing, editing and shuffling change the list, not the already-generated puzzle pages. This protects your existing generated puzzles until you intentionally generate a new batch. The new batch is numbered in the new order and receives new ciphers. **Export Quote List** exports the current batch text in a reusable TXT format, whereas the existing **Quotes Only TXT** export exports the generated quotations.

## 2. Host on your GitHub account (GitHub Pages)

1. Sign in at https://github.com.
2. Create a repository, for example `cryptogram-generator`. For GitHub Free, choose Public if you need Pages. (The static application is public; your data and credentials must never be committed to GitHub.)
3. Extract this ZIP on your computer.
4. In the repository, choose **Add file > Upload files**, upload **index.html** to the repository root and commit the file. Upload `.nojekyll` too if your upload interface permits hidden files; it is optional for this simple HTML app.
5. Open repository **Settings > Pages**.
6. In **Build and deployment**, set the source to **Deploy from a branch**, choose `main` and `/(root)`, and save.
7. Wait for the deployment to finish. GitHub displays the published site address in Pages settings.
8. Open that identical HTTPS address on your PC and phone, for example:

   `https://YOUR-GITHUB-USERNAME.github.io/cryptogram-generator/`

No Node.js, server, npm packages or special hosting configuration is necessary. You can also bookmark the published address on your mobile device.

**Public vs private:** GitHub Pages serves the HTML interface publicly. Do not upload private quote-list backups, JSON workspace backups, your Supabase credentials, or font files to GitHub. The app saves private data locally and, when configured, to your authenticated Supabase account instead.

## 3. Configure the optional Supabase cloud sync

This is a one-time setup within your own Supabase account. Do not use your GitHub password for it.

### A. Create the project and database table

1. Go to https://supabase.com/dashboard and create or select a project. Wait for it to become ready.
2. Open **SQL Editor** and choose a new query.
3. Open the included `supabase-setup.sql` in a text editor, copy all its contents, paste them into the SQL Editor, and click **Run**.
4. This creates `public.cryptogram_workspaces` with a single private JSON workspace per authenticated user, a revision number, and Row Level Security. It grants authenticated users access only to their own row; anonymous visitors have no access.

If you intentionally use an existing project, check that the table name is not already used by a different application before running the setup. This application uses the standard hosted `.supabase.co` project URL.

### B. Create your sign-in user

1. In your Supabase project go to **Authentication > Users**.
2. Select **Add user** and choose the option to create a new user with an email and password. Mark the email confirmed if the dashboard provides the auto-confirm option and the email is yours.
3. Ensure the email/password provider is enabled, and remember these account credentials. This is the *app user* account, not necessarily your Supabase dashboard account.
4. For a personal-only workspace you may disable public user registration after creating your user.

### C. Locate the project URL and public key

From your project's **Connect** dialog or **Settings > API Keys**, copy:

- Project URL, such as `https://abcd1234.supabase.co`
- **Publishable key** beginning `sb_publishable_` (recommended), or legacy **anon** public key

Never use your secret key (`sb_secret_`) or legacy service-role key in the application or in GitHub.

### D. Connect your first device

1. Open the published application on your PC.
2. In section **7. Workspace & device sync**, enter the project URL, publishable key, your Auth user email, and its password.
3. Select **Connect & Sign In**. If the cloud workspace doesn't already exist, the application uploads your current local workspace and creates it.
4. Confirm the status says **Created cloud workspace**, **Up to date**, or **Uploaded local changes**.

### E. Connect the second device

1. Open the identical published application on your phone.
2. Enter the same URL, public key, email and password and sign in.
3. When the app detects two different copies for the first time, choose **Use Cloud Copy** to load the PC's saved workspace. If you instead want your phone's existing data to replace the cloud copy, use **Keep This Device** after backing up the PC workspace.

Now both devices use the same account's workspace. Add or shuffle quotes, generate a puzzle, change layout settings, or enter guesses on one device, and the connected other device will receive the changes automatically. Local edits normally upload after a short debounce; open, visible connected tabs check the cloud roughly every 12 seconds, and also check when returning to the tab. Select **Sync Now** whenever you want to check immediately.

## 4. Conflicts, privacy and backups

- **Conflict protection:** if both devices have edited the workspace before seeing each other's update, the app pauses automatic sync rather than silently discarding one copy. Export a local JSON backup, then choose **Use Cloud Copy** (replace local) or **Keep This Device** (replace cloud).
- **Availability:** local workspace changes are saved even when the network is unavailable, provided browser storage is available. Cloud sync resumes when connected. If another device also changed during that time, resolve the conflict.
- **Versions:** this is document-level synchronization, not a row-by-row merge of quote lists. Keep separate backups of important batches.
- **Sessions:** the project URL, publishable key and email are remembered on that browser; passwords are not saved by the app. Auth tokens are stored in the current tab's session storage, so reloads can continue if the session is active. Sign in again after closing the tab/session. Disconnect leaves local data intact.
- **Fonts:** installs and uploaded font bytes are device-specific. Settings include the selected font type, but if you use a custom font, load the same licensed font on both devices to reproduce the same layout. Existing **Export Settings** includes your stored font for migration; workspace JSON does not contain the font bytes.
- **Backups:** browser data may be cleared or reach storage limits. Make JSON workspace backups periodically. Avoid publishing confidential quote lists, backups, or private credentials to your GitHub repository.
- **Large batches:** this remains a single-page generator, with browser-local storage and workspace-level cloud sync. Very large batches may reach browser storage or memory limits; export backups and use manageable batch sizes.

## 5. Verification

V16.1 JavaScript was syntax-checked and simulated logic tests passed for mobile/desktop defaults, puzzle navigation, on-screen letter entry and clearing, synchronized repeated letters, device keyboard mode, adjustable size, preserved guesses, original print layout selection, and V16.0 workspace schema compatibility. The actual mobile rendering and live Supabase synchronization could not be exercised here. The V16.0 JavaScript was also syntax-checked. Automated logic tests exercised CSV quoting and embedded separators, quote round-tripping, original cipher generation, JSON save/restore, mocked authenticated Supabase requests, revision checks, concurrent editing, explicit conflict resolution, token refresh and disconnect. The hosted Supabase project, GitHub deployment, and real browser/mobile rendering could not be tested in the development environment; verify them after configuring your own project.

## Official documentation

- GitHub Pages publishing: https://docs.github.com/en/pages/getting-started-with-github-pages/configuring-a-publishing-source-for-your-github-pages-site
- Supabase API keys: https://supabase.com/docs/guides/getting-started/api-keys
- Supabase Row Level Security: https://supabase.com/docs/guides/database/postgres/row-level-security
- Supabase Auth users: https://supabase.com/docs/guides/auth/users
