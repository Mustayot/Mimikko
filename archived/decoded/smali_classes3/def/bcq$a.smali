.class Ldef/bcq$a;
.super Landroid/support/v7/widget/RecyclerView$ViewHolder;
.source "AlbumFileAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bcq;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# instance fields
.field private final cFz:Ldef/bcf;

.field private final cGF:Z


# direct methods
.method constructor <init>(Landroid/view/View;IZLdef/bcf;)V
    .locals 1

    .line 169
    invoke-direct {p0, p1}, Landroid/support/v7/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 170
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iput p2, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 172
    iput-boolean p3, p0, Ldef/bcq$a;->cGF:Z

    .line 173
    iput-object p4, p0, Ldef/bcq$a;->cFz:Ldef/bcf;

    .line 175
    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 180
    iget-object v0, p0, Ldef/bcq$a;->cFz:Ldef/bcf;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/bcq$a;->itemView:Landroid/view/View;

    if-ne p1, v0, :cond_0

    .line 181
    iget-boolean v0, p0, Ldef/bcq$a;->cGF:Z

    .line 182
    iget-object v1, p0, Ldef/bcq$a;->cFz:Ldef/bcf;

    invoke-virtual {p0}, Ldef/bcq$a;->getAdapterPosition()I

    move-result v2

    sub-int/2addr v2, v0

    invoke-interface {v1, p1, v2}, Ldef/bcf;->onItemClick(Landroid/view/View;I)V

    :cond_0
    return-void
.end method
