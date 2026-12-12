.class public Lcom/mimikko/user/function/feedback/edit/b;
.super Ljava/lang/Object;
.source "FeedbackData.java"


# static fields
.field public static final doo:I = 0x0

.field public static final dop:I = 0x1

.field public static final doq:I = 0x2


# instance fields
.field private dec:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/user/function/feedback/edit/c;",
            ">;"
        }
    .end annotation
.end field

.field private dor:Ljava/lang/String;

.field private dos:Ljava/lang/String;

.field private dot:Ljava/lang/String;

.field private dou:Ljava/lang/String;

.field private dov:Ljava/lang/String;

.field private dow:Ljava/lang/String;

.field private dox:Ljava/lang/String;

.field private doy:Ljava/lang/String;

.field private email:Ljava/lang/String;

.field private feedbackType:I

.field private module:Ljava/lang/String;

.field private phone:Ljava/lang/String;

.field private versionName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/mimikko/user/function/feedback/edit/c;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    iput p1, p0, Lcom/mimikko/user/function/feedback/edit/b;->feedbackType:I

    .line 54
    iput-object p2, p0, Lcom/mimikko/user/function/feedback/edit/b;->dor:Ljava/lang/String;

    .line 55
    iput-object p3, p0, Lcom/mimikko/user/function/feedback/edit/b;->dec:Ljava/util/List;

    .line 56
    iput-object p4, p0, Lcom/mimikko/user/function/feedback/edit/b;->dos:Ljava/lang/String;

    .line 57
    iput-object p5, p0, Lcom/mimikko/user/function/feedback/edit/b;->phone:Ljava/lang/String;

    .line 58
    iput-object p6, p0, Lcom/mimikko/user/function/feedback/edit/b;->email:Ljava/lang/String;

    .line 59
    iput-object p7, p0, Lcom/mimikko/user/function/feedback/edit/b;->module:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/mimikko/user/function/feedback/edit/c;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    iput p1, p0, Lcom/mimikko/user/function/feedback/edit/b;->feedbackType:I

    .line 67
    iput-object p2, p0, Lcom/mimikko/user/function/feedback/edit/b;->dor:Ljava/lang/String;

    .line 68
    iput-object p3, p0, Lcom/mimikko/user/function/feedback/edit/b;->dec:Ljava/util/List;

    .line 69
    iput-object p4, p0, Lcom/mimikko/user/function/feedback/edit/b;->dos:Ljava/lang/String;

    .line 70
    iput-object p5, p0, Lcom/mimikko/user/function/feedback/edit/b;->phone:Ljava/lang/String;

    .line 71
    iput-object p6, p0, Lcom/mimikko/user/function/feedback/edit/b;->email:Ljava/lang/String;

    .line 72
    iput-object p7, p0, Lcom/mimikko/user/function/feedback/edit/b;->module:Ljava/lang/String;

    .line 73
    iput-object p8, p0, Lcom/mimikko/user/function/feedback/edit/b;->dot:Ljava/lang/String;

    .line 74
    iput-object p9, p0, Lcom/mimikko/user/function/feedback/edit/b;->versionName:Ljava/lang/String;

    .line 75
    iput-object p10, p0, Lcom/mimikko/user/function/feedback/edit/b;->dou:Ljava/lang/String;

    .line 76
    iput-object p12, p0, Lcom/mimikko/user/function/feedback/edit/b;->dow:Ljava/lang/String;

    .line 77
    iput-object p13, p0, Lcom/mimikko/user/function/feedback/edit/b;->dox:Ljava/lang/String;

    .line 78
    iput-object p14, p0, Lcom/mimikko/user/function/feedback/edit/b;->doy:Ljava/lang/String;

    .line 79
    iput-object p11, p0, Lcom/mimikko/user/function/feedback/edit/b;->dov:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public aAa()Ljava/lang/String;
    .locals 1

    .line 155
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/b;->dou:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/b;->dou:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public aAb()Ljava/lang/String;
    .locals 1

    .line 163
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/b;->dow:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/b;->dow:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public aAc()Ljava/lang/String;
    .locals 1

    .line 171
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/b;->dox:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/b;->dox:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public aAd()Ljava/lang/String;
    .locals 1

    .line 179
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/b;->doy:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/b;->doy:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public aAe()Ljava/lang/String;
    .locals 1

    .line 187
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/b;->dov:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/b;->dov:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public azV()I
    .locals 1

    .line 83
    iget v0, p0, Lcom/mimikko/user/function/feedback/edit/b;->feedbackType:I

    return v0
