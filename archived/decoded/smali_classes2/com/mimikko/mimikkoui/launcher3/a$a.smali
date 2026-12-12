.class public Lcom/mimikko/mimikkoui/launcher3/a$a;
.super Ljava/lang/Object;
.source "MimikkoLayoutParser.java"

# interfaces
.implements Lcom/android/launcher3/f$g;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/launcher3/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "a"
.end annotation


# instance fields
.field final synthetic cks:Lcom/mimikko/mimikkoui/launcher3/a;


# direct methods
.method protected constructor <init>(Lcom/mimikko/mimikkoui/launcher3/a;)V
    .locals 0

    .line 96
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/a$a;->cks:Lcom/mimikko/mimikkoui/launcher3/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/res/XmlResourceParser;)J
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "componentName"

    .line 102
    invoke-static {p1, v0}, Lcom/mimikko/mimikkoui/launcher3/a;->d(Landroid/content/res/XmlResourceParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 103
    invoke-static {v0}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v1

    if-nez v1, :cond_0

    .line 106
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/a$a;->b(Landroid/content/res/XmlResourceParser;)J

    move-result-wide v0

    return-wide v0

    :cond_0
    const/4 p1, 0x0

    .line 110
    :try_start_0
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/a$a;->cks:Lcom/mimikko/mimikkoui/launcher3/a;

    invoke-static {v2}, Lcom/mimikko/mimikkoui/launcher3/a;->g(Lcom/mimikko/mimikkoui/launcher3/a;)Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v2, v1, p1}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;

    move-result-object v2
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 112
    :catch_0
    :try_start_1
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/a$a;->cks:Lcom/mimikko/mimikkoui/launcher3/a;

    invoke-static {v2}, Lcom/mimikko/mimikkoui/launcher3/a;->h(Lcom/mimikko/mimikkoui/launcher3/a;)Landroid/content/pm/PackageManager;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/String;

    .line 113
    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, p1

    .line 112
    invoke-virtual {v2, v3}, Landroid/content/pm/PackageManager;->currentToCanonicalPackageNames([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 114
    new-instance v3, Landroid/content/ComponentName;

    aget-object v2, v2, p1

    invoke-virtual {v1}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v2, v1}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 115
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/a$a;->cks:Lcom/mimikko/mimikkoui/launcher3/a;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/launcher3/a;->i(Lcom/mimikko/mimikkoui/launcher3/a;)Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, v3, p1}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;

    move-result-object v2

    move-object v1, v3

    .line 117
    :goto_0
    new-instance v3, Landroid/content/Intent;

    const-string v4, "android.intent.action.MAIN"

    const/4 v5, 0x0

    invoke-direct {v3, v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const-string v4, "android.intent.category.LAUNCHER"

    .line 118
    invoke-virtual {v3, v4}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v3

    .line 119
    invoke-virtual {v3, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v1

    const/high16 v3, 0x10200000

    .line 120
    invoke-virtual {v1, v3}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    move-result-object v1

    .line 123
    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher3/a$a;->cks:Lcom/mimikko/mimikkoui/launcher3/a;

    iget-object v4, p0, Lcom/mimikko/mimikkoui/launcher3/a$a;->cks:Lcom/mimikko/mimikkoui/launcher3/a;

    invoke-static {v4}, Lcom/mimikko/mimikkoui/launcher3/a;->j(Lcom/mimikko/mimikkoui/launcher3/a;)Landroid/content/pm/PackageManager;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/content/pm/ActivityInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2, v1, p1}, Lcom/mimikko/mimikkoui/launcher3/a;->a(Lcom/mimikko/mimikkoui/launcher3/a;Ljava/lang/String;Landroid/content/Intent;I)J

    move-result-wide v1
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    return-wide v1

    :catch_1
    const-string p1, "MimikkoLayoutParser"

    .line 126
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Favorite not found: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method protected b(Landroid/content/res/XmlResourceParser;)J
    .locals 2

    const-string p1, "MimikkoLayoutParser"

    const-string v0, "Skipping invalid <folderapp> with no component"

    .line 135
    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v0, -0x1

    return-wide v0
.end method
