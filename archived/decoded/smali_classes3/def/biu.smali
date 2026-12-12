.class public Ldef/biu;
.super Ldef/bik;
.source "PreferenceViewHolder.java"


# instance fields
.field public cXh:Z

.field public cXm:Landroid/widget/TextView;

.field public cXn:Landroid/view/View;

.field public car:Landroid/widget/TextView;

.field public icon:Landroid/widget/ImageView;

.field public itemView:Landroid/view/View;

.field public ze:I


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 1

    const/4 v0, 0x0

    .line 20
    invoke-direct {p0, p1, v0}, Ldef/biu;-><init>(Landroid/view/View;I)V

    return-void
.end method

.method public constructor <init>(Landroid/view/View;I)V
    .locals 0

    .line 24
    invoke-direct {p0, p1}, Ldef/bik;-><init>(Landroid/view/View;)V

    .line 25
    iput-object p1, p0, Ldef/biu;->itemView:Landroid/view/View;

    .line 26
    iput p2, p0, Ldef/biu;->ze:I

    .line 27
    sget p2, Ldef/bic$i;->title:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Ldef/biu;->car:Landroid/widget/TextView;

    .line 28
    sget p2, Ldef/bic$i;->summary:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Ldef/biu;->cXm:Landroid/widget/TextView;

    .line 29
    sget p2, Ldef/bic$i;->icon:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Ldef/biu;->icon:Landroid/widget/ImageView;

    .line 30
    sget p2, Ldef/bic$i;->icon_frame:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Ldef/biu;->cXn:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public auG()Z
    .locals 1

    .line 36
    iget v0, p0, Ldef/biu;->ze:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public auH()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public auU()Z
    .locals 2

    .line 45
    invoke-virtual {p0}, Ldef/biu;->getAdapterPosition()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget v0, p0, Ldef/biu;->ze:I

    if-eq v0, v1, :cond_1

    iget-boolean v0, p0, Ldef/biu;->cXh:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :cond_1
    :goto_0
    return v1
.end method

.method public lG(I)V
    .locals 0

    .line 50
    iput p1, p0, Ldef/biu;->ze:I

    return-void
.end method
