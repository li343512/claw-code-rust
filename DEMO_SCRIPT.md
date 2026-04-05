# 🎬 Claw-Code Demo Script (For GIF/Video)

## Scene 1: The "Wow" Moment (True Streaming)
**Goal**: Show off the `JsonStreamParser` - tool calls appearing character by character.

**Action**:
1.  Open Terminal.
2.  Run: `claw prompt "Count files in current directory and show me the top 5 largest"`
3.  **Visual Highlight**: Zoom in on the tool call section. Instead of appearing all at once, show the JSON being built live:
    ```json
    { "tool": "bash", "command": "d" -> "du" -> "du -" -> "du -sh *" ... }
    ```
4.  **Caption**: "True Streaming: No waiting. Watch the agent think."

## Scene 2: Immersive TUI
**Goal**: Show the beauty of `ratatui`.

**Action**:
1.  Run: `claw tui`
2.  **Visual Highlight**:
    *   Show the clean layout (Input, Chat, Status Bar).
    *   Press `Tab` to switch between **Chat**, **Logs**, and **Context**.
    *   Show real-time log scrolling in the **Logs** tab.
3.  **Caption**: "Immersive TUI: Your command center."

## Scene 3: Multi-Agent Power (Orchestrator)
**Goal**: Demonstrate parallel execution.

**Action**:
1.  Run: `claw orchestrator "Analyze this codebase and suggest improvements"`
2.  **Visual Highlight**:
    *   Show Manager splitting the task: `["Coder: Read main.rs", "Reviewer: Check for safety", "Tester: Suggest tests"]`.
    *   Show 3 workers running in parallel (simulated or real).
    *   Show final summary aggregating results.
3.  **Caption**: "Multi-Agent: Divide and conquer."

## Scene 4: Performance Comparison (Optional)
**Goal**: Prove Rust speed.

**Action**:
1.  Split screen: Claude Code (TS) vs. Claw-Code (Rust).
2.  Run same prompt: "List all files recursively".
3.  **Visual Highlight**: Show Claw-Code finishing first.
4.  **Caption**: "Rust Speed: 10x faster startup, 0ms GC pauses."

## 🎨 Production Tips
*   **Theme**: Use a clean terminal theme (e.g., One Dark, Solarized).
*   **Font**: Use a monospaced font with ligatures (e.g., Fira Code, JetBrains Mono).
*   **Recording**: Use `termtosvg` or `agg` for terminal recording.
*   **Editing**: Add subtle zoom-ins and captions for emphasis.

## 📢 Call to Action (End Screen)
*   "Star on GitHub: github.com/yourname/claw-code-rust"
*   "Sponsor: github.com/sponsors/yourname"
*   "Get Pro: gumroad.com/l/claw-code-pro"
