# 9321-9320: Integrated Programming and Technologies

This repository contains coursework, exercises, and practical software projects for **Integrated Programming and Technologies** for **Academic Year 2026-2027, 1st Semester**.

## Course Overview

Integrated Programming and Technologies explores programming concepts and modern technologies through the development of practical software solutions. The course covers:

- Software design and programming fundamentals
- Database concepts and application data management
- Web development
- Application integration
- Emerging technologies
- Problem-solving and real-world software projects

## Repository Purpose

Use this repository to organize course activities and submissions. Depending on the assignment, work may include source code, documentation, configuration files, database scripts, test files, and project reports.

## Structure

The repository structure will be expanded as course work is added. A typical layout may look like:

```text
.
├── activities/
├── projects/
├── assignments/
└── resources/
```

Directories and naming conventions may vary based on instructor requirements.

## EXAMPLE README.md: student/00-9321-001/README.md

### Student Information
- Student ID: 00-9321-001
- Name: [Full Name]
- Section: 9321-9320
- Course: Integrated Programming and Technologies

## EXAMPLE Activity: student/00-9321-001/Activities/activity-1.md

### Activity Information
- Activity: activity-1
- Title: Dart Fundamentals
- Submission date: YYYY-MM-DD

## READ dart_activities.md for more information on Dart programming activities. https://github.com/hockie/9321-9320-AY2026-2027-1ST-SEM/blob/main/dart_activities.md

## Grades can be viewed in the grading-results.md file with student grades for each activity.



# GIT COMMANDS

## 1. Clone the repository:

   ```bash
   git clone https://github.com/hockie/9321-9320-AY2026-2027-1ST-SEM.git
   cd 9321-9320-AY2026-2027-1ST-SEM
   git switch -c student/your_student_id_number
   ```

## 2. Start or continue an activity.
   ## Work inside students/your_student_id_number/activities/activity-01/
```bash
git add students/your_student_id_number/activities/activity-1/
git commit -m "feat(activity-1): Flutter Installation and Setup in VS Code"
git push -u origin student/your_student_id_number/activities/
```
## 3. Directory Structure
```bash
IPT-9321-AY2026-2027-1STSEM/
│
├── README.md
├── .gitignore
│
├── .github/
│   └── workflows/
│       ├── activity-validation.yml
│       └── semester-validation.yml
│
├── classroom/
│   ├── roster.csv
│   ├── activities/
│   │   ├── activity-1.json
│   │   ├── activity-2.json
│   │   └── activity-3.json
│   └── rubrics/
│       ├── activity-1-rubric.md
│       └── activity-2-rubric.md
│
├── assignments/
│   ├── activity-1/
│   │   ├── README.md
│   │   └── starter/
│   ├── activity-2/
│   │   ├── README.md
│   │   └── starter/
│   └── activity-3/
│       ├── README.md
│       └── starter/
│
├── students/
│   ├── 00-9321-001/
│   │   ├── profile.json
│   │   ├── activity-1/
│   │   │   ├── README.md
│   │   │   ├── src/
│   │   │   └── screenshots/
│   │   ├── activity-2/
│   │   └── activity-3/
│   ├── 00-9321-002/
│   │   ├── profile.json
│   │   ├── activity-1/
│   │   └── activity-2/
│   └── 00-9321-003/
│       └── activity-1/
│
└── results/
    └── README.md
```

## Contributing

Course submissions should follow the requirements supplied by the instructor, including:

- Meaningful commit messages
- Clear file and directory names
- Complete and readable source code
- Required documentation
- No credentials, private keys, or other sensitive information
