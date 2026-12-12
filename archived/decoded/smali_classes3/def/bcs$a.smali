.class Ldef/bcs$a;
.super Landroid/support/v7/widget/RecyclerView$ViewHolder;
.source "AlbumFolderAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bcs;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# instance fields
.field private cBe:Landroid/widget/TextView;

.field private cFz:Ldef/bcf;

.field private cGJ:Landroid/widget/ImageView;

.field private cGL:I

.field private cGO:Landroid/support/v7/widget/AppCompatRadioButton;


# direct methods
.method private constructor <init>(Landroid/view/View;ILandroid/content/res/ColorStateList;Ldef/bcf;)V
    .locals 0

    .line 107
    invoke-direct {p0, p1}, Landroid/support/v7/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 109
    iput p2, p0, Ldef/bcs$a;->cGL:I

    .line 110
    iput-object p4, p0, Ldef/bcs$a;->cFz:Ldef/bcf;

    .line 112
    sget p2, Ldef/bbg$h;->iv_gallery_preview_image:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Ldef/bcs$a;->cGJ:Landroid/widget/ImageView;

    .line 113
    sget p2, Ldef/bbg$h;->tv_gallery_preview_title:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Ldef/bcs$a;->cBe:Landroid/widget/TextView;

    .line 114
    sget p2, Ldef/bbg$h;->rb_gallery_preview_check:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/support/v7/widget/AppCompatRadioButton;

    iput-object p2, p0, Ldef/bcs$a;->cGO:Landroid/support/v7/widget/AppCompatRadioButton;

    .line 116
    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 118
    iget-object p1, p0, Ldef/bcs$a;->cGO:Landroid/support/v7/widget/AppCompatRadioButton;

    invoke-virtual {p1, p3}, Landroid/support/v7/widget/AppCompatRadioButton;->setSupportButtonTintList(Landroid/content/res/ColorStateList;)V

    return-void
.end method

.method synthetic constructor <init>(Landroid/view/View;ILandroid/content/res/ColorStateList;Ldef/bcf;Ldef/bcs$1;)V
    .locals 0

    .line 97
    invoke-direct {p0, p1, p2, p3, p4}, Ldef/bcs$a;-><init>(Landroid/view/View;ILandroid/content/res/ColorStateList;Ldef/bcf;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;)V
    .locals 4

    .line 122
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->aqd()Ljava/util/ArrayList;

    move-result-object v0

    .line 123
    iget-object v1, p0, Ldef/bcs$a;->cBe:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ") "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 124
    iget-object v1, p0, Ldef/bcs$a;->cGO:Landroid/support/v7/widget/AppCompatRadioButton;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFolder;->isChecked()Z

    move-result p1

    invoke-virtual {v1, p1}, Landroid/support/v7/widget/AppCompatRadioButton;->setChecked(Z)V

    .line 126
    invoke-static {}, Lcom/mimikko/mimikkoui/photo_process/album/b;->apT()Lcom/mimikko/mimikkoui/photo_process/album/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/album/c;->apU()Lcom/mimikko/mimikkoui/photo_process/album/d;

    move-result-object p1

    iget-object v1, p0, Ldef/bcs$a;->cGJ:Landroid/widget/ImageView;

    const/4 v2, 0x0

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    iget v2, p0, Ldef/bcs$a;->cGL:I

    iget v3, p0, Ldef/bcs$a;->cGL:I

    invoke-interface {p1, v1, v0, v2, v3}, Lcom/mimikko/mimikkoui/photo_process/album/d;->a(Landroid/widget/ImageView;Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;II)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 131
    iget-object v0, p0, Ldef/bcs$a;->cFz:Ldef/bcf;

    if-eqz v0, :cond_0

    .line 132
    iget-object v0, p0, Ldef/bcs$a;->cFz:Ldef/bcf;

    invoke-virtual {p0}, Ldef/bcs$a;->getAdapterPosition()I

    move-result v1

    invoke-interface {v0, p1, v1}, Ldef/bcf;->onItemClick(Landroid/view/View;I)V

    :cond_0
    return-void
.end method
