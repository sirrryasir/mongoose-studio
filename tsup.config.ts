import { defineConfig } from "tsup";

export default defineConfig({
    entry: ["bin/index.ts"],
    format: ["esm"],
    dts: true,
    clean: true,
    shims: true, // Injects createRequire for ESM
    platform: "node",
    target: "node18",
    outDir: "dist",
    // We want to bundle dependencies like commander, hono, etc.
    // But we should be careful about what we bundle.
    // By default, tsup bundles dependencies but not peerDependencies.
    // Mongoose is a peer dependency so it won't be bundled (which is what we want for the CLI to use the user's mongoose).
    external: ["mongoose"],
});
