.class public Ldef/bmb;
.super Ljava/lang/Object;
.source "VerifyUtils.java"


# static fields
.field public static final dvL:Ljava/lang/String; = "count_down_verify"

.field public static final dvM:I = 0x3c


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static aDb()V
    .locals 2

    const-string v0, "count_down_verify"

    const/16 v1, 0x3c

    .line 17
    invoke-static {v0, v1}, Ldef/bls;->I(Ljava/lang/String;I)V

    return-void
.end method

.method public static aDc()J
    .locals 2

    const-string v0, "count_down_verify"

    .line 21
    invoke-static {v0}, Ldef/bls;->lx(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method public static t(Landroid/widget/TextView;)V
    .locals 6

    if-eqz p0, :cond_0

    .line 26
    invoke-virtual {p0}, Landroid/widget/TextView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 27
    sget v1, Lcom/mimikko/user/b$q;->left_verify_seconds:I

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {}, Ldef/bmb;->aDc()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-virtual {v0, v1, v2}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method
