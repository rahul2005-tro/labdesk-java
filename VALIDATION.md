# Validation record

Date: 10 December 2026. Platform: Windows.

## Completed

- Compiled with Oracle JDK 24.0.1 using `javac --release 17 -encoding UTF-8`.
- All 15 domain and persistence tests passed. The complete runner output is in `TEST_OUTPUT.txt`.
- The scripted demonstration passed; output is in `DEMO_OUTPUT.txt`.
- A subprocess smoke test used the interactive CLI to add equipment, reserve a slot, report a fault, quit and restart. The reservation and maintenance state survived restart.
- A second simultaneous CLI process targeting the same snapshot was rejected while the first process held the file lock.
- The application description contains exactly 300 whitespace-separated words.

## Limits of verification

The compiled target is Java 17, but a separate JDK 17 runtime was not available for execution. Linux and macOS were not tested. No web frontend, cloud deployment, distributed use, production traffic or real laboratory workflow was tested. File replacement fallback behavior on a filesystem without atomic-move support was not exercised.

All demonstration people, equipment and timestamps are fictional. The application has no real experimental files or credentials.
