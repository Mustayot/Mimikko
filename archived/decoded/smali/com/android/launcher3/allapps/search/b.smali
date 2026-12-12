.class public Lcom/android/launcher3/allapps/search/b;
.super Ljava/lang/Object;
.source "DefaultAppSearchAlgorithm.java"

# interfaces
.implements Lcom/android/launcher3/allapps/search/d;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/allapps/search/b$a;
    }
.end annotation


# instance fields
.field protected QL:Landroid/os/Handler;

.field private QM:Lcom/android/launcher3/allapps/e;

.field private Qc:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/launcher3/e;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/android/launcher3/allapps/e;)V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput-object p1, p0, Lcom/android/launcher3/allapps/search/b;->QM:Lcom/android/launcher3/allapps/e;

    .line 45
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/allapps/search/b;->QL:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/launcher3/e;",
            ">;)V"
        }
    .end annotation

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Lcom/android/launcher3/allapps/search/b;->Qc:Ljava/util/List;

    .line 38
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/allapps/search/b;->QL:Landroid/os/Handler;

    return-void
.end method

.method public static a(Lcom/android/launcher3/e;Ljava/lang/String;)Z
    .locals 6

    .line 123
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 125
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    .line 128
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x20

    if-ne v4, v5, :cond_0

    goto :goto_1

    .line 132
    :cond_0
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 135
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 136
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    .line 138
    invoke-virtual {p0}, Lcom/android/launcher3/e;->gO()Ljava/lang/String;

    move-result-object v1

    .line 140
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lt v1, v0, :cond_3

    if-gtz v0, :cond_2

    goto :goto_2

    .line 143
    :cond_2
    invoke-virtual {p0}, Lcom/android/launcher3/e;->gO()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/android/launcher3/allapps/search/b;->t(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_3
    :goto_2
    return v2
.end method

.method public static a(Lcom/android/launcher3/e;Ljava/lang/String;Lcom/android/launcher3/allapps/search/b$a;)Z
    .locals 9

    .line 93
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    .line 95
    iget-object p0, p0, Lcom/android/launcher3/e;->title:Ljava/lang/CharSequence;

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    .line 96
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    if-lt v1, v0, :cond_4

    if-gtz v0, :cond_0

    goto :goto_2

    .line 104
    :cond_0
    invoke-virtual {p0, v2}, Ljava/lang/String;->codePointAt(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->getType(I)I

    move-result v3

    sub-int v4, v1, v0

    move v6, v3

    const/4 v3, 0x0

    const/4 v5, 0x0

    :goto_0
    if-gt v3, v4, :cond_3

    const/4 v7, 0x1

    add-int/lit8 v8, v1, -0x1

    if-ge v3, v8, :cond_1

    add-int/lit8 v8, v3, 0x1

    .line 111
    invoke-virtual {p0, v8}, Ljava/lang/String;->codePointAt(I)I

    move-result v8

    invoke-static {v8}, Ljava/lang/Character;->getType(I)I

    move-result v8

    goto :goto_1

    :cond_1
    const/4 v8, 0x0

    .line 112
    :goto_1
    invoke-static {v6, v5, v8}, Lcom/android/launcher3/allapps/search/b;->e(III)Z

    move-result v5

    if-eqz v5, :cond_2

    add-int v5, v3, v0

    .line 113
    invoke-virtual {p0, v3, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2, p1, v5}, Lcom/android/launcher3/allapps/search/b$a;->matches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    return v7

    :cond_2
    add-int/lit8 v3, v3, 0x1

    move v5, v6

    move v6, v8

    goto :goto_0

    :cond_3
    return v2

    :cond_4
    :goto_2
    return v2
.end method

.method private aF(Ljava/lang/String;)Ljava/util/ArrayList;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/util/b;",
            ">;"
        }
    .end annotation

    .line 72
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    .line 73
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 74
    invoke-static {}, Lcom/android/launcher3/allapps/search/b$a;->oA()Lcom/android/launcher3/allapps/search/b$a;

    move-result-object v1

    .line 79
    iget-object v2, p0, Lcom/android/launcher3/allapps/search/b;->Qc:Ljava/util/List;

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/android/launcher3/allapps/search/b;->Qc:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_1

    .line 80
    :cond_0
    iget-object v2, p0, Lcom/android/launcher3/allapps/search/b;->QM:Lcom/android/launcher3/allapps/e;

    invoke-virtual {v2}, Lcom/android/launcher3/allapps/e;->od()Ljava/util/List;

    move-result-object v2

    iput-object v2, p0, Lcom/android/launcher3/allapps/search/b;->Qc:Ljava/util/List;

    .line 83
    :cond_1
    iget-object v2, p0, Lcom/android/launcher3/allapps/search/b;->Qc:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/e;

    .line 84
    invoke-static {v3, p1, v1}, Lcom/android/launcher3/allapps/search/b;->b(Lcom/android/launcher3/e;Ljava/lang/String;Lcom/android/launcher3/allapps/search/b$a;)Z

    move-result v4

    if-nez v4, :cond_3

    invoke-static {v3, p1}, Lcom/android/launcher3/allapps/search/b;->a(Lcom/android/launcher3/e;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 85
    :cond_3
    invoke-virtual {v3}, Lcom/android/launcher3/e;->gJ()Lcom/android/launcher3/util/b;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_4
    return-object v0
.end method

.method public static b(Lcom/android/launcher3/e;Ljava/lang/String;Lcom/android/launcher3/allapps/search/b$a;)Z
    .locals 5

    .line 181
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    .line 183
    iget-object p0, p0, Lcom/android/launcher3/e;->title:Ljava/lang/CharSequence;

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    .line 184
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    if-lt v1, v0, :cond_3

    if-gtz v0, :cond_0

    goto :goto_1

    :cond_0
    sub-int/2addr v1, v0

    const/4 v3, 0x0

    :goto_0
    if-gt v3, v1, :cond_2

    add-int v4, v3, v0

    .line 192
    invoke-virtual {p0, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, p1, v4}, Lcom/android/launcher3/allapps/search/b$a;->matches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return v2

    :cond_3
    :goto_1
    return v2
.end method

.method private static e(III)Z
    .locals 2

    const/4 v0, 0x1

    if-eqz p1, :cond_6

    packed-switch p1, :pswitch_data_0

    const/16 v1, 0x14

    if-eq p0, v1, :cond_5

    const/4 v1, 0x0

    packed-switch p0, :pswitch_data_1

    packed-switch p0, :pswitch_data_2

    packed-switch p0, :pswitch_data_3

    return v1

    :pswitch_0
    const/16 p0, 0x9

    if-eq p1, p0, :cond_0

    const/16 p0, 0xa

    if-eq p1, p0, :cond_0

    const/16 p0, 0xb

    if-eq p1, p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0

    :pswitch_1
    const/4 p0, 0x5

    if-gt p1, p0, :cond_2

    if-gtz p1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :cond_2
    :goto_1
    return v0

    :pswitch_2
    if-ne p2, v0, :cond_3

    return v0

    :cond_3
    :pswitch_3
    if-eq p1, v0, :cond_4

    goto :goto_2

    :cond_4
    const/4 v0, 0x0

    :goto_2
    return v0

    :cond_5
    :pswitch_4
    return v0

    :cond_6
    :pswitch_5
    return v0

    :pswitch_data_0
    .packed-switch 0xc
        :pswitch_5
        :pswitch_5
        :pswitch_5
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_3
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x9
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x18
        :pswitch_4
        :pswitch_4
        :pswitch_4
    .end packed-switch
.end method

.method public static t(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    .line 151
    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0, p1}, Lcom/android/launcher3/allapps/search/b;->u(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public static u(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 7

    .line 158
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    .line 160
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 161
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    move v4, v2

    const/4 v2, 0x0

    const/4 v5, 0x0

    :goto_0
    if-ge v2, v3, :cond_2

    .line 163
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-ne v6, v4, :cond_1

    add-int/lit8 v5, v5, 0x1

    if-lt v5, v0, :cond_0

    goto :goto_1

    .line 169
    :cond_0
    invoke-virtual {p1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v4

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    if-lt v5, v0, :cond_3

    const/4 v1, 0x1

    :cond_3
    return v1
.end method


# virtual methods
.method public a(Ljava/lang/String;Lcom/android/launcher3/allapps/search/a$a;)V
    .locals 3

    .line 59
    invoke-direct {p0, p1}, Lcom/android/launcher3/allapps/search/b;->aF(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    .line 60
    iget-object v1, p0, Lcom/android/launcher3/allapps/search/b;->QL:Landroid/os/Handler;

    new-instance v2, Lcom/android/launcher3/allapps/search/b$1;

    invoke-direct {v2, p0, p2, p1, v0}, Lcom/android/launcher3/allapps/search/b$1;-><init>(Lcom/android/launcher3/allapps/search/b;Lcom/android/launcher3/allapps/search/a$a;Ljava/lang/String;Ljava/util/ArrayList;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public aG(Z)V
    .locals 1

    if-eqz p1, :cond_0

    .line 52
    iget-object p1, p0, Lcom/android/launcher3/allapps/search/b;->QL:Landroid/os/Handler;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method
