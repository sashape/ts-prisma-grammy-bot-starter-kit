const esbuild = require("esbuild");
const path = require("path");

esbuild.build({
  entryPoints: ["src/index.ts"],
  outfile: "dist/index.js",
  bundle: true,
  platform: "node",
  target: "node20",
  format: "cjs",
  sourcemap: true,
  minify: false,
  alias: {
    "~": path.resolve("./src"),
  },
  external: ["@prisma/client", ".prisma/client"],
}).then(() => console.log("✅ Built dist/index.js"));
