.class public Lcom/android/launcher3/bi;
.super Ljava/lang/Object;
.source "WorkspaceStateTransitionAnimation.java"


# static fields
.field static final MJ:I = 0x15e

.field public static final TAG:Ljava/lang/String; = "WorkspaceStateTransitionAnimation"


# instance fields
.field protected KR:F

.field protected LK:F

.field protected Ld:Z

.field protected MK:Landroid/animation/AnimatorSet;

.field protected ML:F

.field protected final MM:Lcom/android/launcher3/bk;

.field protected MN:F

.field protected MO:F

.field protected MP:I

.field protected MQ:I

.field protected MR:I

.field protected MS:I

.field protected final pD:Lcom/android/launcher3/Launcher;

.field protected final zQ:Lcom/android/launcher3/Workspace;


# direct methods
.method public constructor <init>(Lcom/android/launcher3/Launcher;Lcom/android/launcher3/Workspace;)V
    .locals 2

    .line 124
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 113
    new-instance v0, Lcom/android/launcher3/bk;

    invoke-direct {v0}, Lcom/android/launcher3/bk;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/bi;->MM:Lcom/android/launcher3/bk;

    .line 125
    iput-object p1, p0, Lcom/android/launcher3/bi;->pD:Lcom/android/launcher3/Launcher;

    .line 126
    iput-object p2, p0, Lcom/android/launcher3/bi;->zQ:Lcom/android/launcher3/Workspace;

    .line 128
    iget-object p2, p0, Lcom/android/launcher3/bi;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p2}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object p2

    .line 129
    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 130
    sget v0, Lcom/android/launcher3/ba$k;->config_allAppsTransitionTime:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    iput v0, p0, Lcom/android/launcher3/bi;->MP:I

    .line 131
    sget v0, Lcom/android/launcher3/ba$k;->config_overviewTransitionTime:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    iput v0, p0, Lcom/android/launcher3/bi;->MQ:I

    .line 132
    sget v0, Lcom/android/launcher3/ba$k;->config_overlayTransitionTime:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    iput v0, p0, Lcom/android/launcher3/bi;->MR:I

    .line 133
    iget v0, p0, Lcom/android/launcher3/bi;->MR:I

    div-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/android/launcher3/bi;->MS:I

    .line 134
    iget-object v0, p0, Lcom/android/launcher3/bi;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v0

    iget v0, v0, Lcom/android/launcher3/k;->vs:F

    iput v0, p0, Lcom/android/launcher3/bi;->MN:F

    .line 135
    sget v0, Lcom/android/launcher3/ba$k;->config_workspaceOverviewShrinkPercentage:I

    .line 136
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v0, v1

    iput v0, p0, Lcom/android/launcher3/bi;->KR:F

    .line 137
    sget v0, Lcom/android/launcher3/ba$k;->config_workspaceScrimAlpha:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p1, v1

    iput p1, p0, Lcom/android/launcher3/bi;->MO:F

    .line 138
    invoke-virtual {p2}, Lcom/android/launcher3/k;->ii()Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/launcher3/bi;->Ld:Z

    return-void
.end method

.method private a(Lcom/android/launcher3/be;)I
    .locals 2

    .line 166
    iget-boolean v0, p1, Lcom/android/launcher3/be;->IY:Z

    if-nez v0, :cond_6

    iget-boolean v0, p1, Lcom/android/launcher3/be;->IZ:Z

    if-eqz v0, :cond_0

    goto :goto_2

    .line 168
    :cond_0
    iget-boolean v0, p1, Lcom/android/launcher3/be;->Jb:Z

    if-nez v0, :cond_5

    iget-boolean v0, p1, Lcom/android/launcher3/be;->Jc:Z

    if-eqz v0, :cond_1

    goto :goto_1

    .line 170
    :cond_1
    iget-object v0, p0, Lcom/android/launcher3/bi;->pD:Lcom/android/launcher3/Launcher;

    iget-object v0, v0, Lcom/android/launcher3/Launcher;->zH:Lcom/android/launcher3/Launcher$State;

    sget-object v1, Lcom/android/launcher3/Launcher$State;->WORKSPACE_SPRING_LOADED:Lcom/android/launcher3/Launcher$State;

    if-eq v0, v1, :cond_4

    iget-boolean v0, p1, Lcom/android/launcher3/be;->IJ:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p1, Lcom/android/launcher3/be;->IT:Z

    if-eqz v0, :cond_2

    goto :goto_0

    .line 173
    :cond_2
    iget-boolean p1, p1, Lcom/android/launcher3/be;->IX:Z

    if-eqz p1, :cond_3

    .line 174
    iget p1, p0, Lcom/android/launcher3/bi;->MP:I

    return p1

    .line 176
    :cond_3
    iget p1, p0, Lcom/android/launcher3/bi;->MR:I

    return p1

    .line 172
    :cond_4
    :goto_0
    iget p1, p0, Lcom/android/launcher3/bi;->MS:I

    return p1

    .line 169
    :cond_5
    :goto_1
    iget p1, p0, Lcom/android/launcher3/bi;->MQ:I

    return p1

    .line 167
    :cond_6
    :goto_2
    iget p1, p0, Lcom/android/launcher3/bi;->MP:I

    return p1
