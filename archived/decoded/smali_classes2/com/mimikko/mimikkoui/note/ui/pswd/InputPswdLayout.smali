.class public Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;
.super Landroid/widget/RelativeLayout;
.source "InputPswdLayout.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "InputPswdLayout"

.field public static final VERIFY:I = 0x9

.field private static final cAR:J = 0xc8L

.field public static final cAS:I = 0x1

.field public static final cAT:I = 0x2

.field public static final cAU:I = 0x3

.field public static final cAV:I = 0x4

.field public static final cAW:I = 0x5

.field public static final cAX:I = 0x6

.field public static final cAY:I = 0x7

.field public static final cAZ:I = 0x8


# instance fields
.field private cBa:Landroid/widget/ImageView;

.field private cBb:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;

.field private cBc:Landroid/widget/TextView;

.field private cBd:Landroid/widget/TextView;

.field private cBe:Landroid/widget/TextView;

.field private cBf:Z

.field private cBg:Ljava/lang/String;

.field private cBh:Ldef/bau;

.field private cBi:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout$a;

.field private czX:Ldef/bat;

.field private mMode:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 61
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 65
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 69
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x0

    .line 52
    iput-boolean p2, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->cBf:Z

    const/4 p2, 0x0

    .line 53
    iput-object p2, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->cBg:Ljava/lang/String;

    .line 54
    iput-object p2, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->cBh:Ldef/bau;

    const/4 p2, -0x1

    .line 56
    iput p2, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->mMode:I

    .line 70
    invoke-static {}, Ldef/bat;->aof()Ldef/bat;

    move-result-object p2

    iput-object p2, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->czX:Ldef/bat;

    .line 71
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->cB(Landroid/content/Context;)V

    .line 72
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->ZR()V

    return-void
.end method

