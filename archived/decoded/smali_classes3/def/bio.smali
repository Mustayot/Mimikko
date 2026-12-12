.class public Ldef/bio;
.super Landroid/support/v7/widget/RecyclerView$ItemDecoration;
.source "HeaderSpaceDecoration.java"


# instance fields
.field private dp:I


# direct methods
.method public constructor <init>(I)V
    .locals 1

    .line 16
    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$ItemDecoration;-><init>()V

    const/4 v0, 0x0

    .line 14
    iput v0, p0, Ldef/bio;->dp:I

    .line 17
    iput p1, p0, Ldef/bio;->dp:I

    return-void
.end method

.method private a(Landroid/view/View;Landroid/support/v7/widget/RecyclerView;)Z
    .locals 0

    .line 30
    invoke-virtual {p2, p1}, Landroid/support/v7/widget/RecyclerView;->getChildViewHolder(Landroid/view/View;)Landroid/support/v7/widget/RecyclerView$ViewHolder;

    move-result-object p1

    .line 31
    instance-of p2, p1, Ldef/biu;

    if-eqz p2, :cond_0

    .line 32
    check-cast p1, Ldef/biu;

    invoke-virtual {p1}, Ldef/biu;->auU()Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public getItemOffsets(Landroid/graphics/Rect;Landroid/view/View;Landroid/support/v7/widget/RecyclerView;Landroid/support/v7/widget/RecyclerView$State;)V
    .locals 0

    .line 22
    invoke-super {p0, p1, p2, p3, p4}, Landroid/support/v7/widget/RecyclerView$ItemDecoration;->getItemOffsets(Landroid/graphics/Rect;Landroid/view/View;Landroid/support/v7/widget/RecyclerView;Landroid/support/v7/widget/RecyclerView$State;)V

    .line 23
    invoke-direct {p0, p2, p3}, Ldef/bio;->a(Landroid/view/View;Landroid/support/v7/widget/RecyclerView;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 24
    iget p2, p0, Ldef/bio;->dp:I

    iput p2, p1, Landroid/graphics/Rect;->top:I

    :cond_0
    return-void
.end method
