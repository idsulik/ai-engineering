import { PGlite } from '@electric-sql/pglite'
import { vector } from '@electric-sql/pglite-pgvector'
import assert from 'node:assert/strict'
import { readFileSync } from 'node:fs'
const db = new PGlite({ extensions: { vector } })
try {
  await db.exec(`CREATE EXTENSION vector;
    CREATE TABLE chunks (id int, doc int, tenant text, body text,
                         active boolean, embedding vector(2));
    CREATE TABLE grants (tenant text, doc int, reader text);
    INSERT INTO chunks VALUES
      (1, 10, 'A', 'Старая версия', false, '[1,0]'),
      (2, 10, 'A', 'Новая версия', true, '[0.8,0.2]'),
      (3, 11, 'A', 'Закрытый документ', true, '[1,0]'),
      (4, 10, 'B', 'Другая организация', true, '[1,0]'),
      (5, 12, 'A', 'Ещё один документ', true, '[0,1]');
    INSERT INTO grants VALUES
      ('A', 10, 'Ира'), ('A', 11, 'Лев'), ('A', 12, 'Ира'),
      ('B', 10, 'Ира');`)
  const sql = readFileSync(new URL('./search.sql', import.meta.url), 'utf8')
  async function check(tenant, reader, expected) {
    const { rows } = await db.query(sql, [tenant, reader, '[1,0]'])
    console.log(tenant, reader, rows)
    assert.deepEqual(rows.map(row => row.id), expected)
  }
  await check('A', 'Ира', [2, 5])
  await check('A', 'Лев', [3])
  await check('B', 'Ира', [4])
  await check('A', 'Гость', [])
  // В этой одноразовой базе отзываем доступ к документу № 10.
  await db.exec("DELETE FROM grants WHERE tenant = 'A' AND doc = 10")
  await check('A', 'Ира', [5])
} finally {
  await db.close()
}
