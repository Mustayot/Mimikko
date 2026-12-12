.class Ldef/bcq$b;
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
    name = "b"
.end annotation


# instance fields
.field private final cFQ:I

.field private final cFz:Ldef/bcf;

.field private final cGE:I

.field private final cGF:Z

.field private final cGI:Ldef/bce;

.field private cGJ:Landroid/widget/ImageView;

.field private cGK:Landroid/widget/FrameLayout;

.field private cGi:Landroid/support/v7/widget/AppCompatCheckBox;

.field private cGj:Landroid/widget/FrameLayout;


# direct methods
.method constructor <init>(Landroid/view/View;IZILandroid/content/res/ColorStateList;Ldef/bcf;Ldef/bce;)V
    .locals 1

    .line 205
    invoke-direct {p0, p1}, Landroid/support/v7/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 206
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iput p2, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 208
    iput p2, p0, Ldef/bcq$b;->cGE:I

    .line 209
    iput-boolean p3, p0, Ldef/bcq$b;->cGF:Z

    .line 210
    iput p4, p0, Ldef/bcq$b;->cFQ:I

    .line 211
    iput-object p6, p0, Ldef/bcq$b;->cFz:Ldef/bcf;

    .line 212
    iput-object p7, p0, Ldef/bcq$b;->cGI:Ldef/bce;

    .line 214
    sget p2, Ldef/bbg$h;->iv_album_content_image:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Ldef/bcq$b;->cGJ:Landroid/widget/ImageView;

    .line 215
    sget p2, Ldef/bbg$h;->layout_album_check:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/FrameLayout;

    iput-object p2, p0, Ldef/bcq$b;->cGK:Landroid/widget/FrameLayout;

    .line 216
    sget p2, Ldef/bbg$h;->cb_album_check:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/support/v7/widget/AppCompatCheckBox;

    iput-object p2, p0, Ldef/bcq$b;->cGi:Landroid/support/v7/widget/AppCompatCheckBox;

    .line 217
    sget p2, Ldef/bbg$h;->layout_layer:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/FrameLayout;

    iput-object p2, p0, Ldef/bcq$b;->cGj:Landroid/widget/FrameLayout;

    .line 219
    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 220
    iget-object p1, p0, Ldef/bcq$b;->cGK:Landroid/widget/FrameLayout;

    invoke-virtual {p1, p0}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 221
    iget-object p1, p0, Ldef/bcq$b;->cGj:Landroid/widget/FrameLayout;

    invoke-virtual {p1, p0}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 222
    iget p1, p0, Ldef/bcq$b;->cFQ:I

    const/4 p2, 0x1

    if-ne p1, p2, :cond_0

    .line 223
    iget-object p1, p0, Ldef/bcq$b;->cGi:Landroid/support/v7/widget/AppCompatCheckBox;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/support/v7/widget/AppCompatCheckBox;->setVisibility(I)V

    .line 224
    iget-object p1, p0, Ldef/bcq$b;->cGi:Landroid/support/v7/widget/AppCompatCheckBox;

    invoke-virtual {p1, p5}, Landroid/support/v7/widget/AppCompatCheckBox;->setSupportButtonTintList(Landroid/content/res/ColorStateList;)V

    goto :goto_0

    .line 226
    :cond_0
    iget-object p1, p0, Ldef/bcq$b;->cGi:Landroid/support/v7/widget/AppCompatCheckBox;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/support/v7/widget/AppCompatCheckBox;->setVisibility(I)V

    :goto_0
    return-void
.end method


