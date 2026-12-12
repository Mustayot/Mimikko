.class Ldef/bcq$c;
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
    name = "c"
.end annotation


# instance fields
.field private final cFQ:I

.field private final cFz:Ldef/bcf;

.field private final cGE:I

.field private final cGF:Z

.field private final cGI:Ldef/bce;

.field private cGJ:Landroid/widget/ImageView;

.field private cGK:Landroid/widget/FrameLayout;

.field private cGh:Landroid/widget/TextView;

.field private cGi:Landroid/support/v7/widget/AppCompatCheckBox;

.field private cGj:Landroid/widget/FrameLayout;


# direct methods
.method constructor <init>(Landroid/view/View;IZILandroid/content/res/ColorStateList;Ldef/bcf;Ldef/bce;)V
    .locals 1

    .line 294
    invoke-direct {p0, p1}, Landroid/support/v7/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 295
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iput p2, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 297
    iput p2, p0, Ldef/bcq$c;->cGE:I

    .line 298
    iput-boolean p3, p0, Ldef/bcq$c;->cGF:Z

    .line 299
    iput p4, p0, Ldef/bcq$c;->cFQ:I

    .line 300
    iput-object p6, p0, Ldef/bcq$c;->cFz:Ldef/bcf;

    .line 301
    iput-object p7, p0, Ldef/bcq$c;->cGI:Ldef/bce;

    .line 303
    sget p2, Ldef/bbg$h;->iv_album_content_image:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Ldef/bcq$c;->cGJ:Landroid/widget/ImageView;

    .line 304
    sget p2, Ldef/bbg$h;->layout_album_check:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/FrameLayout;

    iput-object p2, p0, Ldef/bcq$c;->cGK:Landroid/widget/FrameLayout;

    .line 305
    sget p2, Ldef/bbg$h;->cb_album_check:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/support/v7/widget/AppCompatCheckBox;

    iput-object p2, p0, Ldef/bcq$c;->cGi:Landroid/support/v7/widget/AppCompatCheckBox;

    .line 306
    sget p2, Ldef/bbg$h;->tv_duration:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Ldef/bcq$c;->cGh:Landroid/widget/TextView;

    .line 307
    sget p2, Ldef/bbg$h;->layout_layer:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/FrameLayout;

    iput-object p2, p0, Ldef/bcq$c;->cGj:Landroid/widget/FrameLayout;

    .line 309
    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 310
    iget-object p1, p0, Ldef/bcq$c;->cGK:Landroid/widget/FrameLayout;

    invoke-virtual {p1, p0}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 311
    iget-object p1, p0, Ldef/bcq$c;->cGj:Landroid/widget/FrameLayout;

    invoke-virtual {p1, p0}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 312
    iget p1, p0, Ldef/bcq$c;->cFQ:I

    const/4 p2, 0x1

    if-ne p1, p2, :cond_0

    .line 313
    iget-object p1, p0, Ldef/bcq$c;->cGi:Landroid/support/v7/widget/AppCompatCheckBox;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/support/v7/widget/AppCompatCheckBox;->setVisibility(I)V

    .line 314
    iget-object p1, p0, Ldef/bcq$c;->cGi:Landroid/support/v7/widget/AppCompatCheckBox;

    invoke-virtual {p1, p5}, Landroid/support/v7/widget/AppCompatCheckBox;->setSupportButtonTintList(Landroid/content/res/ColorStateList;)V

    goto :goto_0

    .line 316
    :cond_0
    iget-object p1, p0, Ldef/bcq$c;->cGi:Landroid/support/v7/widget/AppCompatCheckBox;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/support/v7/widget/AppCompatCheckBox;->setVisibility(I)V

    :goto_0
    return-void
.end method


