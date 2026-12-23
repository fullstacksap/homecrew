// npm run abap <program>   translate src/ and run one program
// npm run abap test        translate src/ and run the unit tests
import { spawnSync } from "node:child_process"
import { existsSync } from "node:fs"

const name = (process.argv[2] ?? "").toLowerCase()
const node = (args, options) => spawnSync(process.execPath, args, { encoding: "utf8", ...options })

const build = node(["node_modules/@abaplint/transpiler-cli/abap_transpile"])
if (build.status !== 0) {
  console.error((build.stdout + build.stderr).split("\n").filter((l) => /src|rror/.test(l) && !/^\s+at /.test(l)).join("\n"))
  process.exit(1)
}
const file = name === "test" ? "output/index.mjs" : `output/project/${name}.prog.mjs`
if (!existsSync(file)) {
  console.error(`No program "${name}" in src/. The file must be called src/${name || "zhc_hello"}.prog.abap`)
  process.exit(1)
}
process.exit(node([file], { stdio: "inherit" }).status)
