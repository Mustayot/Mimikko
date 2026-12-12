.class Ldef/bga$3;
.super Landroid/widget/CursorAdapter;
.source "PromptDialogController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/bga;->b(Landroid/database/Cursor;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnMultiChoiceClickListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cSv:Ldef/bga;

.field final synthetic cSw:Ljava/lang/String;

.field final synthetic cSx:Ljava/lang/String;

.field private final mIsCheckedIndex:I

.field private final mLabelIndex:I


# direct methods
.method constructor <init>(Ldef/bga;Landroid/content/Context;Landroid/database/Cursor;ZLjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 338
    iput-object p1, p0, Ldef/bga$3;->cSv:Ldef/bga;

    iput-object p5, p0, Ldef/bga$3;->cSw:Ljava/lang/String;

    iput-object p6, p0, Ldef/bga$3;->cSx:Ljava/lang/String;

    invoke-direct {p0, p2, p3, p4}, Landroid/widget/CursorAdapter;-><init>(Landroid/content/Context;Landroid/database/Cursor;Z)V

    .line 343
    invoke-virtual {p0}, Ldef/bga$3;->getCursor()Landroid/database/Cursor;

    move-result-object p1

    .line 344
    iget-object p2, p0, Ldef/bga$3;->cSw:Ljava/lang/String;

    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result p2

    iput p2, p0, Ldef/bga$3;->mLabelIndex:I

    .line 345
    iget-object p2, p0, Ldef/bga$3;->cSx:Ljava/lang/String;

    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Ldef/bga$3;->mIsCheckedIndex:I

    return-void
.end method


# virtual methods
.method public bindView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V
    .locals 1

    .line 350
    invoke-static {}, Ldef/bga;->atR()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckedTextView;

    .line 351
    iget p2, p0, Ldef/bga$3;->mLabelIndex:I

    invoke-interface {p3, p2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/CheckedTextView;->setText(Ljava/lang/CharSequence;)V

    .line 352
    iget-object p1, p0, Ldef/bga$3;->cSv:Ldef/bga;

    invoke-static {p1}, Ldef/bga;->j(Ldef/bga;)Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 353
    iget-object p1, p0, Ldef/bga$3;->cSv:Ldef/bga;

    invoke-static {p1}, Ldef/bga;->j(Ldef/bga;)Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;

    move-result-object p1

    .line 354
    invoke-interface {p3}, Landroid/database/Cursor;->getPosition()I

    move-result p2

    iget v0, p0, Ldef/bga$3;->mIsCheckedIndex:I

    invoke-interface {p3, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result p3

    const/4 v0, 0x1

    if-ne p3, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 353
    :goto_0
    invoke-virtual {p1, p2, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;->setItemChecked(IZ)V

    :cond_1
    return-void
.end method

.method public newView(Landroid/content/Context;Landroid/database/Cursor;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    .line 360
    iget-object p1, p0, Ldef/bga$3;->cSv:Ldef/bga;

    invoke-static {p1}, Ldef/bga;->k(Ldef/bga;)Landroid/view/LayoutInflater;

    move-result-object p1

    invoke-static {}, Ldef/bga;->atS()I

    move-result p2

    const/4 v0, 0x0

    invoke-virtual {p1, p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method