# virtual methods
.method f(Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;)V
    .locals 4

    .line 321
    invoke-static {}, Lcom/mimikko/mimikkoui/photo_process/album/b;->apT()Lcom/mimikko/mimikkoui/photo_process/album/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/c;->apU()Lcom/mimikko/mimikkoui/photo_process/album/d;

    move-result-object v0

    iget-object v1, p0, Ldef/bcq$c;->cGJ:Landroid/widget/ImageView;

    iget v2, p0, Ldef/bcq$c;->cGE:I

    iget v3, p0, Ldef/bcq$c;->cGE:I

    invoke-interface {v0, v1, p1, v2, v3}, Lcom/mimikko/mimikkoui/photo_process/album/d;->a(Landroid/widget/ImageView;Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;II)V

    .line 322
    iget-object v0, p0, Ldef/bcq$c;->cGi:Landroid/support/v7/widget/AppCompatCheckBox;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->isChecked()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/AppCompatCheckBox;->setChecked(Z)V

    .line 323
    iget-object v0, p0, Ldef/bcq$c;->cGh:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->getDuration()J

    move-result-wide v1

    invoke-static {v1, v2}, Ldef/bcv;->cy(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 325
    iget-object v0, p0, Ldef/bcq$c;->cGj:Landroid/widget/FrameLayout;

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

    .line 330
    iget-object v0, p0, Ldef/bcq$c;->itemView:Landroid/view/View;

    if-ne p1, v0, :cond_0

    .line 331
    iget v0, p0, Ldef/bcq$c;->cFQ:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 333
    :pswitch_0
    iget-object p1, p0, Ldef/bcq$c;->cGI:Ldef/bce;

    if-eqz p1, :cond_2

    .line 334
    iget-object p1, p0, Ldef/bcq$c;->cGi:Landroid/support/v7/widget/AppCompatCheckBox;

    invoke-virtual {p1}, Landroid/support/v7/widget/AppCompatCheckBox;->toggle()V

    .line 335
    iget-boolean p1, p0, Ldef/bcq$c;->cGF:Z

    .line 336
    iget-object v0, p0, Ldef/bcq$c;->cGI:Ldef/bce;

    iget-object v1, p0, Ldef/bcq$c;->cGi:Landroid/support/v7/widget/AppCompatCheckBox;

    invoke-virtual {p0}, Ldef/bcq$c;->getAdapterPosition()I

    move-result v2

    sub-int/2addr v2, p1

    iget-object p1, p0, Ldef/bcq$c;->cGi:Landroid/support/v7/widget/AppCompatCheckBox;

    invoke-virtual {p1}, Landroid/support/v7/widget/AppCompatCheckBox;->isChecked()Z

    move-result p1

    invoke-interface {v0, v1, v2, p1}, Ldef/bce;->a(Landroid/widget/CompoundButton;IZ)V

    goto :goto_0

    .line 341
    :pswitch_1
    iget-object v0, p0, Ldef/bcq$c;->cFz:Ldef/bcf;

    if-eqz v0, :cond_2

    .line 342
    iget-boolean v0, p0, Ldef/bcq$c;->cGF:Z

    .line 343
    iget-object v1, p0, Ldef/bcq$c;->cFz:Ldef/bcf;

    invoke-virtual {p0}, Ldef/bcq$c;->getAdapterPosition()I

    move-result v2

    sub-int/2addr v2, v0

    invoke-interface {v1, p1, v2}, Ldef/bcf;->onItemClick(Landroid/view/View;I)V

    goto :goto_0

    .line 348
    :cond_0
    iget-object v0, p0, Ldef/bcq$c;->cGK:Landroid/widget/FrameLayout;

    if-ne p1, v0, :cond_1

    .line 349
    iget-object p1, p0, Ldef/bcq$c;->cGi:Landroid/support/v7/widget/AppCompatCheckBox;

    invoke-virtual {p1}, Landroid/support/v7/widget/AppCompatCheckBox;->toggle()V

    .line 350
    iget-object p1, p0, Ldef/bcq$c;->cGI:Ldef/bce;

    if-eqz p1, :cond_2

    .line 351
    iget-object p1, p0, Ldef/bcq$c;->cGi:Landroid/support/v7/widget/AppCompatCheckBox;

    invoke-virtual {p1}, Landroid/support/v7/widget/AppCompatCheckBox;->isChecked()Z

    move-result p1

    .line 352
    iget-boolean v0, p0, Ldef/bcq$c;->cGF:Z

    .line 353
    iget-object v1, p0, Ldef/bcq$c;->cGI:Ldef/bce;

    iget-object v2, p0, Ldef/bcq$c;->cGi:Landroid/support/v7/widget/AppCompatCheckBox;

    invoke-virtual {p0}, Ldef/bcq$c;->getAdapterPosition()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-interface {v1, v2, v3, p1}, Ldef/bce;->a(Landroid/widget/CompoundButton;IZ)V

    goto :goto_0

    .line 355
    :cond_1
    iget-object v0, p0, Ldef/bcq$c;->cGj:Landroid/widget/FrameLayout;

    if-ne p1, v0, :cond_2

    .line 356
    iget-object v0, p0, Ldef/bcq$c;->cFz:Ldef/bcf;

    if-eqz v0, :cond_2

    .line 357
    iget-boolean v0, p0, Ldef/bcq$c;->cGF:Z

    .line 358
    iget-object v1, p0, Ldef/bcq$c;->cFz:Ldef/bcf;

    invoke-virtual {p0}, Ldef/bcq$c;->getAdapterPosition()I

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
