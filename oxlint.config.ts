import config from "@firefoxic/oxlint-config"
import { defineConfig } from "oxlint"

export default defineConfig({
	"extends": [config],
	"env": {
		node: true,
	},
	"rules": {
		"no-console": [
			`error`,
			{
				allow: [
					`error`,
					`warn`,
					`info`,
					`debug`,
				],
			},
		],
		// "unicorn/import-style": [
		// 	`error`,
		// 	{
		// 		styles: {
		// 			"node:path": {
		// 				named: true,
		// 			},
		// 		},
		// 	},
		// ],
	},
	"overrides": [
		{
			files: [`**/*.test.{js,ts}`],
			rules: {
				"no-undefined": `off`,
			},
		},
		{
			files: [`src/**/*.{js,ts}`],
			env: {
				browser: true,
			},
		},
		{
			files: [`!src/**/*.{js,ts}`],
			env: {
				node: true,
			},
		},
		{
			files: [`gulpfile.{js,ts}`],
			rules: {
				"import/exports-last": `off`,
			},
		},
	],
})
