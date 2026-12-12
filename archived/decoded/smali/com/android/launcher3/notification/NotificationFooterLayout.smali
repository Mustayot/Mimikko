.class public Lcom/android/launcher3/notification/NotificationFooterLayout;
.super Landroid/widget/FrameLayout;
.source "NotificationFooterLayout.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/notification/NotificationFooterLayout$a;
    }
.end annotation


# static fields
.field private static final KM:Landroid/graphics/Rect;

.field private static final afE:I = 0x5


# instance fields
.field private final afF:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/launcher3/notification/b;",
            ">;"
        }
    .end annotation
.end field

.field private final afG:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/launcher3/notification/b;",
            ">;"
        }
    .end annotation
.end field

.field private final afH:Z

.field afI:Landroid/widget/FrameLayout$LayoutParams;

.field private afJ:Landroid/view/View;

.field private afK:Landroid/widget/LinearLayout;

.field private xa:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 58
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    sput-object v0, Lcom/android/launcher3/notification/NotificationFooterLayout;->KM:Landroid/graphics/Rect;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 70
    invoke-direct {p0, p1, v0, v1}, Lcom/android/launcher3/notification/NotificationFooterLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 74
    invoke-direct {p0, p1, p2, v0}, Lcom/android/launcher3/notification/NotificationFooterLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2

    .line 78
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 60
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/notification/NotificationFooterLayout;->afF:Ljava/util/List;

    .line 61
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/notification/NotificationFooterLayout;->afG:Ljava/util/List;

    .line 80
    invoke-virtual {p0}, Lcom/android/launcher3/notification/NotificationFooterLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 81
    invoke-static {p1}, Lcom/android/launcher3/bf;->b(Landroid/content/res/Resources;)Z

    move-result p2

    iput-boolean p2, p0, Lcom/android/launcher3/notification/NotificationFooterLayout;->afH:Z

    .line 83
    sget p2, Lcom/android/launcher3/ba$g;->notification_footer_icon_size:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    .line 84
    new-instance p3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p3, p2, p2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    iput-object p3, p0, Lcom/android/launcher3/notification/NotificationFooterLayout;->afI:Landroid/widget/FrameLayout$LayoutParams;

    .line 85
    iget-object p3, p0, Lcom/android/launcher3/notification/NotificationFooterLayout;->afI:Landroid/widget/FrameLayout$LayoutParams;

    const/16 v0, 0x10

    iput v0, p3, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 88
    sget p3, Lcom/android/launcher3/ba$g;->notification_footer_icon_row_padding:I

    invoke-virtual {p1, p3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p3

    .line 89
    sget v0, Lcom/android/launcher3/ba$g;->horizontal_ellipsis_offset:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    sget v1, Lcom/android/launcher3/ba$g;->horizontal_ellipsis_size:I

    .line 90
    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    add-int/2addr v0, v1

    .line 91
    sget v1, Lcom/android/launcher3/ba$g;->bg_popup_item_width:I

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    sub-int/2addr p1, p3

    sub-int/2addr p1, v0

    mul-int/lit8 p2, p2, 0x5

    sub-int/2addr p1, p2

    .line 94
    iget-object p2, p0, Lcom/android/launcher3/notification/NotificationFooterLayout;->afI:Landroid/widget/FrameLayout$LayoutParams;

    div-int/lit8 p1, p1, 0x5

    invoke-virtual {p2, p1}, Landroid/widget/FrameLayout$LayoutParams;->setMarginStart(I)V

    return-void
.end method

.method private S(Landroid/view/View;)V
    .locals 4

    .line 197
    iget-object v0, p0, Lcom/android/launcher3/notification/NotificationFooterLayout;->afK:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 198
    iget-object v0, p0, Lcom/android/launcher3/notification/NotificationFooterLayout;->afF:Ljava/util/List;

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/notification/b;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 199
    invoke-direct {p0}, Lcom/android/launcher3/notification/NotificationFooterLayout;->rO()V

    .line 200
    iget-object p1, p0, Lcom/android/launcher3/notification/NotificationFooterLayout;->afK:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p1

    if-nez p1, :cond_0

    .line 203
    invoke-virtual {p0}, Lcom/android/launcher3/notification/NotificationFooterLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object p1

    .line 202
    invoke-static {p1}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->h(Lcom/android/launcher3/Launcher;)Lcom/android/launcher3/popup/PopupContainerWithArrow;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 205
    invoke-virtual {p0}, Lcom/android/launcher3/notification/NotificationFooterLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/android/launcher3/ba$g;->notification_empty_footer_height:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 207
    invoke-virtual {p0}, Lcom/android/launcher3/notification/NotificationFooterLayout;->getHeight()I

    move-result v1

    sub-int/2addr v1, v0

    .line 208
    invoke-virtual {p0}, Lcom/android/launcher3/notification/NotificationFooterLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/android/launcher3/ba$k;->config_removeNotificationViewDuration:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    .line 207
    invoke-virtual {p1, v1, v2}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->T(II)Landroid/animation/Animator;

    move-result-object p1

    .line 209
    new-instance v1, Lcom/android/launcher3/notification/NotificationFooterLayout$2;

    invoke-direct {v1, p0, v0}, Lcom/android/launcher3/notification/NotificationFooterLayout$2;-><init>(Lcom/android/launcher3/notification/NotificationFooterLayout;I)V

    invoke-virtual {p1, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 219
    invoke-virtual {p1}, Landroid/animation/Animator;->start()V

    :cond_0
    return-void
.end method

.method static synthetic a(Lcom/android/launcher3/notification/NotificationFooterLayout;Landroid/view/View;)V
    .locals 0

    .line 50
    invoke-direct {p0, p1}, Lcom/android/launcher3/notification/NotificationFooterLayout;->S(Landroid/view/View;)V

    return-void
.end method

.method private c(Lcom/android/launcher3/notification/b;)Landroid/view/View;
    .locals 3

    .line 140
    new-instance v0, Landroid/view/View;

    invoke-virtual {p0}, Lcom/android/launcher3/notification/NotificationFooterLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 141
    invoke-virtual {p0}, Lcom/android/launcher3/notification/NotificationFooterLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/android/launcher3/notification/NotificationFooterLayout;->xa:I

    invoke-virtual {p1, v1, v2}, Lcom/android/launcher3/notification/b;->g(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 142
    invoke-virtual {v0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 143
    invoke-virtual {v0, p1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const/4 p1, 0x2

    .line 144
    invoke-virtual {v0, p1}, Landroid/view/View;->setImportantForAccessibility(I)V

    .line 145
    iget-object p1, p0, Lcom/android/launcher3/notification/NotificationFooterLayout;->afK:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/android/launcher3/notification/NotificationFooterLayout;->afI:Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private rO()V
    .locals 2

    .line 132
    iget-object v0, p0, Lcom/android/launcher3/notification/NotificationFooterLayout;->afJ:Landroid/view/View;

    iget-object v1, p0, Lcom/android/launcher3/notification/NotificationFooterLayout;->afG:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x8

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method


# virtual methods
.method public a(Landroid/graphics/Rect;Lcom/android/launcher3/notification/NotificationFooterLayout$a;)V
    .locals 9

    .line 151
    invoke-static {}, Lcom/android/launcher3/ac;->kt()Landroid/animation/AnimatorSet;

    move-result-object v0

    .line 152
    iget-object v1, p0, Lcom/android/launcher3/notification/NotificationFooterLayout;->afK:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/android/launcher3/notification/NotificationFooterLayout;->afK:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 154
    sget-object v2, Lcom/android/launcher3/notification/NotificationFooterLayout;->KM:Landroid/graphics/Rect;

    if-eqz v1, :cond_0

    .line 156
    invoke-virtual {v1, v2}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 158
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v4, v5

    .line 159
    new-instance v5, Ldef/gn;

    invoke-direct {v5}, Ldef/gn;-><init>()V

    .line 160
    invoke-virtual {v5, v4}, Ldef/gn;->P(F)Ldef/gn;

    move-result-object v5

    iget p1, p1, Landroid/graphics/Rect;->top:I

    iget v6, v2, Landroid/graphics/Rect;->top:I

    sub-int/2addr p1, v6

    int-to-float p1, p1

    .line 161
    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v6

    int-to-float v6, v6

    mul-float v6, v6, v4

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v6, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v6, v2

    add-float/2addr p1, v6

    .line 160
    invoke-virtual {v5, p1}, Ldef/gn;->M(F)Ldef/gn;

    move-result-object p1

    .line 161
    invoke-virtual {p1}, Ldef/gn;->oC()[Landroid/animation/PropertyValuesHolder;

    move-result-object p1

    .line 159
    invoke-static {v1, p1}, Lcom/android/launcher3/ac;->a(Landroid/view/View;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object p1

    .line 162
    new-instance v2, Lcom/android/launcher3/notification/NotificationFooterLayout$1;

    invoke-direct {v2, p0, p2, v1}, Lcom/android/launcher3/notification/NotificationFooterLayout$1;-><init>(Lcom/android/launcher3/notification/NotificationFooterLayout;Lcom/android/launcher3/notification/NotificationFooterLayout$a;Landroid/view/View;)V

    invoke-virtual {p1, v2}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 169
    invoke-virtual {v0, p1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 172
    iget-object p1, p0, Lcom/android/launcher3/notification/NotificationFooterLayout;->afI:Landroid/widget/FrameLayout$LayoutParams;

    iget p1, p1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    iget-object p2, p0, Lcom/android/launcher3/notification/NotificationFooterLayout;->afI:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p2}, Landroid/widget/FrameLayout$LayoutParams;->getMarginStart()I

    move-result p2

    add-int/2addr p1, p2

    .line 173
    iget-boolean p2, p0, Lcom/android/launcher3/notification/NotificationFooterLayout;->afH:Z

    if-eqz p2, :cond_1

    neg-int p1, p1

    .line 176
    :cond_1
    iget-object p2, p0, Lcom/android/launcher3/notification/NotificationFooterLayout;->afG:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p2

    const/4 v1, 0x0

    if-nez p2, :cond_2

    .line 177
    iget-object p2, p0, Lcom/android/launcher3/notification/NotificationFooterLayout;->afG:Ljava/util/List;

    invoke-interface {p2, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/launcher3/notification/b;

    .line 178
    iget-object v2, p0, Lcom/android/launcher3/notification/NotificationFooterLayout;->afF:Ljava/util/List;

    invoke-interface {v2, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 179
    invoke-direct {p0, p2}, Lcom/android/launcher3/notification/NotificationFooterLayout;->c(Lcom/android/launcher3/notification/b;)Landroid/view/View;

    move-result-object p2

    .line 180
    sget-object v2, Lcom/android/launcher3/notification/NotificationFooterLayout;->ALPHA:Landroid/util/Property;

    const/4 v4, 0x2

    new-array v4, v4, [F

    fill-array-data v4, :array_0

    invoke-static {p2, v2, v4}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 182
    :cond_2
    iget-object p2, p0, Lcom/android/launcher3/notification/NotificationFooterLayout;->afK:Landroid/widget/LinearLayout;

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p2

    sub-int/2addr p2, v3

    .line 185
    new-instance v2, Ldef/go;

    sget-object v4, Lcom/android/launcher3/notification/NotificationFooterLayout;->TRANSLATION_X:Landroid/util/Property;

    const/4 v5, 0x0

    .line 186
    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    invoke-direct {v2, v4, v5}, Ldef/go;-><init>(Landroid/util/Property;Ljava/lang/Object;)V

    const/4 v4, 0x0

    :goto_0
    if-ge v4, p2, :cond_3

    .line 188
    iget-object v5, p0, Lcom/android/launcher3/notification/NotificationFooterLayout;->afK:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 189
    sget-object v6, Lcom/android/launcher3/notification/NotificationFooterLayout;->TRANSLATION_X:Landroid/util/Property;

    new-array v7, v3, [F

    int-to-float v8, p1

    aput v8, v7, v1

    invoke-static {v5, v6, v7}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v5

    .line 190
    invoke-virtual {v5, v2}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 191
    invoke-virtual {v0, v5}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 193
    :cond_3
    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public b(Lcom/android/launcher3/notification/b;)V
    .locals 2

    .line 110
    iget-object v0, p0, Lcom/android/launcher3/notification/NotificationFooterLayout;->afF:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x5

    if-ge v0, v1, :cond_0

    .line 111
    iget-object v0, p0, Lcom/android/launcher3/notification/NotificationFooterLayout;->afF:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 113
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/notification/NotificationFooterLayout;->afG:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_0
    return-void
.end method

.method public o(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 225
    invoke-virtual {p0}, Lcom/android/launcher3/notification/NotificationFooterLayout;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/android/launcher3/notification/NotificationFooterLayout;->afK:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 228
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/notification/NotificationFooterLayout;->afG:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 229
    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 230
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/notification/b;

    iget-object v1, v1, Lcom/android/launcher3/notification/b;->afQ:Ljava/lang/String;

    invoke-interface {p1, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 231
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    .line 234
    :cond_2
    iget-object v0, p0, Lcom/android/launcher3/notification/NotificationFooterLayout;->afK:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_1
    if-ltz v0, :cond_4

    .line 235
    iget-object v1, p0, Lcom/android/launcher3/notification/NotificationFooterLayout;->afK:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 236
    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/notification/b;

    .line 237
    iget-object v2, v2, Lcom/android/launcher3/notification/b;->afQ:Ljava/lang/String;

    invoke-interface {p1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 238
    invoke-direct {p0, v1}, Lcom/android/launcher3/notification/NotificationFooterLayout;->S(Landroid/view/View;)V

    :cond_3
    add-int/lit8 v0, v0, -0x1

    goto :goto_1

    :cond_4
    return-void

    :cond_5
    :goto_2
    return-void
.end method

.method protected onFinishInflate()V
    .locals 1

    .line 99
    invoke-super {p0}, Landroid/widget/FrameLayout;->onFinishInflate()V

    .line 100
    sget v0, Lcom/android/launcher3/ba$j;->overflow:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/notification/NotificationFooterLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/notification/NotificationFooterLayout;->afJ:Landroid/view/View;

    .line 101
    sget v0, Lcom/android/launcher3/ba$j;->icon_row:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/notification/NotificationFooterLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/android/launcher3/notification/NotificationFooterLayout;->afK:Landroid/widget/LinearLayout;

    .line 102
    invoke-virtual {p0}, Lcom/android/launcher3/notification/NotificationFooterLayout;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/ColorDrawable;->getColor()I

    move-result v0

    iput v0, p0, Lcom/android/launcher3/notification/NotificationFooterLayout;->xa:I

    return-void
.end method

.method public rN()V
    .locals 2

    .line 122
    iget-object v0, p0, Lcom/android/launcher3/notification/NotificationFooterLayout;->afK:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    const/4 v0, 0x0

    .line 124
    :goto_0
    iget-object v1, p0, Lcom/android/launcher3/notification/NotificationFooterLayout;->afF:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 125
    iget-object v1, p0, Lcom/android/launcher3/notification/NotificationFooterLayout;->afF:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/notification/b;

    .line 126
    invoke-direct {p0, v1}, Lcom/android/launcher3/notification/NotificationFooterLayout;->c(Lcom/android/launcher3/notification/b;)Landroid/view/View;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 128
    :cond_0
    invoke-direct {p0}, Lcom/android/launcher3/notification/NotificationFooterLayout;->rO()V

    return-void
.end method
