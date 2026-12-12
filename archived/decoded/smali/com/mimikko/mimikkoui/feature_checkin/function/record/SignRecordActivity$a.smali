.class Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity$a;
.super Landroid/support/v7/widget/RecyclerView$ItemDecoration;
.source "SignRecordActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field final synthetic bWl:Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;

.field private final mBounds:Landroid/graphics/Rect;

.field private mDivider:Landroid/graphics/drawable/Drawable;

.field mPadding:I


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;I)V
    .locals 0

    .line 296
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity$a;->bWl:Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;

    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$ItemDecoration;-><init>()V

    .line 294
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity$a;->mBounds:Landroid/graphics/Rect;

    .line 297
    iput p2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity$a;->mPadding:I

    return-void
.end method


# virtual methods
.method public onDraw(Landroid/graphics/Canvas;Landroid/support/v7/widget/RecyclerView;Landroid/support/v7/widget/RecyclerView$State;)V
    .locals 6

    .line 302
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 306
    invoke-virtual {p2}, Landroid/support/v7/widget/RecyclerView;->getClipToPadding()Z

    move-result p3

    if-eqz p3, :cond_0

    .line 307
    invoke-virtual {p2}, Landroid/support/v7/widget/RecyclerView;->getPaddingLeft()I

    move-result p3

    iget v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity$a;->mPadding:I

    add-int/2addr p3, v0

    .line 308
    invoke-virtual {p2}, Landroid/support/v7/widget/RecyclerView;->getWidth()I

    move-result v0

    invoke-virtual {p2}, Landroid/support/v7/widget/RecyclerView;->getPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    iget v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity$a;->mPadding:I

    sub-int/2addr v0, v1

    .line 309
    invoke-virtual {p2}, Landroid/support/v7/widget/RecyclerView;->getPaddingTop()I

    move-result v1

    .line 310
    invoke-virtual {p2}, Landroid/support/v7/widget/RecyclerView;->getHeight()I

    move-result v2

    invoke-virtual {p2}, Landroid/support/v7/widget/RecyclerView;->getPaddingBottom()I

    move-result v3

    sub-int/2addr v2, v3

    .line 309
    invoke-virtual {p1, p3, v1, v0, v2}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    goto :goto_0

    .line 312
    :cond_0
    iget p3, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity$a;->mPadding:I

    .line 313
    invoke-virtual {p2}, Landroid/support/v7/widget/RecyclerView;->getWidth()I

    move-result v0

    iget v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity$a;->mPadding:I

    sub-int/2addr v0, v1

    .line 316
    :goto_0
    invoke-virtual {p2}, Landroid/support/v7/widget/RecyclerView;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v1, :cond_1

    .line 318
    invoke-virtual {p2, v2}, Landroid/support/v7/widget/RecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 319
    iget-object v4, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity$a;->mBounds:Landroid/graphics/Rect;

    invoke-virtual {p2, v3, v4}, Landroid/support/v7/widget/RecyclerView;->getDecoratedBoundsWithMargins(Landroid/view/View;Landroid/graphics/Rect;)V

    .line 320
    iget-object v4, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity$a;->mBounds:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {v3}, Landroid/view/View;->getTranslationY()F

    move-result v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    add-int/2addr v4, v3

    .line 321
    iget-object v3, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity$a;->mDivider:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v3

    sub-int v3, v4, v3

    .line 322
    iget-object v5, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity$a;->mDivider:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v5, p3, v3, v0, v4}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 323
    iget-object v3, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity$a;->mDivider:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v3, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 325
    :cond_1
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method public setDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 0
    .param p1    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 329
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity$a;->mDivider:Landroid/graphics/drawable/Drawable;

    return-void
.end method
