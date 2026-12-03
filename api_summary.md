# REST API Interaction & JSON Parsing Summary

## 1. What is a REST API?
A **REST API (Representational State Transfer Application Programming Interface)** is a standardized architectural style that allows different software applications to communicate over the internet using standard HTTP methods (`GET`, `POST`, `PUT`, `DELETE`). It typically exchanges lightweight, structured data in **JSON** format.

---

## 2. HTTP Status Codes (`200` vs `404`)
* **`200 OK`:** Indicates that the HTTP request succeeded and the server returned the requested data properly (e.g., fetching an existing GitHub user profile).
* **`404 Not Found`:** Indicates that the server could not find the requested resource or endpoint (e.g., querying a misspelled GitHub username or invalid URL).

---

## 3. Extracted GitHub Profile Data (`jq` Filter)
Command executed:
```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```
Output:
```json
{
  "name": "Yuvraj Malik",
  "repos": 1,
  "followers": 0,
  "joined": "2026-11-26T09:30:00Z"
}
```

---

## 4. JSONPlaceholder Posts Count (`jq length`)
Command executed:
```bash
cat API/sample_posts.json | jq length
```
Output: **`100`** (The API returned an array of 100 sample post objects).