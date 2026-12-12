.class public Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;
.super Landroid/support/v7/widget/RecyclerView$Adapter;
.source "MimikkoAppListAdapter.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d$a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/support/v7/widget/RecyclerView$Adapter<",
        "Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d$a;",
        ">;",
        "Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d$a;"
    }
.end annotation


# static fields
.field private static final clK:I = -0x1

.field private static final clL:I = 0x23

.field public static final clM:I = 0x4

.field public static final clN:I = 0x8

.field public static final clo:I = 0x1

.field public static final clp:I = 0x2


# instance fields
.field private final OL:Landroid/view/View$OnClickListener;

.field private final OM:Landroid/view/View$OnLongClickListener;

.field private OO:I

.field private OQ:Landroid/view/View$OnFocusChangeListener;

.field private OT:Ljava/lang/String;

.field private OU:Landroid/content/Intent;

.field private clO:I

.field private clP:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Landroid/graphics/PointF;",
            ">;"
        }
    .end annotation
.end field

.field private clQ:Landroid/graphics/Paint;

.field private final clR:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;

.field private clS:I

.field private clT:I

.field private clU:Z

.field private clV:Landroid/graphics/drawable/Drawable;

.field private clW:Landroid/graphics/drawable/Drawable;

.field private clX:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;",
            ">;"
        }
    .end annotation
.end field

.field private clY:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer$a;

.field private clZ:I

.field private final clh:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;

.field private final mLayoutInflater:Landroid/view/LayoutInflater;

.field private mTmpBounds:Landroid/graphics/Rect;

.field private final pD:Lcom/android/launcher3/Launcher;

.field private titleSize:I


