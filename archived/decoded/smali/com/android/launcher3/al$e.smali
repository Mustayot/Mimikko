.class public final Lcom/android/launcher3/al$e;
.super Ljava/lang/Object;
.source "LauncherSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/al;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "e"
.end annotation


# static fields
.field public static final CONTENT_URI:Landroid/net/Uri;

.field public static final EN:Ljava/lang/String; = "clear_empty_db_flag"

.field public static final EO:Ljava/lang/String; = "get_empty_db_flag"

.field public static final EP:Ljava/lang/String; = "delete_empty_folders"

.field public static final ER:Ljava/lang/String; = "generate_new_item_id"

.field public static final ES:Ljava/lang/String; = "generate_new_screen_id"

.field public static final ET:Ljava/lang/String; = "create_empty_db"

.field public static final EU:Ljava/lang/String; = "load_default_favorites"

.field public static final EV:Ljava/lang/String; = "set_extracted_colors_and_wallpaper_id_setting"

.field public static final EW:Ljava/lang/String; = "extra_extractedColors"

.field public static final EX:Ljava/lang/String; = "extra_wallpaperId"

.field public static final EY:Ljava/lang/String; = "remove_ghost_widgets"

.field public static final EZ:Ljava/lang/String; = "value"

.field public static final Fa:Ljava/lang/String; = "changed_hotseat_drawable"


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 322
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "content://"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/android/launcher3/LauncherProvider;->AUTHORITY:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/settings"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/android/launcher3/al$e;->CONTENT_URI:Landroid/net/Uri;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 320
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/ContentResolver;Ljava/lang/String;)Landroid/os/Bundle;
    .locals 2

    .line 351
    sget-object v0, Lcom/android/launcher3/al$e;->CONTENT_URI:Landroid/net/Uri;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1, v1}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method
