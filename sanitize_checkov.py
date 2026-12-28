
import json

# Original Checkov report
INPUT_FILE = "checkov-before.json"

# New sanitized report
OUTPUT_FILE = "checkov-before-sanitized.json"

# Personal Windows path to remove
SENSITIVE_PATHS = [
    r"C:\Users\USERNAME\Desktop\PROJECT\main.tf",
    r"PROJECT\main.tf",
    r"C:\PROJECT\main.tf",
]


def sanitize(data):

    if isinstance(data, dict):
        return {
            key: sanitize(value)
            for key, value in data.items()
        }

    elif isinstance(data, list):
        return [sanitize(item) for item in data]

    elif isinstance(data, str):
        for path in SENSITIVE_PATHS:
            data = data.replace(path, "main.tf")

        return data

    return data


def main():

    # Read original JSON report
    with open(INPUT_FILE, "r", encoding="utf-8-sig") as file:
        report = json.load(file)

    # Remove sensitive path
    sanitized_report = sanitize(report)

    # Save sanitized JSON report
    with open(OUTPUT_FILE, "w", encoding="utf-8") as file:
        json.dump(sanitized_report, file, indent=2)

    print("Sanitization completed successfully!")
    print(f"New report created: {OUTPUT_FILE}")


if __name__ == "__main__":
    main()
