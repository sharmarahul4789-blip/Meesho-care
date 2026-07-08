# Meesho Care — Google Sheets Backend (free, no server)

This turns one Google Sheet into your database:

- **Tab 1 `Employees`** — your Excel of employees. The app reads this at login, so profiles are automatically correct for every user.
- **Tab 2 `Complaints`** — every submitted concern is appended as a row. The **Status** column is a dropdown (Data → Data validation → Submitted / Under Review / Assigned / Investigation / Resolved). When HR changes the dropdown, the app shows the new status the next time it refreshes.

> Note: this works in a real Flutter project (Android/iOS/web build). DartPad itself can't call external URLs reliably, which is why the prototype ships with the in-memory `AppSession` store — it's the exact seam where this plugs in.

---

## 1. Sheet layout

**Employees** tab (row 1 = headers):

| EmployeeID | Name | Mobile | Email | Department | Designation | Location | Joined |
|---|---|---|---|---|---|---|---|
| MEE10482 | Rahul Sharma | 9876543210 | rahul.sharma@meesho.com | Engineering — Supply | Senior Software Engineer | Bengaluru HQ | 14 Mar 2022 |

**Complaints** tab (row 1 = headers):

| ComplaintID | EmployeeID | Category | Date | Status | Location | Description | Anonymous | Urgent |
|---|---|---|---|---|---|---|---|---|

Put the dropdown validation on the whole **Status** column (E).

## 2. Apps Script (the "API")

In the sheet: **Extensions → Apps Script**, paste this, then **Deploy → New deployment → Web app**, execute as *Me*, access: *Anyone*. Copy the deployment URL.

```javascript
const SHEET_ID = SpreadsheetApp.getActiveSpreadsheet().getId();

function doGet(e) {
  const action = e.parameter.action;
  const ss = SpreadsheetApp.openById(SHEET_ID);

  if (action === 'employee') {
    // ?action=employee&id=MEE10482
    const rows = ss.getSheetByName('Employees').getDataRange().getValues();
    const header = rows.shift();
    const row = rows.find(r => String(r[0]).trim().toUpperCase() ===
                               String(e.parameter.id).trim().toUpperCase());
    return json(row ? Object.fromEntries(header.map((h, i) => [h, row[i]])) : null);
  }

  if (action === 'cases') {
    // ?action=cases&employeeId=MEE10482
    const rows = ss.getSheetByName('Complaints').getDataRange().getValues();
    const header = rows.shift();
    const mine = rows
      .filter(r => String(r[1]) === String(e.parameter.employeeId))
      .map(r => Object.fromEntries(header.map((h, i) => [h, r[i]])));
    return json(mine);
  }

  return json({ error: 'unknown action' });
}

function doPost(e) {
  // Body: JSON complaint object
  const c = JSON.parse(e.postData.contents);
  const sheet = SpreadsheetApp.openById(SHEET_ID).getSheetByName('Complaints');
  sheet.appendRow([
    c.complaintId, c.employeeId, c.category, c.date,
    'Submitted', c.location, c.description,
    c.anonymous ? 'Yes' : 'No', c.urgent ? 'Yes' : 'No',
  ]);
  return json({ ok: true, complaintId: c.complaintId });
}

function json(obj) {
  return ContentService
    .createTextOutput(JSON.stringify(obj))
    .setMimeType(ContentService.MimeType.JSON);
}
```

## 3. Flutter side

Add to `pubspec.yaml`: `http: ^1.2.0`, then add this service and call it from the same three places that currently use `AppSession` / `employeeDirectory`:

```dart
import 'dart:convert';
import 'package:http/http.dart' as http;

class SheetsApi {
  // Paste your Apps Script web-app URL here.
  static const String baseUrl = 'https://script.google.com/macros/s/XXXX/exec';

  /// Login: replaces the hardcoded employeeDirectory lookup.
  static Future<Employee?> fetchEmployee(String id) async {
    final res = await http.get(Uri.parse('$baseUrl?action=employee&id=$id'));
    final data = jsonDecode(res.body);
    if (data == null) return null;
    return Employee(
      id: data['EmployeeID'].toString(),
      name: data['Name'],
      mobile: data['Mobile'].toString(),
      email: data['Email'],
      department: data['Department'],
      designation: data['Designation'],
      location: data['Location'],
      joined: data['Joined'].toString(),
    );
  }

  /// My Cases: pulls live rows, so HR's dropdown edits show up here.
  static Future<List<CaseItem>> fetchMyCases(String employeeId) async {
    final res = await http
        .get(Uri.parse('$baseUrl?action=cases&employeeId=$employeeId'));
    final list = jsonDecode(res.body) as List;
    const stepFor = {
      'Submitted': 1, 'Under Review': 2, 'Assigned': 3,
      'Investigation': 4, 'Resolved': 5,
    };
    return list.map((r) => CaseItem(
      id: r['ComplaintID'],
      employeeId: r['EmployeeID'].toString(),
      category: r['Category'],
      date: r['Date'].toString(),
      status: r['Status'],
      timelineStep: stepFor[r['Status']] ?? 1,
      location: r['Location']?.toString(),
      description: r['Description']?.toString(),
      anonymous: r['Anonymous'] == 'Yes',
      urgent: r['Urgent'] == 'Yes',
    )).toList();
  }

  /// Submit: called from RaiseConcernScreen._submit in addition to
  /// (or instead of) AppSession.addCase.
  static Future<void> submitComplaint(CaseItem c) async {
    await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'text/plain'}, // avoids CORS preflight on web
      body: jsonEncode({
        'complaintId': c.id,
        'employeeId': c.employeeId,
        'category': c.category,
        'date': c.date,
        'location': c.location,
        'description': c.description,
        'anonymous': c.anonymous,
        'urgent': c.urgent,
      }),
    );
  }
}
```

Wiring (3 one-line changes in `main.dart`):

1. `_login()` → `final emp = await SheetsApi.fetchEmployee(id);` instead of `employeeDirectory[id]`.
2. `_submit()` → after `AppSession.addCase(newCase);` add `SheetsApi.submitComplaint(newCase);`.
3. `MyCasesScreen` → load via `SheetsApi.fetchMyCases(...)` in a `FutureBuilder` (add pull-to-refresh with `RefreshIndicator` so employees can see status changes HR made in the sheet).

## 4. Caveats worth knowing

- The Apps Script URL is public — anyone with the link can read/write. Fine for a prototype/demo; for real POSH/HR data you'd want proper auth (Firebase Auth + Firestore, or your company SSO + an internal API) because complaints are sensitive.
- Apps Script has quotas (~20k URL calls/day) — plenty for a demo.
- Sensitive columns (Description, names) are visible to anyone with sheet access; restrict sheet sharing to the HR team.
