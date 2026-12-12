.class public Lcom/android/launcher3/f$a;
.super Ljava/lang/Object;
.source "AutoInstallsLayout.java"

# interfaces
.implements Lcom/android/launcher3/f$g;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "a"
.end annotation


# instance fields
.field final synthetic re:Lcom/android/launcher3/f;


# direct methods
.method protected constructor <init>(Lcom/android/launcher3/f;)V
    .locals 0

    .line 333
    iput-object p1, p0, Lcom/android/launcher3/f$a;->re:Lcom/android/launcher3/f;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/res/XmlResourceParser;)J
    .locals 8

    const-string v0, "packageName"

    .line 337
    invoke-static {p1, v0}, Lcom/android/launcher3/f;->a(Landroid/content/res/XmlResourceParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "className"

    .line 338
    invoke-static {p1, v1}, Lcom/android/launcher3/f;->a(Landroid/content/res/XmlResourceParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 340
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    const/4 p1, 0x0

    .line 345
    :try_start_0
    new-instance v2, Landroid/content/ComponentName;

    invoke-direct {v2, v0, v1}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 346
    iget-object v3, p0, Lcom/android/launcher3/f$a;->re:Lcom/android/launcher3/f;

    iget-object v3, v3, Lcom/android/launcher3/f;->qW:Landroid/content/pm/PackageManager;

    invoke-virtual {v3, v2, p1}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;

    move-result-object v3
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 348
    :catch_0
    :try_start_1
    iget-object v2, p0, Lcom/android/launcher3/f$a;->re:Lcom/android/launcher3/f;

    iget-object v2, v2, Lcom/android/launcher3/f;->qW:Landroid/content/pm/PackageManager;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/String;

    aput-object v0, v3, p1

    invoke-virtual {v2, v3}, Landroid/content/pm/PackageManager;->currentToCanonicalPackageNames([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 350
    new-instance v3, Landroid/content/ComponentName;

    aget-object v2, v2, p1

    invoke-direct {v3, v2, v1}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 351
    iget-object v2, p0, Lcom/android/launcher3/f$a;->re:Lcom/android/launcher3/f;

    iget-object v2, v2, Lcom/android/launcher3/f;->qW:Landroid/content/pm/PackageManager;

    invoke-virtual {v2, v3, p1}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;

    move-result-object v2

    move-object v7, v3

    move-object v3, v2

    move-object v2, v7

    .line 353
    :goto_0
    new-instance v4, Landroid/content/Intent;

    const-string v5, "android.intent.action.MAIN"

    const/4 v6, 0x0

    invoke-direct {v4, v5, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const-string v5, "android.intent.category.LAUNCHER"

    .line 354
    invoke-virtual {v4, v5}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v4

    .line 355
    invoke-virtual {v4, v2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v2

    const/high16 v4, 0x10200000

    .line 356
    invoke-virtual {v2, v4}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    move-result-object v2

    .line 359
    iget-object v4, p0, Lcom/android/launcher3/f$a;->re:Lcom/android/launcher3/f;

    iget-object v5, p0, Lcom/android/launcher3/f$a;->re:Lcom/android/launcher3/f;

    iget-object v5, v5, Lcom/android/launcher3/f;->qW:Landroid/content/pm/PackageManager;

    invoke-virtual {v3, v5}, Landroid/content/pm/ActivityInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3, v2, p1}, Lcom/android/launcher3/f;->a(Ljava/lang/String;Landroid/content/Intent;I)J

    move-result-wide v2
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    return-wide v2

    :catch_1
    const-string p1, "AutoInstalls"

    .line 362
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Favorite not found: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v0, -0x1

    return-wide v0

    .line 366
    :cond_0
    invoke-virtual {p0, p1}, Lcom/android/launcher3/f$a;->b(Landroid/content/res/XmlResourceParser;)J

    move-result-wide v0

    return-wide v0
.end method

.method protected b(Landroid/content/res/XmlResourceParser;)J
    .locals 2

    const-string p1, "AutoInstalls"

    const-string v0, "Skipping invalid <favorite> with no component"

    .line 374
    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v0, -0x1

    return-wide v0
.end method
