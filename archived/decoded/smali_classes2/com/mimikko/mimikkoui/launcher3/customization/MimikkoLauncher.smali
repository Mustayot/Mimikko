.class public Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;
.super Lcom/android/launcher3/Launcher;
.source "MimikkoLauncher.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/launcher3/customization/a;


# static fields
.field private static final ckF:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private ckG:Lcom/mimikko/mimikkoui/launcher3/customization/c;

.field private ckH:Ldef/azq;

.field private ckI:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;

.field private ckJ:Landroid/view/ViewGroup;

.field private ckK:Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;

.field private mDialog:Landroid/app/Dialog;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 76
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    sput-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckF:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 74
    invoke-direct {p0}, Lcom/android/launcher3/Launcher;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;Landroid/app/Dialog;)Landroid/app/Dialog;
    .locals 0

    .line 74
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->mDialog:Landroid/app/Dialog;

    return-object p1
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)Lcom/android/launcher3/Workspace;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zQ:Lcom/android/launcher3/Workspace;

    return-object p0
.end method

.method private aiC()Z
    .locals 1

    .line 741
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckG:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckG:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->aiI()Ldef/ayi;

    move-result-object v0

    invoke-virtual {v0}, Ldef/ayi;->akh()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private aiD()V
    .locals 1

    .line 1011
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$7;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$7;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckH:Ldef/azq;

    .line 1030
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckH:Ldef/azq;

    invoke-static {v0}, Ldef/azs;->a(Ldef/azq;)V

    return-void
.end method

.method private aiE()Z
    .locals 1

    .line 1034
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->mDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private aiF()V
    .locals 1

    .line 1038
    invoke-static {p0}, Ldef/bfy;->fU(Landroid/content/Context;)Landroid/app/Dialog;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)Lcom/android/launcher3/Workspace;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zQ:Lcom/android/launcher3/Workspace;

    return-object p0
.end method

.method static synthetic c(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)Lcom/android/launcher3/Workspace;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zQ:Lcom/android/launcher3/Workspace;

    return-object p0
.end method

.method private static synthetic c(Lcom/android/launcher3/aa;Landroid/view/View;)Z
    .locals 2

    .line 1061
    instance-of p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;

    if-eqz p1, :cond_0

    .line 1062
    check-cast p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;

    .line 1064
    iget p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;->ze:I

    const/16 v0, 0x2017

    if-ne p1, v0, :cond_0

    const-string p1, "MimikkoLauncher"

    .line 1065
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "find ServantBoardTools, to remove "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic d(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)Landroid/view/ViewGroup;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zY:Landroid/view/ViewGroup;

    return-object p0
.end method

.method private dismissDialog()V
    .locals 1

    .line 1042
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->mDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 1043
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    const/4 v0, 0x0

    .line 1044
    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->mDialog:Landroid/app/Dialog;

    :cond_0
    return-void
.end method

.method static synthetic e(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)Z
    .locals 0

    .line 74
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->aiE()Z

    move-result p0

    return p0
.end method

.method static synthetic f(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)V
    .locals 0

    .line 74
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->aiF()V

    return-void
.end method

.method static synthetic g(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)Landroid/app/Dialog;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->mDialog:Landroid/app/Dialog;

    return-object p0
.end method

.method public static synthetic lambda$Tdu25vfmCKcPYxzM80_0Cbmbt1A(Lcom/android/launcher3/aa;Landroid/view/View;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->c(Lcom/android/launcher3/aa;Landroid/view/View;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public a(Lcom/android/launcher3/CellLayout;J)V
    .locals 1
    .param p1    # Lcom/android/launcher3/CellLayout;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 137
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckG:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->aiH()Ldef/azf;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2, p3}, Ldef/azf;->b(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;Lcom/android/launcher3/CellLayout;J)V

    return-void
.end method

.method protected a(Lcom/android/launcher3/widget/b;)V
    .locals 3

    .line 390
    iget-object v0, p1, Lcom/android/launcher3/widget/b;->aoC:Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    .line 391
    instance-of v1, v0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecLauncherAppWidgetProviderInfo;

    if-nez v1, :cond_0

    .line 392
    invoke-super {p0, p1}, Lcom/android/launcher3/Launcher;->a(Lcom/android/launcher3/widget/b;)V

    return-void

    .line 396
    :cond_0
    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$1;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$1;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)V

    .line 404
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckG:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    check-cast v0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecLauncherAppWidgetProviderInfo;

    invoke-virtual {v2, p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->a(Lcom/android/launcher3/aa;Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecLauncherAppWidgetProviderInfo;)V

    .line 407
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zQ:Lcom/android/launcher3/Workspace;

    const/4 v0, 0x1

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2, v2}, Lcom/android/launcher3/Workspace;->a(ZLjava/lang/Runnable;IZ)V

    return-void
.end method

