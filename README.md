# HomeCrew

[![CI](https://github.com/fullstacksap/homecrew/actions/workflows/ci.yml/badge.svg)](https://github.com/fullstacksap/homecrew/actions/workflows/ci.yml)

The code behind the [fullstackSAP](https://fullstacksap.com) lessons. HomeCrew is a fictional company that installs
and repairs air-con, plumbing and more in Malaysia and Singapore. It runs SAP S/4HANA, and builds what's missing
with SAP's Cloud Application Programming Model (CAP).

Stuck in a lesson? Compare your code with the matching commit below. Everything runs on your laptop, with no SAP account.

| Folder | What it is | Lessons |
| --- | --- | --- |
| `homecrew-bookings/` | The booking service, two Fiori apps and the AI features | CAP, Fiori and UI5, Business AI |
| `homecrew-integration/` | An XSLT mapping, a Groovy script and a small flow | Integration Suite |
| `homecrew-abap/` | ABAP programs, classes and CDS views that run on Node.js | ABAP basics, ABAP Cloud |

## Run it

You need [Node.js](https://nodejs.org) 22 or newer.

```bash
npm i -g @sap/cds-dk
git clone https://github.com/fullstacksap/homecrew.git
cd homecrew/homecrew-bookings
npm install
cds watch
```

Open http://localhost:4004/jobs/webapp/index.html as `nadia` for the dispatcher's app, and
http://localhost:4004/book/webapp/index.html as `aisyah` for the customer's. Both have an empty password.
Use a private window for the second one, because the browser remembers the login.

| Test user | Role | Can do |
| --- | --- | --- |
| nobody | none | Read the price list |
| `aisyah` | Customer | Read the price list, read and create bookings |
| `nadia` | Dispatcher | Read jobs, assign a technician, move the status |

## Find your lesson

### CAP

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

### Fiori and UI5

Open a commit to see exactly what that lesson changed.

| Lesson | What it adds | Commit |
| --- | --- | --- |
| [02](https://fullstacksap.com/guides/fiori/first-elements-app) | Your first Fiori elements app | [`829ff3d`](https://github.com/fullstacksap/homecrew/commit/829ff3d) |
| [03](https://fullstacksap.com/guides/fiori/list-report) | Filters, sorting and status colours | [`54d52e1`](https://github.com/fullstacksap/homecrew/commit/54d52e1) |
| [04](https://fullstacksap.com/guides/fiori/object-page) | An object page for one job | [`01d9339`](https://github.com/fullstacksap/homecrew/commit/01d9339) |
| [05](https://fullstacksap.com/guides/fiori/actions) | Buttons for assign, start, finish and cancel | [`3f6c1fd`](https://github.com/fullstacksap/homecrew/commit/3f6c1fd) |
| [06](https://fullstacksap.com/guides/fiori/first-ui5-view) | Your first UI5 view and controller | [`d9cb47f`](https://github.com/fullstacksap/homecrew/commit/d9cb47f) |
| [07](https://fullstacksap.com/guides/fiori/odata-binding) | Bind the page to the booking service | [`83c9f0e`](https://github.com/fullstacksap/homecrew/commit/83c9f0e) |
| [08](https://fullstacksap.com/guides/fiori/booking-form) | Book a job from the page | [`79cf2fa`](https://github.com/fullstacksap/homecrew/commit/79cf2fa) |

### Business AI

These run against `tools/stand-in-model.mjs`. It's a word list with the interface of a language model, not AI, so
nobody needs a key.

| Lesson | What it adds | Commit |
| --- | --- | --- |
| [02](https://fullstacksap.com/guides/business-ai/first-model-call) | Ask a model from CAP | [`8159582`](https://github.com/fullstacksap/homecrew/commit/8159582) |
| [03](https://fullstacksap.com/guides/business-ai/structured-output) | An answer your code can trust | [`1856e66`](https://github.com/fullstacksap/homecrew/commit/1856e66) |
| [04](https://fullstacksap.com/guides/business-ai/grounding) | Answer only from HomeCrew's facts | [`695c449`](https://github.com/fullstacksap/homecrew/commit/695c449) |
| [05](https://fullstacksap.com/guides/business-ai/risks) | Mask personal data before it leaves | [`4b8c364`](https://github.com/fullstacksap/homecrew/commit/4b8c364) |
| [06](https://fullstacksap.com/guides/business-ai/evaluation) | A golden set and a score | [`361b78a`](https://github.com/fullstacksap/homecrew/commit/361b78a) |

### Integration Suite

| Lesson | What it adds | Commit |
| --- | --- | --- |
| [03](https://fullstacksap.com/guides/integration-suite/xslt-mapping) | Map work orders to bookings with XSLT | [`ef73e16`](https://github.com/fullstacksap/homecrew/commit/ef73e16) |
| [04](https://fullstacksap.com/guides/integration-suite/groovy-script) | A Groovy script with a local test | [`ab23167`](https://github.com/fullstacksap/homecrew/commit/ab23167) |
| [05](https://fullstacksap.com/guides/integration-suite/error-handling) | A small flow with retry, skip and park | [`988a97c`](https://github.com/fullstacksap/homecrew/commit/988a97c) |

### ABAP

| Lesson | What it adds | Commit |
| --- | --- | --- |
| [01](https://fullstacksap.com/guides/abap-basics/first-program) | Your first ABAP program | [`84aebf2`](https://github.com/fullstacksap/homecrew/commit/84aebf2) |
| [02](https://fullstacksap.com/guides/abap-basics/data-types) | Variables and types | [`011961d`](https://github.com/fullstacksap/homecrew/commit/011961d) |
| [03](https://fullstacksap.com/guides/abap-basics/control-flow) | IF, CASE and loops | [`3bd7107`](https://github.com/fullstacksap/homecrew/commit/3bd7107) |
| [04](https://fullstacksap.com/guides/abap-basics/internal-tables) | Internal tables | [`ad05936`](https://github.com/fullstacksap/homecrew/commit/ad05936) |
| [05](https://fullstacksap.com/guides/abap-basics/read-and-change) | Read and change a table | [`6598dcd`](https://github.com/fullstacksap/homecrew/commit/6598dcd) |
| [06](https://fullstacksap.com/guides/abap-basics/totals-and-groups) | Totals and groups | [`0885c0d`](https://github.com/fullstacksap/homecrew/commit/0885c0d) |
| [07](https://fullstacksap.com/guides/abap-basics/data-dictionary) | The data dictionary | [`f6abd93`](https://github.com/fullstacksap/homecrew/commit/f6abd93) |
| [08](https://fullstacksap.com/guides/abap-basics/abap-sql) | ABAP SQL | [`b22a08f`](https://github.com/fullstacksap/homecrew/commit/b22a08f) |
| [09](https://fullstacksap.com/guides/abap-basics/classes) | Classes | [`69a22ea`](https://github.com/fullstacksap/homecrew/commit/69a22ea) |
| [10](https://fullstacksap.com/guides/abap-basics/exceptions) | Exceptions | [`6c41ac9`](https://github.com/fullstacksap/homecrew/commit/6c41ac9) |
| [11](https://fullstacksap.com/guides/abap-basics/unit-tests) | Unit tests | [`a766954`](https://github.com/fullstacksap/homecrew/commit/a766954) |

And from the ABAP Cloud path:

| Lesson | What it adds | Commit |
| --- | --- | --- |
| [02](https://fullstacksap.com/guides/abap-cloud/cds-views) | Two CDS views | [`3e4dc80`](https://github.com/fullstacksap/homecrew/commit/3e4dc80) |

To run the ABAP programs:

```bash
cd homecrew-abap
git clone --depth 1 https://github.com/open-abap/open-abap-core
npm install
npm run abap zhc_hello
```

## Not ready for real customers

This is teaching code, and lesson 10 explains what's missing. The big ones: any customer can read every booking,
including addresses, booking numbers can clash when two people book at once, and the customer app sends a fixed
customer number.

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