# virtual methods
.method f(Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;)V
    .locals 4

    .line 231
    iget-object v0, p0, Ldef/bcq$b;->cGi:Landroid/support/v7/widget/AppCompatCheckBox;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->isChecked()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/AppCompatCheckBox;->setChecked(Z)V

    .line 232
    invoke-static {}, Lcom/mimikko/mimikkoui/photo_process/album/b;->apT()Lcom/mimikko/mimikkoui/photo_process/album/c;

    move-result-object v0

    .line 233
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/c;->apU()Lcom/mimikko/mimikkoui/photo_process/album/d;

    move-result-object v0

    iget-object v1, p0, Ldef/bcq$b;->cGJ:Landroid/widget/ImageView;

    iget v2, p0, Ldef/bcq$b;->cGE:I

    iget v3, p0, Ldef/bcq$b;->cGE:I

    .line 234
    invoke-interface {v0, v1, p1, v2, v3}, Lcom/mimikko/mimikkoui/photo_process/album/d;->a(Landroid/widget/ImageView;Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;II)V

    .line 236
    iget-object v0, p0, Ldef/bcq$b;->cGj:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->isEnable()Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0x8

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 241
    iget-object v0, p0, Ldef/bcq$b;->itemView:Landroid/view/View;

    if-ne p1, v0, :cond_0

    .line 242
    iget v0, p0, Ldef/bcq$b;->cFQ:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 244
    :pswitch_0
    iget-object p1, p0, Ldef/bcq$b;->cGI:Ldef/bce;

    if-eqz p1, :cond_2

    .line 245
    iget-object p1, p0, Ldef/bcq$b;->cGi:Landroid/support/v7/widget/AppCompatCheckBox;

    invoke-virtual {p1}, Landroid/support/v7/widget/AppCompatCheckBox;->toggle()V

    .line 246
    iget-boolean p1, p0, Ldef/bcq$b;->cGF:Z

    .line 247
    iget-object v0, p0, Ldef/bcq$b;->cGI:Ldef/bce;

    iget-object v1, p0, Ldef/bcq$b;->cGi:Landroid/support/v7/widget/AppCompatCheckBox;

    invoke-virtual {p0}, Ldef/bcq$b;->getAdapterPosition()I

    move-result v2

    sub-int/2addr v2, p1

    iget-object p1, p0, Ldef/bcq$b;->cGi:Landroid/support/v7/widget/AppCompatCheckBox;

    invoke-virtual {p1}, Landroid/support/v7/widget/AppCompatCheckBox;->isChecked()Z

    move-result p1

    invoke-interface {v0, v1, v2, p1}, Ldef/bce;->a(Landroid/widget/CompoundButton;IZ)V

    goto :goto_0

    .line 252
    :pswitch_1
    iget-object v0, p0, Ldef/bcq$b;->cFz:Ldef/bcf;

    if-eqz v0, :cond_2

    .line 253
    iget-boolean v0, p0, Ldef/bcq$b;->cGF:Z

    .line 254
    iget-object v1, p0, Ldef/bcq$b;->cFz:Ldef/bcf;

    invoke-virtual {p0}, Ldef/bcq$b;->getAdapterPosition()I

    move-result v2

    sub-int/2addr v2, v0

    invoke-interface {v1, p1, v2}, Ldef/bcf;->onItemClick(Landroid/view/View;I)V

    goto :goto_0

    .line 259
    :cond_0
    iget-object v0, p0, Ldef/bcq$b;->cGK:Landroid/widget/FrameLayout;

    if-ne p1, v0, :cond_1

    .line 260
    iget-object p1, p0, Ldef/bcq$b;->cGi:Landroid/support/v7/widget/AppCompatCheckBox;

    invoke-virtual {p1}, Landroid/support/v7/widget/AppCompatCheckBox;->toggle()V

    .line 261
    iget-object p1, p0, Ldef/bcq$b;->cGI:Ldef/bce;

    if-eqz p1, :cond_2

    .line 262
    iget-object p1, p0, Ldef/bcq$b;->cGi:Landroid/support/v7/widget/AppCompatCheckBox;

    invoke-virtual {p1}, Landroid/support/v7/widget/AppCompatCheckBox;->isChecked()Z

    move-result p1

    .line 263
    iget-boolean v0, p0, Ldef/bcq$b;->cGF:Z

    .line 264
    iget-object v1, p0, Ldef/bcq$b;->cGI:Ldef/bce;

    iget-object v2, p0, Ldef/bcq$b;->cGi:Landroid/support/v7/widget/AppCompatCheckBox;

    invoke-virtual {p0}, Ldef/bcq$b;->getAdapterPosition()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-interface {v1, v2, v3, p1}, Ldef/bce;->a(Landroid/widget/CompoundButton;IZ)V

    goto :goto_0

    .line 266
    :cond_1
    iget-object v0, p0, Ldef/bcq$b;->cGj:Landroid/widget/FrameLayout;

    if-ne p1, v0, :cond_2

    .line 267
    iget-object v0, p0, Ldef/bcq$b;->cFz:Ldef/bcf;

    if-eqz v0, :cond_2

    .line 268
    iget-boolean v0, p0, Ldef/bcq$b;->cGF:Z

    .line 269
    iget-object v1, p0, Ldef/bcq$b;->cFz:Ldef/bcf;

    invoke-virtual {p0}, Ldef/bcq$b;->getAdapterPosition()I

    move-result v2

    sub-int/2addr v2, v0

    invoke-interface {v1, p1, v2}, Ldef/bcf;->onItemClick(Landroid/view/View;I)V

    :cond_2
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
