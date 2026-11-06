
## SQLite Investigation: Login Activity

### Purpose

In this activity, I used SQLite to investigate login activity and look for anything unusual.

### Commands I Used

- SELECT: Shows information from the database.
- WHERE: Filters records based on a condition.
- COUNT: Counts login attempts.
- GROUP BY: Groups records by username.
- ORDER BY: Organizes results.
- DESC: Shows the highest numbers first.
- AND: Combines two conditions.
- HAVING: Filters grouped results.
- CASE WHEN: Counts records based on specific conditions.

### What I Did

1. Counted failed login attempts for each user.
2. Looked at Morgan's failed login attempts.
3. Investigated activity from IP address 203.0.113.88.
4. Checked whether Morgan had any successful logins.
5. Reviewed Daniel's login activity.
6. Investigated activity from IP address 198.51.100.24.
7. Looked for users who had both failed and successful logins.

### What I Learned

I learned how SQL can help investigate suspicious login activity. By looking at failed logins, usernames, and IP addresses, I could identify patterns that might need further investigation.

This is important in cybersecurity because repeated failed logins could be a sign that someone is trying to access an account without permission.
