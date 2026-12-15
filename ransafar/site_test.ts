// Basic checks for the RanSafar demo page: run with `deno test -A`.
const html = await Deno.readTextFile(new URL("./index.html", import.meta.url));

function assert(cond: unknown, msg: string): asserts cond {
  if (!cond) throw new Error(msg);
}

Deno.test("page has every section linked from the header", () => {
  for (const id of ["top", "safari", "market", "places", "business", "join", "app", "admin"]) {
    assert(html.includes(`id="${id}"`), `missing section #${id}`);
  }
});

Deno.test("safari facts and sources are present", () => {
  for (const s of ["103", "₹542.14", "2,700", "83", "deshgujarat.com", "swarajyamag.com"]) {
    assert(html.includes(s), `missing fact or source: ${s}`);
  }
});

Deno.test("main script parses", () => {
  const m = html.match(/<script>\n\{([\s\S]*)\}\n<\/script>/);
  assert(m, "main script block not found");
  new Function(m[1]);
});
