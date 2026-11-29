# Xcode Cheat Sheet (for Next.js Developers)

## 1. Mental Model: Next.js vs Xcode/SwiftUI

| Next.js | Xcode / SwiftUI |
|---|---|
| `package.json` | `JournalAppo.xcodeproj` (+ Swift Package Manager for deps) |
| `npm run dev` | Press **Cmd+R** (Run) in the simulator |
| `npm run build` | **Cmd+B** (Build) |
| Browser | iOS Simulator / real device |
| React component | SwiftUI `View` struct |
| `useState` | `@State private var` |
| Props | `let` / `var` properties on the struct (or `@Binding`) |
| Context / global store | `@Environment`, `@Observable` classes |
| `fetch` + `async/await` | `URLSession` + `async/await` (same idea) |
| TypeScript types/interfaces | `struct` / `enum` / `protocol` |
| Tailwind / CSS | View modifiers: `.padding()`, `.font()`, `.foregroundStyle()` |
| `console.log` | `print()` (shows in the Xcode debug console) |
| Hot reload | **Canvas Previews** (`#Preview`, Opt+Cmd+Enter) |
| `.env` | Build settings / `Info.plist` / `.xcconfig` |
| `public/` | `Assets.xcassets` |
| `node_modules` | Swift Packages (File > Add Package Dependencies) |
| ESLint errors | Red/yellow issues in the Issue navigator (Cmd+5) |
| `localStorage` / DB | `UserDefaults` / SwiftData / Core Data |

## 2. Xcode Window Layout

- **Left panel (Navigators)**: Cmd+1 files, Cmd+2 source control, Cmd+5 issues, Cmd+7 breakpoints
- **Center**: code editor
- **Right panel (Inspectors)**: file info, attributes (Opt+Cmd+0 toggles)
- **Bottom panel**: debug console (Shift+Cmd+Y toggles)
- **Canvas**: live SwiftUI preview (Opt+Cmd+Enter toggles)
- **Top bar**: Scheme + device picker (choose the simulator, then Run)

## 3. Key Shortcuts (VSCode equivalents)

