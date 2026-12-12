.class public Lcom/android/launcher3/shortcuts/ShortcutsItemView;
.super Lcom/android/launcher3/popup/PopupItemView;
.source "ShortcutsItemView.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;
.implements Landroid/view/View$OnTouchListener;
.implements Ldef/he$a;


# static fields
.field private static final TAG:Ljava/lang/String; = "ShortcutsItem"


# instance fields
.field private ajq:Landroid/widget/LinearLayout;

.field private ajr:Landroid/widget/LinearLayout;

.field private final ajs:Landroid/graphics/Point;

.field private final ajt:Landroid/graphics/Point;

.field private final aju:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/launcher3/shortcuts/DeepShortcutView;",
            ">;"
        }
    .end annotation
.end field

.field private final ajv:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private ajw:I

.field private mContent:Landroid/widget/LinearLayout;

.field private pD:Lcom/android/launcher3/Launcher;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 73
    invoke-direct {p0, p1, v0, v1}, Lcom/android/launcher3/shortcuts/ShortcutsItemView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 77
    invoke-direct {p0, p1, p2, v0}, Lcom/android/launcher3/shortcuts/ShortcutsItemView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 81
    invoke-direct {p0, p1, p2, p3}, Lcom/android/launcher3/popup/PopupItemView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 65
    new-instance p2, Landroid/graphics/Point;

    invoke-direct {p2}, Landroid/graphics/Point;-><init>()V

    iput-object p2, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajs:Landroid/graphics/Point;

    .line 66
    new-instance p2, Landroid/graphics/Point;

    invoke-direct {p2}, Landroid/graphics/Point;-><init>()V

    iput-object p2, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajt:Landroid/graphics/Point;

    .line 67
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->aju:Ljava/util/List;

    .line 68
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajv:Ljava/util/List;

    .line 83
    invoke-static {p1}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->pD:Lcom/android/launcher3/Launcher;

    return-void
.end method

