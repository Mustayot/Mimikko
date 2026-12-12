.class Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView$1;
.super Ljava/lang/Object;
.source "VectorCompatTextView.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->a([Landroid/graphics/drawable/Drawable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cVI:[Landroid/graphics/drawable/Drawable;

.field final synthetic cVJ:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;[Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 166
    iput-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView$1;->cVJ:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    iput-object p2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView$1;->cVI:[Landroid/graphics/drawable/Drawable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .locals 6

    .line 169
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x10

    if-ge v0, v1, :cond_0

    .line 170
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView$1;->cVJ:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeGlobalOnLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    goto :goto_0

    .line 172
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView$1;->cVJ:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 175
    :goto_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView$1;->cVJ:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView$1;->cVI:[Landroid/graphics/drawable/Drawable;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    iget-object v2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView$1;->cVI:[Landroid/graphics/drawable/Drawable;

    const/4 v3, 0x1

    aget-object v2, v2, v3

    iget-object v3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView$1;->cVI:[Landroid/graphics/drawable/Drawable;

    const/4 v4, 0x2

    aget-object v3, v3, v4

    iget-object v4, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView$1;->cVI:[Landroid/graphics/drawable/Drawable;

    const/4 v5, 0x3

    aget-object v4, v4, v5

    invoke-static {v0, v1, v2, v3, v4}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->a(Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-void
.end method
