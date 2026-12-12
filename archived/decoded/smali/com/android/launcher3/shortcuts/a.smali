.class public Lcom/android/launcher3/shortcuts/a;
.super Ljava/lang/Object;
.source "DeepShortcutManager.java"


# static fields
.field private static final Ss:Ljava/lang/Object;

.field private static final TAG:Ljava/lang/String; = "DeepShortcutManager"

.field private static final aiY:I = 0xb

.field private static aiZ:Lcom/android/launcher3/shortcuts/a;


# instance fields
.field private aja:Z

.field private mContext:Landroid/content/Context;

.field private final xo:Lcom/android/launcher3/compat/i;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 55
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/launcher3/shortcuts/a;->Ss:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    invoke-static {p1}, Lcom/android/launcher3/compat/i;->an(Landroid/content/Context;)Lcom/android/launcher3/compat/i;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/shortcuts/a;->xo:Lcom/android/launcher3/compat/i;

    .line 74
    iput-object p1, p0, Lcom/android/launcher3/shortcuts/a;->mContext:Landroid/content/Context;

    return-void
.end method

.method private a(ILjava/lang/String;Landroid/content/ComponentName;Ljava/util/List;Landroid/os/UserHandle;)Ljava/util/List;
    .locals 2
    .annotation build Landroid/annotation/TargetApi;
        value = 0x19
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Landroid/content/ComponentName;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Landroid/os/UserHandle;",
            ")",
            "Ljava/util/List<",
            "Lcom/android/launcher3/shortcuts/e;",
            ">;"
        }
    .end annotation

    .line 228
    sget-boolean v0, Lcom/android/launcher3/bf;->Jr:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 229
    new-instance v0, Landroid/content/pm/LauncherApps$ShortcutQuery;

    invoke-direct {v0}, Landroid/content/pm/LauncherApps$ShortcutQuery;-><init>()V

    .line 230
    invoke-virtual {v0, p1}, Landroid/content/pm/LauncherApps$ShortcutQuery;->setQueryFlags(I)Landroid/content/pm/LauncherApps$ShortcutQuery;

    if-eqz p2, :cond_0

    .line 232
    invoke-virtual {v0, p2}, Landroid/content/pm/LauncherApps$ShortcutQuery;->setPackage(Ljava/lang/String;)Landroid/content/pm/LauncherApps$ShortcutQuery;

    .line 233
    invoke-virtual {v0, p3}, Landroid/content/pm/LauncherApps$ShortcutQuery;->setActivity(Landroid/content/ComponentName;)Landroid/content/pm/LauncherApps$ShortcutQuery;

    .line 234
    invoke-virtual {v0, p4}, Landroid/content/pm/LauncherApps$ShortcutQuery;->setShortcutIds(Ljava/util/List;)Landroid/content/pm/LauncherApps$ShortcutQuery;

    .line 238
    :cond_0
    :try_start_0
    iget-object p1, p0, Lcom/android/launcher3/shortcuts/a;->xo:Lcom/android/launcher3/compat/i;

    invoke-virtual {p1, v0, p5}, Lcom/android/launcher3/compat/i;->getShortcuts(Landroid/content/pm/LauncherApps$ShortcutQuery;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_1

    const/4 p2, 0x1

    .line 239
    :try_start_1
    iput-boolean p2, p0, Lcom/android/launcher3/shortcuts/a;->aja:Z
    :try_end_1
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception p2

    goto :goto_0

    :catch_1
    move-exception p2

    move-object p1, v1

    :goto_0
    const-string p3, "DeepShortcutManager"

    const-string p4, "Failed to query for shortcuts"

    .line 241
    invoke-static {p3, p4, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p2, 0x0

    .line 242
    iput-boolean p2, p0, Lcom/android/launcher3/shortcuts/a;->aja:Z

    :goto_1
    if-nez p1, :cond_1

    .line 245
    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p1

    .line 247
    :cond_1
    new-instance p2, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p3

    invoke-direct {p2, p3}, Ljava/util/ArrayList;-><init>(I)V

    .line 248
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/content/pm/ShortcutInfo;

    .line 249
    new-instance p4, Lcom/android/launcher3/shortcuts/e;

    invoke-direct {p4, p3}, Lcom/android/launcher3/shortcuts/e;-><init>(Landroid/content/pm/ShortcutInfo;)V

    invoke-interface {p2, p4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_2
    return-object p2

    .line 253
    :cond_3
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    if-nez p2, :cond_4

    .line 256
    :try_start_2
    iget-object p2, p0, Lcom/android/launcher3/shortcuts/a;->xo:Lcom/android/launcher3/compat/i;

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object p3

    invoke-virtual {p2, v1, p3}, Lcom/android/launcher3/compat/i;->getActivityList(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object p2

    .line 257
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_3
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_5

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/android/launcher3/compat/f;

    .line 258
    invoke-virtual {p3}, Lcom/android/launcher3/compat/f;->getComponentName()Landroid/content/ComponentName;

    move-result-object p4

    invoke-virtual {p4}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3}, Lcom/android/launcher3/compat/f;->getComponentName()Landroid/content/ComponentName;

    move-result-object p3

    invoke-direct {p0, p4, p3, p1}, Lcom/android/launcher3/shortcuts/a;->a(Ljava/lang/String;Landroid/content/ComponentName;Ljava/util/List;)V

    goto :goto_3

    :catch_2
    move-exception p2

    goto :goto_4

    .line 260
    :cond_4
    invoke-direct {p0, p2, p3, p1}, Lcom/android/launcher3/shortcuts/a;->a(Ljava/lang/String;Landroid/content/ComponentName;Ljava/util/List;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_5

    .line 262
    :goto_4
    invoke-virtual {p2}, Ljava/lang/Exception;->printStackTrace()V

    :cond_5
    :goto_5
    return-object p1
.end method

.method private a(Ljava/lang/String;Landroid/content/ComponentName;Ljava/util/List;)V
    .locals 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/content/ComponentName;",
            "Ljava/util/List<",
            "Lcom/android/launcher3/shortcuts/e;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object v0, p0

    .line 269
    iget-object v1, v0, Lcom/android/launcher3/shortcuts/a;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    move-object/from16 v8, p1

    invoke-virtual {v1, v8}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v1

    .line 270
    invoke-virtual {v1}, Landroid/content/res/Resources;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    const-string v3, "AndroidManifest.xml"

    .line 271
    invoke-virtual {v2, v3}, Landroid/content/res/AssetManager;->openXmlResourceParser(Ljava/lang/String;)Landroid/content/res/XmlResourceParser;

    move-result-object v2

    const-string v3, ""

    .line 275
    invoke-virtual/range {p2 .. p2}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v4

    .line 276
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    const/4 v5, 0x0

    move-object v6, v3

    move-object v3, v5

    .line 277
    :cond_0
    :goto_0
    invoke-interface {v2}, Landroid/content/res/XmlResourceParser;->nextToken()I

    move-result v7

    const/4 v10, 0x2

    const/4 v11, 0x1

    if-eq v7, v11, :cond_a

    if-ne v7, v10, :cond_0

    .line 279
    invoke-interface {v2}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v7

    const-string v10, "activity"

    invoke-virtual {v7, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const/4 v10, 0x0

    if-nez v7, :cond_5

    invoke-interface {v2}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v7

    const-string v12, "activity-alias"

    invoke-virtual {v7, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    goto :goto_3

    .line 290
    :cond_1
    invoke-interface {v2}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v7

    const-string v12, "meta-data"

    invoke-virtual {v7, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    move-object v12, v5

    const/4 v7, 0x0

    .line 293
    :goto_1
    invoke-interface {v2}, Landroid/content/res/XmlResourceParser;->getAttributeCount()I

    move-result v13

    if-ge v10, v13, :cond_4

    .line 294
    invoke-interface {v2, v10}, Landroid/content/res/XmlResourceParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v13

    const-string v14, "name"

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_2

    invoke-interface {v2, v10}, Landroid/content/res/XmlResourceParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v13

    const-string v14, "android.app.shortcuts"

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_2

    const/4 v7, 0x1

    goto :goto_2

    .line 296
    :cond_2
    invoke-interface {v2, v10}, Landroid/content/res/XmlResourceParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v13

    const-string v14, "resource"

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_3

    .line 297
    invoke-interface {v2, v10}, Landroid/content/res/XmlResourceParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v12

    :cond_3
    :goto_2
    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    :cond_4
    if-eqz v7, :cond_0

    if-eqz v12, :cond_0

    move-object v3, v12

    goto :goto_0

    :cond_5
    :goto_3
    move-object v7, v6

    const/4 v6, 0x0

    .line 281
    :goto_4
    invoke-interface {v2}, Landroid/content/res/XmlResourceParser;->getAttributeCount()I

    move-result v11

    if-ge v10, v11, :cond_8

    .line 282
    invoke-interface {v2, v10}, Landroid/content/res/XmlResourceParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v11

    const-string v12, "name"

    .line 283
    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_6

    .line 284
    invoke-interface {v2, v10}, Landroid/content/res/XmlResourceParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v7

    goto :goto_5

    :cond_6
    const-string v12, "exported"

    .line 285
    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_7

    .line 286
    invoke-interface {v2, v10}, Landroid/content/res/XmlResourceParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    const-string v11, "true"

    invoke-virtual {v6, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    :cond_7
    :goto_5
    add-int/lit8 v10, v10, 0x1

    goto :goto_4

    :cond_8
    if-eqz v6, :cond_9

    .line 289
    invoke-interface {v9, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_9
    move-object v6, v7

    goto/16 :goto_0

    :cond_a
    if-eqz v3, :cond_d

    .line 305
    invoke-virtual {v3, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object v12

    .line 306
    :goto_6
    invoke-interface {v12}, Landroid/content/res/XmlResourceParser;->nextToken()I

    move-result v2

    if-eq v2, v11, :cond_d

    if-ne v2, v10, :cond_c

    .line 307
    invoke-interface {v12}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "shortcut"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    .line 308
    new-instance v13, Lcom/android/launcher3/shortcuts/d;

    iget-object v3, v0, Lcom/android/launcher3/shortcuts/a;->mContext:Landroid/content/Context;

    move-object v2, v13

    move-object v4, v1

    move-object/from16 v5, p1

    move-object/from16 v6, p2

    move-object v7, v12

    invoke-direct/range {v2 .. v7}, Lcom/android/launcher3/shortcuts/d;-><init>(Landroid/content/Context;Landroid/content/res/Resources;Ljava/lang/String;Landroid/content/ComponentName;Landroid/content/res/XmlResourceParser;)V

    .line 309
    invoke-virtual {v13}, Lcom/android/launcher3/shortcuts/d;->sr()Landroid/content/ComponentName;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v2

    .line 310
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_7
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 311
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_b

    move-object/from16 v4, p3

    .line 312
    invoke-interface {v4, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_b
    move-object/from16 v4, p3

    goto :goto_7

    :cond_c
    move-object/from16 v4, p3

    goto :goto_6

    :cond_d
    return-void
.end method

.method public static aM(Landroid/content/Context;)Lcom/android/launcher3/shortcuts/a;
    .locals 2

    .line 58
    sget-object v0, Lcom/android/launcher3/shortcuts/a;->Ss:Ljava/lang/Object;

    monitor-enter v0

    .line 59
    :try_start_0
    sget-object v1, Lcom/android/launcher3/shortcuts/a;->aiZ:Lcom/android/launcher3/shortcuts/a;

    if-nez v1, :cond_0

    .line 60
    new-instance v1, Lcom/android/launcher3/shortcuts/a;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/android/launcher3/shortcuts/a;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/android/launcher3/shortcuts/a;->aiZ:Lcom/android/launcher3/shortcuts/a;

    .line 62
    :cond_0
    sget-object p0, Lcom/android/launcher3/shortcuts/a;->aiZ:Lcom/android/launcher3/shortcuts/a;

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    .line 63
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static s(Lcom/android/launcher3/aa;)Z
    .locals 4

    .line 78
    instance-of v0, p0, Lcom/android/launcher3/bb;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    move-object v0, p0

    check-cast v0, Lcom/android/launcher3/bb;

    .line 79
    invoke-virtual {v0}, Lcom/android/launcher3/bb;->ms()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 80
    :goto_0
    iget v3, p0, Lcom/android/launcher3/aa;->ze:I

    if-nez v3, :cond_1

    .line 81
    invoke-virtual {p0}, Lcom/android/launcher3/aa;->gK()Z

    move-result p0

    if-nez p0, :cond_1

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    return v1
.end method

.method private v(Ljava/util/List;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/launcher3/shortcuts/e;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 212
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 213
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/shortcuts/e;

    .line 214
    invoke-virtual {v1}, Lcom/android/launcher3/shortcuts/e;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method


# virtual methods
.method public a(Lcom/android/launcher3/shortcuts/e;I)Landroid/graphics/drawable/Drawable;
    .locals 1
    .annotation build Landroid/annotation/TargetApi;
        value = 0x19
    .end annotation

    .line 176
    sget-boolean v0, Lcom/android/launcher3/bf;->Jr:Z

    if-eqz v0, :cond_0

    .line 178
    :try_start_0
    iget-object v0, p0, Lcom/android/launcher3/shortcuts/a;->xo:Lcom/android/launcher3/compat/i;

    .line 179
    invoke-virtual {p1}, Lcom/android/launcher3/shortcuts/e;->getShortcutInfo()Landroid/content/pm/ShortcutInfo;

    move-result-object p1

    .line 178
    invoke-virtual {v0, p1, p2}, Lcom/android/launcher3/compat/i;->getShortcutIconDrawable(Landroid/content/pm/ShortcutInfo;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    const/4 p2, 0x1

    .line 180
    iput-boolean p2, p0, Lcom/android/launcher3/shortcuts/a;->aja:Z
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    const-string p2, "DeepShortcutManager"

    const-string v0, "Failed to get shortcut icon"

    .line 183
    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p1, 0x0

    .line 184
    iput-boolean p1, p0, Lcom/android/launcher3/shortcuts/a;->aja:Z

    const/4 p1, 0x0

    return-object p1

    .line 187
    :cond_0
    check-cast p1, Lcom/android/launcher3/shortcuts/d;

    invoke-virtual {p1, p2}, Lcom/android/launcher3/shortcuts/d;->getIcon(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1
.end method

.method public a(Landroid/content/ComponentName;Ljava/util/List;Landroid/os/UserHandle;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/ComponentName;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Landroid/os/UserHandle;",
            ")",
            "Ljava/util/List<",
            "Lcom/android/launcher3/shortcuts/e;",
            ">;"
        }
    .end annotation

    .line 110
    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const/16 v1, 0x9

    move-object v0, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    .line 109
    invoke-direct/range {v0 .. v5}, Lcom/android/launcher3/shortcuts/a;->a(ILjava/lang/String;Landroid/content/ComponentName;Ljava/util/List;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Landroid/os/UserHandle;",
            ")",
            "Ljava/util/List<",
            "Lcom/android/launcher3/shortcuts/e;",
            ">;"
        }
    .end annotation

    .line 202
    new-instance v4, Ljava/util/ArrayList;

    const/4 v0, 0x2

    invoke-direct {v4, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 203
    invoke-virtual {v4, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x2

    const/4 v3, 0x0

    move-object v0, p0

    move-object v2, p1

    move-object v5, p3

    .line 204
    invoke-direct/range {v0 .. v5}, Lcom/android/launcher3/shortcuts/a;->a(ILjava/lang/String;Landroid/content/ComponentName;Ljava/util/List;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public a(Lcom/android/launcher3/shortcuts/f;)V
    .locals 3
    .annotation build Landroid/annotation/TargetApi;
        value = 0x19
    .end annotation

    .line 119
    sget-boolean v0, Lcom/android/launcher3/bf;->Jr:Z

    if-eqz v0, :cond_0

    .line 120
    iget-object v0, p1, Lcom/android/launcher3/shortcuts/f;->componentName:Landroid/content/ComponentName;

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 121
    invoke-virtual {p1}, Lcom/android/launcher3/shortcuts/f;->getId()Ljava/lang/String;

    move-result-object v1

    .line 122
    iget-object p1, p1, Lcom/android/launcher3/shortcuts/f;->yl:Landroid/os/UserHandle;

    .line 123
    invoke-virtual {p0, v0, p1}, Lcom/android/launcher3/shortcuts/a;->h(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/launcher3/shortcuts/a;->v(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    .line 124
    invoke-interface {v2, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 126
    :try_start_0
    iget-object v1, p0, Lcom/android/launcher3/shortcuts/a;->xo:Lcom/android/launcher3/compat/i;

    invoke-virtual {v1, v0, v2, p1}, Lcom/android/launcher3/compat/i;->pinShortcuts(Ljava/lang/String;Ljava/util/List;Landroid/os/UserHandle;)V

    const/4 p1, 0x1

    .line 127
    iput-boolean p1, p0, Lcom/android/launcher3/shortcuts/a;->aja:Z
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v0, "DeepShortcutManager"

    const-string v1, "Failed to unpin shortcut"

    .line 129
    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p1, 0x0

    .line 130
    iput-boolean p1, p0, Lcom/android/launcher3/shortcuts/a;->aja:Z

    :cond_0
    :goto_0
    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Landroid/content/Intent;Landroid/os/Bundle;Landroid/os/UserHandle;)V
    .locals 7
    .annotation build Landroid/annotation/TargetApi;
        value = 0x19
    .end annotation

    .line 160
    sget-boolean v0, Lcom/android/launcher3/bf;->Jr:Z

    if-eqz v0, :cond_0

    .line 162
    :try_start_0
    iget-object v1, p0, Lcom/android/launcher3/shortcuts/a;->xo:Lcom/android/launcher3/compat/i;

    invoke-virtual {p3}, Landroid/content/Intent;->getSourceBounds()Landroid/graphics/Rect;

    move-result-object v4

    move-object v2, p1

    move-object v3, p2

    move-object v5, p4

    move-object v6, p5

    invoke-virtual/range {v1 .. v6}, Lcom/android/launcher3/compat/i;->startShortcut(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Rect;Landroid/os/Bundle;Landroid/os/UserHandle;)V

    const/4 p1, 0x1

    .line 164
    iput-boolean p1, p0, Lcom/android/launcher3/shortcuts/a;->aja:Z
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string p2, "DeepShortcutManager"

    const-string p3, "Failed to start shortcut"

    .line 166
    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p1, 0x0

    .line 167
    iput-boolean p1, p0, Lcom/android/launcher3/shortcuts/a;->aja:Z

    goto :goto_0

    .line 170
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/shortcuts/a;->mContext:Landroid/content/Context;

    invoke-virtual {p1, p3, p4}, Landroid/content/Context;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V

    :goto_0
    return-void
.end method

.method public b(Ljava/lang/String;Ljava/util/List;Landroid/os/UserHandle;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Landroid/os/UserHandle;",
            ")",
            "Ljava/util/List<",
            "Lcom/android/launcher3/shortcuts/e;",
            ">;"
        }
    .end annotation

    const/16 v1, 0xb

    const/4 v3, 0x0

    move-object v0, p0

    move-object v2, p1

    move-object v4, p2

    move-object v5, p3

    .line 100
    invoke-direct/range {v0 .. v5}, Lcom/android/launcher3/shortcuts/a;->a(ILjava/lang/String;Landroid/content/ComponentName;Ljava/util/List;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public b(Lcom/android/launcher3/shortcuts/f;)V
    .locals 3
    .annotation build Landroid/annotation/TargetApi;
        value = 0x19
    .end annotation

    .line 141
    sget-boolean v0, Lcom/android/launcher3/bf;->Jr:Z

    if-eqz v0, :cond_0

    .line 142
    iget-object v0, p1, Lcom/android/launcher3/shortcuts/f;->componentName:Landroid/content/ComponentName;

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 143
    invoke-virtual {p1}, Lcom/android/launcher3/shortcuts/f;->getId()Ljava/lang/String;

    move-result-object v1

    .line 144
    iget-object p1, p1, Lcom/android/launcher3/shortcuts/f;->yl:Landroid/os/UserHandle;

    .line 145
    invoke-virtual {p0, v0, p1}, Lcom/android/launcher3/shortcuts/a;->h(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/launcher3/shortcuts/a;->v(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    .line 146
    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 148
    :try_start_0
    iget-object v1, p0, Lcom/android/launcher3/shortcuts/a;->xo:Lcom/android/launcher3/compat/i;

    invoke-virtual {v1, v0, v2, p1}, Lcom/android/launcher3/compat/i;->pinShortcuts(Ljava/lang/String;Ljava/util/List;Landroid/os/UserHandle;)V

    const/4 p1, 0x1

    .line 149
    iput-boolean p1, p0, Lcom/android/launcher3/shortcuts/a;->aja:Z
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v0, "DeepShortcutManager"

    const-string v1, "Failed to pin shortcut"

    .line 151
    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p1, 0x0

    .line 152
    iput-boolean p1, p0, Lcom/android/launcher3/shortcuts/a;->aja:Z

    :cond_0
    :goto_0
    return-void
.end method

.method public d(Landroid/os/UserHandle;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/UserHandle;",
            ")",
            "Ljava/util/List<",
            "Lcom/android/launcher3/shortcuts/e;",
            ">;"
        }
    .end annotation

    const/16 v1, 0xb

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move-object v5, p1

    .line 208
    invoke-direct/range {v0 .. v5}, Lcom/android/launcher3/shortcuts/a;->a(ILjava/lang/String;Landroid/content/ComponentName;Ljava/util/List;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public h(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/os/UserHandle;",
            ")",
            "Ljava/util/List<",
            "Lcom/android/launcher3/shortcuts/e;",
            ">;"
        }
    .end annotation

    const/4 v1, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move-object v2, p1

    move-object v5, p2

    .line 198
    invoke-direct/range {v0 .. v5}, Lcom/android/launcher3/shortcuts/a;->a(ILjava/lang/String;Landroid/content/ComponentName;Ljava/util/List;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public sn()Z
    .locals 1

    .line 85
    iget-boolean v0, p0, Lcom/android/launcher3/shortcuts/a;->aja:Z

    return v0
.end method

.method public so()Z
    .locals 3
    .annotation build Landroid/annotation/TargetApi;
        value = 0x19
    .end annotation

    .line 336
    sget-boolean v0, Lcom/android/launcher3/bf;->Jr:Z

    if-eqz v0, :cond_0

    .line 338
    :try_start_0
    iget-object v0, p0, Lcom/android/launcher3/shortcuts/a;->xo:Lcom/android/launcher3/compat/i;

    invoke-virtual {v0}, Lcom/android/launcher3/compat/i;->hasShortcutHostPermission()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    const-string v1, "DeepShortcutManager"

    const-string v2, "Failed to make shortcut manager call"

    .line 340
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public u(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/launcher3/shortcuts/e;",
            ">;)V"
        }
    .end annotation

    return-void
.end method