# direct methods
.method public constructor <init>(Lcom/android/launcher3/Launcher;Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;Landroid/view/View$OnClickListener;Landroid/view/View$OnLongClickListener;)V
    .locals 4

    .line 117
    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$Adapter;-><init>()V

    const/4 v0, 0x1

    .line 50
    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clO:I

    .line 52
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clP:Ljava/util/HashMap;

    .line 54
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    iput-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->mTmpBounds:Landroid/graphics/Rect;

    const/4 v1, -0x1

    .line 68
    iput v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clT:I

    const/4 v2, 0x0

    .line 71
    iput-boolean v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clU:Z

    .line 81
    new-instance v2, Ljava/util/ArrayList;

    const/4 v3, 0x4

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clX:Ljava/util/List;

    .line 83
    new-instance v2, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d$1;

    invoke-direct {v2, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d$1;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;)V

    iput-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clY:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer$a;

    .line 270
    iput v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clZ:I

    .line 118
    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 119
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->pD:Lcom/android/launcher3/Launcher;

    .line 120
    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clh:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;

    .line 121
    sget p2, Lcom/android/launcher3/ba$q;->all_apps_loading_message:I

    invoke-virtual {v1, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->OT:Ljava/lang/String;

    .line 123
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->mLayoutInflater:Landroid/view/LayoutInflater;

    .line 124
    iput-object p3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->OL:Landroid/view/View$OnClickListener;

    .line 125
    iput-object p4, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->OM:Landroid/view/View$OnLongClickListener;

    .line 127
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clQ:Landroid/graphics/Paint;

    .line 128
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clQ:Landroid/graphics/Paint;

    sget p3, Lcom/android/launcher3/ba$g;->all_apps_grid_section_text_size:I

    invoke-virtual {v1, p3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p3

    int-to-float p3, p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 130
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clQ:Landroid/graphics/Paint;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 132
    new-instance p2, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;

    invoke-direct {p2}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;-><init>()V

    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clR:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;

    .line 133
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clR:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;

    const/16 p3, 0x23

    invoke-virtual {p2, p3}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->lK(I)V

    .line 134
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clR:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;

    invoke-virtual {p2, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->a(Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d$a;)V

    .line 136
    sget p2, Lcom/android/launcher3/ba$h;->ic_line_all_apps_seleted:I

    invoke-virtual {v1, p2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clV:Landroid/graphics/drawable/Drawable;

    .line 137
    sget p2, Lcom/android/launcher3/ba$h;->ic_line_all_apps_unselected:I

    invoke-virtual {v1, p2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clW:Landroid/graphics/drawable/Drawable;

    .line 139
    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/android/launcher3/ba$g;->mimikko_default_app_list_title_size:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->titleSize:I

    return-void
.end method

.method private a(Landroid/widget/TextView;Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;Ljava/lang/String;)V
    .locals 4

    .line 276
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clO:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 p2, 0x4

    .line 277
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    .line 281
    :cond_0
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v0, 0x0

    .line 282
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    if-nez p2, :cond_1

    return-void

    .line 287
    :cond_1
    iget v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clZ:I

    const/4 v3, -0x1

    if-ne v2, v3, :cond_2

    .line 288
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->pD:Lcom/android/launcher3/Launcher;

    .line 289
    invoke-virtual {v2}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v2

    iget v2, v2, Lcom/android/launcher3/k;->vW:I

    .line 288
    invoke-static {v2, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    .line 291
    invoke-virtual {p2, v0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->measure(II)V

    .line 292
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->getIconPaddingTop()I

    move-result p2

    iput p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clZ:I

    .line 294
    :cond_2
    invoke-direct {p0, p3}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->gt(Ljava/lang/String;)Landroid/graphics/PointF;

    move-result-object p2

    iget p2, p2, Landroid/graphics/PointF;->y:F

    const/high16 p3, 0x3f000000    # 0.5f

    add-float/2addr p2, p3

    float-to-int p2, p2

    .line 295
    iget-object p3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p3}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object p3

    iget p3, p3, Lcom/android/launcher3/k;->wa:I

    div-int/2addr p3, v1

    sub-int/2addr p3, p2

    iget p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clZ:I

    add-int/2addr p3, p2

    .line 299
    invoke-virtual {p1}, Landroid/widget/TextView;->getPaddingLeft()I

    move-result p2

    .line 301
    invoke-virtual {p1}, Landroid/widget/TextView;->getPaddingRight()I

    move-result v0

    .line 302
    invoke-virtual {p1}, Landroid/widget/TextView;->getPaddingBottom()I

    move-result v1

    .line 298
    invoke-virtual {p1, p2, p3, v0, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    return-void
.end method

.method private a(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;Lcom/android/launcher3/e;)V
    .locals 3

    .line 215
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->getIcon()Lcom/android/launcher3/BubbleTextView;

    move-result-object v0

    .line 216
    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clT:I

    invoke-virtual {v0, v1}, Lcom/android/launcher3/BubbleTextView;->setTextColor(I)V

    .line 218
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->OL:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/BubbleTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 219
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->OM:Landroid/view/View$OnLongClickListener;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/BubbleTextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 220
    invoke-static {}, Landroid/view/ViewConfiguration;->getLongPressTimeout()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/launcher3/BubbleTextView;->setLongPressTimeout(I)V

    .line 221
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->OQ:Landroid/view/View$OnFocusChangeListener;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/BubbleTextView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 223
    invoke-virtual {v0, p2}, Lcom/android/launcher3/BubbleTextView;->b(Lcom/android/launcher3/e;)V

    .line 226
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout$LayoutParams;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->pD:Lcom/android/launcher3/Launcher;

    .line 228
    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v1

    iget v1, v1, Lcom/android/launcher3/k;->vW:I

    const/4 v2, -0x2

    invoke-direct {v0, v2, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0x11

    .line 229
    iput v1, v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout$LayoutParams;->gravity:I

    .line 230
    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 232
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clV:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->setSelelctedBackground(Landroid/graphics/drawable/Drawable;)V

    .line 233
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clW:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->setUnSelectedBackground(Landroid/graphics/drawable/Drawable;)V

    .line 234
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clY:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer$a;

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->setCallback(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer$a;)V

    .line 236
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clO:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clO:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    goto :goto_0

    .line 239
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clX:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x3

    .line 240
    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->setRadioState(I)V

    goto :goto_1

    .line 242
    :cond_1
    invoke-virtual {p1, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->setRadioState(I)V

    goto :goto_1

    .line 237
    :cond_2
    :goto_0
    invoke-virtual {p1, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->setRadioState(I)V

    .line 246
    :goto_1
    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;->setTag(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic c(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;)Z
    .locals 0

    .line 39
    iget-boolean p0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clU:Z

    return p0
.end method

.method static synthetic d(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;)I
    .locals 0

    .line 39
    iget p0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clS:I

    return p0
.end method

.method static synthetic e(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;)Ljava/util/List;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clX:Ljava/util/List;

    return-object p0
.end method

.method private gt(Ljava/lang/String;)Landroid/graphics/PointF;
    .locals 4

    .line 255
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clP:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/PointF;

    if-nez v0, :cond_0

    .line 257
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clQ:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->mTmpBounds:Landroid/graphics/Rect;

    invoke-virtual {v0, p1, v1, v2, v3}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 258
    new-instance v0, Landroid/graphics/PointF;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clQ:Landroid/graphics/Paint;

    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->mTmpBounds:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V

    .line 259
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clP:Ljava/util/HashMap;

    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-object v0
.end method


# virtual methods
.method public a(Landroid/view/View$OnFocusChangeListener;)V
    .locals 0

    .line 330
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->OQ:Landroid/view/View$OnFocusChangeListener;

    return-void
.end method

.method public a(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d$a;)V
    .locals 4

    .line 185
    invoke-super {p0, p1}, Landroid/support/v7/widget/RecyclerView$Adapter;->onViewRecycled(Landroid/support/v7/widget/RecyclerView$ViewHolder;)V

    .line 187
    iget-object v0, p1, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d$a;->cmc:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 189
    iget-object v2, p1, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d$a;->cmc:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;

    invoke-virtual {v2, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 190
    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clR:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;

    invoke-virtual {v3, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->bp(Landroid/view/View;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 192
    :cond_0
    iget-object p1, p1, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d$a;->cmc:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->removeAllViews()V

    return-void
.end method

.method public a(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d$a;I)V
    .locals 5

    .line 161
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clh:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;

    invoke-virtual {v0, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->le(I)Ljava/util/List;

    move-result-object v0

    .line 162
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clh:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;

    .line 163
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->ajj()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/launcher3/allapps/e$b;

    .line 165
    iget-object v1, p1, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d$a;->cmc:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;

    iget v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->OO:I

    invoke-virtual {v1, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->setColumnPerRow(I)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 166
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 167
    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clR:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;

    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->alO()Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;

    .line 168
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/launcher3/allapps/e$a;

    iget-object v4, v4, Lcom/android/launcher3/allapps/e$a;->Qu:Lcom/android/launcher3/e;

    invoke-direct {p0, v3, v4}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->a(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;Lcom/android/launcher3/e;)V

    .line 169
    iget-object v4, p1, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d$a;->cmc:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;

    invoke-virtual {v4, v3}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 172
    :cond_0
    iget-object v0, p1, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d$a;->cmb:Landroid/widget/TextView;

    iget-object v2, p1, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d$a;->cmc:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;

    .line 173
    invoke-virtual {v2, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;

    iget-object p2, p2, Lcom/android/launcher3/allapps/e$b;->Qr:Ljava/lang/String;

    .line 172
    invoke-direct {p0, v0, v1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->a(Landroid/widget/TextView;Lcom/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer;Ljava/lang/String;)V

    .line 175
    iget-object p1, p1, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d$a;->cmb:Landroid/widget/TextView;

    iget p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clT:I

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method public aE(Ljava/lang/String;)V
    .locals 4

    .line 310
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 311
    sget v1, Lcom/android/launcher3/ba$q;->all_apps_no_search_results:I

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-virtual {v0, v1, v2}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->OT:Ljava/lang/String;

    .line 312
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->pD:Lcom/android/launcher3/Launcher;

    invoke-static {v0, p1}, Lcom/android/launcher3/util/t;->q(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->OU:Landroid/content/Intent;

    return-void
.end method

.method public aK(I)V
    .locals 1

    .line 322
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->OO:I

    if-ne v0, p1, :cond_0

    return-void

    .line 326
    :cond_0
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->OO:I

    return-void
.end method

.method public ajl()Landroid/view/View;
    .locals 3

    .line 197
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->mLayoutInflater:Landroid/view/LayoutInflater;

    sget v1, Lcom/android/launcher3/ba$m;->mimikko_radio_container:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public ajm()Landroid/view/ViewGroup;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public ajn()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;",
            ">;"
        }
    .end annotation

    .line 334
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clX:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 335
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->ajo()V

    return-object v0
.end method

.method public ajo()V
    .locals 1

    .line 340
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clX:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public ajp()Z
    .locals 2

    .line 364
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clO:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public g(Landroid/view/ViewGroup;I)Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d$a;
    .locals 2

    .line 147
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->mLayoutInflater:Landroid/view/LayoutInflater;

    sget v0, Lcom/android/launcher3/ba$m;->mimikko_all_apps_section:I

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 149
    sget p2, Lcom/android/launcher3/ba$j;->section_name:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    .line 150
    sget v0, Lcom/android/launcher3/ba$j;->section_container:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;

    .line 151
    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d$a;

    invoke-direct {v1, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d$a;-><init>(Landroid/view/View;)V

    .line 152
    iput-object p2, v1, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d$a;->cmb:Landroid/widget/TextView;

    .line 153
    iput-object v0, v1, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d$a;->cmc:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/PlainCellLayout;

    return-object v1
.end method

.method public getItemCount()I
    .locals 1

    .line 180
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clh:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->ajj()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public lh(I)V
    .locals 1

    .line 344
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clO:I

    const/4 v0, 0x0

    .line 345
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clU:Z

    and-int/lit8 v0, p1, 0x4

    if-eqz v0, :cond_1

    and-int/lit8 p1, p1, 0x8

    if-eqz p1, :cond_0

    .line 351
    invoke-static {}, Ldef/ayr;->alr()Ldef/ayr;

    move-result-object p1

    .line 352
    invoke-virtual {p1}, Ldef/ayr;->als()I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clS:I

    const/4 p1, 0x1

    .line 353
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clU:Z

    goto :goto_0

    :cond_0
    const p1, 0x7fffffff

    .line 355
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clS:I

    :goto_0
    const/4 p1, 0x4

    .line 358
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clO:I

    .line 360
    :cond_1
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->notifyDataSetChanged()V

    return-void
.end method

.method public li(I)V
    .locals 0

    .line 372
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->titleSize:I

    return-void
.end method

.method public synthetic onBindViewHolder(Landroid/support/v7/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 39
    check-cast p1, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d$a;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->a(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d$a;I)V

    return-void
.end method

.method public synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroid/support/v7/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 39
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->g(Landroid/view/ViewGroup;I)Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d$a;

    move-result-object p1

    return-object p1
.end method

.method public onDetachedFromRecyclerView(Landroid/support/v7/widget/RecyclerView;)V
    .locals 0

    .line 208
    invoke-super {p0, p1}, Landroid/support/v7/widget/RecyclerView$Adapter;->onDetachedFromRecyclerView(Landroid/support/v7/widget/RecyclerView;)V

    .line 209
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clR:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->clear()V

    .line 210
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clP:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/util/HashMap;->clear()V

    return-void
.end method

.method public synthetic onViewRecycled(Landroid/support/v7/widget/RecyclerView$ViewHolder;)V
    .locals 0

    .line 39
    check-cast p1, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d$a;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->a(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d$a;)V

    return-void
.end method

.method public setTitleColor(I)V
    .locals 0

    .line 368
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->clT:I

    return-void
.end method