.end method

.method public azW()Ljava/lang/String;
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/b;->dor:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/b;->dor:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public azX()Ljava/lang/String;
    .locals 1

    .line 107
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/b;->dos:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/b;->dos:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public azY()Ljava/lang/String;
    .locals 1

    .line 139
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/b;->dot:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/b;->dot:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public azZ()Ljava/lang/String;
    .locals 1

    .line 147
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/b;->versionName:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/b;->versionName:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public bm(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/user/function/feedback/edit/c;",
            ">;)V"
        }
    .end annotation

    .line 103
    iput-object p1, p0, Lcom/mimikko/user/function/feedback/edit/b;->dec:Ljava/util/List;

    return-void
.end method

.method public getEmail()Ljava/lang/String;
    .locals 1

    .line 123
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/b;->email:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/b;->email:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public getFiles()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mimikko/user/function/feedback/edit/c;",
            ">;"
        }
    .end annotation

    .line 99
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/b;->dec:Ljava/util/List;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/b;->dec:Ljava/util/List;

    :goto_0
    return-object v0
.end method

.method public getModule()Ljava/lang/String;
    .locals 1

    .line 131
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/b;->module:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/b;->module:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public getPhone()Ljava/lang/String;
    .locals 1

    .line 115
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/b;->phone:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/b;->phone:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public kA(Ljava/lang/String;)V
    .locals 0

    .line 151
    iput-object p1, p0, Lcom/mimikko/user/function/feedback/edit/b;->versionName:Ljava/lang/String;

    return-void
.end method

.method public kB(Ljava/lang/String;)V
    .locals 0

    .line 159
    iput-object p1, p0, Lcom/mimikko/user/function/feedback/edit/b;->dou:Ljava/lang/String;

    return-void
.end method

.method public kC(Ljava/lang/String;)V
    .locals 0

    .line 167
    iput-object p1, p0, Lcom/mimikko/user/function/feedback/edit/b;->dow:Ljava/lang/String;

    return-void
.end method

.method public kD(Ljava/lang/String;)V
    .locals 0

    .line 175
    iput-object p1, p0, Lcom/mimikko/user/function/feedback/edit/b;->dox:Ljava/lang/String;

    return-void
.end method

.method public kE(Ljava/lang/String;)V
    .locals 0

    .line 183
    iput-object p1, p0, Lcom/mimikko/user/function/feedback/edit/b;->doy:Ljava/lang/String;

    return-void
.end method

.method public kF(Ljava/lang/String;)V
    .locals 0

    .line 191
    iput-object p1, p0, Lcom/mimikko/user/function/feedback/edit/b;->dov:Ljava/lang/String;

    return-void
.end method

.method public ks(Ljava/lang/String;)V
    .locals 0

    .line 95
    iput-object p1, p0, Lcom/mimikko/user/function/feedback/edit/b;->dor:Ljava/lang/String;

    return-void
.end method

.method public kx(Ljava/lang/String;)V
    .locals 0

    .line 111
    iput-object p1, p0, Lcom/mimikko/user/function/feedback/edit/b;->dos:Ljava/lang/String;

    return-void
.end method

.method public ky(Ljava/lang/String;)V
    .locals 0

    .line 135
    iput-object p1, p0, Lcom/mimikko/user/function/feedback/edit/b;->module:Ljava/lang/String;

    return-void
.end method

.method public kz(Ljava/lang/String;)V
    .locals 0

    .line 143
    iput-object p1, p0, Lcom/mimikko/user/function/feedback/edit/b;->dot:Ljava/lang/String;

    return-void
.end method

.method public oU(I)V
    .locals 0

    .line 87
    iput p1, p0, Lcom/mimikko/user/function/feedback/edit/b;->feedbackType:I

    return-void
.end method

.method public setEmail(Ljava/lang/String;)V
    .locals 0

    .line 127
    iput-object p1, p0, Lcom/mimikko/user/function/feedback/edit/b;->email:Ljava/lang/String;

    return-void
.end method

.method public setPhone(Ljava/lang/String;)V
    .locals 0

    .line 119
    iput-object p1, p0, Lcom/mimikko/user/function/feedback/edit/b;->phone:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 196
    new-instance v0, Lcom/google/gson/e;

    invoke-direct {v0}, Lcom/google/gson/e;-><init>()V

    invoke-virtual {v0, p0}, Lcom/google/gson/e;->W(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