| Action | Xcode | VSCode |
|---|---|---|
| Quick open file | **Shift+Cmd+O** | Cmd+P |
| Search in project | **Cmd+Shift+F** | Cmd+Shift+F |
| Command palette-ish | **Shift+Cmd+A** (Find Actions) | Cmd+Shift+P |
| Go to definition | **Ctrl+Cmd+J** or Cmd+Click | F12 |
| Rename symbol | **Ctrl+Cmd+E** (Edit All in Scope) or right-click > Refactor | F2 |
| Comment line | **Cmd+/** | Cmd+/ |
| Re-indent | **Ctrl+I** | Shift+Opt+F |
| Toggle sidebar | **Cmd+0** | Cmd+B |
| Run | **Cmd+R** | npm run dev |
| Stop | **Cmd+.** | Ctrl+C |
| Clean build folder | **Shift+Cmd+K** | rm -rf .next |

## 4. Scenario Comparison: Adding Things to the Codebase

### A. Create a new page / screen

**Next.js**
```
app/projects/page.tsx
```
1. Create folder `projects`
2. Create `page.tsx` inside
3. Route `/projects` exists automatically (file-based routing)

**Xcode**
1. In the Project navigator, right-click the `JournalAppo` folder > **New Group** (name it `Projects`)
2. Right-click the group > **New File from Template...** (Cmd+N) > **SwiftUI View** > name it `ProjectsView`
3. Make sure the **target checkbox** `JournalAppo` is ticked
4. **There is no automatic routing.** You must link it yourself:

```swift
NavigationLink("Projects") {
    ProjectsView()
}
```

Or present it as a sheet: `.sheet(isPresented: $showProjects) { ProjectsView() }`

> Key difference: Next.js routes from the filesystem. Xcode routes from code (`NavigationStack`, `NavigationLink`, `.sheet`). Folders (Groups) are only for organization.

### B. Create a reusable component

- Next.js: `components/Button.tsx`
- Xcode: New Group `Components`, new SwiftUI View file `PrimaryButton.swift`, then use `PrimaryButton()` anywhere. No import needed within the same module.

### C. Create a data type (like a TS interface)

- Next.js: `types/entry.ts` with `interface Entry {...}`
- Xcode: New **Swift File** `JournalEntry.swift` with `struct JournalEntry { ... }`

### D. Add an image / asset

- Next.js: drop into `public/`, use `<img src="/logo.png">`
- Xcode: open `Assets.xcassets`, drag the image in, use `Image("logo")`
- Icons: use **SF Symbols**, e.g. `Image(systemName: "star.fill")`

### E. Add an npm package equivalent

- Next.js: `npm install axios`
- Xcode: **File > Add Package Dependencies...**, paste the GitHub URL, choose a version rule, then `import PackageName`

### F. Environment variables / secrets

- Next.js: `.env.local`
- Xcode: a `.xcconfig` file or `Info.plist` entry. Never commit secrets.

### G. Layout (Flexbox equivalent)

| CSS | SwiftUI |
|---|---|
| `flex-direction: column` | `VStack { }` |
| `flex-direction: row` | `HStack { }` |
| `position: absolute` / stacking | `ZStack { }` |
| `overflow: scroll` | `ScrollView { }` |
| `.map()` rendering a list | `List` / `ForEach` |
| `gap-4` | `VStack(spacing: 16)` |
| `p-4` | `.padding(16)` |
| `flex-1` | `Spacer()` or `.frame(maxWidth: .infinity)` |

### H. Conditional rendering

```tsx
{isOpen && <Modal />}
```
```swift
if isOpen { ModalView() }
```

## 5. Project File Structure (what you see)

```
JournalAppo/
├── JournalAppoApp.swift     // entry point (like app/layout.tsx)
├── ContentView.swift        // root screen (like app/page.tsx)
├── Assets.xcassets          // images, colors, app icon
├── Info.plist (optional)    // app config/permissions
└── Products/JournalAppo.app // build output (ignore)
```

- **Group (yellow folder)** = organization only, may not match disk
- **Folder (blue)** = a real folder reference
- Always keep Groups mirrored to disk folders to avoid confusion

## 6. Common Gotchas

1. **File not in target**: a file exists but "cannot find X in scope" means the target checkbox was off. Check the File inspector (Opt+Cmd+1).
2. **Moving files outside Xcode** (Finder/VSCode) can break references. Prefer moving them inside Xcode.
3. **Simulator stuck/old state**: Shift+Cmd+K then Cmd+R. Or Device > Erase All Content and Settings.
4. **Preview crashing**: the `#Preview` block often needs sample data.
5. **Signing errors on a real device**: Project > Signing & Capabilities > pick your Team.
6. **Everything is typed**: no `any`-style escape hatches. Embrace `Optional` (`String?`) and use `if let` / `guard let`.
7. **Mutating state**: `@State` only works inside the struct that owns it. Pass down with `@Binding` (`$value`).

## 7. Source Control (Git) in Xcode

- **Source Control navigator**: Cmd+2
- **Commit**: menu **Integrate > Commit...** (or Opt+Cmd+C). Tick files, write the message, click Commit.
- **Push**: **Integrate > Push...**
- **Pull**: **Integrate > Pull...**
- **Branches**: Source Control navigator > right-click the repo > New Branch
- **GitHub account**: Xcode > Settings > **Accounts** > `+` > GitHub (use a Personal Access Token)
- **Diffs**: the editor's left gutter shows changes. Use **View > Show Code Review** to compare.

> Prefer a VSCode-style Source Control panel? Open the project folder in VSCode (`code .` from the repo root). Its Source Control tab (Ctrl+Shift+G) works fine, since Xcode projects are normal git repos. Just avoid editing `.xcodeproj` by hand.

## 8. Recommended `.gitignore` for Xcode

```
.DS_Store
xcuserdata/
*.xcuserstate
DerivedData/
build/
.swiftpm/
```

## 9. Daily Workflow Summary

1. Open `JournalAppo.xcodeproj`
2. Pick a simulator in the top bar
3. Write SwiftUI code and check the Canvas preview
4. Cmd+B to catch errors, Cmd+R to run
5. Review changes (Cmd+2), commit, push