.method public a(Ljava/util/List;Z)V
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/launcher3/aa;",
            ">;Z)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    .line 423
    new-instance v3, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$2;

    invoke-direct {v3, v0, v1, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$2;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;Ljava/util/List;Z)V

    .line 429
    invoke-virtual {v0, v3}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->f(Ljava/lang/Runnable;)Z

    move-result v3

    if-eqz v3, :cond_0

    return-void

    .line 434
    :cond_0
    invoke-static {}, Lcom/android/launcher3/ac;->kt()Landroid/animation/AnimatorSet;

    move-result-object v3

    .line 435
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    const/4 v5, 0x0

    if-eqz v2, :cond_1

    .line 436
    invoke-virtual/range {p0 .. p0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->kb()Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    .line 437
    :goto_0
    iget-object v6, v0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zQ:Lcom/android/launcher3/Workspace;

    .line 439
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v7

    const-wide/16 v10, -0x1

    :goto_1
    if-ge v5, v7, :cond_8

    .line 441
    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/android/launcher3/aa;

    .line 444
    iget-wide v13, v12, Lcom/android/launcher3/aa;->tH:J

    const-wide/16 v15, -0x65

    cmp-long v17, v13, v15

    if-nez v17, :cond_2

    iget-object v13, v0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zX:Lcom/android/launcher3/Hotseat;

    if-nez v13, :cond_2

    goto/16 :goto_3

    .line 450
    :cond_2
    iget v13, v12, Lcom/android/launcher3/aa;->ze:I

    const/4 v14, 0x4

    if-eq v13, v14, :cond_4

    const/4 v14, 0x6

    if-eq v13, v14, :cond_3

    packed-switch v13, :pswitch_data_0

    packed-switch v13, :pswitch_data_1

    .line 483
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Invalid Item Type"

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 475
    :pswitch_0
    iget-object v13, v0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckG:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    move-object v14, v12

    check-cast v14, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;

    invoke-virtual {v13, v14}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->a(Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;)Landroid/view/View;

    move-result-object v13

    if-nez v13, :cond_5

    goto/16 :goto_3

    .line 459
    :pswitch_1
    sget v13, Lcom/android/launcher3/ba$m;->folder_icon:I

    .line 460
    invoke-virtual {v6}, Lcom/android/launcher3/Workspace;->getCurrentPage()I

    move-result v14

    invoke-virtual {v6, v14}, Lcom/android/launcher3/Workspace;->getChildAt(I)Landroid/view/View;

    move-result-object v14

    check-cast v14, Landroid/view/ViewGroup;

    move-object v15, v12

    check-cast v15, Lcom/android/launcher3/q;

    .line 459
    invoke-static {v13, v0, v14, v15}, Lcom/android/launcher3/folder/FolderIcon;->a(ILcom/android/launcher3/Launcher;Landroid/view/ViewGroup;Lcom/android/launcher3/q;)Lcom/android/launcher3/folder/FolderIcon;

    move-result-object v13

    goto :goto_2

    .line 454
    :cond_3
    :pswitch_2
    move-object v13, v12

    check-cast v13, Lcom/android/launcher3/bb;

    .line 455
    invoke-virtual {v0, v13}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->c(Lcom/android/launcher3/bb;)Landroid/view/View;

    move-result-object v13

    goto :goto_2

    .line 465
    :cond_4
    move-object v13, v12

    check-cast v13, Lcom/android/launcher3/af;

    invoke-virtual {v0, v13}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->c(Lcom/android/launcher3/af;)Landroid/view/View;

    move-result-object v13

    if-nez v13, :cond_5

    goto :goto_3

    .line 489
    :cond_5
    :goto_2
    iget-wide v14, v12, Lcom/android/launcher3/aa;->tH:J

    const-wide/16 v16, -0x64

    cmp-long v18, v14, v16

    if-nez v18, :cond_6

    .line 490
    iget-object v14, v0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zQ:Lcom/android/launcher3/Workspace;

    iget-wide v8, v12, Lcom/android/launcher3/aa;->tG:J

    invoke-virtual {v14, v8, v9}, Lcom/android/launcher3/Workspace;->u(J)Lcom/android/launcher3/CellLayout;

    move-result-object v8

    if-eqz v8, :cond_6

    .line 491
    iget v9, v12, Lcom/android/launcher3/aa;->tN:I

    iget v14, v12, Lcom/android/launcher3/aa;->tO:I

    invoke-virtual {v8, v9, v14}, Lcom/android/launcher3/CellLayout;->l(II)Z

    move-result v9

    if-eqz v9, :cond_6

    .line 492
    iget v9, v12, Lcom/android/launcher3/aa;->tN:I

    iget v13, v12, Lcom/android/launcher3/aa;->tO:I

    invoke-virtual {v8, v9, v13}, Lcom/android/launcher3/CellLayout;->i(II)Landroid/view/View;

    move-result-object v8

    .line 493
    invoke-virtual {v8}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v8

    .line 494
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Collision while binding workspace item: "

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v13, ". Collides with "

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const-string v9, "MimikkoLauncher"

    .line 499
    invoke-static {v9, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 500
    invoke-virtual/range {p0 .. p0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->jz()Lcom/android/launcher3/model/j;

    move-result-object v8

    invoke-virtual {v8, v12}, Lcom/android/launcher3/model/j;->n(Lcom/android/launcher3/aa;)V

    goto :goto_3

    .line 505
    :cond_6
    invoke-virtual {v6, v13, v12}, Lcom/android/launcher3/Workspace;->a(Landroid/view/View;Lcom/android/launcher3/aa;)V

    if-eqz v2, :cond_7

    const/4 v8, 0x0

    .line 508
    invoke-virtual {v13, v8}, Landroid/view/View;->setAlpha(F)V

    .line 509
    invoke-virtual {v13, v8}, Landroid/view/View;->setScaleX(F)V

    .line 510
    invoke-virtual {v13, v8}, Landroid/view/View;->setScaleY(F)V

    .line 511
    invoke-virtual {v0, v13, v5}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->b(Landroid/view/View;I)Landroid/animation/ValueAnimator;

    move-result-object v8

    invoke-interface {v4, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 512
    iget-wide v8, v12, Lcom/android/launcher3/aa;->tG:J

    move-wide v10, v8

    :cond_7
    :goto_3
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_1

    :cond_8
    if-eqz v2, :cond_a

    const-wide/16 v1, -0x1

    cmp-long v5, v10, v1

    if-lez v5, :cond_a

    .line 519
    iget-object v1, v0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zQ:Lcom/android/launcher3/Workspace;

    iget-object v2, v0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v2}, Lcom/android/launcher3/Workspace;->getNextPage()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/launcher3/Workspace;->ax(I)J

    move-result-wide v1

    .line 520
    iget-object v5, v0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v5, v10, v11}, Lcom/android/launcher3/Workspace;->v(J)I

    move-result v5

    .line 521
    new-instance v7, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$3;

    invoke-direct {v7, v0, v3, v4}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$3;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;Landroid/animation/AnimatorSet;Ljava/util/Collection;)V

    const-wide/16 v3, 0x1f4

    cmp-long v8, v10, v1

    if-eqz v8, :cond_9

    .line 531
    iget-object v1, v0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zQ:Lcom/android/launcher3/Workspace;

    new-instance v2, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$4;

    invoke-direct {v2, v0, v5, v7}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$4;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;ILjava/lang/Runnable;)V

    invoke-virtual {v1, v2, v3, v4}, Lcom/android/launcher3/Workspace;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_4

    .line 542
    :cond_9
    iget-object v1, v0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v1, v7, v3, v4}, Lcom/android/launcher3/Workspace;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 546
    :cond_a
    :goto_4
    invoke-virtual {v6}, Lcom/android/launcher3/Workspace;->requestLayout()V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_2
        :pswitch_1
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x2016
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public a(Landroid/view/View;Lcom/android/launcher3/aa;Z)Z
    .locals 4

    .line 558
    instance-of v0, p2, Lcom/android/launcher3/bb;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 560
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zQ:Lcom/android/launcher3/Workspace;

    iget-wide v2, p2, Lcom/android/launcher3/aa;->tH:J

    invoke-virtual {v0, v2, v3}, Lcom/android/launcher3/Workspace;->x(J)Landroid/view/View;

    move-result-object v0

    .line 561
    instance-of v2, v0, Lcom/android/launcher3/folder/FolderIcon;

    if-eqz v2, :cond_0

    .line 562
    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/q;

    move-object v0, p2

    check-cast v0, Lcom/android/launcher3/bb;

    invoke-virtual {p1, v0, v1}, Lcom/android/launcher3/q;->c(Lcom/android/launcher3/bb;Z)V

    goto :goto_0

    .line 564
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/Workspace;->E(Landroid/view/View;)V

    :goto_0
    if-eqz p3, :cond_4

    .line 567
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->jz()Lcom/android/launcher3/model/j;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/android/launcher3/model/j;->n(Lcom/android/launcher3/aa;)V

    goto :goto_1

    .line 569
    :cond_1
    instance-of v0, p2, Lcom/android/launcher3/q;

    if-eqz v0, :cond_3

    .line 570
    check-cast p2, Lcom/android/launcher3/q;

    .line 571
    instance-of v0, p1, Lcom/android/launcher3/folder/FolderIcon;

    if-eqz v0, :cond_2

    .line 572
    move-object v0, p1

    check-cast v0, Lcom/android/launcher3/folder/FolderIcon;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/FolderIcon;->removeListeners()V

    .line 574
    :cond_2
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/Workspace;->E(Landroid/view/View;)V

    if-eqz p3, :cond_4

    .line 576
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->jz()Lcom/android/launcher3/model/j;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/android/launcher3/model/j;->c(Lcom/android/launcher3/q;)V

    goto :goto_1

    .line 578
    :cond_3
    instance-of v0, p2, Lcom/android/launcher3/af;

    if-eqz v0, :cond_5

    .line 579
    check-cast p2, Lcom/android/launcher3/af;

    .line 582
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckG:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-virtual {v0, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->d(Lcom/android/launcher3/af;)V

    .line 584
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/Workspace;->E(Landroid/view/View;)V

    if-eqz p3, :cond_4

    .line 587
    invoke-virtual {p0, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->a(Lcom/android/launcher3/af;)V

    :cond_4
    :goto_1
    return v1

    :cond_5
    const/4 p1, 0x0

    return p1
.end method

.method protected a(Lcom/android/launcher3/Launcher$State;Z)Z
    .locals 3

    .line 766
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zH:Lcom/android/launcher3/Launcher$State;

    sget-object v1, Lcom/android/launcher3/Launcher$State;->WORKSPACE:Lcom/android/launcher3/Launcher$State;

    const/4 v2, 0x0

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zH:Lcom/android/launcher3/Launcher$State;

    sget-object v1, Lcom/android/launcher3/Launcher$State;->APPS_SPRING_LOADED:Lcom/android/launcher3/Launcher$State;

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zH:Lcom/android/launcher3/Launcher$State;

    sget-object v1, Lcom/android/launcher3/Launcher$State;->WIDGETS_SPRING_LOADED:Lcom/android/launcher3/Launcher$State;

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zH:Lcom/android/launcher3/Launcher$State;

    sget-object v1, Lcom/android/launcher3/Launcher$State;->LAUNCHER_MENU:Lcom/android/launcher3/Launcher$State;

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zH:Lcom/android/launcher3/Launcher$State;

    sget-object v1, Lcom/android/launcher3/Launcher$State;->APPS:Lcom/android/launcher3/Launcher$State;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->Ac:Lcom/android/launcher3/allapps/d;

    .line 773
    invoke-virtual {v0}, Lcom/android/launcher3/allapps/d;->nW()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    return v2

    .line 776
    :cond_1
    sget-object v0, Lcom/android/launcher3/Launcher$State;->APPS:Lcom/android/launcher3/Launcher$State;

    if-eq p1, v0, :cond_2

    sget-object v0, Lcom/android/launcher3/Launcher$State;->WIDGETS:Lcom/android/launcher3/Launcher$State;

    if-eq p1, v0, :cond_2

    return v2

    .line 781
    :cond_2
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->AA:Ljava/lang/Runnable;

    if-eqz v0, :cond_3

    .line 782
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->AA:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    .line 783
    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->AA:Ljava/lang/Runnable;

    .line 786
    :cond_3
    sget-object v0, Lcom/android/launcher3/Launcher$State;->APPS:Lcom/android/launcher3/Launcher$State;

    if-ne p1, v0, :cond_4

    .line 787
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zI:Ldef/ayb;

    invoke-virtual {v0, p2}, Ldef/ayb;->al(Z)V

    goto :goto_0

    .line 789
    :cond_4
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zI:Ldef/ayb;

    invoke-virtual {v0, p2}, Ldef/ayb;->am(Z)V

    .line 793
    :goto_0
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->a(Lcom/android/launcher3/Launcher$State;)V

    .line 794
    invoke-static {p0}, Lcom/android/launcher3/AbstractFloatingView;->a(Lcom/android/launcher3/Launcher;)V

    .line 797
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    const/16 p2, 0x20

    .line 798
    invoke-virtual {p1, p2}, Landroid/view/View;->sendAccessibilityEvent(I)V

    const/4 p1, 0x1

    return p1
.end method

.method public a(ZLjava/lang/Runnable;)Z
    .locals 3

    .line 806
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zH:Lcom/android/launcher3/Launcher$State;

    sget-object v1, Lcom/android/launcher3/Launcher$State;->LAUNCHER_MENU:Lcom/android/launcher3/Launcher$State;

    const/4 v2, 0x1

    if-ne v0, v1, :cond_0

    .line 807
    invoke-virtual {p0, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->dB(Z)V

    return v2

    .line 811
    :cond_0
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    const v1, 0x30011

    .line 813
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 811
    invoke-virtual {v0, v1, v2}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    .line 814
    invoke-super {p0, p1, p2}, Lcom/android/launcher3/Launcher;->a(ZLjava/lang/Runnable;)Z

    move-result p2

    const-string v0, "MimikkoLauncher"

    .line 815
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "showWorkspace animated="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", changed="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 816
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckG:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->aiI()Ldef/ayi;

    move-result-object v0

    invoke-virtual {v0}, Ldef/ayi;->aki()Ldef/ayn;

    move-result-object v0

    if-eqz p2, :cond_1

    .line 817
    instance-of v0, v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;

    if-nez v0, :cond_1

    .line 818
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    const v1, 0x30016

    .line 820
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    .line 818
    invoke-virtual {v0, v1, p1}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    :cond_1
    return p2
.end method

.method public ad(Z)V
    .locals 2

    .line 827
    invoke-super {p0, p1}, Lcom/android/launcher3/Launcher;->ad(Z)V

    .line 828
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    .line 830
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const v1, 0x30018

    .line 828
    invoke-virtual {v0, v1, p1}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    return-void
.end method

.method protected af(Z)V
    .locals 1

    .line 1076
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->aiB()Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->dU(Z)V

    return-void
.end method

.method public aiB()Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;
    .locals 1

    .line 128
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckK:Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;

    return-object v0
.end method

.method public ais()Lcom/mimikko/mimikkoui/launcher3/customization/c;
    .locals 1

    .line 946
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckG:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    return-object v0
.end method

.method public ait()Lcom/mimikko/mimikkoui/launcher3/customization/b;
    .locals 1

    .line 961
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->jy()Lcom/android/launcher3/LauncherModel;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;->alw()Lcom/mimikko/mimikkoui/launcher3/customization/b;

    move-result-object v0

    return-object v0
.end method

.method public aiu()Ldef/ha;
    .locals 1

    .line 941
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->AF:Ldef/ha;

    return-object v0
.end method

.method public aiv()V
    .locals 2

    .line 954
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->Ab:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

    .line 955
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/android/launcher3/ad;->T(Landroid/content/Context;)Lcom/android/launcher3/ad;

    move-result-object v1

    .line 956
    invoke-virtual {v1}, Lcom/android/launcher3/ad;->kx()Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;

    move-result-object v1

    iget-object v1, v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;->CN:Lcom/android/launcher3/b;

    iget-object v1, v1, Lcom/android/launcher3/b;->pg:Ljava/util/ArrayList;

    .line 954
    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->setApps(Ljava/util/List;)V

    return-void
.end method

.method public aiw()Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/MimikkoHotSeat;
    .locals 1

    .line 284
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zX:Lcom/android/launcher3/Hotseat;

    check-cast v0, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/MimikkoHotSeat;

    return-object v0
.end method

.method public aix()Z
    .locals 2

    .line 864
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zH:Lcom/android/launcher3/Launcher$State;

    sget-object v1, Lcom/android/launcher3/Launcher$State;->LAUNCHER_MENU:Lcom/android/launcher3/Launcher$State;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public aiy()Lcom/android/launcher3/Launcher$State;
    .locals 1

    .line 966
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zH:Lcom/android/launcher3/Launcher$State;

    return-object v0
.end method

.method public aiz()V
    .locals 2

    .line 1059
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zQ:Lcom/android/launcher3/Workspace;

    if-eqz v0, :cond_0

    .line 1060
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zQ:Lcom/android/launcher3/Workspace;

    sget-object v1, Lcom/mimikko/mimikkoui/launcher3/customization/-$$Lambda$MimikkoLauncher$Tdu25vfmCKcPYxzM80_0Cbmbt1A;->INSTANCE:Lcom/mimikko/mimikkoui/launcher3/customization/-$$Lambda$MimikkoLauncher$Tdu25vfmCKcPYxzM80_0Cbmbt1A;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/Workspace;->b(Lcom/android/launcher3/Workspace$c;)V

    :cond_0
    return-void
.end method

.method public b(Lcom/android/launcher3/CellLayout;J)V
    .locals 1
    .param p1    # Lcom/android/launcher3/CellLayout;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 143
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckG:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->aiH()Ldef/azf;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2, p3}, Ldef/azf;->a(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;Lcom/android/launcher3/CellLayout;J)V

    return-void
.end method

.method public b(Lcom/android/launcher3/Workspace$State;)V
    .locals 2

    .line 934
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->getState()Lcom/android/launcher3/Workspace$State;

    move-result-object v0

    .line 935
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zQ:Lcom/android/launcher3/Workspace;

    check-cast v1, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;

    invoke-virtual {v1, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->setStateWithoutAnimation(Lcom/android/launcher3/Workspace$State;)V

    .line 936
    invoke-virtual {p0, v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->a(Lcom/android/launcher3/Workspace$State;Lcom/android/launcher3/Workspace$State;)V

    return-void
.end method

.method public b(Ljava/util/ArrayList;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    .line 150
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zQ:Lcom/android/launcher3/Workspace;

    if-nez v0, :cond_0

    return-void

    .line 153
    :cond_0
    invoke-super {p0, p1}, Lcom/android/launcher3/Launcher;->b(Ljava/util/ArrayList;)V

    .line 156
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zQ:Lcom/android/launcher3/Workspace;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-static {p0}, Lcom/android/launcher3/bf;->ak(Landroid/content/Context;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/android/launcher3/Workspace;->v(J)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/launcher3/Workspace;->setCurrentPage(I)V

    return-void
.end method

.method b(ZZZ)V
    .locals 1

    if-eqz p3, :cond_0

    .line 891
    new-instance p3, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$5;

    invoke-direct {p3, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$5;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)V

    goto :goto_0

    :cond_0
    const/4 p3, 0x0

    :goto_0
    if-eqz p2, :cond_1

    .line 902
    sget-object p2, Lcom/android/launcher3/Launcher$State;->LAUNCHER_MENU:Lcom/android/launcher3/Launcher$State;

    goto :goto_1

    :cond_1
    sget-object p2, Lcom/android/launcher3/Launcher$State;->WORKSPACE:Lcom/android/launcher3/Launcher$State;

    .line 903
    :goto_1
    invoke-virtual {p0, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->a(Lcom/android/launcher3/Launcher$State;)V

    .line 905
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zI:Ldef/ayb;

    invoke-virtual {v0, p2, p1, p3}, Ldef/ayb;->a(Lcom/android/launcher3/Launcher$State;ZLjava/lang/Runnable;)V

    .line 909
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {p2, p1}, Lcom/android/launcher3/Workspace;->requestDisallowInterceptTouchEvent(Z)V

    return-void
.end method

.method protected b(Landroid/content/Intent;Z)Z
    .locals 2

    const-string p1, "MimikkoLauncher"

    .line 314
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "shouldInterceptNewIntent alreadyOnHome="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 315
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckG:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->dF(Z)Z

    move-result p1

    return p1
.end method

.method public c(Ljava/util/ArrayList;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    .line 171
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 173
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    cmp-long v6, v2, v4

    if-nez v6, :cond_0

    const-string v4, "MimikkoLauncher"

    const-string v5, "bindAddScreens add servant screenPage"

    .line 175
    invoke-static {v4, v5}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 176
    iget-object v4, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckI:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;

    const/4 v5, 0x1

    invoke-virtual {v4, v5, v2, v3}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->a(ZJ)Lcom/android/launcher3/CellLayout;

    move-result-object v4

    .line 177
    invoke-virtual {p0, v4, v2, v3}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->b(Lcom/android/launcher3/CellLayout;J)V

    goto :goto_1

    .line 180
    :cond_0
    iget-object v4, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v4, v2, v3}, Lcom/android/launcher3/Workspace;->s(J)V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public ch(J)V
    .locals 1

    .line 132
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckG:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->aiH()Ldef/azf;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ldef/azf;->ch(J)V

    return-void
.end method

.method public dA(Z)V
    .locals 1

    .line 921
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zI:Ldef/ayb;

    invoke-virtual {v0, p1}, Ldef/ayb;->dz(Z)V

    .line 922
    sget-object p1, Lcom/android/launcher3/Launcher$State;->APPS:Lcom/android/launcher3/Launcher$State;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->a(Lcom/android/launcher3/Launcher$State;)V

    return-void
.end method

.method public dB(Z)V
    .locals 1

    const/4 v0, 0x0

    .line 879
    invoke-virtual {p0, p1, v0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->b(ZZZ)V

    return-void
.end method

.method public dC(Z)V
    .locals 1

    const/4 v0, 0x0

    .line 885
    invoke-virtual {p0, p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->f(ZZ)V

    return-void
.end method

.method dD(Z)V
    .locals 2

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 868
    invoke-virtual {p0, p1, v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->b(ZZZ)V

    return-void
.end method

.method public f(Landroid/graphics/Rect;)V
    .locals 1

    .line 320
    invoke-super {p0, p1}, Lcom/android/launcher3/Launcher;->f(Landroid/graphics/Rect;)V

    .line 321
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckG:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    if-eqz v0, :cond_0

    .line 322
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckG:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->aiI()Ldef/ayi;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/ayi;->i(Landroid/graphics/Rect;)V

    :cond_0
    return-void
.end method

.method public findViewById(I)Landroid/view/View;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/view/View;",
            ">(I)TT;"
        }
    .end annotation

    .line 198
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckJ:Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    .line 199
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckJ:Landroid/view/ViewGroup;

    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 201
    :cond_0
    invoke-super {p0, p1}, Lcom/android/launcher3/Launcher;->findViewById(I)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method protected g(Landroid/view/View;)V
    .locals 4

    .line 836
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/aa;

    .line 838
    instance-of v1, v0, Lcom/android/launcher3/az;

    if-eqz v1, :cond_0

    .line 839
    move-object v1, v0

    check-cast v1, Lcom/android/launcher3/az;

    .line 840
    invoke-virtual {v1}, Lcom/android/launcher3/az;->mo()Landroid/content/Intent;

    move-result-object v1

    goto :goto_0

    .line 842
    :cond_0
    invoke-virtual {v0}, Lcom/android/launcher3/aa;->getIntent()Landroid/content/Intent;

    move-result-object v1

    :goto_0
    if-eqz v1, :cond_3

    .line 847
    invoke-virtual {p0, p1, v1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->a(Landroid/view/View;Landroid/content/Intent;Lcom/android/launcher3/aa;)Z

    move-result v0

    .line 849
    invoke-virtual {v1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v2

    if-eqz v0, :cond_1

    if-eqz v2, :cond_1

    .line 851
    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckG:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-virtual {v2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->gq(Ljava/lang/String;)V

    .line 854
    :cond_1
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->gV()Ldef/he;

    move-result-object v2

    invoke-virtual {v2, p1, v1}, Ldef/he;->a(Landroid/view/View;Landroid/content/Intent;)V

    if-eqz v0, :cond_2

    .line 856
    instance-of v0, p1, Lcom/android/launcher3/BubbleTextView;

    if-eqz v0, :cond_2

    .line 857
    check-cast p1, Lcom/android/launcher3/BubbleTextView;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->Aw:Lcom/android/launcher3/BubbleTextView;

    .line 858
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->Aw:Lcom/android/launcher3/BubbleTextView;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/android/launcher3/BubbleTextView;->setStayPressed(Z)V

    :cond_2
    return-void

    .line 845
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Input must have a valid intent"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getActivity()Landroid/app/Activity;
    .locals 0

    return-object p0
.end method

.method public jP()V
    .locals 3

    .line 1050
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckI:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->amv()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1053
    :cond_0
    invoke-super {p0}, Lcom/android/launcher3/Launcher;->jP()V

    .line 1054
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    const v1, 0x30018

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    return-void
.end method

.method protected jZ()V
    .locals 3

    .line 161
    invoke-super {p0}, Lcom/android/launcher3/Launcher;->jZ()V

    const-string v0, "MimikkoLauncher"

    const-string v1, "bindCustomPages add assistant screenPage"

    .line 162
    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 164
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckI:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;

    const-wide/16 v1, -0x3e9

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->ci(J)Lcom/android/launcher3/CellLayout;

    move-result-object v0

    .line 166
    invoke-virtual {p0, v0, v1, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->a(Lcom/android/launcher3/CellLayout;J)V

    return-void
.end method

.method protected jm()V
    .locals 2

    .line 118
    invoke-super {p0}, Lcom/android/launcher3/Launcher;->jm()V

    .line 119
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zQ:Lcom/android/launcher3/Workspace;

    check-cast v0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckI:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;

    .line 120
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckG:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->jm()V

    .line 121
    sget v0, Lcom/android/launcher3/ba$j;->top_menu_bar:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckK:Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;

    .line 122
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckK:Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;

    if-eqz v0, :cond_0

    .line 123
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckK:Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->setup(Lcom/android/launcher3/Workspace;)V

    :cond_0
    return-void
.end method

.method public ka()V
    .locals 0

    .line 988
    invoke-super {p0}, Lcom/android/launcher3/Launcher;->ka()V

    .line 989
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->aiD()V

    return-void
.end method

.method public kn()V
    .locals 2

    const-wide/16 v0, 0x1f4

    .line 972
    invoke-static {v0, v1}, Ldef/bhq;->cD(J)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "MimikkoLauncher"

    const-string v1, "notifyPageSwitched..."

    .line 973
    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 974
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckG:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->ajb()V

    .line 976
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckK:Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;

    if-eqz v0, :cond_1

    .line 977
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckK:Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->ko()V

    :cond_1
    return-void
.end method

.method public ko()V
    .locals 0

    .line 983
    invoke-super {p0}, Lcom/android/launcher3/Launcher;->ko()V

    return-void
.end method

.method public li()V
    .locals 2

    .line 994
    invoke-static {p0}, Lcom/android/launcher3/ad;->T(Landroid/content/Context;)Lcom/android/launcher3/ad;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/ad;->kD()Ldef/azr;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$6;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher$6;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)V

    invoke-virtual {v0, p0, v1}, Ldef/azr;->a(Landroid/app/Activity;Ldef/bfg;)V

    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 328
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckG:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-virtual {v0, p1, p2, p3}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->c(IILandroid/content/Intent;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 332
    :cond_0
    invoke-super {p0, p1, p2, p3}, Lcom/android/launcher3/Launcher;->onActivityResult(IILandroid/content/Intent;)V

    .line 333
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckG:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-virtual {v0, p1, p2, p3}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->d(IILandroid/content/Intent;)V

    return-void
.end method

.method public onAttachedToWindow()V
    .locals 1

    .line 245
    invoke-super {p0}, Lcom/android/launcher3/Launcher;->onAttachedToWindow()V

    .line 246
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckG:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->aiW()V

    return-void
.end method

.method public onBackPressed()V
    .locals 5

    .line 676
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/task/b;->fJ(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "MimikkoLauncher"

    const-string v1, "onBackPressed now has guide ui, return"

    .line 677
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 681
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckG:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->aiI()Ldef/ayi;

    move-result-object v0

    invoke-virtual {v0}, Ldef/ayi;->onBackPressed()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 685
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->AI:Lcom/android/launcher3/ag;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->AI:Lcom/android/launcher3/ag;

    invoke-interface {v0}, Lcom/android/launcher3/ag;->kR()Z

    move-result v0

    if-eqz v0, :cond_2

    return-void

    .line 689
    :cond_2
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zS:Lcom/android/launcher3/dragndrop/b;

    invoke-virtual {v0}, Lcom/android/launcher3/dragndrop/b;->isDragging()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 690
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zS:Lcom/android/launcher3/dragndrop/b;

    invoke-virtual {v0}, Lcom/android/launcher3/dragndrop/b;->pk()V

    return-void

    .line 696
    :cond_3
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->gV()Ldef/he;

    move-result-object v0

    .line 697
    invoke-static {p0}, Lcom/android/launcher3/AbstractFloatingView;->b(Lcom/android/launcher3/Launcher;)Lcom/android/launcher3/AbstractFloatingView;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v1, :cond_7

    .line 699
    invoke-virtual {v1}, Lcom/android/launcher3/AbstractFloatingView;->getActiveTextView()Lcom/android/launcher3/ExtendedEditText;

    move-result-object v3

    if-eqz v3, :cond_4

    .line 700
    invoke-virtual {v1}, Lcom/android/launcher3/AbstractFloatingView;->getActiveTextView()Lcom/android/launcher3/ExtendedEditText;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/ExtendedEditText;->iu()V

    goto/16 :goto_1

    .line 702
    :cond_4
    instance-of v3, v1, Lcom/android/launcher3/popup/PopupContainerWithArrow;

    if-eqz v3, :cond_5

    .line 704
    invoke-virtual {v1}, Lcom/android/launcher3/AbstractFloatingView;->getExtendedTouchView()Landroid/view/View;

    move-result-object v3

    const/16 v4, 0x9

    .line 703
    invoke-virtual {v0, v2, v3, v4}, Ldef/he;->b(ILandroid/view/View;I)V

    goto :goto_0

    .line 705
    :cond_5
    instance-of v3, v1, Lcom/android/launcher3/folder/Folder;

    if-eqz v3, :cond_6

    .line 706
    move-object v3, v1

    check-cast v3, Lcom/android/launcher3/folder/Folder;

    .line 707
    invoke-virtual {v3}, Lcom/android/launcher3/folder/Folder;->getFolderIcon()Lcom/android/launcher3/folder/FolderIcon;

    move-result-object v3

    const/4 v4, 0x3

    .line 706
    invoke-virtual {v0, v2, v3, v4}, Ldef/he;->b(ILandroid/view/View;I)V

    .line 709
    :cond_6
    :goto_0
    invoke-virtual {v1, v2}, Lcom/android/launcher3/AbstractFloatingView;->close(Z)V

    goto :goto_1

    .line 711
    :cond_7
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->jM()Z

    move-result v1

    if-eqz v1, :cond_8

    const/4 v1, 0x4

    .line 712
    invoke-virtual {v0, v2, v1}, Ldef/he;->P(II)V

    .line 713
    invoke-virtual {p0, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ac(Z)Z

    .line 714
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    const v1, 0x30011

    .line 715
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 714
    invoke-virtual {v0, v1, v2}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    goto :goto_1

    .line 716
    :cond_8
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->jN()Z

    move-result v1

    if-eqz v1, :cond_9

    const/4 v1, 0x5

    .line 718
    invoke-virtual {v0, v2, v1}, Ldef/he;->P(II)V

    .line 720
    invoke-virtual {p0, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ad(Z)V

    goto :goto_1

    .line 721
    :cond_9
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v1}, Lcom/android/launcher3/Workspace;->ns()Z

    move-result v1

    if-eqz v1, :cond_a

    const/4 v1, 0x6

    .line 722
    invoke-virtual {v0, v2, v1}, Ldef/he;->P(II)V

    .line 723
    invoke-virtual {p0, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ac(Z)Z

    goto :goto_1

    .line 724
    :cond_a
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->aix()Z

    move-result v1

    if-eqz v1, :cond_b

    const/16 v1, 0xb

    .line 725
    invoke-virtual {v0, v2, v1}, Ldef/he;->P(II)V

    .line 726
    invoke-virtual {p0, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->dB(Z)V

    goto :goto_1

    .line 727
    :cond_b
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->Ab:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_c

    .line 729
    sget-object v0, Lcom/android/launcher3/Launcher$State;->APPS:Lcom/android/launcher3/Launcher$State;

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->a(Lcom/android/launcher3/Launcher$State;)V

    .line 730
    invoke-virtual {p0, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ac(Z)Z

    goto :goto_1

    .line 733
    :cond_c
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->nq()V

    .line 736
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->ng()V

    :goto_1
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 746
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->aiC()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "MimikkoLauncher"

    const-string v0, "onClick hasShowingLayer, return"

    .line 747
    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 751
    :cond_0
    invoke-super {p0, p1}, Lcom/android/launcher3/Launcher;->onClick(Landroid/view/View;)V

    .line 754
    instance-of p1, p1, Lcom/android/launcher3/CellLayout;

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->aix()Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    .line 760
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->dB(Z)V

    :cond_1
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 7
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const-string v0, "MimikkoLauncher"

    .line 89
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "in onCreate hash="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bjm;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 90
    sget-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckF:Ljava/util/List;

    monitor-enter v0

    const/4 v1, 0x0

    .line 93
    :try_start_0
    sget-object v2, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckF:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_1

    .line 94
    sget-object v2, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckF:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/Launcher;

    if-eq v3, p0, :cond_0

    const-string v4, "MimikkoLauncher"

    .line 96
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onCreate initialize error check other launcher object and finish. hash="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 97
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 96
    invoke-static {v4, v5}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    invoke-virtual {v3}, Lcom/android/launcher3/Launcher;->finish()V

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    if-nez v1, :cond_2

    .line 105
    sget-object v1, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckF:Ljava/util/List;

    invoke-interface {v1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 107
    :cond_2
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 109
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-direct {v0, p0, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/launcher3/customization/a;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckG:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    .line 110
    invoke-super {p0, p1}, Lcom/android/launcher3/Launcher;->onCreate(Landroid/os/Bundle;)V

    .line 111
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckG:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->aiP()V

    const-string p1, "MimikkoLauncher"

    const-string v0, "end onCreate"

    .line 113
    invoke-static {p1, v0}, Ldef/bjm;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception p1

    .line 107
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public onDestroy()V
    .locals 2

    .line 257
    sget-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckF:Ljava/util/List;

    monitor-enter v0

    .line 258
    :try_start_0
    sget-object v1, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckF:Ljava/util/List;

    invoke-interface {v1, p0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 259
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 260
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->aiw()Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/MimikkoHotSeat;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 261
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->aiw()Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/MimikkoHotSeat;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/MimikkoHotSeat;->onDestroy()V

    .line 263
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckG:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->aiO()V

    .line 264
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckG:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->aiV()V

    .line 265
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckH:Ldef/azq;

    invoke-static {v0}, Ldef/azs;->b(Ldef/azq;)V

    const/4 v0, 0x0

    .line 266
    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckH:Ldef/azq;

    .line 267
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->dismissDialog()V

    .line 268
    invoke-super {p0}, Lcom/android/launcher3/Launcher;->onDestroy()V

    .line 269
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckJ:Landroid/view/ViewGroup;

    if-eqz v1, :cond_1

    .line 270
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckJ:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 271
    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckJ:Landroid/view/ViewGroup;

    .line 273
    :cond_1
    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zQ:Lcom/android/launcher3/Workspace;

    .line 274
    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckI:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;

    .line 275
    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->pI:Lcom/android/launcher3/dragndrop/DragLayer;

    .line 276
    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->Ab:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

    .line 277
    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->Ad:Lcom/android/launcher3/widget/WidgetsContainerView;

    .line 278
    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckK:Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;

    .line 279
    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zY:Landroid/view/ViewGroup;

    return-void

    :catchall_0
    move-exception v1

    .line 259
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public onDetachedFromWindow()V
    .locals 1

    .line 251
    invoke-super {p0}, Lcom/android/launcher3/Launcher;->onDetachedFromWindow()V

    .line 252
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckG:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->aiX()V

    return-void
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 4

    const/16 v0, 0x52

    if-ne p1, v0, :cond_3

    .line 340
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->jD()Z

    move-result p1

    const/4 p2, 0x1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zS:Lcom/android/launcher3/dragndrop/b;

    invoke-virtual {p1}, Lcom/android/launcher3/dragndrop/b;->isDragging()Z

    move-result p1

    if-nez p1, :cond_2

    .line 342
    invoke-static {p0}, Lcom/android/launcher3/AbstractFloatingView;->a(Lcom/android/launcher3/Launcher;)V

    .line 345
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {p1}, Lcom/android/launcher3/Workspace;->nq()V

    .line 347
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zQ:Lcom/android/launcher3/Workspace;

    check-cast p1, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->getCurrentPageScreenId()J

    move-result-wide v0

    const-wide/16 v2, -0x3e9

    cmp-long p1, v0, v2

    if-nez p1, :cond_0

    return p2

    :cond_0
    const-wide/16 v2, 0x3e8

    cmp-long p1, v0, v2

    if-nez p1, :cond_1

    return p2

    .line 358
    :cond_1
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zH:Lcom/android/launcher3/Launcher$State;

    sget-object v0, Lcom/android/launcher3/Launcher$State;->WORKSPACE:Lcom/android/launcher3/Launcher$State;

    if-ne p1, v0, :cond_2

    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {p1}, Lcom/android/launcher3/Workspace;->ns()Z

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zQ:Lcom/android/launcher3/Workspace;

    .line 359
    invoke-virtual {p1}, Lcom/android/launcher3/Workspace;->mV()Z

    move-result p1

    if-nez p1, :cond_2

    .line 360
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zY:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->requestFocus()Z

    .line 361
    invoke-virtual {p0, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ad(Z)V

    :cond_2
    return p2

    .line 367
    :cond_3
    invoke-super {p0, p1, p2}, Lcom/android/launcher3/Launcher;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onLongClick(Landroid/view/View;)Z
    .locals 7

    .line 597
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->je()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 600
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->jF()Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 603
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zH:Lcom/android/launcher3/Launcher$State;

    sget-object v2, Lcom/android/launcher3/Launcher$State;->WORKSPACE:Lcom/android/launcher3/Launcher$State;

    if-eq v0, v2, :cond_2

    return v1

    .line 607
    :cond_2
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ri:Lcom/android/launcher3/k;

    iget v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->AE:F

    .line 608
    invoke-virtual {v0, v2}, Lcom/android/launcher3/k;->n(F)Z

    move-result v0

    .line 610
    instance-of v2, p1, Lcom/android/launcher3/Workspace;

    const/4 v3, 0x1

    if-eqz v2, :cond_5

    .line 611
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {p1}, Lcom/android/launcher3/Workspace;->ns()Z

    move-result p1

    if-nez p1, :cond_4

    .line 612
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {p1}, Lcom/android/launcher3/Workspace;->mH()Z

    move-result p1

    if-nez p1, :cond_3

    if-nez v0, :cond_3

    .line 613
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->gV()Ldef/he;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zQ:Lcom/android/launcher3/Workspace;

    .line 615
    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->getCurrentPage()I

    move-result v0

    .line 613
    invoke-virtual {p1, v3, v1, v3, v0}, Ldef/he;->c(IIII)V

    .line 616
    invoke-virtual {p0, v3}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ad(Z)V

    .line 618
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {p1, v1, v3}, Lcom/android/launcher3/Workspace;->performHapticFeedback(II)Z

    return v3

    :cond_3
    return v1

    :cond_4
    return v1

    .line 631
    :cond_5
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    instance-of v2, v2, Lcom/android/launcher3/aa;

    const/4 v4, 0x0

    if-eqz v2, :cond_6

    .line 632
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/aa;

    .line 633
    new-instance v5, Lcom/android/launcher3/CellLayout$a;

    invoke-direct {v5, p1, v2}, Lcom/android/launcher3/CellLayout$a;-><init>(Landroid/view/View;Lcom/android/launcher3/aa;)V

    .line 634
    iget-object v2, v5, Lcom/android/launcher3/CellLayout$a;->tF:Landroid/view/View;

    .line 635
    iput-object v4, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->AD:Lcom/android/launcher3/util/PendingRequestArgs;

    move-object v4, v5

    goto :goto_0

    :cond_6
    move-object v2, v4

    .line 640
    :goto_0
    iget-object v5, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zS:Lcom/android/launcher3/dragndrop/b;

    invoke-virtual {v5}, Lcom/android/launcher3/dragndrop/b;->isDragging()Z

    move-result v5

    if-nez v5, :cond_b

    if-nez v2, :cond_9

    .line 643
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v2}, Lcom/android/launcher3/Workspace;->ns()Z

    move-result v2

    if-eqz v2, :cond_7

    .line 644
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/Workspace;->x(Landroid/view/View;)Z

    .line 645
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->gV()Ldef/he;

    move-result-object p1

    const/4 v0, 0x6

    invoke-virtual {p1, v3, v1, v0}, Ldef/he;->g(III)V

    goto :goto_1

    :cond_7
    if-eqz v0, :cond_8

    return v1

    .line 651
    :cond_8
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->gV()Ldef/he;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zQ:Lcom/android/launcher3/Workspace;

    .line 653
    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->getCurrentPage()I

    move-result v0

    .line 651
    invoke-virtual {p1, v3, v1, v3, v0}, Ldef/he;->c(IIII)V

    .line 654
    invoke-virtual {p0, v3}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ad(Z)V

    .line 657
    :goto_1
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {p1, v1, v3}, Lcom/android/launcher3/Workspace;->performHapticFeedback(II)Z

    goto :goto_2

    .line 661
    :cond_9
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->k(Landroid/view/View;)Z

    move-result p1

    if-eqz p1, :cond_a

    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ri:Lcom/android/launcher3/k;

    iget-object p1, p1, Lcom/android/launcher3/k;->uT:Lcom/android/launcher3/y;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zX:Lcom/android/launcher3/Hotseat;

    iget v5, v4, Lcom/android/launcher3/CellLayout$a;->tN:I

    iget v6, v4, Lcom/android/launcher3/CellLayout$a;->tO:I

    .line 662
    invoke-virtual {v0, v5, v6}, Lcom/android/launcher3/Hotseat;->p(II)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/launcher3/y;->Z(I)Z

    move-result p1

    if-eqz p1, :cond_a

    const/4 v1, 0x1

    .line 664
    :cond_a
    instance-of p1, v2, Lcom/android/launcher3/folder/Folder;

    if-nez p1, :cond_b

    if-nez v1, :cond_b

    .line 666
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->zQ:Lcom/android/launcher3/Workspace;

    new-instance v0, Lcom/android/launcher3/dragndrop/d;

    invoke-direct {v0}, Lcom/android/launcher3/dragndrop/d;-><init>()V

    invoke-virtual {p1, v4, v0}, Lcom/android/launcher3/Workspace;->a(Lcom/android/launcher3/CellLayout$a;Lcom/android/launcher3/dragndrop/d;)V

    :cond_b
    :goto_2
    return v3
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 3

    const-string v0, "MimikkoLauncher"

    .line 298
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onNewIntent...hasFocus="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->Ao:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "home_has_focus"

    const/4 v1, 0x0

    .line 300
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 301
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckG:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    if-eqz v1, :cond_0

    .line 302
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckG:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-virtual {v1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->dE(Z)V

    .line 304
    :cond_0
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/task/b;->fJ(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p1, "MimikkoLauncher"

    const-string v0, "onNewIntent hasGuideUI in Launcher, return"

    .line 305
    invoke-static {p1, v0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 309
    :cond_1
    invoke-super {p0, p1}, Lcom/android/launcher3/Launcher;->onNewIntent(Landroid/content/Intent;)V

    return-void
.end method

.method protected onPause()V
    .locals 2

    const-string v0, "MimikkoLauncher"

    const-string v1, "onPause"

    .line 231
    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 232
    invoke-super {p0}, Lcom/android/launcher3/Launcher;->onPause()V

    .line 233
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckG:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->aiT()V

    return-void
.end method

.method protected onResume()V
    .locals 2

    const-string v0, "MimikkoLauncher"

    const-string v1, "onResume"

    .line 217
    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 218
    invoke-super {p0}, Lcom/android/launcher3/Launcher;->onResume()V

    .line 220
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckG:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->aiL()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 221
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckG:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->aiS()V

    .line 223
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckG:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->aiR()V

    .line 224
    invoke-static {}, Ldef/bfc;->atp()Ldef/bfc;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bfc;->atr()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->aiE()Z

    move-result v0

    if-nez v0, :cond_1

    .line 225
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->aiF()V

    :cond_1
    return-void
.end method

.method protected onStart()V
    .locals 2

    .line 208
    invoke-super {p0}, Lcom/android/launcher3/Launcher;->onStart()V

    const-string v0, "MimikkoLauncher"

    const-string v1, "onStart"

    .line 209
    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 210
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckG:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->aiL()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 211
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckG:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->aiQ()V

    :cond_0
    return-void
.end method

.method protected onStop()V
    .locals 2

    .line 238
    invoke-super {p0}, Lcom/android/launcher3/Launcher;->onStop()V

    const-string v0, "MimikkoLauncher"

    const-string v1, "onStop"

    .line 239
    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 240
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckG:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->aiU()V

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 3

    .line 289
    invoke-super {p0, p1}, Lcom/android/launcher3/Launcher;->onWindowFocusChanged(Z)V

    .line 290
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckG:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    if-eqz v0, :cond_0

    .line 291
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckG:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->dE(Z)V

    :cond_0
    const-string v0, "MimikkoLauncher"

    .line 293
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onWindowFocusChanged hasFocus="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setContentView(Landroid/view/View;)V
    .locals 2

    .line 187
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckG:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->aiI()Ldef/ayi;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/ayi;->bo(Landroid/view/View;)Landroid/view/ViewGroup;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckJ:Landroid/view/ViewGroup;

    .line 188
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ckJ:Landroid/view/ViewGroup;

    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-super {p0, p1, v0}, Lcom/android/launcher3/Launcher;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setWidgetButton(Landroid/view/View;)V
    .locals 0

    .line 382
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->Aa:Landroid/view/View;

    return-void
.end method
