import config from "@firefoxic/stylelint-config"
import type { Config } from "stylelint"

export default {
	"extends": [config],
	"referenceFiles": [`src/shared/**/*.css`],
} satisfies Config