.method private a(Landroid/view/View;Lcom/android/launcher3/popup/PopupPopulator$Item;I)V
    .locals 4

    .line 137
    sget-object v0, Lcom/android/launcher3/popup/PopupPopulator$Item;->SHORTCUT:Lcom/android/launcher3/popup/PopupPopulator$Item;

    if-ne p2, v0, :cond_0

    .line 138
    iget-object v0, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->aju:Ljava/util/List;

    move-object v1, p1

    check-cast v1, Lcom/android/launcher3/shortcuts/DeepShortcutView;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 140
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajv:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 142
    :goto_0
    sget-object v0, Lcom/android/launcher3/popup/PopupPopulator$Item;->SYSTEM_SHORTCUT_ICON:Lcom/android/launcher3/popup/PopupPopulator$Item;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne p2, v0, :cond_4

    .line 144
    iget-object p2, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajr:Landroid/widget/LinearLayout;

    if-nez p2, :cond_3

    .line 145
    iget-object p2, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p2}, Lcom/android/launcher3/Launcher;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lcom/android/launcher3/ba$m;->system_shortcut_icons:I

    iget-object v3, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->mContent:Landroid/widget/LinearLayout;

    invoke-virtual {p2, v0, v3, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/LinearLayout;

    iput-object p2, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajr:Landroid/widget/LinearLayout;

    .line 147
    iget-object p2, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajq:Landroid/widget/LinearLayout;

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p2

    if-lez p2, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    .line 148
    :goto_1
    iget-object p2, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->mContent:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajr:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_2

    const/4 v2, -0x1

    :cond_2
    invoke-virtual {p2, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    .line 150
    :cond_3
    iget-object p2, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajr:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p1, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    goto :goto_2

    .line 152
    :cond_4
    iget-object p2, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajq:Landroid/widget/LinearLayout;

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p2

    if-lez p2, :cond_5

    .line 153
    iget-object p2, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajq:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajq:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    sub-int/2addr v0, v1

    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    .line 154
    instance-of v0, p2, Lcom/android/launcher3/shortcuts/DeepShortcutView;

    if-eqz v0, :cond_5

    .line 155
    sget v0, Lcom/android/launcher3/ba$j;->divider:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2, v2}, Landroid/view/View;->setVisibility(I)V

    .line 158
    :cond_5
    iget-object p2, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajq:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p1, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    :goto_2
    return-void
.end method

.method private e(Landroid/view/View;I)Landroid/animation/Animator;
    .locals 4

    .line 285
    invoke-virtual {p1}, Landroid/view/View;->getTranslationY()F

    move-result v0

    .line 286
    sget-object v1, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->TRANSLATION_Y:Landroid/util/Property;

    const/4 v2, 0x2

    new-array v2, v2, [F

    int-to-float p2, p2

    add-float/2addr p2, v0

    const/4 v3, 0x0

    aput p2, v2, v3

    const/4 p2, 0x1

    aput v0, v2, p2

    invoke-static {p1, v1, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public a(Landroid/view/View;Lcom/android/launcher3/aa;Ldef/hl$f;Ldef/hl$f;)V
    .locals 0

    const/4 p1, 0x5

    .line 336
    iput p1, p3, Ldef/hl$f;->ze:I

    .line 337
    iget p1, p2, Lcom/android/launcher3/aa;->zh:I

    iput p1, p3, Ldef/hl$f;->zh:I

    const/16 p1, 0x9

    .line 338
    iput p1, p4, Ldef/hl$f;->containerType:I

    return-void
.end method

.method public a(Landroid/view/View;Lcom/android/launcher3/popup/PopupPopulator$Item;)V
    .locals 1

    const/4 v0, -0x1

    .line 133
    invoke-direct {p0, p1, p2, v0}, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->a(Landroid/view/View;Lcom/android/launcher3/popup/PopupPopulator$Item;I)V

    return-void
.end method

.method public aM(Z)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Ljava/util/List<",
            "Lcom/android/launcher3/shortcuts/DeepShortcutView;",
            ">;"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 164
    iget-object p1, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->aju:Ljava/util/List;

    invoke-static {p1}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    .line 166
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->aju:Ljava/util/List;

    return-object p1
.end method

.method public aN(Z)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 172
    iget-object p1, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajr:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_1

    .line 173
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajv:Ljava/util/List;

    invoke-static {p1}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    .line 175
    :cond_1
    iget-object p1, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajv:Ljava/util/List;

    return-object p1
.end method

.method public aO(Z)Landroid/animation/Animator;
    .locals 12

    .line 225
    iget-object v0, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajq:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-nez v0, :cond_0

    const-string p1, "ShortcutsItem"

    const-string v0, "Tried to show all shortcuts but there were no shortcuts to show"

    .line 227
    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    return-object p1

    .line 230
    :cond_0
    iget-object v1, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajq:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iget v1, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 231
    invoke-virtual {p0}, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lcom/android/launcher3/ba$g;->bg_popup_item_height:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v0, :cond_2

    .line 233
    iget-object v5, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajq:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Lcom/android/launcher3/shortcuts/DeepShortcutView;

    .line 234
    invoke-virtual {v5}, Lcom/android/launcher3/shortcuts/DeepShortcutView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    iput v3, v6, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 235
    invoke-virtual {v5}, Lcom/android/launcher3/shortcuts/DeepShortcutView;->requestLayout()V

    .line 236
    invoke-virtual {v5, v2}, Lcom/android/launcher3/shortcuts/DeepShortcutView;->setVisibility(I)V

    add-int/lit8 v6, v0, -0x1

    if-ge v4, v6, :cond_1

    .line 238
    sget v6, Lcom/android/launcher3/ba$j;->divider:I

    invoke-virtual {v5, v6}, Lcom/android/launcher3/shortcuts/DeepShortcutView;->findViewById(I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 243
    :cond_2
    invoke-static {}, Lcom/android/launcher3/ac;->kt()Landroid/animation/AnimatorSet;

    move-result-object v4

    if-eqz p1, :cond_3

    .line 248
    iget-object v5, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajq:Landroid/widget/LinearLayout;

    iget v6, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajw:I

    neg-int v6, v6

    invoke-direct {p0, v5, v6}, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->e(Landroid/view/View;I)Landroid/animation/Animator;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    goto :goto_1

    .line 249
    :cond_3
    iget-object v5, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajr:Landroid/widget/LinearLayout;

    if-eqz v5, :cond_4

    .line 254
    iget-object v5, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajr:Landroid/widget/LinearLayout;

    iget v6, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajw:I

    neg-int v6, v6

    invoke-direct {p0, v5, v6}, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->e(Landroid/view/View;I)Landroid/animation/Animator;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 256
    new-instance v9, Landroid/graphics/Rect;

    iget-object v5, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ahP:Landroid/graphics/Rect;

    invoke-direct {v9, v5}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    .line 257
    new-instance v10, Landroid/graphics/Rect;

    iget-object v5, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ahP:Landroid/graphics/Rect;

    invoke-direct {v10, v5}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    .line 258
    iget v5, v10, Landroid/graphics/Rect;->bottom:I

    iget v6, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajw:I

    add-int/2addr v5, v6

    iput v5, v10, Landroid/graphics/Rect;->bottom:I

    .line 259
    new-instance v5, Ldef/gq;

    invoke-virtual {p0}, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->getBackgroundRadius()F

    move-result v7

    .line 260
    invoke-virtual {p0}, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->getBackgroundRadius()F

    move-result v8

    iget v11, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->Rq:I

    move-object v6, v5

    invoke-direct/range {v6 .. v11}, Ldef/gq;-><init>(FFLandroid/graphics/Rect;Landroid/graphics/Rect;I)V

    .line 261
    invoke-virtual {v5, p0, v2}, Ldef/gq;->b(Landroid/view/View;Z)Landroid/animation/ValueAnimator;

    move-result-object v5

    .line 259
    invoke-virtual {v4, v5}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    :cond_4
    :goto_1
    if-ge v2, v0, :cond_7

    .line 265
    iget-object v5, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajq:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Lcom/android/launcher3/shortcuts/DeepShortcutView;

    sub-int v6, v3, v1

    const/4 v7, 0x1

    if-eqz p1, :cond_5

    sub-int v8, v0, v2

    sub-int/2addr v8, v7

    goto :goto_2

    :cond_5
    move v8, v2

    :goto_2
    if-eqz p1, :cond_6

    goto :goto_3

    :cond_6
    const/4 v7, -0x1

    :goto_3
    mul-int v8, v8, v6

    mul-int v8, v8, v7

    .line 269
    invoke-direct {p0, v5, v8}, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->e(Landroid/view/View;I)Landroid/animation/Animator;

    move-result-object v8

    invoke-virtual {v4, v8}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 271
    invoke-virtual {v5}, Lcom/android/launcher3/shortcuts/DeepShortcutView;->getBubbleText()Lcom/android/launcher3/BubbleTextView;

    move-result-object v8

    div-int/lit8 v6, v6, 0x2

    mul-int v6, v6, v7

    invoke-direct {p0, v8, v6}, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->e(Landroid/view/View;I)Landroid/animation/Animator;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 272
    invoke-virtual {v5}, Lcom/android/launcher3/shortcuts/DeepShortcutView;->getIconView()Landroid/view/View;

    move-result-object v7

    invoke-direct {p0, v7, v6}, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->e(Landroid/view/View;I)Landroid/animation/Animator;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 274
    invoke-virtual {v5}, Lcom/android/launcher3/shortcuts/DeepShortcutView;->getIconView()Landroid/view/View;

    move-result-object v5

    new-instance v6, Ldef/gn;

    invoke-direct {v6}, Ldef/gn;-><init>()V

    const/high16 v7, 0x3f800000    # 1.0f

    .line 275
    invoke-virtual {v6, v7}, Ldef/gn;->P(F)Ldef/gn;

    move-result-object v6

    invoke-virtual {v6}, Ldef/gn;->oC()[Landroid/animation/PropertyValuesHolder;

    move-result-object v6

    .line 274
    invoke-static {v5, v6}, Lcom/android/launcher3/ac;->a(Landroid/view/View;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_7
    return-object v4
.end method

.method public e(ZI)V
    .locals 6

    .line 185
    iget-object v0, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajq:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 186
    invoke-virtual {p0}, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/android/launcher3/ba$g;->bg_popup_item_height:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    sub-int/2addr v2, v0

    .line 187
    iget-object v0, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajq:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    mul-int v2, v2, v0

    iput v2, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajw:I

    .line 189
    iget-object v0, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajq:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    sub-int/2addr v0, p2

    if-gtz v0, :cond_0

    return-void

    .line 193
    :cond_0
    iget-object p2, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajq:Landroid/widget/LinearLayout;

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p2

    if-eqz p1, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, -0x1

    :goto_0
    if-eqz p1, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit8 v1, p2, -0x1

    :goto_1
    if-ltz v1, :cond_5

    if-ge v1, p2, :cond_5

    .line 196
    iget-object v3, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajq:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 197
    instance-of v4, v3, Lcom/android/launcher3/shortcuts/DeepShortcutView;

    if-eqz v4, :cond_4

    .line 198
    iget v4, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajw:I

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    iget v5, v5, Landroid/view/ViewGroup$LayoutParams;->height:I

    add-int/2addr v4, v5

    iput v4, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajw:I

    const/16 v4, 0x8

    .line 199
    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    add-int v3, v1, v2

    if-nez p1, :cond_3

    if-ltz v3, :cond_3

    if-ge v3, p2, :cond_3

    .line 203
    iget-object v5, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajq:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    sget v5, Lcom/android/launcher3/ba$j;->divider:I

    invoke-virtual {v3, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    :cond_3
    add-int/lit8 v0, v0, -0x1

    if-nez v0, :cond_4

    goto :goto_2

    :cond_4
    add-int/2addr v1, v2

    goto :goto_1

    :cond_5
    :goto_2
    return-void
.end method

.method public f(Lcom/android/launcher3/BubbleTextView;)V
    .locals 6

    .line 293
    invoke-virtual {p1}, Lcom/android/launcher3/BubbleTextView;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/aa;

    .line 294
    new-instance v1, Lcom/android/launcher3/popup/b$b;

    invoke-direct {v1}, Lcom/android/launcher3/popup/b$b;-><init>()V

    .line 295
    iget-object v2, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1, v2, v0}, Lcom/android/launcher3/popup/b;->b(Lcom/android/launcher3/Launcher;Lcom/android/launcher3/aa;)Landroid/view/View$OnClickListener;

    move-result-object v0

    .line 297
    iget-object v2, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajv:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    .line 298
    invoke-virtual {v3}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v4

    instance-of v4, v4, Lcom/android/launcher3/popup/b$b;

    if-eqz v4, :cond_0

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    .line 303
    :goto_0
    iget-object v2, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajr:Landroid/widget/LinearLayout;

    if-nez v2, :cond_2

    sget-object v2, Lcom/android/launcher3/popup/PopupPopulator$Item;->SYSTEM_SHORTCUT:Lcom/android/launcher3/popup/PopupPopulator$Item;

    goto :goto_1

    :cond_2
    sget-object v2, Lcom/android/launcher3/popup/PopupPopulator$Item;->SYSTEM_SHORTCUT_ICON:Lcom/android/launcher3/popup/PopupPopulator$Item;

    :goto_1
    const/4 v4, 0x0

    if-eqz v0, :cond_4

    if-nez v3, :cond_4

    .line 308
    iget-object v3, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v3}, Lcom/android/launcher3/Launcher;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v3

    iget v5, v2, Lcom/android/launcher3/popup/PopupPopulator$Item;->layoutId:I

    invoke-virtual {v3, v5, p0, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v3

    .line 309
    invoke-virtual {p0}, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5, v3, v1}, Lcom/android/launcher3/popup/PopupPopulator;->a(Landroid/content/Context;Landroid/view/View;Lcom/android/launcher3/popup/b;)V

    .line 310
    invoke-virtual {v3, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 311
    sget-object v0, Lcom/android/launcher3/popup/PopupPopulator$Item;->SYSTEM_SHORTCUT_ICON:Lcom/android/launcher3/popup/PopupPopulator$Item;

    if-ne v2, v0, :cond_3

    .line 312
    invoke-direct {p0, v3, v2, v4}, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->a(Landroid/view/View;Lcom/android/launcher3/popup/PopupPopulator$Item;I)V

    goto :goto_2

    .line 318
    :cond_3
    invoke-virtual {p0}, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/popup/PopupContainerWithArrow;

    invoke-virtual {v0, v4}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->close(Z)V

    .line 319
    invoke-static {p1}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->e(Lcom/android/launcher3/BubbleTextView;)Lcom/android/launcher3/popup/PopupContainerWithArrow;

    goto :goto_2

    :cond_4
    if-nez v0, :cond_6

    if-eqz v3, :cond_6

    .line 323
    sget-object v0, Lcom/android/launcher3/popup/PopupPopulator$Item;->SYSTEM_SHORTCUT_ICON:Lcom/android/launcher3/popup/PopupPopulator$Item;

    if-ne v2, v0, :cond_5

    .line 324
    iget-object p1, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajv:Ljava/util/List;

    invoke-interface {p1, v3}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 325
    iget-object p1, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajr:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    goto :goto_2

    .line 327
    :cond_5
    invoke-virtual {p0}, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/popup/PopupContainerWithArrow;

    invoke-virtual {v0, v4}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->close(Z)V

    .line 328
    invoke-static {p1}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->e(Lcom/android/launcher3/BubbleTextView;)Lcom/android/launcher3/popup/PopupContainerWithArrow;

    :cond_6
    :goto_2
    return-void
.end method

.method public getHiddenShortcutsHeight()I
    .locals 1

    .line 214
    iget v0, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajw:I

    return v0
.end method

.method protected onFinishInflate()V
    .locals 1

    .line 88
    invoke-super {p0}, Lcom/android/launcher3/popup/PopupItemView;->onFinishInflate()V

    .line 89
    sget v0, Lcom/android/launcher3/ba$j;->content:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->mContent:Landroid/widget/LinearLayout;

    .line 90
    sget v0, Lcom/android/launcher3/ba$j;->shortcuts:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajq:Landroid/widget/LinearLayout;

    return-void
.end method

.method public onLongClick(Landroid/view/View;)Z
    .locals 8

    .line 108
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Lcom/android/launcher3/shortcuts/DeepShortcutView;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 110
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->je()Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    .line 112
    :cond_1
    iget-object v0, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jC()Lcom/android/launcher3/dragndrop/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/dragndrop/b;->isDragging()Z

    move-result v0

    if-eqz v0, :cond_2

    return v1

    .line 115
    :cond_2
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/shortcuts/DeepShortcutView;

    .line 116
    invoke-virtual {p1, v1}, Lcom/android/launcher3/shortcuts/DeepShortcutView;->setWillDrawIcon(Z)V

    .line 119
    iget-object v0, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajs:Landroid/graphics/Point;

    iget-object v2, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajt:Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->x:I

    invoke-virtual {p1}, Lcom/android/launcher3/shortcuts/DeepShortcutView;->getIconCenter()Landroid/graphics/Point;

    move-result-object v3

    iget v3, v3, Landroid/graphics/Point;->x:I

    sub-int/2addr v2, v3

    iput v2, v0, Landroid/graphics/Point;->x:I

    .line 120
    iget-object v0, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajs:Landroid/graphics/Point;

    iget-object v2, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajt:Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->y:I

    iget-object v3, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v3}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v3

    iget v3, v3, Lcom/android/launcher3/k;->vy:I

    sub-int/2addr v2, v3

    iput v2, v0, Landroid/graphics/Point;->y:I

    .line 122
    iget-object v0, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jt()Lcom/android/launcher3/Workspace;

    move-result-object v2

    invoke-virtual {p1}, Lcom/android/launcher3/shortcuts/DeepShortcutView;->getIconView()Landroid/view/View;

    move-result-object v3

    .line 123
    invoke-virtual {p0}, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lcom/android/launcher3/popup/PopupContainerWithArrow;

    invoke-virtual {p1}, Lcom/android/launcher3/shortcuts/DeepShortcutView;->getFinalInfo()Lcom/android/launcher3/bb;

    move-result-object v5

    new-instance v6, Lcom/android/launcher3/shortcuts/c;

    .line 124
    invoke-virtual {p1}, Lcom/android/launcher3/shortcuts/DeepShortcutView;->getIconView()Landroid/view/View;

    move-result-object p1

    iget-object v0, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajs:Landroid/graphics/Point;

    invoke-direct {v6, p1, v0}, Lcom/android/launcher3/shortcuts/c;-><init>(Landroid/view/View;Landroid/graphics/Point;)V

    new-instance v7, Lcom/android/launcher3/dragndrop/d;

    invoke-direct {v7}, Lcom/android/launcher3/dragndrop/d;-><init>()V

    .line 122
    invoke-virtual/range {v2 .. v7}, Lcom/android/launcher3/Workspace;->a(Landroid/view/View;Lcom/android/launcher3/l;Lcom/android/launcher3/aa;Lcom/android/launcher3/graphics/DragPreviewProvider;Lcom/android/launcher3/dragndrop/d;)Lcom/android/launcher3/dragndrop/DragView;

    move-result-object p1

    .line 125
    iget-object v0, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajs:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->x:I

    neg-int v0, v0

    iget-object v2, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajs:Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->y:I

    neg-int v2, v2

    invoke-virtual {p1, v0, v2}, Lcom/android/launcher3/dragndrop/DragView;->G(II)V

    .line 128
    iget-object p1, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->pD:Lcom/android/launcher3/Launcher;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/android/launcher3/AbstractFloatingView;->b(Lcom/android/launcher3/Launcher;I)V

    return v1
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 1

    .line 96
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-eqz p1, :cond_0

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 99
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->ajt:Landroid/graphics/Point;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    float-to-int p2, p2

    invoke-virtual {p1, v0, p2}, Landroid/graphics/Point;->set(II)V

    :goto_0
    const/4 p1, 0x0

    return p1
.end method
