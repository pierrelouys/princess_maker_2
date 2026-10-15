"""Guard against PSP linker-import and renderer regressions."""
from pathlib import Path
import unittest

ROOT = Path(__file__).resolve().parents[1]


class PSPBuildConfigTests(unittest.TestCase):
    def test_makefile_only_lists_extra_libraries(self):
        makefile = (ROOT / "psp" / "Makefile").read_text(encoding="utf-8")
        self.assertIn("LIBS = -lpspgu", makefile)
        libs_line = next(line for line in makefile.splitlines() if line.startswith("LIBS ="))
        self.assertEqual(libs_line, "LIBS = -lpspgu")
        self.assertNotIn("-lpspiofilemgr", libs_line)
        self.assertNotIn("-lpsputils", libs_line)

    def test_cache_maintenance_has_pspsdk_prototype(self):
        source = (ROOT / "psp" / "src" / "main.c").read_text(encoding="utf-8")
        self.assertIn("#include <psputils.h>", source)
        self.assertIn("sceKernelDcacheWritebackRange", source)

    def test_texture_path_is_relative_to_app_directory(self):
        source = (ROOT / "psp" / "src" / "main.c").read_text(encoding="utf-8")
        self.assertIn('#define TEXTURE_PATH "title_screen.rgb565"', source)
        self.assertIn("enter_app_directory", source)
        self.assertNotIn("ms0:/PSP/GAME/PM2PORT/title_screen.rgb565", source)

    def test_ci_treats_import_fixup_warnings_as_errors(self):
        workflow = (ROOT / ".github" / "workflows" / "psp-ci.yml").read_text(encoding="utf-8")
        self.assertIn("could not fixup imports", workflow)
        self.assertIn("stubs out of order", workflow)

    def test_sprite_draw_uses_through_mode(self):
        source = (ROOT / "psp" / "src" / "main.c").read_text(encoding="utf-8")
        self.assertIn("GU_VERTEX_32BITF | GU_TRANSFORM_2D", source)
        self.assertIn("sceGuDisable(GU_CULL_FACE)", source)


if __name__ == "__main__":
    unittest.main()
