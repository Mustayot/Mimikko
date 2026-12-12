.class public Lcom/android/launcher3/f$f;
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
    name = "f"
.end annotation


# instance fields
.field final synthetic re:Lcom/android/launcher3/f;

.field private final rh:Landroid/content/res/Resources;


# direct methods
.method public constructor <init>(Lcom/android/launcher3/f;Landroid/content/res/Resources;)V
    .locals 0

    .line 411
    iput-object p1, p0, Lcom/android/launcher3/f$f;->re:Lcom/android/launcher3/f;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 412
    iput-object p2, p0, Lcom/android/launcher3/f$f;->rh:Landroid/content/res/Resources;

    return-void
.end method


# virtual methods
.method public a(Landroid/content/res/XmlResourceParser;)J
    .locals 6

    const-string v0, "title"

    const/4 v1, 0x0

    .line 417
    invoke-static {p1, v0, v1}, Lcom/android/launcher3/f;->a(Landroid/content/res/XmlResourceParser;Ljava/lang/String;I)I

    move-result v0

    const-string v2, "icon"

    .line 418
    invoke-static {p1, v2, v1}, Lcom/android/launcher3/f;->a(Landroid/content/res/XmlResourceParser;Ljava/lang/String;I)I

    move-result v1

    const-wide/16 v2, -0x1

    if-eqz v0, :cond_3

    if-nez v1, :cond_0

    goto :goto_0

    .line 425
    :cond_0
    invoke-virtual {p0, p1}, Lcom/android/launcher3/f$f;->c(Landroid/content/res/XmlResourceParser;)Landroid/content/Intent;

    move-result-object p1

    if-nez p1, :cond_1

    return-wide v2

    .line 430
    :cond_1
    iget-object v4, p0, Lcom/android/launcher3/f$f;->rh:Landroid/content/res/Resources;

    invoke-virtual {v4, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    if-nez v4, :cond_2

    return-wide v2

    .line 436
    :cond_2
    iget-object v2, p0, Lcom/android/launcher3/f$f;->re:Lcom/android/launcher3/f;

    iget-object v2, v2, Lcom/android/launcher3/f;->rb:Landroid/content/ContentValues;

    const-string v3, "icon"

    iget-object v5, p0, Lcom/android/launcher3/f$f;->re:Lcom/android/launcher3/f;

    iget-object v5, v5, Lcom/android/launcher3/f;->mContext:Landroid/content/Context;

    .line 437
    invoke-static {v4, v5}, Lcom/android/launcher3/graphics/LauncherIcons;->createIconBitmap(Landroid/graphics/drawable/Drawable;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-static {v4}, Lcom/android/launcher3/bf;->i(Landroid/graphics/Bitmap;)[B

    move-result-object v4

    .line 436
    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V

    .line 438
    iget-object v2, p0, Lcom/android/launcher3/f$f;->re:Lcom/android/launcher3/f;

    iget-object v2, v2, Lcom/android/launcher3/f;->rb:Landroid/content/ContentValues;

    const-string v3, "iconPackage"

    iget-object v4, p0, Lcom/android/launcher3/f$f;->rh:Landroid/content/res/Resources;

    invoke-virtual {v4, v1}, Landroid/content/res/Resources;->getResourcePackageName(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 439
    iget-object v2, p0, Lcom/android/launcher3/f$f;->re:Lcom/android/launcher3/f;

    iget-object v2, v2, Lcom/android/launcher3/f;->rb:Landroid/content/ContentValues;

    const-string v3, "iconResource"

    iget-object v4, p0, Lcom/android/launcher3/f$f;->rh:Landroid/content/res/Resources;

    invoke-virtual {v4, v1}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const/high16 v1, 0x10200000

    .line 441
    invoke-virtual {p1, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 443
    iget-object v1, p0, Lcom/android/launcher3/f$f;->re:Lcom/android/launcher3/f;

    iget-object v2, p0, Lcom/android/launcher3/f$f;->re:Lcom/android/launcher3/f;

    iget-object v2, v2, Lcom/android/launcher3/f;->mSourceRes:Landroid/content/res/Resources;

    invoke-virtual {v2, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {v1, v0, p1, v2}, Lcom/android/launcher3/f;->a(Ljava/lang/String;Landroid/content/Intent;I)J

    move-result-wide v0

    return-wide v0

    :cond_3
    :goto_0
    return-wide v2
.end method

.method protected c(Landroid/content/res/XmlResourceParser;)Landroid/content/Intent;
    .locals 3

    const-string v0, "url"

    .line 448
    invoke-static {p1, v0}, Lcom/android/launcher3/f;->a(Landroid/content/res/XmlResourceParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 449
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    sget-object v0, Landroid/util/Patterns;->WEB_URL:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 453
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    move-result-object p1

    return-object p1

    :cond_1
    :goto_0
    return-object v1
.end method
