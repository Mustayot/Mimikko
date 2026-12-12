.class public Lcom/android/launcher3/discovery/AppDiscoveryItemView;
.super Landroid/widget/RelativeLayout;
.source "AppDiscoveryItemView.java"


# static fields
.field private static TZ:Z = false


# instance fields
.field private Ua:Landroid/widget/ImageView;

.field private Ub:Landroid/widget/TextView;

.field private Uc:Landroid/widget/TextView;

.field private Ud:Lcom/android/launcher3/discovery/RatingView;

.field private Ue:Landroid/widget/TextView;

.field private Uf:Landroid/widget/TextView;

.field private Ug:Landroid/view/View$OnLongClickListener;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 45
    invoke-direct {p0, p1, v0}, Lcom/android/launcher3/discovery/AppDiscoveryItemView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 49
    invoke-direct {p0, p1, p2, v0}, Lcom/android/launcher3/discovery/AppDiscoveryItemView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 53
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method


# virtual methods
.method public a(Landroid/view/View$OnClickListener;Landroid/view/View$AccessibilityDelegate;Landroid/view/View$OnLongClickListener;)V
    .locals 1

    .line 70
    invoke-virtual {p0, p1}, Lcom/android/launcher3/discovery/AppDiscoveryItemView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 71
    iget-object v0, p0, Lcom/android/launcher3/discovery/AppDiscoveryItemView;->Ua:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 72
    invoke-virtual {p0, p2}, Lcom/android/launcher3/discovery/AppDiscoveryItemView;->setAccessibilityDelegate(Landroid/view/View$AccessibilityDelegate;)V

    .line 73
    iput-object p3, p0, Lcom/android/launcher3/discovery/AppDiscoveryItemView;->Ug:Landroid/view/View$OnLongClickListener;

    return-void
.end method