.end method

.method private a(Lcom/android/launcher3/be;ZI)V
    .locals 3

    .line 408
    iget-object v0, p0, Lcom/android/launcher3/bi;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v0

    .line 409
    invoke-virtual {v0}, Lcom/android/launcher3/dragndrop/DragLayer;->getBackgroundAlpha()F

    move-result v1

    .line 410
    iget-boolean v2, p1, Lcom/android/launcher3/be;->IR:Z

    if-nez v2, :cond_1

    iget-boolean p1, p1, Lcom/android/launcher3/be;->IU:Z

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    iget p1, p0, Lcom/android/launcher3/bi;->MO:F

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    :goto_1
    cmpl-float v2, p1, v1

    if-eqz v2, :cond_3

    if-eqz p2, :cond_2

    const/4 p2, 0x2

    .line 417
    new-array p2, p2, [F

    const/4 v2, 0x0

    aput v1, p2, v2

    const/4 v1, 0x1

    aput p1, p2, v1

    invoke-static {p2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    .line 418
    new-instance p2, Lcom/android/launcher3/bi$2;

    invoke-direct {p2, p0, v0}, Lcom/android/launcher3/bi$2;-><init>(Lcom/android/launcher3/bi;Lcom/android/launcher3/dragndrop/DragLayer;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 425
    new-instance p2, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v0, 0x3fc00000    # 1.5f

    invoke-direct {p2, v0}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    int-to-long p2, p3

    .line 426
    invoke-virtual {p1, p2, p3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 427
    iget-object p2, p0, Lcom/android/launcher3/bi;->MK:Landroid/animation/AnimatorSet;

    invoke-virtual {p2, p1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    goto :goto_2

    .line 429
    :cond_2
    invoke-virtual {v0, p1}, Lcom/android/launcher3/dragndrop/DragLayer;->setBackgroundAlpha(F)V

    :cond_3
    :goto_2
    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/Workspace$State;Lcom/android/launcher3/Workspace$State;ZLdef/gl;)Landroid/animation/AnimatorSet;
    .locals 7

    .line 147
    iget-object v0, p0, Lcom/android/launcher3/bi;->pD:Lcom/android/launcher3/Launcher;

    const-string v1, "accessibility"

    .line 148
    invoke-virtual {v0, v1}, Lcom/android/launcher3/Launcher;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/accessibility/AccessibilityManager;

    .line 149
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    move-result v6

    .line 150
    new-instance v0, Lcom/android/launcher3/be;

    invoke-direct {v0, p1, p2}, Lcom/android/launcher3/be;-><init>(Lcom/android/launcher3/Workspace$State;Lcom/android/launcher3/Workspace$State;)V

    .line 151
    invoke-direct {p0, v0}, Lcom/android/launcher3/bi;->a(Lcom/android/launcher3/be;)I

    move-result v4

    move-object v1, p0

    move-object v2, v0

    move v3, p3

    move-object v5, p4

    .line 152
    invoke-virtual/range {v1 .. v6}, Lcom/android/launcher3/bi;->a(Lcom/android/launcher3/be;ZILdef/gl;Z)V

    const/16 p1, 0x15e

    .line 154
    invoke-direct {p0, v0, p3, p1}, Lcom/android/launcher3/bi;->a(Lcom/android/launcher3/be;ZI)V

    .line 155
    iget-object p1, p0, Lcom/android/launcher3/bi;->MK:Landroid/animation/AnimatorSet;

    return-object p1
.end method

.method protected a(Lcom/android/launcher3/be;ZILdef/gl;Z)V
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move-object/from16 v4, p4

    move/from16 v5, p5

    .line 186
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/bi;->bh()V

    if-eqz v2, :cond_0

    .line 188
    invoke-static {}, Lcom/android/launcher3/ac;->kt()Landroid/animation/AnimatorSet;

    move-result-object v6

    iput-object v6, v0, Lcom/android/launcher3/bi;->MK:Landroid/animation/AnimatorSet;

    .line 191
    :cond_0
    iget-boolean v6, v1, Lcom/android/launcher3/be;->IW:Z

    if-eqz v6, :cond_1

    .line 192
    iget-object v6, v0, Lcom/android/launcher3/bi;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v6}, Lcom/android/launcher3/Workspace;->mN()V

    goto :goto_0

    .line 193
    :cond_1
    iget-boolean v6, v1, Lcom/android/launcher3/be;->IR:Z

    if-nez v6, :cond_2

    iget-boolean v6, v1, Lcom/android/launcher3/be;->IT:Z

    if-eqz v6, :cond_3

    .line 194
    :cond_2
    iget-object v6, v0, Lcom/android/launcher3/bi;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v6}, Lcom/android/launcher3/Workspace;->mQ()V

    .line 197
    :cond_3
    :goto_0
    iget-object v6, v0, Lcom/android/launcher3/bi;->pD:Lcom/android/launcher3/Launcher;

    check-cast v6, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;

    .line 198
    invoke-virtual {v6}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->aiB()Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;

    move-result-object v7

    if-eqz v7, :cond_6

    .line 199
    iget-boolean v7, v1, Lcom/android/launcher3/be;->Jb:Z

    if-eqz v7, :cond_4

    .line 200
    invoke-virtual {v6}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->aiB()Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;

    move-result-object v6

    invoke-virtual {v6, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->show(Z)V

    goto :goto_1

    .line 201
    :cond_4
    iget-boolean v7, v1, Lcom/android/launcher3/be;->IR:Z

    if-nez v7, :cond_5

    iget-boolean v7, v1, Lcom/android/launcher3/be;->IT:Z

    if-nez v7, :cond_5

    iget-boolean v7, v1, Lcom/android/launcher3/be;->IU:Z

    if-eqz v7, :cond_6

    .line 202
    :cond_5
    invoke-virtual {v6}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->aiB()Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;

    move-result-object v6

    invoke-virtual {v6, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->dW(Z)V

    .line 208
    :cond_6
    :goto_1
    iget-boolean v6, v1, Lcom/android/launcher3/be;->IT:Z

    const/high16 v7, 0x3f800000    # 1.0f

    if-nez v6, :cond_8

    iget-boolean v6, v1, Lcom/android/launcher3/be;->IW:Z

    if-eqz v6, :cond_7

    goto :goto_2

    :cond_7
    const/4 v6, 0x0

    goto :goto_3

    :cond_8
    :goto_2
    const/high16 v6, 0x3f800000    # 1.0f

    .line 210
    :goto_3
    iget-boolean v9, v1, Lcom/android/launcher3/be;->IR:Z

    if-nez v9, :cond_a

    iget-boolean v9, v1, Lcom/android/launcher3/be;->IT:Z

    if-nez v9, :cond_a

    iget-boolean v9, v1, Lcom/android/launcher3/be;->IU:Z

    if-eqz v9, :cond_9

    goto :goto_4

    :cond_9
    const/4 v9, 0x0

    goto :goto_5

    :cond_a
    :goto_4
    const/high16 v9, 0x3f800000    # 1.0f

    .line 212
    :goto_5
    iget-boolean v10, v1, Lcom/android/launcher3/be;->IR:Z

    if-nez v10, :cond_b

    iget-boolean v10, v1, Lcom/android/launcher3/be;->IU:Z

    .line 215
    :cond_b
    iget-boolean v10, v1, Lcom/android/launcher3/be;->IW:Z

    if-nez v10, :cond_f

    iget-boolean v10, v1, Lcom/android/launcher3/be;->IV:Z

    if-eqz v10, :cond_c

    goto :goto_7

    .line 217
    :cond_c
    iget-boolean v10, v1, Lcom/android/launcher3/be;->IT:Z

    if-nez v10, :cond_e

    iget-boolean v10, v1, Lcom/android/launcher3/be;->Jd:Z

    if-eqz v10, :cond_d

    goto :goto_6

    :cond_d
    const/4 v10, 0x0

    goto :goto_8

    .line 218
    :cond_e
    :goto_6
    iget-object v10, v0, Lcom/android/launcher3/bi;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v10}, Lcom/android/launcher3/Workspace;->getSpringLoadedTranslationY()F

    move-result v10

    goto :goto_8

    .line 216
    :cond_f
    :goto_7
    iget-object v10, v0, Lcom/android/launcher3/bi;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v10}, Lcom/android/launcher3/Workspace;->getOverviewModeTranslationY()I

    move-result v10

    int-to-float v10, v10

    .line 221
    :goto_8
    iget-object v11, v0, Lcom/android/launcher3/bi;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v11}, Lcom/android/launcher3/Workspace;->getChildCount()I

    move-result v11

    .line 222
    iget-object v12, v0, Lcom/android/launcher3/bi;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v12}, Lcom/android/launcher3/Workspace;->nj()I

    move-result v12

    .line 224
    iput v7, v0, Lcom/android/launcher3/bi;->ML:F

    .line 226
    iget-boolean v13, v1, Lcom/android/launcher3/be;->IP:Z

    if-eqz v13, :cond_10

    .line 227
    iget-object v13, v0, Lcom/android/launcher3/bi;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v13}, Lcom/android/launcher3/Workspace;->lM()V

    goto :goto_9

    .line 228
    :cond_10
    iget-boolean v13, v1, Lcom/android/launcher3/be;->IW:Z

    if-eqz v13, :cond_11

    .line 229
    iget-object v13, v0, Lcom/android/launcher3/bi;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v13}, Lcom/android/launcher3/Workspace;->lL()Z

    .line 232
    :cond_11
    :goto_9
    iget-boolean v13, v1, Lcom/android/launcher3/be;->IR:Z

    if-nez v13, :cond_15

    .line 233
    iget-boolean v13, v1, Lcom/android/launcher3/be;->IT:Z

    if-nez v13, :cond_14

    iget-boolean v13, v1, Lcom/android/launcher3/be;->Jd:Z

    if-eqz v13, :cond_12

    goto :goto_a

    .line 235
    :cond_12
    iget-boolean v13, v1, Lcom/android/launcher3/be;->IW:Z

    if-nez v13, :cond_13

    iget-boolean v13, v1, Lcom/android/launcher3/be;->IV:Z

    if-eqz v13, :cond_15

    .line 236
    :cond_13
    iget v13, v0, Lcom/android/launcher3/bi;->KR:F

    iput v13, v0, Lcom/android/launcher3/bi;->ML:F

    goto :goto_b

    .line 234
    :cond_14
    :goto_a
    iget v13, v0, Lcom/android/launcher3/bi;->MN:F

    iput v13, v0, Lcom/android/launcher3/bi;->ML:F

    .line 240
    :cond_15
    :goto_b
    iget-object v13, v0, Lcom/android/launcher3/bi;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v13}, Lcom/android/launcher3/Workspace;->getPageNearestToCenterOfScreen()I

    move-result v13

    const/4 v15, 0x0

    :goto_c
    if-ge v15, v11, :cond_25

    .line 243
    iget-object v8, v0, Lcom/android/launcher3/bi;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v8, v15}, Lcom/android/launcher3/Workspace;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Lcom/android/launcher3/CellLayout;

    .line 246
    iget-boolean v14, v1, Lcom/android/launcher3/be;->IT:Z

    if-eqz v14, :cond_16

    invoke-virtual {v8}, Lcom/android/launcher3/CellLayout;->hy()Z

    move-result v14

    if-eqz v14, :cond_16

    move/from16 v20, v9

    move/from16 v17, v11

    move/from16 v18, v12

    move/from16 v19, v13

    const/4 v9, 0x0

    goto/16 :goto_15

    .line 250
    :cond_16
    invoke-virtual {v8}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v14

    invoke-virtual {v14}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getAlpha()F

    move-result v14

    .line 252
    iget-boolean v7, v1, Lcom/android/launcher3/be;->IV:Z

    if-nez v7, :cond_1c

    iget-boolean v7, v1, Lcom/android/launcher3/be;->IX:Z

    if-eqz v7, :cond_17

    goto :goto_f

    .line 254
    :cond_17
    iget-boolean v7, v1, Lcom/android/launcher3/be;->IU:Z

    if-eqz v7, :cond_1a

    .line 255
    iget-object v7, v0, Lcom/android/launcher3/bi;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v7}, Lcom/android/launcher3/Workspace;->getNextPage()I

    move-result v7

    if-ne v15, v7, :cond_19

    :cond_18
    :goto_d
    const/high16 v7, 0x3f800000    # 1.0f

    goto :goto_e

    :cond_19
    const/4 v7, 0x0

    :goto_e
    move/from16 v16, v7

    goto :goto_10

    .line 256
    :cond_1a
    iget-boolean v7, v1, Lcom/android/launcher3/be;->IR:Z

    if-eqz v7, :cond_1b

    iget-boolean v7, v0, Lcom/android/launcher3/bi;->Ld:Z

    if-eqz v7, :cond_1b

    if-eq v15, v13, :cond_18

    if-ge v15, v12, :cond_19

    goto :goto_d

    :cond_1b
    const/high16 v16, 0x3f800000    # 1.0f

    goto :goto_10

    :cond_1c
    :goto_f
    const/16 v16, 0x0

    .line 264
    :goto_10
    iget-object v7, v0, Lcom/android/launcher3/bi;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v7}, Lcom/android/launcher3/Workspace;->mV()Z

    move-result v7

    if-nez v7, :cond_20

    .line 265
    iget-boolean v7, v1, Lcom/android/launcher3/be;->IY:Z

    if-eqz v7, :cond_20

    if-ne v15, v13, :cond_1d

    move/from16 v17, v11

    const/4 v7, 0x1

    goto :goto_11

    :cond_1d
    move/from16 v17, v11

    const/4 v7, 0x0

    .line 267
    :goto_11
    iget-boolean v11, v1, Lcom/android/launcher3/be;->Ja:Z

    if-eqz v11, :cond_1e

    if-eqz v7, :cond_1e

    const/4 v14, 0x0

    goto :goto_12

    :cond_1e
    if-nez v7, :cond_1f

    const/4 v14, 0x0

    const/16 v16, 0x0

    .line 272
    :cond_1f
    :goto_12
    invoke-virtual {v8, v14}, Lcom/android/launcher3/CellLayout;->setShortcutAndWidgetAlpha(F)V

    goto :goto_13

    :cond_20
    move/from16 v17, v11

    :goto_13
    move/from16 v7, v16

    if-eqz v2, :cond_23

    .line 277
    invoke-virtual {v8}, Lcom/android/launcher3/CellLayout;->getBackgroundAlpha()F

    move-result v11

    cmpl-float v14, v14, v7

    if-eqz v14, :cond_21

    .line 280
    invoke-virtual {v8}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v14

    move/from16 v18, v12

    sget-object v12, Landroid/view/View;->ALPHA:Landroid/util/Property;

    move/from16 v20, v9

    move/from16 v19, v13

    const/4 v13, 0x1

    new-array v9, v13, [F

    const/4 v13, 0x0

    aput v7, v9, v13

    .line 279
    invoke-static {v14, v12, v9}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v7

    int-to-long v12, v3

    .line 281
    invoke-virtual {v7, v12, v13}, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;

    move-result-object v9

    iget-object v12, v0, Lcom/android/launcher3/bi;->MM:Lcom/android/launcher3/bk;

    .line 282
    invoke-virtual {v9, v12}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 283
    iget-object v9, v0, Lcom/android/launcher3/bi;->MK:Landroid/animation/AnimatorSet;

    invoke-virtual {v9, v7}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    goto :goto_14

    :cond_21
    move/from16 v20, v9

    move/from16 v18, v12

    move/from16 v19, v13

    :goto_14
    const/4 v9, 0x0

    cmpl-float v7, v11, v9

    if-nez v7, :cond_22

    cmpl-float v7, v6, v9

    if-eqz v7, :cond_24

    :cond_22
    const-string v7, "backgroundAlpha"

    const/4 v12, 0x2

    .line 286
    new-array v12, v12, [F

    const/4 v13, 0x0

    aput v11, v12, v13

    const/4 v11, 0x1

    aput v6, v12, v11

    invoke-static {v8, v7, v12}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v7

    .line 288
    iget-object v8, v0, Lcom/android/launcher3/bi;->MM:Lcom/android/launcher3/bk;

    invoke-virtual {v7, v8}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    int-to-long v11, v3

    .line 289
    invoke-virtual {v7, v11, v12}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 290
    iget-object v8, v0, Lcom/android/launcher3/bi;->MK:Landroid/animation/AnimatorSet;

    invoke-virtual {v8, v7}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    goto :goto_15

    :cond_23
    move/from16 v20, v9

    move/from16 v18, v12

    move/from16 v19, v13

    const/4 v9, 0x0

    .line 293
    invoke-virtual {v8, v6}, Lcom/android/launcher3/CellLayout;->setBackgroundAlpha(F)V

    .line 294
    invoke-virtual {v8, v7}, Lcom/android/launcher3/CellLayout;->setShortcutAndWidgetAlpha(F)V

    :cond_24
    :goto_15
    add-int/lit8 v15, v15, 0x1

    move/from16 v11, v17

    move/from16 v12, v18

    move/from16 v13, v19

    move/from16 v9, v20

    goto/16 :goto_c

    :cond_25
    move/from16 v20, v9

    const/4 v9, 0x0

    .line 298
    iget-object v6, v0, Lcom/android/launcher3/bi;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v6}, Lcom/android/launcher3/Launcher;->jv()Landroid/view/ViewGroup;

    move-result-object v6

    .line 300
    iget-boolean v7, v1, Lcom/android/launcher3/be;->IW:Z

    if-eqz v7, :cond_26

    const/high16 v9, 0x3f800000    # 1.0f

    :cond_26
    const/4 v7, 0x0

    if-eqz v2, :cond_2d

    .line 305
    invoke-virtual {v6}, Landroid/view/ViewGroup;->getAlpha()F

    move-result v2

    const/high16 v8, 0x40000000    # 2.0f

    cmpl-float v2, v9, v2

    if-eqz v2, :cond_29

    .line 306
    sget-object v2, Landroid/view/View;->ALPHA:Landroid/util/Property;

    const/4 v11, 0x1

    new-array v11, v11, [F

    const/4 v12, 0x0

    aput v9, v11, v12

    invoke-static {v6, v2, v11}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v2

    .line 308
    new-instance v9, Lcom/android/launcher3/c;

    invoke-direct {v9, v6, v5}, Lcom/android/launcher3/c;-><init>(Landroid/view/View;Z)V

    invoke-virtual {v2, v9}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 310
    invoke-virtual {v4, v6}, Ldef/gl;->addView(Landroid/view/View;)V

    .line 312
    iget-boolean v9, v1, Lcom/android/launcher3/be;->Jc:Z

    if-eqz v9, :cond_27

    .line 313
    new-instance v9, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v9, v8}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {v2, v9}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    goto :goto_16

    .line 314
    :cond_27
    iget-boolean v9, v1, Lcom/android/launcher3/be;->Jb:Z

    if-eqz v9, :cond_28

    .line 315
    invoke-virtual {v2, v7}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    :cond_28
    :goto_16
    int-to-long v11, v3

    .line 318
    invoke-virtual {v2, v11, v12}, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;

    .line 319
    iget-object v9, v0, Lcom/android/launcher3/bi;->MK:Landroid/animation/AnimatorSet;

    invoke-virtual {v9, v2}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 322
    :cond_29
    iget-boolean v2, v1, Lcom/android/launcher3/be;->Je:Z

    if-nez v2, :cond_2a

    .line 323
    iget-object v2, v0, Lcom/android/launcher3/bi;->zQ:Lcom/android/launcher3/Workspace;

    new-instance v9, Ldef/gn;

    invoke-direct {v9}, Ldef/gn;-><init>()V

    iget v11, v0, Lcom/android/launcher3/bi;->ML:F

    .line 324
    invoke-virtual {v9, v11}, Ldef/gn;->P(F)Ldef/gn;

    move-result-object v9

    .line 325
    invoke-virtual {v9, v10}, Ldef/gn;->M(F)Ldef/gn;

    move-result-object v9

    invoke-virtual {v9}, Ldef/gn;->oC()[Landroid/animation/PropertyValuesHolder;

    move-result-object v9

    .line 323
    invoke-static {v2, v9}, Lcom/android/launcher3/ac;->a(Landroid/view/View;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v2

    int-to-long v9, v3

    .line 326
    invoke-virtual {v2, v9, v10}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object v2

    .line 327
    iget-object v9, v0, Lcom/android/launcher3/bi;->MM:Lcom/android/launcher3/bk;

    invoke-virtual {v2, v9}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 328
    iget-object v9, v0, Lcom/android/launcher3/bi;->MK:Landroid/animation/AnimatorSet;

    invoke-virtual {v9, v2}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    goto :goto_17

    .line 330
    :cond_2a
    iget-object v2, v0, Lcom/android/launcher3/bi;->zQ:Lcom/android/launcher3/Workspace;

    iget v9, v0, Lcom/android/launcher3/bi;->ML:F

    invoke-virtual {v2, v9}, Lcom/android/launcher3/Workspace;->setScaleX(F)V

    .line 331
    iget-object v2, v0, Lcom/android/launcher3/bi;->zQ:Lcom/android/launcher3/Workspace;

    iget v9, v0, Lcom/android/launcher3/bi;->ML:F

    invoke-virtual {v2, v9}, Lcom/android/launcher3/Workspace;->setScaleY(F)V

    .line 332
    iget-object v2, v0, Lcom/android/launcher3/bi;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v2, v10}, Lcom/android/launcher3/Workspace;->setTranslationY(F)V

    .line 338
    :goto_17
    iget-object v2, v0, Lcom/android/launcher3/bi;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v2}, Lcom/android/launcher3/Launcher;->ju()Lcom/android/launcher3/Hotseat;

    move-result-object v2

    invoke-virtual {v4, v2}, Ldef/gl;->addView(Landroid/view/View;)V

    .line 339
    iget-object v2, v0, Lcom/android/launcher3/bi;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v2}, Lcom/android/launcher3/Workspace;->getPageIndicator()Lcom/android/launcher3/pageindicators/PageIndicator;

    move-result-object v2

    invoke-virtual {v4, v2}, Ldef/gl;->addView(Landroid/view/View;)V

    .line 341
    iget-object v2, v0, Lcom/android/launcher3/bi;->zQ:Lcom/android/launcher3/Workspace;

    move/from16 v4, v20

    invoke-virtual {v2, v4}, Lcom/android/launcher3/Workspace;->F(F)Landroid/animation/ValueAnimator;

    move-result-object v2

    .line 342
    iget-boolean v4, v1, Lcom/android/launcher3/be;->Jb:Z

    if-eqz v4, :cond_2b

    .line 343
    new-instance v4, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v4, v8}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {v2, v4}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    goto :goto_18

    .line 344
    :cond_2b
    iget-boolean v4, v1, Lcom/android/launcher3/be;->Jc:Z

    if-eqz v4, :cond_2c

    .line 345
    invoke-virtual {v2, v7}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    :cond_2c
    :goto_18
    int-to-long v3, v3

    .line 347
    invoke-virtual {v2, v3, v4}, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;

    .line 348
    iget-object v3, v0, Lcom/android/launcher3/bi;->MK:Landroid/animation/AnimatorSet;

    invoke-virtual {v3, v2}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 349
    iget-object v2, v0, Lcom/android/launcher3/bi;->MK:Landroid/animation/AnimatorSet;

    new-instance v3, Lcom/android/launcher3/bi$1;

    invoke-direct {v3, v0, v1, v5, v6}, Lcom/android/launcher3/bi$1;-><init>(Lcom/android/launcher3/bi;Lcom/android/launcher3/be;ZLandroid/view/ViewGroup;)V

    invoke-virtual {v2, v3}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    goto :goto_19

    :cond_2d
    move/from16 v4, v20

    .line 381
    invoke-virtual {v6, v9}, Landroid/view/ViewGroup;->setAlpha(F)V

    .line 382
    invoke-static {v6, v5}, Lcom/android/launcher3/c;->a(Landroid/view/View;Z)V

    .line 383
    iget-object v2, v0, Lcom/android/launcher3/bi;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v2}, Lcom/android/launcher3/Workspace;->getPageIndicator()Lcom/android/launcher3/pageindicators/PageIndicator;

    move-result-object v2

    iget-boolean v1, v1, Lcom/android/launcher3/be;->IT:Z

    const/4 v3, 0x1

    xor-int/2addr v1, v3

    invoke-virtual {v2, v1}, Lcom/android/launcher3/pageindicators/PageIndicator;->setShouldAutoHide(Z)V

    .line 385
    iget-object v1, v0, Lcom/android/launcher3/bi;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v1, v4}, Lcom/android/launcher3/Workspace;->F(F)Landroid/animation/ValueAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->end()V

    .line 386
    iget-object v1, v0, Lcom/android/launcher3/bi;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v1}, Lcom/android/launcher3/Workspace;->nv()V

    .line 387
    iget-object v1, v0, Lcom/android/launcher3/bi;->zQ:Lcom/android/launcher3/Workspace;

    iget v2, v0, Lcom/android/launcher3/bi;->ML:F

    invoke-virtual {v1, v2}, Lcom/android/launcher3/Workspace;->setScaleX(F)V

    .line 388
    iget-object v1, v0, Lcom/android/launcher3/bi;->zQ:Lcom/android/launcher3/Workspace;

    iget v2, v0, Lcom/android/launcher3/bi;->ML:F

    invoke-virtual {v1, v2}, Lcom/android/launcher3/Workspace;->setScaleY(F)V

    .line 389
    iget-object v1, v0, Lcom/android/launcher3/bi;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v1, v10}, Lcom/android/launcher3/Workspace;->setTranslationY(F)V

    if-eqz v5, :cond_2e

    .line 391
    invoke-virtual {v6}, Landroid/view/ViewGroup;->getVisibility()I

    move-result v1

    if-nez v1, :cond_2e

    const/4 v1, 0x0

    .line 392
    invoke-virtual {v6, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    const/16 v2, 0x40

    invoke-virtual {v1, v2, v7}, Landroid/view/View;->performAccessibilityAction(ILandroid/os/Bundle;)Z

    :cond_2e
    :goto_19
    return-void
.end method

.method public ay(I)V
    .locals 3

    .line 142
    iget-object v0, p0, Lcom/android/launcher3/bi;->zQ:Lcom/android/launcher3/Workspace;

    iget v1, p0, Lcom/android/launcher3/bi;->MQ:I

    iget-object v2, p0, Lcom/android/launcher3/bi;->MM:Lcom/android/launcher3/bk;

    invoke-virtual {v0, p1, v1, v2}, Lcom/android/launcher3/Workspace;->a(IILandroid/animation/TimeInterpolator;)V

    return-void
.end method

.method protected bh()V
    .locals 3

    .line 438
    iget-object v0, p0, Lcom/android/launcher3/bi;->MK:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_0

    .line 439
    iget-object v0, p0, Lcom/android/launcher3/bi;->MK:Landroid/animation/AnimatorSet;

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 440
    iget-object v0, p0, Lcom/android/launcher3/bi;->MK:Landroid/animation/AnimatorSet;

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->cancel()V

    :cond_0
    const/4 v0, 0x0

    .line 442
    iput-object v0, p0, Lcom/android/launcher3/bi;->MK:Landroid/animation/AnimatorSet;

    return-void
.end method

.method public nJ()F
    .locals 1

    .line 159
    iget v0, p0, Lcom/android/launcher3/bi;->ML:F

    return v0
.end method
