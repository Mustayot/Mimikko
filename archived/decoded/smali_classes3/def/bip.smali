.class public Ldef/bip;
.super Ldef/bit;
.source "HorizontalPreferenceItem.java"


# instance fields
.field private value:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 15
    invoke-direct {p0}, Ldef/bit;-><init>()V

    const/4 v0, 0x0

    .line 13
    iput-object v0, p0, Ldef/bip;->value:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public a(Ldef/biu;)V
    .locals 2

    .line 20
    invoke-super {p0, p1}, Ldef/bit;->a(Ldef/biu;)V

    .line 21
    sget v0, Ldef/bic$i;->icon_arrow_right:I

    invoke-virtual {p0}, Ldef/bip;->isEnable()Z

    move-result v1

    invoke-virtual {p1, v0, v1}, Ldef/biu;->s(IZ)Ldef/bik;

    .line 22
    iget v0, p0, Ldef/bip;->cXk:I

    invoke-virtual {p1, v0}, Ldef/biu;->getView(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    if-eqz p1, :cond_0

    .line 24
    iget-object v0, p0, Ldef/bip;->value:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public getValue()Ljava/lang/String;
    .locals 1

    .line 29
    iget-object v0, p0, Ldef/bip;->value:Ljava/lang/String;

    return-object v0
.end method

.method public setValue(Ljava/lang/String;)V
    .locals 0

    .line 33
    iput-object p1, p0, Ldef/bip;->value:Ljava/lang/String;

    return-void
.end method
