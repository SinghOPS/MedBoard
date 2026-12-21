# MedBoard

MedBoard is a desktop medical-practice management application built as a JavaFX coursework project. It is a local, role-based prototype with separate workflows for system administrators, doctors, nurses, and patients.

## Features

- **System login** creates doctor and nurse accounts.
- **Patient registration** creates a patient account and insurance record.
- **Doctor workflow** lists patient appointments, reviews health records, and adds prescriptions.
- **Nurse workflow** checks patients in and records appointment vitals and concerns.
- **Patient workflow** books appointments, views insurance and prescriptions, and reads health-record details.
- **Messaging** sends text messages between patients and doctors; the implementation also supports nurse-side messaging.

The system administrator account is currently `system` / `system`. Patient and employee IDs are randomly generated five-digit numbers.

## Technology

- Java 21 or a compatible JDK
- JavaFX 21
- JavaFX FXML and controllers
- Eclipse JDT / JavaFX project metadata
- Plain text files under `project/user_info/`

This project does not use a database or web server. `Main.java` creates the root `user_info` directory, and the controllers create the role-specific directories and text files as users interact with the application.

## Architecture

```text
project/
├── src/application/
│   ├── Main.java                 Application entry point
│   ├── *Controller.java          Role and screen behavior
│   └── *.fxml                    JavaFX layouts and view bindings
├── bin/application/              Previously compiled Eclipse output
├── .classpath                    Eclipse source and JavaFX library config
├── build.fxbuild                 Eclipse JavaFX build metadata
└── run.sh                        Reproducible compile-and-run helper
```

The application uses a small MVC-style structure:

1. `Main` loads `LoginView.fxml`.
2. FXML files declare their JavaFX controls and bind to methods in controller classes.
3. Controllers validate input, switch the current scene, and read or write text files.
4. Data is organized by role and ID, so there is no separate model or persistence layer.

Key navigation and responsibilities are in `LoginController`, `EmployeeCreationController`, `PatientCreationController`, `DoctorController`, `NurseController`, `PatientController`, and `MessageController`.

## Data layout

Runtime data is relative to the working directory. Run from `project/` so these paths resolve correctly:

```text
project/user_info/
├── doctors/<employee-id>/
│   ├── general_info.txt
│   └── messages/<other-id>.txt
├── nurses/<employee-id>/
│   ├── general_info.txt
│   └── messages/<other-id>.txt
└── patients/<patient-id>/
    ├── general_info.txt
    ├── prescriptions.txt
    ├── appointments/<YYYY-MM-DD>.txt
    └── messages/<other-id>.txt
```

Records use line-oriented text such as `Full Name:`, `Password:`, `Insurance Number:`, `Medication:`, and `Concerns:`. This format is part of the current implementation and should be preserved when editing or migrating data.

## Run the project

### Eclipse

1. Open `project/` as an Eclipse Java project.
2. Configure Eclipse's `JavaFX21` user library to point to the JavaFX 21 SDK `lib` directory. This matches `project/.classpath`.
3. Run `application.Main` as a Java application.

### Command line

Set `JAVAFX_SDK` to the directory that contains JavaFX's `lib` directory, then run:

```bash
cd project
JAVAFX_SDK=/path/to/javafx-sdk-21 ./run.sh
```

The script compiles `src/application/*.java` into `bin/`, copies FXML and image resources beside the compiled classes, and starts `application.Main`. See [Developer Documentation](docs/DEVELOPMENT.md) for module-path details and manual commands.

## Coursework status and limitations

This is a coursework prototype, not a production medical system. In particular:

- Passwords and medical data are stored in plain text.
- Authentication is a local, file-based ID/password check.
- There is no encryption, role authorization framework, audit logging, backup, or database transaction support.
- The application has no automated test suite.
- Concurrent writes and malformed text files are not handled as a production data store would handle them.

Do not use real patient data or deploy this application as-is for clinical use.
