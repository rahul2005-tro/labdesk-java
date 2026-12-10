# LabDesk

A Java console application for booking shared lab equipment and tracking maintenance. It answers two basic questions: is this instrument already reserved, and which fault should be reviewed first?

This is a local, single-user project with fictional demonstration data. It has no React or Angular frontend and does not establish proficiency in those frameworks.

## Run it

Install JDK 17 or newer, then extract the project and open a terminal in its folder. No Maven, database server or third-party Java dependencies are required.

On Windows:

```powershell
.\build.cmd
java -cp out labdesk.Main
```

You can also double-click `run.cmd`. Double-click `demo.cmd` for the automatic demonstration. Run `test.cmd` from a terminal for the test suite.

On Linux or macOS:

```sh
mkdir -p out
javac --release 17 -encoding UTF-8 -d out src/labdesk/*.java test/labdesk/*.java
java -cp out labdesk.Main
java -cp out labdesk.LabServiceTest
```

Linux/macOS commands are provided but were not executed in this Windows environment.

## First booking

At `labdesk>`, enter `add`. The program prompts for an equipment ID and name:

```text
Equipment ID: BAL-1
Name: Precision balance
```

Then enter `book`:

```text
Equipment ID: BAL-1
Person: Demo student
Start: 2030-01-11T09:00
End: 2030-01-11T10:00
```

Use `schedule` to inspect that instrument's reservations. A new booking from 09:30 to 10:30 is rejected. A booking starting at 10:00 is accepted because the first booking ends at that time.

## Commands

| Command | Action |
|---|---|
| `add` | Register equipment with a unique ID |
| `list` | Show equipment and its maintenance state |
| `book` | Create a reservation after validation |
| `schedule` | Show an instrument's reservations in chronological order |
| `cancel` | Remove a booking by its B-number |
| `report` | Add a LOW, NORMAL, HIGH or CRITICAL maintenance ticket |
| `queue` | Show unresolved tickets in priority order |
| `resolve` | Resolve a ticket by its T-number |
| `help` | List commands |
| `quit` | Exit |

Open maintenance tickets block new bookings. Existing reservations remain visible so the operator can review or cancel them. An instrument becomes bookable again only after all its open tickets are resolved. The software does not decide whether real equipment is safe to use.

## Java and data structures

`LabService` owns validation and state. `Store` handles persistence. `Main` handles console input and output. Immutable Java records represent equipment, bookings and tickets; an enum represents priority.

- `LinkedHashMap` gives ID-based lookup while preserving insertion order for display.
- A `HashMap` associates each instrument with its calendar.
- A `TreeMap<LocalDateTime, Booking>` stores non-overlapping reservations. The predecessor and successor are sufficient to check a new interval because existing intervals do not overlap. Those calendar operations take O(log b), where b is that instrument's booking count.
- A `PriorityQueue` orders open tickets by severity, creation time and ticket number. Displaying the full queue costs O(k log k) for k open tickets.

The overall booking operation also scans maintenance tickets, so it is not purely logarithmic. Snapshot saving rewrites all records. These choices keep the implementation small and understandable; they are not intended for a large multi-user deployment.

## Persistence

Changes are saved to `data/labdesk.db`. The extension does not mean SQL: this is a versioned text snapshot with Base64-encoded user text. Base64 preserves separators; it is not encryption.

The store writes a temporary file and replaces the destination, using an atomic move when the filesystem supports it. If atomic moves are unavailable, replacement falls back to an ordinary move. The application reloads the previous saved state after a failed save and closes if recovery fails.

Loading checks the format, references, counters and booking conflicts. A malformed snapshot produces an error rather than silently resetting the data. A separate file lock prevents two normal CLI sessions from opening the same snapshot simultaneously. Use one canonical local path; filesystem aliases and network storage are outside the supported usage.

You can choose a different file:

```powershell
java -cp out labdesk.Main data/demo.db
```

## Scope

Dates and times are local to one laboratory; the application does not perform timezone or daylight-saving conversions. Historical reservations are allowed. There is no authentication, encryption, notification service, calendar synchronization or web interface. Keep actual personal or confidential information out of the public repository.

## Test evidence

`test/labdesk/LabServiceTest.java` is a dependency-free runner. Checks throw on failure even if JVM assertions are disabled. Tests cover overlap boundaries, cancellation, independent equipment, maintenance blocking, priority ties, snapshot round trips and malformed files. See `VALIDATION.md` and `DEMO_OUTPUT.txt` for results.

## Sharing the project

Upload the source, scripts and documentation to a GitHub repository named `labdesk-java`. Exclude `data/`, lock files and compiled output. Use your actual repository URL in the application form; no repository has been published automatically.

Read and run the code before describing your skills. This initial project was prepared with AI assistance. It is project material, not a Java certification or evidence of Angular/React experience. The included 300-word description describes the implementation without inventing employment or personal development history.
