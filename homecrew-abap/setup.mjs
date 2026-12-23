import { SQLiteDatabaseClient } from "@abaplint/database-sqlite"

// An empty in-memory database with the tables from src/, created on every run.
export async function setup(abap, schemas, insert) {
  const db = new SQLiteDatabaseClient()
  abap.context.databaseConnections["DEFAULT"] = db
  await db.connect()
  await db.execute(schemas.sqlite)
  await db.execute(insert)
}
