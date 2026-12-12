.class public Ldef/bil;
.super Ldef/bit;
.source "CategoryPreferenceItem.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ldef/bit;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ldef/biu;)V
    .locals 1

    .line 9
    invoke-super {p0, p1}, Ldef/bit;->a(Ldef/biu;)V

    .line 10
    iget v0, p0, Ldef/bil;->cXf:I

    if-eqz v0, :cond_0

    iget-object v0, p1, Ldef/biu;->car:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 11
    iget-object p1, p1, Ldef/biu;->car:Landroid/widget/TextView;

    iget v0, p0, Ldef/bil;->cXf:I

    invoke-static {p1, v0}, Ldef/bhs;->a(Landroid/widget/TextView;I)V

    :cond_0
    return-void
.end method