.method private ZR()V
    .locals 2

    .line 86
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->cBc:Landroid/widget/TextView;

    new-instance v1, Lcom/mimikko/mimikkoui/note/ui/pswd/-$$Lambda$InputPswdLayout$3tDp8wTgfqmKJEVTNgxd8wtLXBw;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/-$$Lambda$InputPswdLayout$3tDp8wTgfqmKJEVTNgxd8wtLXBw;-><init>(Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 88
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->cBd:Landroid/widget/TextView;

    new-instance v1, Lcom/mimikko/mimikkoui/note/ui/pswd/-$$Lambda$InputPswdLayout$awz9Y-ZfEkpcBPT08S6iBLAJlTM;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/-$$Lambda$InputPswdLayout$awz9Y-ZfEkpcBPT08S6iBLAJlTM;-><init>(Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 89
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->cBa:Landroid/widget/ImageView;

    new-instance v1, Lcom/mimikko/mimikkoui/note/ui/pswd/-$$Lambda$InputPswdLayout$Hqe4BHFI96a8bzj7jMdUVMnb6Jo;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/-$$Lambda$InputPswdLayout$Hqe4BHFI96a8bzj7jMdUVMnb6Jo;-><init>(Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 90
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->cBb:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;

    new-instance v1, Lcom/mimikko/mimikkoui/note/ui/pswd/-$$Lambda$InputPswdLayout$NbHcxLkaGqJYKxPRy79u2YlmdT8;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/-$$Lambda$InputPswdLayout$NbHcxLkaGqJYKxPRy79u2YlmdT8;-><init>(Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->setOnKeyBoardListener(Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView$a;)V

    return-void
.end method

.method private synthetic aF(Landroid/view/View;)V
    .locals 0

    .line 89
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->close()V

    return-void
.end method

.method private synthetic aG(Landroid/view/View;)V
    .locals 0

    .line 86
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->onClickConfirm()V

    return-void
.end method

.method private apg()V
    .locals 3

    .line 115
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->apk()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->aps()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 118
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->apm()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->apl()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 119
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->cBb:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Ldef/bbe$o;->note_input_pswd_hint_locked_or_unlock:I

    .line 120
    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 119
    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->setHintText(Ljava/lang/String;)V

    goto :goto_1

    .line 116
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->cBb:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Ldef/bbe$o;->note_input_pswd_hint_lock:I

    .line 117
    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 116
    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->setHintText(Ljava/lang/String;)V

    :cond_3
    :goto_1
    return-void
.end method

.method private aph()V
    .locals 2

    .line 125
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->cBd:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->apk()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->aps()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/16 v1, 0x8

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method private apj()V
    .locals 2

    .line 190
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->cBi:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout$a;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-wide/16 v0, 0xc8

    .line 193
    invoke-static {v0, v1}, Ldef/bhq;->cD(J)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 196
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->cBi:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout$a;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout$a;->agJ()V

    return-void
.end method

.method private apu()V
    .locals 3

    .line 286
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldef/bay;->eQ(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 287
    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->czX:Ldef/bat;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Ldef/bat;->H(Landroid/content/Context;Ljava/lang/String;)Ldef/bav;

    move-result-object v0

    .line 288
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v0, v0, Ldef/bav;->czw:Landroid/net/Uri;

    const/16 v2, 0xa

    invoke-static {v1, v0, p0, v2}, Ldef/bbb;->a(Landroid/content/Context;Landroid/net/Uri;Landroid/view/View;I)V

    return-void
.end method

.method private synthetic apv()V
    .locals 1

    .line 280
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->cBb:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->requestFocus()Z

    .line 281
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->cBb:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;

    invoke-static {v0}, Ldef/bgx;->bY(Landroid/view/View;)V

    return-void
.end method

.method private synthetic apw()V
    .locals 0

    .line 90
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->onClickConfirm()V

    return-void
.end method

.method private synthetic bJ(Landroid/view/View;)V
    .locals 0

    .line 88
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->apj()V

    return-void
.end method

.method private cB(Landroid/content/Context;)V
    .locals 1

    .line 76
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Ldef/bbe$l;->layout_note_input_pswd:I

    invoke-virtual {p1, v0, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 78
    sget v0, Ldef/bbe$i;->iv_note_toolbar_back:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->cBa:Landroid/widget/ImageView;

    .line 79
    sget v0, Ldef/bbe$i;->iv_note_toolbar_title:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->cBe:Landroid/widget/TextView;

    .line 80
    sget v0, Ldef/bbe$i;->view_input_pswd:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->cBb:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;

    .line 81
    sget v0, Ldef/bbe$i;->tv_pswd_input_complete:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->cBc:Landroid/widget/TextView;

    .line 82
    sget v0, Ldef/bbe$i;->tv_forget_pswd:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->cBd:Landroid/widget/TextView;

    return-void
.end method

.method private close(Z)V
    .locals 2

    .line 263
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->cBb:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->clearFocus()V

    .line 264
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->cBb:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;

    invoke-static {v0}, Ldef/bgx;->hide(Landroid/view/View;)V

    .line 265
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->cBi:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout$a;

    if-eqz v0, :cond_0

    .line 266
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->cBi:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout$a;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->cBh:Ldef/bau;

    invoke-interface {v0, p1, v1}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout$a;->a(ZLdef/bau;)V

    :cond_0
    return-void
.end method

.method private gW(Ljava/lang/String;)V
    .locals 1

    .line 213
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Ldef/bht;->a(Landroid/content/Context;Ljava/lang/CharSequence;)V

    return-void
.end method

.method private gY(Ljava/lang/String;)V
    .locals 0

    .line 153
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->gZ(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 p1, 0x1

    .line 156
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->close(Z)V

    return-void
.end method

.method private gZ(Ljava/lang/String;)Z
    .locals 1

    .line 181
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldef/bay;->eV(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 182
    invoke-static {p1, v0}, Ldef/bay;->Y(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 183
    sget p1, Ldef/bbe$o;->input_pswd_error:I

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->mj(I)V

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public static synthetic lambda$3tDp8wTgfqmKJEVTNgxd8wtLXBw(Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->aG(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$Hqe4BHFI96a8bzj7jMdUVMnb6Jo(Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->aF(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$NbHcxLkaGqJYKxPRy79u2YlmdT8(Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->apw()V

    return-void
.end method

.method public static synthetic lambda$awz9Y-ZfEkpcBPT08S6iBLAJlTM(Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->bJ(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$chbzUELikzXLka94YVP6uMrel2w(Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->apv()V

    return-void
.end method

.method private mj(I)V
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/StringRes;
        .end annotation
    .end param

    .line 217
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Ldef/bht;->K(Landroid/content/Context;I)V

    return-void
.end method

.method private onClickConfirm()V
    .locals 4

    const-wide/16 v0, 0xc8

    .line 129
    invoke-static {v0, v1}, Ldef/bhq;->cD(J)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 132
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->cBb:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->getPassword()Ljava/lang/String;

    move-result-object v0

    .line 133
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 134
    sget v0, Ldef/bbe$o;->input_pswd_error_imperfect:I

    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->mj(I)V

    return-void

    :cond_1
    const-string v1, "InputPswdLayout"

    .line 137
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " onClickConfirm mode = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->mMode:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 138
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->apk()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 139
    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->setPassword(Ljava/lang/String;)V

    goto :goto_0

    .line 140
    :cond_2
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->apm()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 141
    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->gY(Ljava/lang/String;)V

    goto :goto_0

    .line 142
    :cond_3
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->apl()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 143
    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->gY(Ljava/lang/String;)V

    goto :goto_0

    .line 144
    :cond_4
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->aps()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 145
    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->setPassword(Ljava/lang/String;)V

    goto :goto_0

    .line 146
    :cond_5
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->apt()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 147
    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->gY(Ljava/lang/String;)V

    :cond_6
    :goto_0
    return-void
.end method

.method private setPassword(Ljava/lang/String;)V
    .locals 3

    .line 162
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->cBf:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    .line 163
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->cBg:Ljava/lang/String;

    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 164
    sget p1, Ldef/bbe$o;->note_input_pswd_hint_lock_error:I

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->mj(I)V

    return-void

    .line 167
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->cBi:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout$a;

    if-eqz v0, :cond_1

    .line 168
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->cBi:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout$a;

    invoke-interface {v2}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout$a;->getUserId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Ldef/bay;->L(Landroid/content/Context;Ljava/lang/String;)V

    .line 170
    :cond_1
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Ldef/bay;->K(Landroid/content/Context;Ljava/lang/String;)V

    .line 171
    invoke-direct {p0, v1}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->close(Z)V

    goto :goto_0

    .line 173
    :cond_2
    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->cBg:Ljava/lang/String;

    .line 174
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->cBb:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v2, Ldef/bbe$o;->note_input_pswd_hint_lock_again:I

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->setHintText(Ljava/lang/String;)V

    .line 175
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->cBb:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->reset()V

    .line 176
    iput-boolean v1, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->cBf:Z

    :goto_0
    return-void
.end method

.method private setTitle(Ljava/lang/String;)V
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 111
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->cBe:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method public aoQ()V
    .locals 1

    .line 200
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->reset()V

    const/16 v0, 0x8

    .line 201
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->setMode(I)V

    return-void
.end method

.method public apk()Z
    .locals 2

    .line 221
    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->mMode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public apl()Z
    .locals 2

    .line 225
    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->mMode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public apm()Z
    .locals 1

    .line 229
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->apn()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->apo()Z

    move-result v0

    if-nez v0, :cond_1

    .line 230
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->app()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->apq()Z

    move-result v0

    if-nez v0, :cond_1

    .line 231
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->apr()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public apn()Z
    .locals 2

    .line 235
    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->mMode:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public apo()Z
    .locals 2

    .line 239
    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->mMode:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public app()Z
    .locals 2

    .line 243
    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->mMode:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public apq()Z
    .locals 2

    .line 247
    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->mMode:I

    const/4 v1, 0x6

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public apr()Z
    .locals 2

    .line 251
    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->mMode:I

    const/4 v1, 0x7

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public aps()Z
    .locals 2

    .line 255
    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->mMode:I

    const/16 v1, 0x8

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public apt()Z
    .locals 2

    .line 259
    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->mMode:I

    const/16 v1, 0x9

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public close()V
    .locals 1

    const/4 v0, 0x0

    .line 271
    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->close(Z)V

    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 3

    .line 277
    invoke-super {p0}, Landroid/widget/RelativeLayout;->onAttachedToWindow()V

    .line 278
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->apu()V

    .line 279
    new-instance v0, Lcom/mimikko/mimikkoui/note/ui/pswd/-$$Lambda$InputPswdLayout$chbzUELikzXLka94YVP6uMrel2w;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/-$$Lambda$InputPswdLayout$chbzUELikzXLka94YVP6uMrel2w;-><init>(Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;)V

    const-wide/16 v1, 0x64

    invoke-virtual {p0, v0, v1, v2}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public reset()V
    .locals 1

    .line 205
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->cBb:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->reset()V

    const/4 v0, -0x1

    .line 206
    iput v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->mMode:I

    const/4 v0, 0x0

    .line 207
    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->cBh:Ldef/bau;

    .line 208
    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->cBg:Ljava/lang/String;

    const/4 v0, 0x0

    .line 209
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->cBf:Z

    return-void
.end method

.method public setMode(I)V
    .locals 3

    const-string v0, "InputPswdLayout"

    .line 94
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " setMode mode = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 95
    iput p1, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->mMode:I

    .line 96
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->apg()V

    .line 97
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->aph()V

    return-void
.end method

.method public setModel(Ldef/bau;)V
    .locals 3
    .param p1    # Ldef/bau;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const-string v0, "InputPswdLayout"

    .line 105
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " setModel model = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ldef/bau;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 106
    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->cBh:Ldef/bau;

    .line 107
    iget-object p1, p1, Ldef/bau;->title:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->setTitle(Ljava/lang/String;)V

    return-void
.end method

.method public setOnEventListener(Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout$a;)V
    .locals 0

    .line 101
    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->cBi:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout$a;

    return-void
.end method
