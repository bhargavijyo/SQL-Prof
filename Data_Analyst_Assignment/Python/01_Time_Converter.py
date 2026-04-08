def convert_minutes_to_readable(minutes):
    """
    Convert number of minutes to human readable form.
    Example: 130 -> "2 hrs 10 minutes"
    """
    if minutes < 0:
        return "Invalid input"

    hours = minutes // 60
    remaining_minutes = minutes % 60

    if hours == 0:
        return f"{remaining_minutes} minutes"
    elif remaining_minutes == 0:
        return f"{hours} hrs"
    else:
        return f"{hours} hrs {remaining_minutes} minutes"

# Test cases
print(convert_minutes_to_readable(130))  # 2 hrs 10 minutes
print(convert_minutes_to_readable(110))  # 1 hr 50 minutes
print(convert_minutes_to_readable(60))   # 1 hr
print(convert_minutes_to_readable(30))   # 30 minutes
print(convert_minutes_to_readable(0))    # 0 minutes