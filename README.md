# Robot Framework Automation Project

โปรเจกต์นี้เป็นตัวอย่างการทำ Automation Testing ด้วย Robot Framework โดยมีทั้ง Web Testing และ API Testing

## Tools & Libraries

- Robot Framework
- SeleniumLibrary
- RequestsLibrary
- Collections
- Python
- VS Code

## Project Structure

```text
robot_1
├── tests
│   ├── login_tests.robot
│   └── api_tests.robot
├── resources
│   ├── login_keywords.resource
│   └── api_keywords.resource
├── variables
│   ├── config.resource
│   └── api_config.resource
├── reports
├── run_all_tests.bat
├── run_api_tests.bat
├── run_login_tests.bat
├── run_smoke_tests.bat
└── run_screenshot_test.bat
```

## Test Coverage

### Web Testing

- Login success
- Login failed with invalid password
- Login failed with invalid username
- Login failed with empty password
- Screenshot capture on test failure

### API Testing

- GET post by ID
- GET invalid post
- POST create post
- PUT update post
- DELETE post

## How to Run Tests

### Run all tests except screenshot failure case

```bash
robot -d reports --exclude screenshot tests
```

หรือใช้ไฟล์:

```bash
run_all_tests.bat
```

### Run API tests only

```bash
robot -d reports --include api tests
```

หรือใช้ไฟล์:

```bash
run_api_tests.bat
```

### Run Login tests only

```bash
robot -d reports --include login --exclude screenshot tests
```

หรือใช้ไฟล์:

```bash
run_login_tests.bat
```

### Run Smoke tests only

```bash
robot -d reports --include smoke tests
```

หรือใช้ไฟล์:

```bash
run_smoke_tests.bat
```

## Test Report

หลังจากรันเทสต์แล้ว สามารถดูผลลัพธ์ได้ที่:

```text
reports/log.html
reports/report.html
```

## Current Result

Latest execution result:

```text
7 tests, 7 passed, 0 failed
```

## Author

Created for learning Robot Framework Automation Testing.

echo "# robot-framework" >> README.md
git init
git add README.md
git commit -m "first commit"
git branch -M main
git remote add origin https://github.com/chanoon/robot-framework.git
git push -u origin main

git remote add origin https://github.com/chanoon/robot-framework.git
git branch -M main
git push -u origin main