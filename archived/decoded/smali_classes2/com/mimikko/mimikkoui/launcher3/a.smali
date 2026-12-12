.class public Lcom/mimikko/mimikkoui/launcher3/a;
.super Lcom/android/launcher3/j;
.source "MimikkoLayoutParser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/launcher3/a$a;,
        Lcom/mimikko/mimikkoui/launcher3/a$b;
    }
.end annotation


# static fields
.field private static final INVALID_ID:I = -0x1

.field private static final TAG:Ljava/lang/String; = "MimikkoLayoutParser"

.field private static final ckp:Ljava/lang/String; = "folders"

.field private static final ckq:Ljava/lang/String; = "folderapp"

.field private static final ckr:Ljava/lang/String; = "componentName"


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/appwidget/AppWidgetHost;Lcom/android/launcher3/f$d;Landroid/content/res/Resources;I)V
    .locals 0

    .line 45
    invoke-direct/range {p0 .. p5}, Lcom/android/launcher3/j;-><init>(Landroid/content/Context;Landroid/appwidget/AppWidgetHost;Lcom/android/launcher3/f$d;Landroid/content/res/Resources;I)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/launcher3/a;Ljava/lang/String;Landroid/content/Intent;I)J
    .locals 0

    .line 28
    invoke-virtual {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/launcher3/a;->a(Ljava/lang/String;Landroid/content/Intent;I)J

    move-result-wide p0

    return-wide p0
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/launcher3/a;)Landroid/content/ContentValues;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher3/a;->rb:Landroid/content/ContentValues;

    return-object p0
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/launcher3/a;Landroid/content/ContentValues;)Landroid/content/ContentValues;
    .locals 0

    .line 28
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/a;->rb:Landroid/content/ContentValues;

    return-object p1
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/launcher3/a;)Landroid/content/ContentValues;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher3/a;->rb:Landroid/content/ContentValues;

    return-object p0
.end method

.method static synthetic b(Landroid/content/res/XmlResourceParser;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 28
    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/a;->a(Landroid/content/res/XmlResourceParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic c(Lcom/mimikko/mimikkoui/launcher3/a;)I
    .locals 0

    .line 28
    iget p0, p0, Lcom/mimikko/mimikkoui/launcher3/a;->qZ:I

    return p0
.end method

.method static synthetic c(Landroid/content/res/XmlResourceParser;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 28
    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/a;->a(Landroid/content/res/XmlResourceParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic d(Lcom/mimikko/mimikkoui/launcher3/a;)Landroid/content/ContentValues;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher3/a;->rb:Landroid/content/ContentValues;

    return-object p0
.end method

.method static synthetic d(Landroid/content/res/XmlResourceParser;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 28
    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/a;->a(Landroid/content/res/XmlResourceParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic e(Lcom/mimikko/mimikkoui/launcher3/a;)I
    .locals 0

    .line 28
    iget p0, p0, Lcom/mimikko/mimikkoui/launcher3/a;->qY:I

    return p0
.end method

.method static synthetic f(Lcom/mimikko/mimikkoui/launcher3/a;)Landroid/content/ContentValues;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher3/a;->rb:Landroid/content/ContentValues;

    return-object p0
.end method

.method static synthetic g(Lcom/mimikko/mimikkoui/launcher3/a;)Landroid/content/pm/PackageManager;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher3/a;->qW:Landroid/content/pm/PackageManager;

    return-object p0
.end method

.method static synthetic h(Lcom/mimikko/mimikkoui/launcher3/a;)Landroid/content/pm/PackageManager;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher3/a;->qW:Landroid/content/pm/PackageManager;

    return-object p0
.end method

.method static synthetic i(Lcom/mimikko/mimikkoui/launcher3/a;)Landroid/content/pm/PackageManager;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher3/a;->qW:Landroid/content/pm/PackageManager;

    return-object p0
.end method

.method static synthetic j(Lcom/mimikko/mimikkoui/launcher3/a;)Landroid/content/pm/PackageManager;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher3/a;->qW:Landroid/content/pm/PackageManager;

    return-object p0
.end method

.method static synthetic y(Ljava/lang/String;I)Ljava/lang/String;
    .locals 0

    .line 28
    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/a;->j(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic z(Ljava/lang/String;I)Ljava/lang/String;
    .locals 0

    .line 28
    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/a;->j(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method protected gQ()Landroid/util/ArrayMap;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Lcom/android/launcher3/f$g;",
            ">;"
        }
    .end annotation

    .line 57
    invoke-super {p0}, Lcom/android/launcher3/j;->gQ()Landroid/util/ArrayMap;

    move-result-object v0

    const-string v1, "folderapp"

    .line 58
    new-instance v2, Lcom/mimikko/mimikkoui/launcher3/a$a;

    invoke-direct {v2, p0}, Lcom/mimikko/mimikkoui/launcher3/a$a;-><init>(Lcom/mimikko/mimikkoui/launcher3/a;)V

    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method protected gR()Landroid/util/ArrayMap;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Lcom/android/launcher3/f$g;",
            ">;"
        }
    .end annotation

    .line 50
    invoke-super {p0}, Lcom/android/launcher3/j;->gR()Landroid/util/ArrayMap;

    move-result-object v0

    const-string v1, "folders"

    .line 51
    new-instance v2, Lcom/mimikko/mimikkoui/launcher3/a$b;

    invoke-direct {v2, p0}, Lcom/mimikko/mimikkoui/launcher3/a$b;-><init>(Lcom/mimikko/mimikkoui/launcher3/a;)V

    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method
