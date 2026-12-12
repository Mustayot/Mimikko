.class public Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView$b;
.super Landroid/support/v4/view/PagerAdapter;
.source "NoteSelectorLetterView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "b"
.end annotation


# instance fields
.field private cCI:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic cCQ:Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    .line 213
    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView$b;->cCQ:Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;

    invoke-direct {p0}, Landroid/support/v4/view/PagerAdapter;-><init>()V

    .line 214
    iput-object p2, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView$b;->cCI:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public destroyItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 0

    .line 238
    iget-object p3, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView$b;->cCI:Ljava/util/List;

    invoke-interface {p3, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/View;

    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void
.end method

.method public getCount()I
    .locals 1

    .line 219
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView$b;->cCI:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;
    .locals 1

    .line 230
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView$b;->cCI:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/View;

    .line 231
    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-object p2
.end method

.method public isViewFromObject(Landroid/view/View;Ljava/lang/Object;)Z
    .locals 0
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
