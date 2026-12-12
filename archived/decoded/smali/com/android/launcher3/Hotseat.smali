.class public Lcom/android/launcher3/Hotseat;
.super Landroid/widget/FrameLayout;
.source "Hotseat.java"

# interfaces
.implements Ldef/he$a;


# instance fields
.field protected pD:Lcom/android/launcher3/Launcher;

.field private wY:Lcom/android/launcher3/CellLayout;

.field private final wZ:Z
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
        category = "launcher"
    .end annotation
.end field

.field private xa:I
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
        category = "launcher"
    .end annotation
.end field

.field private xb:Landroid/graphics/drawable/ColorDrawable;
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
        category = "launcher"
    .end annotation
.end field

.field private xc:Landroid/animation/ValueAnimator;

.field private xd:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 65
    invoke-direct {p0, p1, v0}, Lcom/android/launcher3/Hotseat;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 69
    invoke-direct {p0, p1, p2, v0}, Lcom/android/launcher3/Hotseat;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 73
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 74
    invoke-static {p1}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object p2

    iput-object p2, p0, Lcom/android/launcher3/Hotseat;->pD:Lcom/android/launcher3/Launcher;

    .line 75
    iget-object p2, p0, Lcom/android/launcher3/Hotseat;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p2}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/launcher3/k;->ih()Z

    move-result p2

    iput-boolean p2, p0, Lcom/android/launcher3/Hotseat;->wZ:Z

    .line 77
    invoke-static {p1}, Lcom/android/launcher3/util/ac;->aU(Landroid/content/Context;)I

    move-result p1

    const/4 p2, 0x0

    .line 76
    invoke-static {p1, p2}, Landroid/support/v4/graphics/ColorUtils;->setAlphaComponent(II)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/Hotseat;->xa:I

    .line 78
    new-instance p1, Landroid/graphics/drawable/ColorDrawable;

    iget p2, p0, Lcom/android/launcher3/Hotseat;->xa:I

    invoke-direct {p1, p2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    iput-object p1, p0, Lcom/android/launcher3/Hotseat;->xb:Landroid/graphics/drawable/ColorDrawable;

    return-void
.end method

.method static synthetic a(Lcom/android/launcher3/Hotseat;Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;
    .locals 0

    .line 46
    iput-object p1, p0, Lcom/android/launcher3/Hotseat;->xc:Landroid/animation/ValueAnimator;

    return-object p1
.end method

.method static synthetic a(Lcom/android/launcher3/Hotseat;)Landroid/graphics/drawable/ColorDrawable;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/android/launcher3/Hotseat;->xb:Landroid/graphics/drawable/ColorDrawable;

    return-object p0
.end method


# virtual methods
.method U(I)I
    .locals 1

    .line 110
    iget-boolean v0, p0, Lcom/android/launcher3/Hotseat;->wZ:Z

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    :cond_0
    return p1
.end method

.method V(I)I
    .locals 1

    .line 114
    iget-boolean v0, p0, Lcom/android/launcher3/Hotseat;->wZ:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/Hotseat;->wY:Lcom/android/launcher3/CellLayout;

    invoke-virtual {v0}, Lcom/android/launcher3/CellLayout;->getCountY()I

    move-result v0

    add-int/lit8 p1, p1, 0x1

    sub-int/2addr v0, p1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public a(Landroid/view/View;Lcom/android/launcher3/aa;Ldef/hl$f;Ldef/hl$f;)V
    .locals 0

    .line 198
    iget p1, p2, Lcom/android/launcher3/aa;->tN:I

    iput p1, p3, Ldef/hl$f;->afm:I

    .line 199
    iget p1, p2, Lcom/android/launcher3/aa;->tO:I

    iput p1, p3, Ldef/hl$f;->afn:I

    const/4 p1, 0x2

    .line 200
    iput p1, p4, Ldef/hl$f;->containerType:I

    return-void
.end method

.method public a(Lcom/android/launcher3/dynamicui/b;Z)V
    .locals 0

    return-void
.end method

.method public getBackgroundDrawableColor()I
    .locals 1

    .line 245
    iget v0, p0, Lcom/android/launcher3/Hotseat;->xa:I

    return v0
.end method

.method public getLayout()Lcom/android/launcher3/CellLayout;
    .locals 1

    .line 85
    iget-object v0, p0, Lcom/android/launcher3/Hotseat;->wY:Lcom/android/launcher3/CellLayout;

    return-object v0
.end method

.method public ix()Z
    .locals 2

    .line 92
    iget-object v0, p0, Lcom/android/launcher3/Hotseat;->wY:Lcom/android/launcher3/CellLayout;

    invoke-virtual {v0}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildCount()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method iy()V
    .locals 12

    .line 132
    iget-object v0, p0, Lcom/android/launcher3/Hotseat;->wY:Lcom/android/launcher3/CellLayout;

    invoke-virtual {v0}, Lcom/android/launcher3/CellLayout;->removeAllViewsInLayout()V

    .line 136
    invoke-virtual {p0}, Lcom/android/launcher3/Hotseat;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 137
    iget-object v1, p0, Lcom/android/launcher3/Hotseat;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v1

    .line 138
    iget-object v1, v1, Lcom/android/launcher3/k;->uT:Lcom/android/launcher3/y;

    invoke-virtual {v1}, Lcom/android/launcher3/y;->iP()I

    move-result v1

    .line 140
    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    .line 141
    sget v3, Lcom/android/launcher3/ba$m;->all_apps_button:I

    iget-object v4, p0, Lcom/android/launcher3/Hotseat;->wY:Lcom/android/launcher3/CellLayout;

    const/4 v5, 0x0

    .line 142
    invoke-virtual {v2, v3, v4, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lcom/android/launcher3/Hotseat;->xd:Landroid/widget/TextView;

    .line 159
    invoke-virtual {p0}, Lcom/android/launcher3/Hotseat;->iz()V

    .line 160
    iget-object v2, p0, Lcom/android/launcher3/Hotseat;->xd:Landroid/widget/TextView;

    sget v3, Lcom/android/launcher3/ba$q;->all_apps_button_label:I

    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 161
    iget-object v0, p0, Lcom/android/launcher3/Hotseat;->xd:Landroid/widget/TextView;

    new-instance v2, Lcom/android/launcher3/s;

    invoke-direct {v2}, Lcom/android/launcher3/s;-><init>()V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 162
    iget-object v0, p0, Lcom/android/launcher3/Hotseat;->pD:Lcom/android/launcher3/Launcher;

    if-eqz v0, :cond_0

    .line 163
    iget-object v0, p0, Lcom/android/launcher3/Hotseat;->pD:Lcom/android/launcher3/Launcher;

    iget-object v2, p0, Lcom/android/launcher3/Hotseat;->xd:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Lcom/android/launcher3/Launcher;->setAllAppsButton(Landroid/view/View;)V

    .line 164
    iget-object v0, p0, Lcom/android/launcher3/Hotseat;->xd:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/android/launcher3/Hotseat;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 165
    iget-object v0, p0, Lcom/android/launcher3/Hotseat;->xd:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/android/launcher3/Hotseat;->pD:Lcom/android/launcher3/Launcher;

    iget-object v2, v2, Lcom/android/launcher3/Launcher;->AF:Ldef/ha;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 170
    :cond_0
    invoke-virtual {p0, v1}, Lcom/android/launcher3/Hotseat;->U(I)I

    move-result v0

    .line 171
    invoke-virtual {p0, v1}, Lcom/android/launcher3/Hotseat;->V(I)I

    move-result v1

    .line 172
    new-instance v10, Lcom/android/launcher3/CellLayout$LayoutParams;

    const/4 v2, 0x1

    invoke-direct {v10, v0, v1, v2, v2}, Lcom/android/launcher3/CellLayout$LayoutParams;-><init>(IIII)V

    .line 173
    iput-boolean v5, v10, Lcom/android/launcher3/CellLayout$LayoutParams;->tW:Z

    .line 174
    iget-object v6, p0, Lcom/android/launcher3/Hotseat;->wY:Lcom/android/launcher3/CellLayout;

    iget-object v7, p0, Lcom/android/launcher3/Hotseat;->xd:Landroid/widget/TextView;

    const/4 v8, -0x1

    iget-object v0, p0, Lcom/android/launcher3/Hotseat;->xd:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getId()I

    move-result v9

    const/4 v11, 0x1

    invoke-virtual/range {v6 .. v11}, Lcom/android/launcher3/CellLayout;->a(Landroid/view/View;IILcom/android/launcher3/CellLayout$LayoutParams;Z)Z

    return-void
.end method

.method public iz()V
    .locals 4

    .line 179
    invoke-virtual {p0}, Lcom/android/launcher3/Hotseat;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "settings_key_dock_bar"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/mimikko/common/utils/h;->d(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    .line 180
    invoke-static {v0}, Lcom/mimikko/common/config/enums/Docks;->from(I)Lcom/mimikko/common/config/enums/Docks;

    move-result-object v0

    .line 181
    invoke-virtual {p0}, Lcom/android/launcher3/Hotseat;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0}, Lcom/mimikko/common/config/enums/Docks;->getResId()I

    move-result v0

    invoke-static {v1, v0}, Ldef/bgo;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 182
    iget-object v1, p0, Lcom/android/launcher3/Hotseat;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v1

    .line 183
    iget v3, v1, Lcom/android/launcher3/k;->vy:I

    iget v1, v1, Lcom/android/launcher3/k;->vy:I

    invoke-virtual {v0, v2, v2, v3, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 184
    iget-object v1, p0, Lcom/android/launcher3/Hotseat;->xd:Landroid/widget/TextView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0, v2, v2}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method protected onFinishInflate()V
    .locals 3

    .line 119
    invoke-super {p0}, Landroid/widget/FrameLayout;->onFinishInflate()V

    .line 120
    iget-object v0, p0, Lcom/android/launcher3/Hotseat;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v0

    .line 121
    sget v1, Lcom/android/launcher3/ba$j;->layout:I

    invoke-virtual {p0, v1}, Lcom/android/launcher3/Hotseat;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/CellLayout;

    iput-object v1, p0, Lcom/android/launcher3/Hotseat;->wY:Lcom/android/launcher3/CellLayout;

    .line 122
    invoke-virtual {v0}, Lcom/android/launcher3/k;->ih()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    .line 123
    iget-object v1, p0, Lcom/android/launcher3/Hotseat;->wY:Lcom/android/launcher3/CellLayout;

    iget-object v0, v0, Lcom/android/launcher3/k;->uT:Lcom/android/launcher3/y;

    iget v0, v0, Lcom/android/launcher3/y;->numHotseatIcons:I

    invoke-virtual {v1, v2, v0}, Lcom/android/launcher3/CellLayout;->setGridSize(II)V

    goto :goto_0

    .line 125
    :cond_0
    iget-object v1, p0, Lcom/android/launcher3/Hotseat;->wY:Lcom/android/launcher3/CellLayout;

    iget-object v0, v0, Lcom/android/launcher3/k;->uT:Lcom/android/launcher3/y;

    iget v0, v0, Lcom/android/launcher3/y;->numHotseatIcons:I

    invoke-virtual {v1, v0, v2}, Lcom/android/launcher3/CellLayout;->setGridSize(II)V

    .line 128
    :goto_0
    invoke-virtual {p0}, Lcom/android/launcher3/Hotseat;->iy()V

    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 193
    iget-object p1, p0, Lcom/android/launcher3/Hotseat;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->jt()Lcom/android/launcher3/Workspace;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/launcher3/Workspace;->nn()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method

.method public p(II)I
    .locals 1

    .line 105
    iget-boolean v0, p0, Lcom/android/launcher3/Hotseat;->wZ:Z

    if-eqz v0, :cond_0

    iget-object p1, p0, Lcom/android/launcher3/Hotseat;->wY:Lcom/android/launcher3/CellLayout;

    invoke-virtual {p1}, Lcom/android/launcher3/CellLayout;->getCountY()I

    move-result p1

    sub-int/2addr p1, p2

    add-int/lit8 p1, p1, -0x1

    :cond_0
    return p1
.end method

.method public setBackgroundTransparent(Z)V
    .locals 1

    if-eqz p1, :cond_0

    .line 238
    iget-object p1, p0, Lcom/android/launcher3/Hotseat;->xb:Landroid/graphics/drawable/ColorDrawable;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/ColorDrawable;->setAlpha(I)V

    goto :goto_0

    .line 240
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/Hotseat;->xb:Landroid/graphics/drawable/ColorDrawable;

    const/16 v0, 0xff

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/ColorDrawable;->setAlpha(I)V

    :goto_0
    return-void
.end method

.method public setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
    .locals 1

    .line 100
    iget-object v0, p0, Lcom/android/launcher3/Hotseat;->wY:Lcom/android/launcher3/CellLayout;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/CellLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method
