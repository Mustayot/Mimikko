.class public Ldef/ayr;
.super Ljava/lang/Object;
.source "MimikkoShortcutManager.java"


# static fields
.field private static final TAG:Ljava/lang/String;

.field private static cqL:Ldef/ayr;


# instance fields
.field private cqM:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 33
    const-class v0, Ldef/ayr;

    invoke-virtual {v0}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldef/ayr;->TAG:Ljava/lang/String;

    .line 34
    new-instance v0, Ldef/ayr;

    invoke-direct {v0}, Ldef/ayr;-><init>()V

    sput-object v0, Ldef/ayr;->cqL:Ldef/ayr;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private a(Lcom/android/launcher3/aa;Lcom/android/launcher3/CellLayout;)V
    .locals 3

    if-eqz p2, :cond_1

    .line 183
    invoke-virtual {p2}, Lcom/android/launcher3/CellLayout;->hx()Z

    move-result v0

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    const/4 v0, 0x2

    .line 186
    new-array v0, v0, [I

    .line 187
    iget v1, p1, Lcom/android/launcher3/aa;->spanX:I

    iget v2, p1, Lcom/android/launcher3/aa;->spanY:I

    invoke-virtual {p2, v0, v1, v2}, Lcom/android/launcher3/CellLayout;->a([III)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 189
    invoke-direct {p0, p1, p2, v0}, Ldef/ayr;->a(Lcom/android/launcher3/aa;Lcom/android/launcher3/CellLayout;[I)V

    goto :goto_0

    .line 191
    :cond_0
    sget-object p1, Ldef/ayr;->TAG:Ljava/lang/String;

    const-string p2, "there is no free space to add."

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void

    .line 184
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "current page is null or is not workspace or appInfo is null."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private a(Lcom/android/launcher3/aa;Lcom/android/launcher3/CellLayout;[I)V
    .locals 17

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    .line 205
    iget-object v4, v1, Ldef/ayr;->cqM:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;

    invoke-interface {v4, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;->c(Lcom/android/launcher3/CellLayout;)J

    move-result-wide v13

    .line 207
    iget v4, v0, Lcom/android/launcher3/aa;->ze:I

    const/4 v5, 0x6

    if-eq v4, v5, :cond_0

    packed-switch v4, :pswitch_data_0

    .line 222
    new-instance v2, Ljava/lang/IllegalStateException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unknown item type: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, v0, Lcom/android/launcher3/aa;->ze:I

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 218
    :pswitch_0
    sget v4, Lcom/android/launcher3/ba$m;->folder_icon:I

    iget-object v5, v1, Ldef/ayr;->cqM:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;

    invoke-interface {v5}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;->getLauncher()Lcom/android/launcher3/Launcher;

    move-result-object v5

    move-object v6, v0

    check-cast v6, Lcom/android/launcher3/q;

    invoke-static {v4, v5, v2, v6}, Lcom/android/launcher3/folder/FolderIcon;->a(ILcom/android/launcher3/Launcher;Landroid/view/ViewGroup;Lcom/android/launcher3/q;)Lcom/android/launcher3/folder/FolderIcon;

    move-result-object v4

    goto :goto_0

    .line 211
    :cond_0
    :pswitch_1
    iget-wide v4, v0, Lcom/android/launcher3/aa;->tH:J

    const-wide/16 v6, -0x1

    cmp-long v8, v4, v6

    if-nez v8, :cond_1

    instance-of v4, v0, Lcom/android/launcher3/e;

    if-eqz v4, :cond_1

    .line 213
    check-cast v0, Lcom/android/launcher3/e;

    invoke-virtual {v0}, Lcom/android/launcher3/e;->gI()Lcom/android/launcher3/bb;

    move-result-object v0

    .line 215
    :cond_1
    iget-object v4, v1, Ldef/ayr;->cqM:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;

    invoke-interface {v4}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;->getLauncher()Lcom/android/launcher3/Launcher;

    move-result-object v4

    move-object v5, v0

    check-cast v5, Lcom/android/launcher3/bb;

    invoke-virtual {v4, v2, v5}, Lcom/android/launcher3/Launcher;->a(Landroid/view/ViewGroup;Lcom/android/launcher3/bb;)Landroid/view/View;

    move-result-object v4

    .line 232
    :goto_0
    iget-object v5, v1, Ldef/ayr;->cqM:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;

    invoke-interface {v5}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;->getLauncher()Lcom/android/launcher3/Launcher;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/launcher3/Launcher;->jz()Lcom/android/launcher3/model/j;

    move-result-object v5

    const-wide/16 v7, -0x64

    const/4 v15, 0x0

    aget v11, p3, v15

    const/16 v16, 0x1

    aget v12, p3, v16

    move-object v6, v0

    move-wide v9, v13

    invoke-virtual/range {v5 .. v12}, Lcom/android/launcher3/model/j;->b(Lcom/android/launcher3/aa;JJII)V

    const/4 v5, 0x2

    .line 235
    iget v6, v0, Lcom/android/launcher3/aa;->ze:I

    if-ne v5, v6, :cond_2

    .line 236
    move-object v5, v0

    check-cast v5, Lcom/android/launcher3/q;

    invoke-direct {v1, v5, v13, v14}, Ldef/ayr;->a(Lcom/android/launcher3/q;J)V

    .line 240
    :cond_2
    :try_start_0
    iget-object v5, v1, Ldef/ayr;->cqM:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;

    const-wide/16 v7, -0x64

    aget v11, p3, v15

    aget v12, p3, v16

    iget v3, v0, Lcom/android/launcher3/aa;->spanX:I

    iget v0, v0, Lcom/android/launcher3/aa;->spanY:I

    move-object v6, v4

    move-wide v9, v13

    move v13, v3

    move v14, v0

    invoke-interface/range {v5 .. v14}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;->a(Landroid/view/View;JJIIII)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 243
    invoke-virtual {v0}, Ljava/lang/RuntimeException;->printStackTrace()V

    .line 244
    iget-object v0, v1, Ldef/ayr;->cqM:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;->getLauncher()Lcom/android/launcher3/Launcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->getApplication()Landroid/app/Application;

    move-result-object v0

    iget-object v3, v1, Ldef/ayr;->cqM:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;

    .line 245
    invoke-interface {v3}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;->getLauncher()Lcom/android/launcher3/Launcher;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/launcher3/Launcher;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v5, Lcom/android/launcher3/ba$q;->batch_create_shortcut_empty_screen_id:I

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 244
    invoke-static {v0, v3}, Ldef/bht;->ad(Landroid/content/Context;Ljava/lang/String;)V

    .line 247
    :goto_1
    invoke-virtual/range {p2 .. p2}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v0

    invoke-virtual {v0, v4}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->A(Landroid/view/View;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private a(Lcom/android/launcher3/q;J)V
    .locals 10

    if-eqz p1, :cond_2

    .line 257
    iget-object v0, p1, Lcom/android/launcher3/q;->wW:Ljava/util/ArrayList;

    if-eqz v0, :cond_2

    iget-object v0, p1, Lcom/android/launcher3/q;->wW:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-eqz v0, :cond_2

    iget-wide v0, p1, Lcom/android/launcher3/q;->id:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    .line 262
    iget-object v1, p1, Lcom/android/launcher3/q;->wW:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v8, 0x0

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/android/launcher3/bb;

    .line 263
    iget-object v0, p0, Ldef/ayr;->cqM:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;->getLauncher()Lcom/android/launcher3/Launcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jz()Lcom/android/launcher3/model/j;

    move-result-object v2

    iget-wide v4, p1, Lcom/android/launcher3/q;->id:J

    add-int/lit8 v0, v8, 0x1

    const/4 v9, 0x0

    move-wide v6, p2

    invoke-virtual/range {v2 .. v9}, Lcom/android/launcher3/model/j;->b(Lcom/android/launcher3/aa;JJII)V

    move v8, v0

    goto :goto_0

    :cond_1
    return-void

    .line 258
    :cond_2
    :goto_1
    sget-object p1, Ldef/ayr;->TAG:Ljava/lang/String;

    const-string p2, "folderInfo == null || folderInfo.contents == null || folderInfo.contents.size() == 0 || folderInfo.id == FolderInfo.NO_ID"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static alr()Ldef/ayr;
    .locals 1

    .line 41
    sget-object v0, Ldef/ayr;->cqL:Ldef/ayr;

    return-object v0
.end method

.method private d(Lcom/android/launcher3/e;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 299
    invoke-direct {p0, p1}, Ldef/ayr;->e(Lcom/android/launcher3/e;)Lcom/android/launcher3/util/n;

    move-result-object p1

    const/4 v0, 0x0

    .line 301
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/android/launcher3/util/k;->a(Lcom/android/launcher3/util/n;Ljava/lang/Boolean;)Lcom/android/launcher3/util/k;

    move-result-object p1

    invoke-direct {p0, p1}, Ldef/ayr;->d(Lcom/android/launcher3/util/k;)V

    return-void

    .line 296
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "appInfo is null."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private d(Lcom/android/launcher3/util/k;)V
    .locals 1

    .line 328
    iget-object v0, p0, Ldef/ayr;->cqM:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;->getLauncher()Lcom/android/launcher3/Launcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jz()Lcom/android/launcher3/model/j;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/launcher3/model/j;->e(Lcom/android/launcher3/util/k;)V

    .line 331
    new-instance v0, Ldef/-$$Lambda$ayr$RMGFoHlc1iQB_MW3kVoBe0DR2oE;

    invoke-direct {v0, p0, p1}, Ldef/-$$Lambda$ayr$RMGFoHlc1iQB_MW3kVoBe0DR2oE;-><init>(Ldef/ayr;Lcom/android/launcher3/util/k;)V

    invoke-static {v0}, Ldef/bhp;->F(Ljava/lang/Runnable;)V

    return-void
.end method

.method private e(Lcom/android/launcher3/e;)Lcom/android/launcher3/util/n;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/launcher3/e;",
            ")",
            "Lcom/android/launcher3/util/n<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    if-eqz p1, :cond_2

    .line 313
    new-instance v0, Lcom/android/launcher3/util/n;

    invoke-direct {v0}, Lcom/android/launcher3/util/n;-><init>()V

    .line 314
    sget-object v1, Lcom/android/launcher3/LauncherModel;->CO:Lcom/android/launcher3/model/c;

    iget-object v1, v1, Lcom/android/launcher3/model/c;->acS:Lcom/android/launcher3/util/n;

    invoke-virtual {v1}, Lcom/android/launcher3/util/n;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/aa;

    .line 315
    instance-of v3, v2, Lcom/android/launcher3/bb;

    if-eqz v3, :cond_0

    invoke-virtual {v2}, Lcom/android/launcher3/aa;->iQ()Landroid/content/ComponentName;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/android/launcher3/e;->getComponentName()Landroid/content/ComponentName;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 316
    iget-wide v2, v2, Lcom/android/launcher3/aa;->id:J

    const/4 v4, 0x1

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v0, v2, v3, v4}, Lcom/android/launcher3/util/n;->put(JLjava/lang/Object;)V

    goto :goto_0

    :cond_1
    return-object v0

    .line 311
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "appInfo is null."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private synthetic h(Lcom/android/launcher3/util/k;)V
    .locals 1

    .line 332
    iget-object v0, p0, Ldef/ayr;->cqM:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;->getLauncher()Lcom/android/launcher3/Launcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jy()Lcom/android/launcher3/LauncherModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/LauncherModel;->le()Lcom/android/launcher3/LauncherModel$b;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 334
    invoke-interface {v0, p1}, Lcom/android/launcher3/LauncherModel$b;->a(Lcom/android/launcher3/util/k;)V

    :cond_0
    return-void
.end method

.method private j(Ljava/util/List;Ljava/lang/String;)Lcom/android/launcher3/q;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/launcher3/e;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/android/launcher3/q;"
        }
    .end annotation

    .line 277
    new-instance v0, Lcom/android/launcher3/q;

    invoke-direct {v0}, Lcom/android/launcher3/q;-><init>()V

    .line 278
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string p2, ""

    :cond_0
    invoke-virtual {v0, p2}, Lcom/android/launcher3/q;->setTitle(Ljava/lang/CharSequence;)V

    const/4 p2, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 279
    invoke-virtual {v0, p2, v1, v2}, Lcom/android/launcher3/q;->a(IZLcom/android/launcher3/model/j;)V

    if-nez p1, :cond_1

    return-object v0

    .line 284
    :cond_1
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/launcher3/e;

    .line 285
    new-instance v1, Lcom/android/launcher3/bb;

    invoke-direct {v1, p2}, Lcom/android/launcher3/bb;-><init>(Lcom/android/launcher3/e;)V

    const/4 p2, 0x0

    invoke-virtual {v0, v1, p2}, Lcom/android/launcher3/q;->b(Lcom/android/launcher3/bb;Z)V

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public static synthetic lambda$RMGFoHlc1iQB_MW3kVoBe0DR2oE(Ldef/ayr;Lcom/android/launcher3/util/k;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/ayr;->h(Lcom/android/launcher3/util/k;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;)V
    .locals 0

    .line 45
    iput-object p1, p0, Ldef/ayr;->cqM:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;

    return-void
.end method

.method public aE(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 52
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_0

    .line 55
    invoke-static {p1}, Ldef/bag;->aP(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Ldef/ayr;->aF(Ljava/util/List;)V

    return-void

    .line 53
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "appInfoList is null or size is zero."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public aF(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/launcher3/e;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_2

    .line 75
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_2

    .line 78
    iget-object v0, p0, Ldef/ayr;->cqM:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;

    iget-object v1, p0, Ldef/ayr;->cqM:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;

    invoke-interface {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;->getCurrentPage()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;->lQ(I)Lcom/android/launcher3/CellLayout;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 79
    invoke-virtual {v0}, Lcom/android/launcher3/CellLayout;->hx()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 83
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/e;

    .line 85
    invoke-direct {p0, v1, v0}, Ldef/ayr;->a(Lcom/android/launcher3/aa;Lcom/android/launcher3/CellLayout;)V

    goto :goto_0

    :cond_0
    return-void

    .line 80
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "current page is null or is not workspace"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 76
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "appInfoList is null or size is zero."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public aG(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/launcher3/e;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_1

    .line 159
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_1

    .line 162
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/e;

    .line 163
    invoke-direct {p0, v0}, Ldef/ayr;->d(Lcom/android/launcher3/e;)V

    goto :goto_0

    :cond_0
    return-void

    .line 160
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "appInfoList is null or size is zero."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public aH(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;",
            ">;)V"
        }
    .end annotation

    .line 172
    invoke-static {p1}, Ldef/bag;->aP(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    .line 173
    invoke-virtual {p0, p1}, Ldef/ayr;->aG(Ljava/util/List;)V

    return-void
.end method

.method public als()I
    .locals 1

    const/4 v0, 0x1

    .line 122
    invoke-virtual {p0, v0, v0}, Ldef/ayr;->bu(II)I

    move-result v0

    return v0
.end method

.method public alt()I
    .locals 1

    const/4 v0, 0x1

    .line 132
    invoke-virtual {p0, v0, v0}, Ldef/ayr;->bu(II)I

    move-result v0

    return v0
.end method

.method public bu(II)I
    .locals 2

    if-lez p1, :cond_1

    if-lez p2, :cond_1

    .line 146
    iget-object v0, p0, Ldef/ayr;->cqM:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;

    iget-object v1, p0, Ldef/ayr;->cqM:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;

    invoke-interface {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;->getNextPage()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;->lQ(I)Lcom/android/launcher3/CellLayout;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 147
    invoke-virtual {v0}, Lcom/android/launcher3/CellLayout;->hx()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 152
    invoke-virtual {v0, p1, p2}, Lcom/android/launcher3/CellLayout;->k(II)I

    move-result p1

    return p1

    .line 148
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "current page is null or is not workspace currentLayout="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", getNextPage="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Ldef/ayr;->cqM:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;

    .line 150
    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;->getNextPage()I

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 144
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "spanX and spanY must be more than zero."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public h(Ljava/util/List;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 65
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_0

    .line 68
    invoke-static {p1}, Ldef/bag;->aP(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Ldef/ayr;->i(Ljava/util/List;Ljava/lang/String;)V

    return-void

    .line 66
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "appInfoList is null or size is zero."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public i(Ljava/util/List;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/launcher3/e;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    if-eqz p1, :cond_2

    .line 96
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_2

    .line 99
    iget-object v0, p0, Ldef/ayr;->cqM:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;

    iget-object v1, p0, Ldef/ayr;->cqM:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;

    invoke-interface {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;->getCurrentPage()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;->lQ(I)Lcom/android/launcher3/CellLayout;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 100
    invoke-virtual {v0}, Lcom/android/launcher3/CellLayout;->hx()Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 104
    invoke-virtual {v0, v1, v2, v2}, Lcom/android/launcher3/CellLayout;->a([III)Z

    move-result v1

    if-nez v1, :cond_0

    .line 106
    sget-object p1, Ldef/ayr;->TAG:Ljava/lang/String;

    const-string p2, "there is no free space to add."

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 110
    :cond_0
    invoke-direct {p0, p1, p2}, Ldef/ayr;->j(Ljava/util/List;Ljava/lang/String;)Lcom/android/launcher3/q;

    move-result-object p1

    .line 112
    invoke-direct {p0, p1, v0}, Ldef/ayr;->a(Lcom/android/launcher3/aa;Lcom/android/launcher3/CellLayout;)V

    return-void

    .line 101
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "current page is null or is not workspace"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 97
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "appInfoList is null or size is zero."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
