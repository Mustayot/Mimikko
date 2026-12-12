.class public Lcom/android/launcher3/ai;
.super Ljava/lang/Object;
.source "LauncherFiles.java"


# static fields
.field public static final CA:Ljava/lang/String; = "widgetpreviews.db"

.field public static final CB:Ljava/lang/String; = "app_icons.db"

.field public static final CC:Ljava/lang/String; = "apps_hide.db"

.field public static final CD:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final Cv:Ljava/lang/String; = ".xml"

.field public static final Cw:Ljava/lang/String; = "launcher.db"

.field public static final Cx:Ljava/lang/String; = "com.android.launcher3.prefs"

.field public static final Cy:Ljava/lang/String; = "com.android.launcher3.managedusers.prefs"

.field public static final Cz:Ljava/lang/String; = "com.android.launcher3.device.prefs"


# direct methods
.method static constructor <clinit>()V
    .locals 6

    const-string v0, "launcher.db"

    const-string v1, "com.android.launcher3.prefs.xml"

    const-string v2, "widgetpreviews.db"

    const-string v3, "com.android.launcher3.managedusers.prefs.xml"

    const-string v4, "com.android.launcher3.device.prefs.xml"

    const-string v5, "app_icons.db"

    .line 31
    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/android/launcher3/ai;->CD:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
