# HomeCrew

[![CI](https://github.com/fullstacksap/homecrew/actions/workflows/ci.yml/badge.svg)](https://github.com/fullstacksap/homecrew/actions/workflows/ci.yml)

The code behind the [fullstackSAP](https://fullstacksap.com) lessons. HomeCrew is a fictional company that installs
and repairs air-con, plumbing and more in Malaysia and Singapore. It runs SAP S/4HANA, and builds what's missing
with SAP's Cloud Application Programming Model (CAP).

Stuck in a lesson? Compare your code with the matching tag below. Everything runs on your laptop, with no SAP account.

## Run it

You need [Node.js](https://nodejs.org) 22 or newer.

```bash
npm i -g @sap/cds-dk
git clone https://github.com/fullstacksap/homecrew.git
cd homecrew/homecrew-bookings
npm install
cds watch
```

Open http://localhost:4004. To see the dispatcher's job list, open the **Fiori preview** next to `JobService` →
`Bookings` and log in as `nadia` with an empty password.

| Test user | Role | Can do |
| --- | --- | --- |
| nobody | none | Read the price list |
| `aisyah` | Customer | Read the price list, read and create bookings |
| `nadia` | Dispatcher | Read jobs, assign a technician, move the status |

## Find your lesson

Each tag is the project at the end of that lesson.

| Lesson | Tag | What it adds |
| --- | --- | --- |
| [03 First project](https://fullstacksap.com/guides/cap/first-project) | `cap-03-first-project` | An empty CAP project |
| [04 Model data](https://fullstacksap.com/guides/cap/model-data) | `cap-04-model-data` | Customers, services, bookings and sample data |
| [05 Service](https://fullstacksap.com/guides/cap/service) | `cap-05-service` | The booking API (OData) |
| [06 Handlers](https://fullstacksap.com/guides/cap/handlers) | `cap-06-handlers` | Rules that reject a bad booking |
| [07 Job tracking](https://fullstacksap.com/guides/cap/job-tracking) | `cap-07-job-tracking` | The dispatcher API and the status flow |
| [08 Authorization](https://fullstacksap.com/guides/cap/authorization) | `cap-08-authorization` | Roles for customers and dispatchers |
| [09 Fiori preview](https://fullstacksap.com/guides/cap/fiori-preview) | `cap-09-fiori-preview` | A job list without UI code |
| [10 Production](https://fullstacksap.com/guides/cap/production) | `cap-10-production` | SAP HANA Cloud and XSUAA settings |

```bash
git switch --detach cap-06-handlers               # look at one lesson
git diff cap-05-service cap-06-handlers           # what did lesson 06 change?
git switch main                                   # go back
```

Run `npm install` again after switching.

## Not ready for real customers

This is teaching code, and lesson 10 explains what's missing. The big ones: any customer can read every booking,
including addresses, and booking numbers can clash when two people book at once.

## Tests

```bash
cd homecrew-bookings && npm ci && cd ..
node --test tests/*.test.mjs
```

CI runs them on every pull request, and every Monday with SAP's newest packages, to catch an update that breaks a lesson.

## Contributing

Found a step that doesn't work? [Open an issue](https://github.com/fullstacksap/homecrew/issues) with the lesson, the
command and what you saw. Code changes must match the lesson text, so change both: the lessons live in
[fullstacksap/fullstacksap](https://github.com/fullstacksap/fullstacksap/tree/main/content/guides/cap).

[MIT](LICENSE)
