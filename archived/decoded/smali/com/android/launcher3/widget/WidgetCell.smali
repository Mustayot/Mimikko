.class public Lcom/android/launcher3/widget/WidgetCell;
.super Landroid/widget/LinearLayout;
.source "WidgetCell.java"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# static fields
.field private static final DEBUG:Z = false

.field private static final TAG:Ljava/lang/String; = "WidgetCell"

.field private static final aoJ:I = 0x5a

.field private static final aoK:F = 2.6f

.field private static final aoL:F = 0.8f


# instance fields
.field protected final JX:Lcom/android/launcher3/BaseActivity;

.field protected aoM:I

.field private aoN:I

.field private aoO:Lcom/android/launcher3/widget/WidgetImageView;

.field private aoP:Landroid/widget/TextView;

.field private aoQ:Landroid/widget/TextView;

.field protected aoR:Lcom/android/launcher3/model/p;

.field private aoS:Lcom/android/launcher3/bh;

.field protected aoT:Landroid/os/CancellationSignal;

.field private aoU:Z

.field private ry:Lcom/android/launcher3/bd;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 81
    invoke-direct {p0, p1, v0}, Lcom/android/launcher3/widget/WidgetCell;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 85
    invoke-direct {p0, p1, p2, v0}, Lcom/android/launcher3/widget/WidgetCell;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 89
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x1

    .line 76
    iput-boolean p2, p0, Lcom/android/launcher3/widget/WidgetCell;->aoU:Z

    .line 91
    invoke-static {p1}, Lcom/android/launcher3/BaseActivity;->K(Landroid/content/Context;)Lcom/android/launcher3/BaseActivity;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/widget/WidgetCell;->JX:Lcom/android/launcher3/BaseActivity;

    .line 92
    new-instance p1, Lcom/android/launcher3/bd;

    new-instance p2, Lcom/android/launcher3/bc;

    invoke-direct {p2, p0}, Lcom/android/launcher3/bc;-><init>(Landroid/view/View;)V

    invoke-direct {p1, p2, p0}, Lcom/android/launcher3/bd;-><init>(Lcom/android/launcher3/bd$a;Landroid/view/View;)V

    iput-object p1, p0, Lcom/android/launcher3/widget/WidgetCell;->ry:Lcom/android/launcher3/bd;

    .line 94
    invoke-direct {p0}, Lcom/android/launcher3/widget/WidgetCell;->tx()V

    const/4 p1, 0x0

    .line 95
    invoke-virtual {p0, p1}, Lcom/android/launcher3/widget/WidgetCell;->setWillNotDraw(Z)V

    .line 96
    invoke-virtual {p0, p1}, Lcom/android/launcher3/widget/WidgetCell;->setClipToPadding(Z)V

    .line 97
    iget-object p1, p0, Lcom/android/launcher3/widget/WidgetCell;->JX:Lcom/android/launcher3/BaseActivity;

    invoke-virtual {p1}, Lcom/android/launcher3/BaseActivity;->gU()Landroid/view/View$AccessibilityDelegate;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/launcher3/widget/WidgetCell;->setAccessibilityDelegate(Landroid/view/View$AccessibilityDelegate;)V

    return-void
.end method

