.class public Lcom/android/launcher3/shortcuts/d;
.super Lcom/android/launcher3/shortcuts/e;
.source "ShortcutInfoBackport.java"


# annotations
.annotation build Landroid/annotation/TargetApi;
    value = 0x18
.end annotation


# static fields
.field private static final ajk:Ljava/lang/String; = "com.android.launcher3.DEEP_SHORTCUT"


# instance fields
.field private ajl:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private ajm:Ljava/lang/String;

.field private ajn:Ljava/lang/String;

.field private mActivity:Landroid/content/ComponentName;

.field private mContext:Landroid/content/Context;

.field private mPackageName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/content/res/Resources;Ljava/lang/String;Landroid/content/ComponentName;Landroid/content/res/XmlResourceParser;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 38
    invoke-direct {p0, v0}, Lcom/android/launcher3/shortcuts/e;-><init>(Landroid/content/pm/ShortcutInfo;)V

    .line 33
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/shortcuts/d;->ajl:Ljava/util/HashMap;

    const-string v0, ""

    .line 34
    iput-object v0, p0, Lcom/android/launcher3/shortcuts/d;->ajm:Ljava/lang/String;

    .line 39
    iput-object p1, p0, Lcom/android/launcher3/shortcuts/d;->mContext:Landroid/content/Context;

    .line 40
    iput-object p3, p0, Lcom/android/launcher3/shortcuts/d;->mPackageName:Ljava/lang/String;

    .line 41
    iput-object p4, p0, Lcom/android/launcher3/shortcuts/d;->mActivity:Landroid/content/ComponentName;

    const/4 p1, 0x0

    const/4 p3, 0x0

    .line 42
    :goto_0
    invoke-interface {p5}, Landroid/content/res/XmlResourceParser;->getAttributeCount()I

    move-result p4

    if-ge p3, p4, :cond_0

    .line 43
    iget-object p4, p0, Lcom/android/launcher3/shortcuts/d;->ajl:Ljava/util/HashMap;

    invoke-interface {p5, p3}, Landroid/content/res/XmlResourceParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p5, p3}, Landroid/content/res/XmlResourceParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p4, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    .line 44
    :cond_0
    invoke-interface {p5}, Landroid/content/res/XmlResourceParser;->nextToken()I

    .line 45
    :goto_1
    invoke-interface {p5}, Landroid/content/res/XmlResourceParser;->getAttributeCount()I

    move-result p3

    if-ge p1, p3, :cond_1

    .line 46
    iget-object p3, p0, Lcom/android/launcher3/shortcuts/d;->ajl:Ljava/util/HashMap;

    invoke-interface {p5, p1}, Landroid/content/res/XmlResourceParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object p4

    invoke-interface {p5, p1}, Landroid/content/res/XmlResourceParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, p4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    .line 48
    :cond_1
    iget-object p1, p0, Lcom/android/launcher3/shortcuts/d;->ajl:Ljava/util/HashMap;

    const-string p3, "shortcutShortLabel"

    invoke-virtual {p1, p3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    const/4 p3, 0x1

    if-eqz p1, :cond_2

    .line 49
    iget-object p1, p0, Lcom/android/launcher3/shortcuts/d;->ajl:Ljava/util/HashMap;

    const-string p4, "shortcutShortLabel"

    invoke-virtual {p1, p4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1, p3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/shortcuts/d;->ajm:Ljava/lang/String;

    .line 51
    :cond_2
    iget-object p1, p0, Lcom/android/launcher3/shortcuts/d;->ajl:Ljava/util/HashMap;

    const-string p4, "shortcutLongLabel"

    invoke-virtual {p1, p4}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 52
    iget-object p1, p0, Lcom/android/launcher3/shortcuts/d;->ajl:Ljava/util/HashMap;

    const-string p4, "shortcutLongLabel"

    invoke-virtual {p1, p4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1, p3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/shortcuts/d;->ajn:Ljava/lang/String;

    goto :goto_2

    .line 54
    :cond_3
    iget-object p1, p0, Lcom/android/launcher3/shortcuts/d;->ajm:Ljava/lang/String;

    iput-object p1, p0, Lcom/android/launcher3/shortcuts/d;->ajn:Ljava/lang/String;

    :goto_2
    return-void
.end method

.method private getData()Landroid/net/Uri;
    .locals 2

    .line 86
    iget-object v0, p0, Lcom/android/launcher3/shortcuts/d;->ajl:Ljava/util/HashMap;

    const-string v1, "data"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 87
    iget-object v0, p0, Lcom/android/launcher3/shortcuts/d;->ajl:Ljava/util/HashMap;

    const-string v1, "data"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method public getActivity()Landroid/content/ComponentName;
    .locals 1

    .line 115
    iget-object v0, p0, Lcom/android/launcher3/shortcuts/d;->mActivity:Landroid/content/ComponentName;

    return-object v0
.end method

.method public getDisabledMessage()Ljava/lang/CharSequence;
    .locals 1

    const-string v0, "Disabled"

    return-object v0
.end method

.method public getIcon(I)Landroid/graphics/drawable/Drawable;
    .locals 3

    .line 59
    :try_start_0
    iget-object v0, p0, Lcom/android/launcher3/shortcuts/d;->ajl:Ljava/util/HashMap;

    const-string v1, "icon"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 60
    iget-object v0, p0, Lcom/android/launcher3/shortcuts/d;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/launcher3/shortcuts/d;->mPackageName:Ljava/lang/String;

    .line 61
    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Lcom/android/launcher3/shortcuts/d;->ajl:Ljava/util/HashMap;

    const-string v2, "icon"

    .line 63
    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget-object v2, p0, Lcom/android/launcher3/shortcuts/d;->mContext:Landroid/content/Context;

    .line 65
    invoke-virtual {v2}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    .line 62
    invoke-virtual {v0, v1, p1, v2}, Landroid/content/res/Resources;->getDrawableForDensity(IILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p1
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 69
    invoke-virtual {p1}, Landroid/content/res/Resources$NotFoundException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception p1

    .line 67
    invoke-virtual {p1}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    :cond_0
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getId()Ljava/lang/String;
    .locals 2

    .line 100
    iget-object v0, p0, Lcom/android/launcher3/shortcuts/d;->ajl:Ljava/util/HashMap;

    const-string v1, "shortcutId"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getLongLabel()Ljava/lang/CharSequence;
    .locals 1

    .line 110
    iget-object v0, p0, Lcom/android/launcher3/shortcuts/d;->ajn:Ljava/lang/String;

    return-object v0
.end method

.method public getPackage()Ljava/lang/String;
    .locals 2

    .line 93
    iget-object v0, p0, Lcom/android/launcher3/shortcuts/d;->ajl:Ljava/util/HashMap;

    const-string v1, "targetPackage"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 94
    iget-object v0, p0, Lcom/android/launcher3/shortcuts/d;->ajl:Ljava/util/HashMap;

    const-string v1, "targetPackage"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0

    .line 95
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/shortcuts/d;->mPackageName:Ljava/lang/String;

    return-object v0
.end method

.method public getRank()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public getShortLabel()Ljava/lang/CharSequence;
    .locals 1

    .line 105
    iget-object v0, p0, Lcom/android/launcher3/shortcuts/d;->ajm:Ljava/lang/String;

    return-object v0
.end method

.method public getUserHandle()Landroid/os/UserHandle;
    .locals 1

    .line 126
    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    return-object v0
.end method

.method public isDeclaredInManifest()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public isDynamic()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isEnabled()Z
    .locals 2

    .line 141
    iget-object v0, p0, Lcom/android/launcher3/shortcuts/d;->ajl:Ljava/util/HashMap;

    const-string v1, "enabled"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 142
    iget-object v0, p0, Lcom/android/launcher3/shortcuts/d;->ajl:Ljava/util/HashMap;

    const-string v1, "enabled"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "true"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public isPinned()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public sq()Landroid/content/Intent;
    .locals 3

    .line 76
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/android/launcher3/shortcuts/d;->ajl:Ljava/util/HashMap;

    const-string v2, "action"

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/android/launcher3/shortcuts/d;->ajl:Ljava/util/HashMap;

    const-string v2, "action"

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string v1, "android.intent.action.MAIN"

    :goto_0
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "com.android.launcher3.DEEP_SHORTCUT"

    .line 77
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 78
    invoke-virtual {p0}, Lcom/android/launcher3/shortcuts/d;->sr()Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v0

    .line 79
    invoke-virtual {p0}, Lcom/android/launcher3/shortcuts/d;->getPackage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const v1, 0x1000c000

    .line 80
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "shortcut_id"

    .line 81
    invoke-virtual {p0}, Lcom/android/launcher3/shortcuts/d;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 82
    invoke-direct {p0}, Lcom/android/launcher3/shortcuts/d;->getData()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method

.method public sr()Landroid/content/ComponentName;
    .locals 4

    .line 119
    iget-object v0, p0, Lcom/android/launcher3/shortcuts/d;->ajl:Ljava/util/HashMap;

    const-string v1, "targetClass"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 120
    new-instance v0, Landroid/content/ComponentName;

    invoke-virtual {p0}, Lcom/android/launcher3/shortcuts/d;->getPackage()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/android/launcher3/shortcuts/d;->ajl:Ljava/util/HashMap;

    const-string v3, "targetClass"

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    .line 121
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/shortcuts/d;->getActivity()Landroid/content/ComponentName;

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    const-string v0, ""

    return-object v0
.end method