.method public a(Lcom/android/launcher3/discovery/a;)V
    .locals 6
    .param p1    # Lcom/android/launcher3/discovery/a;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 77
    invoke-virtual {p0, p1}, Lcom/android/launcher3/discovery/AppDiscoveryItemView;->setTag(Ljava/lang/Object;)V

    .line 78
    iget-object v0, p0, Lcom/android/launcher3/discovery/AppDiscoveryItemView;->Ua:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 79
    iget-object v0, p0, Lcom/android/launcher3/discovery/AppDiscoveryItemView;->Ua:Landroid/widget/ImageView;

    iget-object v1, p1, Lcom/android/launcher3/discovery/a;->zi:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 80
    iget-object v0, p0, Lcom/android/launcher3/discovery/AppDiscoveryItemView;->Ua:Landroid/widget/ImageView;

    invoke-virtual {p1}, Lcom/android/launcher3/discovery/a;->pe()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/android/launcher3/discovery/AppDiscoveryItemView;->Ug:Landroid/view/View$OnLongClickListener;

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 81
    iget-object v0, p0, Lcom/android/launcher3/discovery/AppDiscoveryItemView;->Ub:Landroid/widget/TextView;

    iget-object v1, p1, Lcom/android/launcher3/discovery/a;->title:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 82
    iget-object v0, p0, Lcom/android/launcher3/discovery/AppDiscoveryItemView;->Uf:Landroid/widget/TextView;

    iget-object v1, p1, Lcom/android/launcher3/discovery/a;->TW:Ljava/lang/String;

    if-eqz v1, :cond_1

    iget-object v1, p1, Lcom/android/launcher3/discovery/a;->TW:Ljava/lang/String;

    goto :goto_1

    :cond_1
    const-string v1, ""

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 83
    iget-object v0, p0, Lcom/android/launcher3/discovery/AppDiscoveryItemView;->Ue:Landroid/widget/TextView;

    sget-boolean v1, Lcom/android/launcher3/discovery/AppDiscoveryItemView;->TZ:Z

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-eqz v1, :cond_2

    const/4 v1, 0x0

    goto :goto_2

    :cond_2
    const/16 v1, 0x8

    :goto_2
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 84
    iget v0, p1, Lcom/android/launcher3/discovery/a;->TR:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_3

    .line 85
    iget-object v0, p0, Lcom/android/launcher3/discovery/AppDiscoveryItemView;->Uc:Landroid/widget/TextView;

    new-instance v1, Ljava/text/DecimalFormat;

    const-string v2, "#.0"

    invoke-direct {v1, v2}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    iget v2, p1, Lcom/android/launcher3/discovery/a;->TR:F

    float-to-double v4, v2

    invoke-virtual {v1, v4, v5}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 86
    iget-object v0, p0, Lcom/android/launcher3/discovery/AppDiscoveryItemView;->Ud:Lcom/android/launcher3/discovery/RatingView;

    iget v1, p1, Lcom/android/launcher3/discovery/a;->TR:F

    invoke-virtual {v0, v1}, Lcom/android/launcher3/discovery/RatingView;->setRating(F)V

    .line 87
    iget-object v0, p0, Lcom/android/launcher3/discovery/AppDiscoveryItemView;->Ud:Lcom/android/launcher3/discovery/RatingView;

    invoke-virtual {v0, v3}, Lcom/android/launcher3/discovery/RatingView;->setVisibility(I)V

    .line 88
    invoke-static {}, Ljava/text/NumberFormat;->getInstance()Ljava/text/NumberFormat;

    move-result-object v0

    iget-wide v1, p1, Lcom/android/launcher3/discovery/a;->TT:J

    invoke-virtual {v0, v1, v2}, Ljava/text/NumberFormat;->format(J)Ljava/lang/String;

    move-result-object p1

    .line 89
    iget-object v0, p0, Lcom/android/launcher3/discovery/AppDiscoveryItemView;->Ue:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_3

    .line 92
    :cond_3
    iget-object p1, p0, Lcom/android/launcher3/discovery/AppDiscoveryItemView;->Ud:Lcom/android/launcher3/discovery/RatingView;

    invoke-virtual {p1, v2}, Lcom/android/launcher3/discovery/RatingView;->setVisibility(I)V

    .line 93
    iget-object p1, p0, Lcom/android/launcher3/discovery/AppDiscoveryItemView;->Uc:Landroid/widget/TextView;

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 94
    iget-object p1, p0, Lcom/android/launcher3/discovery/AppDiscoveryItemView;->Ue:Landroid/widget/TextView;

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_3
    return-void
.end method

.method protected onFinishInflate()V
    .locals 1

    .line 58
    invoke-super {p0}, Landroid/widget/RelativeLayout;->onFinishInflate()V

    .line 59
    sget v0, Lcom/android/launcher3/ba$j;->image:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/discovery/AppDiscoveryItemView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/launcher3/discovery/AppDiscoveryItemView;->Ua:Landroid/widget/ImageView;

    .line 60
    sget v0, Lcom/android/launcher3/ba$j;->title:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/discovery/AppDiscoveryItemView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/launcher3/discovery/AppDiscoveryItemView;->Ub:Landroid/widget/TextView;

    .line 61
    sget v0, Lcom/android/launcher3/ba$j;->rating:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/discovery/AppDiscoveryItemView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/launcher3/discovery/AppDiscoveryItemView;->Uc:Landroid/widget/TextView;

    .line 62
    sget v0, Lcom/android/launcher3/ba$j;->rating_view:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/discovery/AppDiscoveryItemView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/discovery/RatingView;

    iput-object v0, p0, Lcom/android/launcher3/discovery/AppDiscoveryItemView;->Ud:Lcom/android/launcher3/discovery/RatingView;

    .line 63
    sget v0, Lcom/android/launcher3/ba$j;->price:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/discovery/AppDiscoveryItemView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/launcher3/discovery/AppDiscoveryItemView;->Uf:Landroid/widget/TextView;

    .line 64
    sget v0, Lcom/android/launcher3/ba$j;->review_count:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/discovery/AppDiscoveryItemView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/launcher3/discovery/AppDiscoveryItemView;->Ue:Landroid/widget/TextView;

    return-void
.end method