.method private getTagToString()Ljava/lang/String;
    .locals 1

    .line 207
    invoke-virtual {p0}, Lcom/android/launcher3/widget/WidgetCell;->getTag()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Lcom/android/launcher3/widget/b;

    if-nez v0, :cond_1

    .line 208
    invoke-virtual {p0}, Lcom/android/launcher3/widget/WidgetCell;->getTag()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Lcom/android/launcher3/widget/a;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, ""

    return-object v0

    .line 209
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/android/launcher3/widget/WidgetCell;->getTag()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private tx()V
    .locals 2

    .line 101
    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetCell;->JX:Lcom/android/launcher3/BaseActivity;

    invoke-virtual {v0}, Lcom/android/launcher3/BaseActivity;->gT()Lcom/android/launcher3/k;

    move-result-object v0

    .line 102
    iget v0, v0, Lcom/android/launcher3/k;->vC:I

    int-to-float v0, v0

    const v1, 0x40266666    # 2.6f

    mul-float v0, v0, v1

    float-to-int v0, v0

    iput v0, p0, Lcom/android/launcher3/widget/WidgetCell;->aoN:I

    .line 103
    iget v0, p0, Lcom/android/launcher3/widget/WidgetCell;->aoN:I

    int-to-float v0, v0

    const v1, 0x3f4ccccd    # 0.8f

    mul-float v0, v0, v1

    float-to-int v0, v0

    iput v0, p0, Lcom/android/launcher3/widget/WidgetCell;->aoM:I

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/model/p;Lcom/android/launcher3/bh;)V
    .locals 8

    .line 134
    iput-object p1, p0, Lcom/android/launcher3/widget/WidgetCell;->aoR:Lcom/android/launcher3/model/p;

    .line 135
    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetCell;->aoP:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/android/launcher3/widget/WidgetCell;->aoR:Lcom/android/launcher3/model/p;

    iget-object v1, v1, Lcom/android/launcher3/model/p;->label:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 136
    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetCell;->aoQ:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/android/launcher3/widget/WidgetCell;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/android/launcher3/ba$q;->widget_dims_format:I

    const/4 v3, 0x2

    new-array v4, v3, [Ljava/lang/Object;

    iget-object v5, p0, Lcom/android/launcher3/widget/WidgetCell;->aoR:Lcom/android/launcher3/model/p;

    iget v5, v5, Lcom/android/launcher3/model/p;->spanX:I

    .line 137
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v4, v6

    iget-object v5, p0, Lcom/android/launcher3/widget/WidgetCell;->aoR:Lcom/android/launcher3/model/p;

    iget v5, v5, Lcom/android/launcher3/model/p;->spanY:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v7, 0x1

    aput-object v5, v4, v7

    .line 136
    invoke-virtual {v1, v2, v4}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 138
    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetCell;->aoQ:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/android/launcher3/widget/WidgetCell;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/android/launcher3/ba$q;->widget_accessible_dims_format:I

    new-array v3, v3, [Ljava/lang/Object;

    iget-object v4, p0, Lcom/android/launcher3/widget/WidgetCell;->aoR:Lcom/android/launcher3/model/p;

    iget v4, v4, Lcom/android/launcher3/model/p;->spanX:I

    .line 139
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v6

    iget-object v4, p0, Lcom/android/launcher3/widget/WidgetCell;->aoR:Lcom/android/launcher3/model/p;

    iget v4, v4, Lcom/android/launcher3/model/p;->spanY:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v7

    .line 138
    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 140
    iput-object p2, p0, Lcom/android/launcher3/widget/WidgetCell;->aoS:Lcom/android/launcher3/bh;

    .line 142
    iget-object p2, p1, Lcom/android/launcher3/model/p;->afh:Lcom/android/launcher3/compat/q;

    if-eqz p2, :cond_0

    .line 143
    new-instance p2, Lcom/android/launcher3/widget/a;

    iget-object p1, p1, Lcom/android/launcher3/model/p;->afh:Lcom/android/launcher3/compat/q;

    invoke-direct {p2, p1}, Lcom/android/launcher3/widget/a;-><init>(Lcom/android/launcher3/compat/q;)V

    invoke-virtual {p0, p2}, Lcom/android/launcher3/widget/WidgetCell;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 145
    :cond_0
    new-instance p2, Lcom/android/launcher3/widget/b;

    iget-object p1, p1, Lcom/android/launcher3/model/p;->afg:Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    invoke-direct {p2, p1}, Lcom/android/launcher3/widget/b;-><init>(Lcom/android/launcher3/LauncherAppWidgetProviderInfo;)V

    invoke-virtual {p0, p2}, Lcom/android/launcher3/widget/WidgetCell;->setTag(Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method public aV(Z)V
    .locals 7

    .line 180
    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetCell;->aoT:Landroid/os/CancellationSignal;

    if-eqz v0, :cond_0

    return-void

    .line 183
    :cond_0
    iget-object v1, p0, Lcom/android/launcher3/widget/WidgetCell;->aoS:Lcom/android/launcher3/bh;

    iget-object v2, p0, Lcom/android/launcher3/widget/WidgetCell;->aoR:Lcom/android/launcher3/model/p;

    iget v3, p0, Lcom/android/launcher3/widget/WidgetCell;->aoM:I

    iget v4, p0, Lcom/android/launcher3/widget/WidgetCell;->aoM:I

    move-object v5, p0

    move v6, p1

    invoke-virtual/range {v1 .. v6}, Lcom/android/launcher3/bh;->a(Lcom/android/launcher3/model/p;IILcom/android/launcher3/widget/WidgetCell;Z)Landroid/os/CancellationSignal;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/widget/WidgetCell;->aoT:Landroid/os/CancellationSignal;

    return-void
.end method

.method public b(Landroid/graphics/Bitmap;Z)V
    .locals 3

    if-eqz p1, :cond_1

    .line 163
    iget-object p2, p0, Lcom/android/launcher3/widget/WidgetCell;->aoO:Lcom/android/launcher3/widget/WidgetImageView;

    .line 164
    invoke-virtual {p0}, Lcom/android/launcher3/widget/WidgetCell;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/graphics/DrawableFactory;->get(Landroid/content/Context;)Lcom/android/launcher3/graphics/DrawableFactory;

    move-result-object v0

    iget-object v1, p0, Lcom/android/launcher3/widget/WidgetCell;->aoR:Lcom/android/launcher3/model/p;

    iget-object v1, v1, Lcom/android/launcher3/model/p;->yl:Landroid/os/UserHandle;

    invoke-virtual {p0}, Lcom/android/launcher3/widget/WidgetCell;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/android/launcher3/graphics/DrawableFactory;->getBadgeForUser(Landroid/os/UserHandle;Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 163
    invoke-virtual {p2, p1, v0}, Lcom/android/launcher3/widget/WidgetImageView;->setBitmap(Landroid/graphics/Bitmap;Landroid/graphics/drawable/Drawable;)V

    .line 165
    iget-boolean p1, p0, Lcom/android/launcher3/widget/WidgetCell;->aoU:Z

    const/high16 p2, 0x3f800000    # 1.0f

    if-eqz p1, :cond_0

    .line 166
    iget-object p1, p0, Lcom/android/launcher3/widget/WidgetCell;->aoO:Lcom/android/launcher3/widget/WidgetImageView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/android/launcher3/widget/WidgetImageView;->setAlpha(F)V

    .line 167
    iget-object p1, p0, Lcom/android/launcher3/widget/WidgetCell;->aoO:Lcom/android/launcher3/widget/WidgetImageView;

    invoke-virtual {p1}, Lcom/android/launcher3/widget/WidgetImageView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 168
    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0x5a

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    goto :goto_0

    .line 170
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/widget/WidgetCell;->aoO:Lcom/android/launcher3/widget/WidgetImageView;

    invoke-virtual {p1, p2}, Lcom/android/launcher3/widget/WidgetImageView;->setAlpha(F)V

    :cond_1
    :goto_0
    return-void
.end method

.method public clear()V
    .locals 2

    .line 122
    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetCell;->aoO:Lcom/android/launcher3/widget/WidgetImageView;

    invoke-virtual {v0}, Lcom/android/launcher3/widget/WidgetImageView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 123
    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetCell;->aoO:Lcom/android/launcher3/widget/WidgetImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Lcom/android/launcher3/widget/WidgetImageView;->setBitmap(Landroid/graphics/Bitmap;Landroid/graphics/drawable/Drawable;)V

    .line 124
    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetCell;->aoP:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 125
    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetCell;->aoQ:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 127
    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetCell;->aoT:Landroid/os/CancellationSignal;

    if-eqz v0, :cond_0

    .line 128
    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetCell;->aoT:Landroid/os/CancellationSignal;

    invoke-virtual {v0}, Landroid/os/CancellationSignal;->cancel()V

    .line 129
    iput-object v1, p0, Lcom/android/launcher3/widget/WidgetCell;->aoT:Landroid/os/CancellationSignal;

    :cond_0
    return-void
.end method

.method public getAccessibilityClassName()Ljava/lang/CharSequence;
    .locals 1

    .line 222
    const-class v0, Lcom/android/launcher3/widget/WidgetCell;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getWidgetView()Lcom/android/launcher3/widget/WidgetImageView;
    .locals 1

    .line 150
    iget-object v0, p0, Lcom/android/launcher3/widget/WidgetCell;->aoO:Lcom/android/launcher3/widget/WidgetImageView;

    return-object v0
.end method

.method public j(Landroid/graphics/Bitmap;)V
    .locals 1

    const/4 v0, 0x1

    .line 158
    invoke-virtual {p0, p1, v0}, Lcom/android/launcher3/widget/WidgetCell;->b(Landroid/graphics/Bitmap;Z)V

    return-void
.end method

.method protected onFinishInflate()V
    .locals 1

    .line 108
    invoke-super {p0}, Landroid/widget/LinearLayout;->onFinishInflate()V

    .line 110
    sget v0, Lcom/android/launcher3/ba$j;->widget_preview:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/widget/WidgetCell;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/widget/WidgetImageView;

    iput-object v0, p0, Lcom/android/launcher3/widget/WidgetCell;->aoO:Lcom/android/launcher3/widget/WidgetImageView;

    .line 111
    sget v0, Lcom/android/launcher3/ba$j;->widget_name:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/widget/WidgetCell;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/launcher3/widget/WidgetCell;->aoP:Landroid/widget/TextView;

    .line 112
    sget v0, Lcom/android/launcher3/ba$j;->widget_dims:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/widget/WidgetCell;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/launcher3/widget/WidgetCell;->aoQ:Landroid/widget/TextView;

    return-void
.end method

.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 190
    invoke-virtual {p0, p0}, Lcom/android/launcher3/widget/WidgetCell;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 191
    invoke-virtual {p0}, Lcom/android/launcher3/widget/WidgetCell;->pF()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 196
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    .line 197
    iget-object v1, p0, Lcom/android/launcher3/widget/WidgetCell;->ry:Lcom/android/launcher3/bd;

    invoke-virtual {v1, p1}, Lcom/android/launcher3/bd;->l(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    return v0
.end method

.method public pF()V
    .locals 1

    const/4 v0, 0x1

    .line 176
    invoke-virtual {p0, v0}, Lcom/android/launcher3/widget/WidgetCell;->aV(Z)V

    return-void
.end method

.method public setAnimatePreview(Z)V
    .locals 0

    .line 154
    iput-boolean p1, p0, Lcom/android/launcher3/widget/WidgetCell;->aoU:Z

    return-void
.end method

.method public setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    .locals 1

    .line 216
    iget v0, p0, Lcom/android/launcher3/widget/WidgetCell;->aoN:I

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 217
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method
