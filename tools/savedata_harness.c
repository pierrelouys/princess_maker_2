/* savedata_harness.c - host check of src/savedata.c (Mr Teal). Decodes every data/F1xx.GNX, re-encodes, compares bytes; then loads
 * each into the real script variables (symtab + items + pcalc) and saves it again.
 * Build (from src/, with a COPY of the data folder, because it writes F121..F130):
 *   gcc -I. -w -DDATADIR=\"/tmp/pm2data/\" -o savedata_harness ../tools/savedata_harness.c savedata.c symtab.c fs.c items.c pcalc.c bb.c
 *   (the first part, byte round trip only, is the main() of the first listing below; this file does the game-level part) */
#include "savedata.h"
#include "symtab.h"
#include "fs.h"
#include "items.h"
#include "pcalc.h"
#include "bb.h"
#include <stdio.h>
#include <assert.h>
#include <stdarg.h>
#include <stdarg.h>
void plog(const char*f,...){va_list a;va_start(a,f);vfprintf(stderr,f,a);fputc(10,stderr);va_end(a);}
int plat_list_dir(const char*d,void*cb,void*u){(void)d;(void)cb;(void)u;return 0;}
const char *plat_data_dir(void){return DATADIR;}
int game_randam(int a){(void)a;return 0;}
void host_direct(int c){(void)c;} void host_edit_append(const char*s,int n){(void)s;(void)n;} void host_print_line(const u8*s,int n){(void)s;(void)n;} void log_stage(const char*n){(void)n;} void plat_frame(void){}
int main(void){
  int n, same=0, tot=0; char fn[16], fo[16];
  fs_init(DATADIR);
  assert(symtab_load("PM2.EXE")==0);
  items_init(); pcalc_init();
  for(n=1;n<=10;n++){
    u32 a=0,b=0; u8 *da,*db; int rc;
    savedata_file_name(n,fn);
    if(fs_loose_size(fn)<0) continue;
    rc=savedata_load(n); assert(rc==0);
    savedata_save(n+20-0);   /* into F1xx with xx=n+20: another slot number */
    savedata_file_name(n+20,fo);
    da=fs_read_loose(fn,&a); db=fs_read_loose(fo,&b);
    tot++; if(a==b&&!memcmp(da,db,a)) same++; else { u32 i; for(i=0;i<a&&i<b;i++) if(da[i]!=db[i]){printf("%s differs at %u (%02x vs %02x)\n",fn,i,da[i],db[i]);break;} }
    free(da); free(db);
  }
  { const Sym*s=symtab_find("GOLD_GIRL"); printf("last loaded gold %d  name first '%s' family '%s'\n", g_var[s->addr], savedata_strvar(symtab_find("NAME_FIRST")->addr), savedata_strvar(symtab_find("NAME_FAMILY")->addr)); }
  { int y,m,w,d; char nm[48]; int rc=savedata_check(4,&y,&m,&w,&d,nm,sizeof nm); printf("check 4: rc=%d %d/%d/%d/%d '%s'; slot 6: %d\n",rc,y,m,w,d,nm,savedata_check(6,&y,&m,&w,&d,nm,sizeof nm)); }
  printf("%d of %d game-level round trips identical\n",same,tot); return 0;}
