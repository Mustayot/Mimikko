.class Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "MTabLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->animateIndicatorToPosition(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cUI:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;

.field final synthetic val$position:I


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;I)V
    .locals 0

    .line 2036
    iput-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e$2;->cUI:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;

    iput p2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e$2;->val$position:I

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 2039
    iget-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e$2;->cUI:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;

    iget v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e$2;->val$position:I

    iput v0, p1, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUB:I

    .line 2040
    iget-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e$2;->cUI:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;

    const/4 v0, 0x0

    iput v0, p1, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->cUC:F

    return-void
.end method
