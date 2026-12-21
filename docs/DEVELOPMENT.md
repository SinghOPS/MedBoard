# Developer Documentation

## Source layout

The application source is under `project/src/application/`. The Eclipse project is configured with `src` as the source folder and `bin` as the output folder.

- `Main.java` starts JavaFX and loads the login scene.
- `LoginController.java` authenticates IDs against `user_info/<role>/<id>/general_info.txt`.
- `EmployeeCreationController.java` creates doctor or nurse accounts.
- `PatientCreationController.java` creates patient accounts.
- `DoctorController.java` loads appointments and writes prescriptions.
- `NurseController.java` records check-in details and vitals.
- `PatientController.java` books appointments and loads insurance, prescription, and health-record views.
- `MessageController.java` reads and writes paired message text files.

Each FXML layout has the same name as its primary view and contains an `fx:controller` or is instantiated with a controller factory by the source controller.

## Eclipse setup

The repository configuration expects:

- A JDK compatible with JavaFX 21
- An Eclipse user library named `JavaFX21`
- JavaFX 21 modules on Eclipse's module path

`project/.classpath` uses `org.eclipse.jdt.USER_LIBRARY/JavaFX21` and sets `bin` as the output directory. Import `project/` as an existing Eclipse project or create a Java project from that directory.

Run `application.Main`, not a FXML file. JavaFX may reject direct FXML execution because the application entry point is responsible for creating the stage and initial controller.

## Command-line build and run

The helper script is the canonical command-line entry point:

```bash
cd project
JAVAFX_SDK=/path/to/javafx-sdk-21 ./run.sh
```

The script uses `JAVAFX_SDK/lib` for `javac` and `java --module-path`, copies FXML and image assets into `bin/application`, and runs `application.Main`.

For a manual equivalent:

```bash
cd project
mkdir -p bin/application
cp src/application/*.fxml src/application/*.png bin/application/
MODULE_PATH=/path/to/javafx-sdk-21/lib
javac -d bin \
  --module-path "$MODULE_PATH" \
  --add-modules javafx.controls,javafx.fxml \
  src/module-info.java src/application/*.java
java --module-path "$MODULE_PATH:bin" \
  --add-modules javafx.controls,javafx.fxml \
  -m application/application.Main
```

If JavaFX is available in `/usr/share/openjfx/lib`, set `JAVAFX_SDK=/usr/share/openjfx` only if the SDK directory has a `lib` child with the JavaFX jars. The repository does not download or vendor JavaFX.

## Working directory

Most file paths are relative. The application must be launched with `project/` as the current directory. `Main.java` creates `user_info/`, and the controllers do not convert relative paths to paths under the source or repository root.

## Data conventions

There is no schema or migration tool. Match existing text keys exactly when changing a view or parser:

```text
general_info.txt (patient):
Full Name: ...
Password: ...
Insurance Number: ...

general_info.txt (employee):
Full Name: ...
Password: ...
Role: Doctor | Nurse

appointments/YYYY-MM-DD.txt:
Date: ...
Doctor: ...
Height: ...
Weight: ...
Temperature: ...
Blood Pressure: ...
Patient Age Group: ...
Allergies: ...
Concerns: ...

prescriptions.txt:
Medication: ...
Usage: ...
Refill info: ...
~~~~~
```

Prescriptions and messages are append-only text formats. Appointment files are created by the patient and updated in place by the nurse check-in view.

## Runtime data

`project/user_info/` is runtime state and may contain passwords and medical information. It is ignored by Git and should not be committed. Back it up or delete it only with explicit knowledge of the local records it contains.

## Validation

There is currently no Maven, Gradle, test framework, or CI configuration in this repository. For a change, at minimum:

1. Compile the project with the JavaFX module path.
2. Launch `application.Main`.
3. Exercise login and the role flow affected by the change.
4. Inspect `project/user_info/` to verify that text files are created or updated as intended.
