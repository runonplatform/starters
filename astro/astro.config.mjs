// @ts-check
import { defineConfig } from 'astro/config';
import node from '@astrojs/node';

// https://astro.build/config
export default defineConfig({
	// A Node server that listens on HOST and PORT.
	output: 'server',
	adapter: node({ mode: 'standalone' }),
});
