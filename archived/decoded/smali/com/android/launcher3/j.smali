.class public Lcom/android/launcher3/j;
.super Lcom/android/launcher3/f;
.source "DefaultLayoutParser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/j$b;,
        Lcom/android/launcher3/j$c;,
        Lcom/android/launcher3/j$d;,
        Lcom/android/launcher3/j$e;,
        Lcom/android/launcher3/j$f;,
        Lcom/android/launcher3/j$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "DefaultLayoutParser"

.field private static final qA:Ljava/lang/String; = "appwidget"

.field protected static final qB:Ljava/lang/String; = "shortcut"

.field private static final qD:Ljava/lang/String; = "container"

.field private static final qI:Ljava/lang/String; = "screen"

.field private static final qT:Ljava/lang/String; = "com.android.launcher.action.APPWIDGET_DEFAULT_WORKSPACE_CONFIGURE"

.field protected static final qz:Ljava/lang/String; = "folder"

.field protected static final uK:Ljava/lang/String; = "resolve"

.field private static final uL:Ljava/lang/String; = "favorites"

.field protected static final uM:Ljava/lang/String; = "favorite"

.field private static final uN:Ljava/lang/String; = "partner-folder"

.field protected static final uO:Ljava/lang/String; = "uri"

.field private static final uP:Ljava/lang/String; = "folderItems"


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/appwidget/AppWidgetHost;Lcom/android/launcher3/f$d;Landroid/content/res/Resources;I)V
    .locals 7

    const-string v6, "favorites"

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    .line 51
    invoke-direct/range {v0 .. v6}, Lcom/android/launcher3/f;-><init>(Landroid/content/Context;Landroid/appwidget/AppWidgetHost;Lcom/android/launcher3/f$d;Landroid/content/res/Resources;ILjava/lang/String;)V

    return-void
.end method


# virtual methods
.method a(Landroid/content/res/Resources;)Landroid/util/ArrayMap;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/res/Resources;",
            ")",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Lcom/android/launcher3/f$g;",
            ">;"
        }
    .end annotation

    .line 60
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    const-string v1, "favorite"

    .line 61
    new-instance v2, Lcom/android/launcher3/j$a;

    invoke-direct {v2, p0}, Lcom/android/launcher3/j$a;-><init>(Lcom/android/launcher3/j;)V

    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "shortcut"

    .line 62
    new-instance v2, Lcom/android/launcher3/j$f;

    invoke-direct {v2, p0, p1}, Lcom/android/launcher3/j$f;-><init>(Lcom/android/launcher3/j;Landroid/content/res/Resources;)V

    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method protected a(Landroid/content/res/XmlResourceParser;[J)V
    .locals 3

    const/4 v0, 0x0

    const-wide/16 v1, -0x64

    .line 80
    aput-wide v1, p2, v0

    const-string v1, "container"

    .line 81
    invoke-static {p1, v1}, Lcom/android/launcher3/j;->a(Landroid/content/res/XmlResourceParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 83
    invoke-static {v1}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    aput-wide v1, p2, v0

    :cond_0
    const/4 v0, 0x1

    const-string v1, "screen"

    .line 85
    invoke-static {p1, v1}, Lcom/android/launcher3/j;->a(Landroid/content/res/XmlResourceParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    aput-wide v1, p2, v0

    return-void
.end method

.method protected gQ()Landroid/util/ArrayMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Lcom/android/launcher3/f$g;",
            ">;"
        }
    .end annotation

    .line 56
    iget-object v0, p0, Lcom/android/launcher3/j;->mSourceRes:Landroid/content/res/Resources;

    invoke-virtual {p0, v0}, Lcom/android/launcher3/j;->a(Landroid/content/res/Resources;)Landroid/util/ArrayMap;

    move-result-object v0

    return-object v0
.end method

.method protected gR()Landroid/util/ArrayMap;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Lcom/android/launcher3/f$g;",
            ">;"
        }
    .end annotation

    .line 68
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    const-string v1, "favorite"

    .line 69
    new-instance v2, Lcom/android/launcher3/j$a;

    invoke-direct {v2, p0}, Lcom/android/launcher3/j$a;-><init>(Lcom/android/launcher3/j;)V

    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "appwidget"

    .line 70
    new-instance v2, Lcom/android/launcher3/j$b;

    invoke-direct {v2, p0}, Lcom/android/launcher3/j$b;-><init>(Lcom/android/launcher3/j;)V

    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "shortcut"

    .line 71
    new-instance v2, Lcom/android/launcher3/j$f;

    iget-object v3, p0, Lcom/android/launcher3/j;->mSourceRes:Landroid/content/res/Resources;

    invoke-direct {v2, p0, v3}, Lcom/android/launcher3/j$f;-><init>(Lcom/android/launcher3/j;Landroid/content/res/Resources;)V

    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "resolve"

    .line 72
    new-instance v2, Lcom/android/launcher3/j$e;

    invoke-direct {v2, p0}, Lcom/android/launcher3/j$e;-><init>(Lcom/android/launcher3/j;)V

    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "folder"

    .line 73
    new-instance v2, Lcom/android/launcher3/j$c;

    invoke-direct {v2, p0}, Lcom/android/launcher3/j$c;-><init>(Lcom/android/launcher3/j;)V

    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "partner-folder"

    .line 74
    new-instance v2, Lcom/android/launcher3/j$d;

    invoke-direct {v2, p0}, Lcom/android/launcher3/j$d;-><init>(Lcom/android/launcher3/j;)V

    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method
