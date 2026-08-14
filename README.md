# HelloWorld

A simple Java application demonstrating project structure, unit tests, and standardized build-time style enforcement.

## Style Enforcement and Formatting Integration

This project enforces code formatting and style guidelines automatically during the build process, consuming rules centrally from the [`style-config`](https://github.com/dota-devy/style-config) package.

### How It Works

During the Maven build initialization phase (`mvn initialize`):
1.  **Extract Formatting Configuration**: The `maven-dependency-plugin` extracts `eclipse-formatter.xml` from the shared `com.example:style-config` dependency to the project's `target/` directory.
2.  **Extract Git Hook**: It also extracts the shared `pre-commit` Git hook script into the local `.githooks/` folder.
3.  **Register Git Hooks**: The `exec-maven-plugin` configures the local Git repository's `core.hooksPath` to point to `.githooks/`.
4.  **Set Hook Permissions**: The `maven-antrun-plugin` sets executable permissions (`chmod +x`) on the extracted pre-commit hook (supporting Unix/macOS build environments while remaining safe on Windows).

### Style Verification Plugins

The build uses two plugins to enforce style compliance:
*   **Spotless (`spotless-maven-plugin`)**: Auto-formats Java source files according to the extracted Eclipse K&R formatter rules.
*   **Checkstyle (`maven-checkstyle-plugin`)**: Verifies indentation, brace positioning, and basic code structure rules.

### Running Commands

#### Format Code
To automatically format all source files in the project, run:
```bash
./mvnw spotless:apply
```

#### Verify Style
To run checkstyle validation and verify the styling is correct, run:
```bash
./mvnw checkstyle:check
```

#### Full Verify and Test
To clean, compile, run all tests, format, and check styling rules:
```bash
./mvnw clean verify
```

## IDE Configuration (VS Code)

To make VS Code format code automatically on save using the project's formatting rules, the workspace setting in `.vscode/settings.json` is configured to look at the unpacked formatter configuration:

```json
{
    "java.configuration.updateBuildConfiguration": "automatic",
    "java.format.settings.url": "${workspaceRoot}/helloworld/target/spotless/eclipse-formatter.xml",
    "editor.formatOnSave": true
}
```
Once you run a Maven build, the file will be unpacked and VS Code will automatically start using it for on-save formatting.
