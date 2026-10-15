#ifndef PM2_ASSETS_H
#define PM2_ASSETS_H

#include <stddef.h>

typedef void (*PM2AssetProgressFn)(const char *archive_stem, const char *member_name);

/* Convert the resource set under data/ to reusable PSP-side assets under data_psp/. */
int pm2_assets_prepare(PM2AssetProgressFn progress);

/* Return the cached path for a member in a named LBX (e.g. OP / TITLE3L.PT1). */
int pm2_asset_converted_path(const char *archive_stem, const char *member_name,
                             char *output, size_t output_capacity);

#endif
