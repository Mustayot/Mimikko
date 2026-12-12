.class public Lcom/mimikko/mimikkoui/task/b;
.super Ljava/lang/Object;
.source "GuideTaskManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/task/b$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "GuideTaskManager"


# instance fields
.field private final cOS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/task/TaskEvent;",
            ">;"
        }
    .end annotation
.end field

.field private cOT:Lcom/mimikko/mimikkoui/task/c;

.field private cOU:Lcom/mimikko/mimikkoui/task/e;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/task/b;->cOS:Ljava/util/List;

    return-void
.end method

.method private a(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)Z
    .locals 6
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/mimikko/mimikkoui/task/TaskEvent;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 216
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/task/TaskEvent;->isFinished()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-boolean v0, p2, Lcom/mimikko/mimikkoui/task/TaskEvent;->isAutoGuide:Z

    if-nez v0, :cond_2

    iget-boolean v0, p2, Lcom/mimikko/mimikkoui/task/TaskEvent;->isTiped:Z

    if-nez v0, :cond_2

    const/4 v0, 0x1

    .line 217
    iput-boolean v0, p2, Lcom/mimikko/mimikkoui/task/TaskEvent;->isTiped:Z

    .line 218
    invoke-static {}, Lcom/mimikko/mimikkoui/task/h;->asM()Z

    move-result v1

    if-nez v1, :cond_0

    .line 219
    invoke-static {p2}, Lcom/mimikko/mimikkoui/task/g;->b(Lcom/mimikko/mimikkoui/task/TaskEvent;)Z

    .line 221
    :cond_0
    iget-boolean v1, p2, Lcom/mimikko/mimikkoui/task/TaskEvent;->awardTask:Z

    const v2, 0x104000a

    const/4 v3, 0x0

    const/high16 v4, 0x1040000

    if-eqz v1, :cond_1

    .line 222
    new-instance p2, Ldef/bfz$a;

    invoke-direct {p2, p1}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    sget v1, Lcom/mimikko/mimikkoui/task/d$h;->ic_prompt_success_100dp:I

    .line 223
    invoke-virtual {p2, v1}, Ldef/bfz$a;->nR(I)Ldef/bfz$a;

    move-result-object p2

    const-string v1, "\u606d\u559c\u60a8\u5b8c\u6210\u8be5\u4efb\u52a1\uff0c\u53bb\u9886\u53d6\u5956\u52b1\u5427\uff01"

    .line 224
    invoke-virtual {p2, v1}, Ldef/bfz$a;->n(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object p2

    .line 225
    invoke-virtual {p2, v4, v3}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p2

    new-instance v1, Lcom/mimikko/mimikkoui/task/-$$Lambda$b$N7FVkYFRNnN4QNapiHTyw2otpkw;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/mimikkoui/task/-$$Lambda$b$N7FVkYFRNnN4QNapiHTyw2otpkw;-><init>(Lcom/mimikko/mimikkoui/task/b;Landroid/content/Context;)V

    .line 226
    invoke-virtual {p2, v2, v1}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    .line 230
    invoke-virtual {p1}, Ldef/bfz$a;->atN()Ldef/bfz;

    goto :goto_0

    .line 233
    :cond_1
    new-instance v1, Ldef/bfz$a;

    invoke-direct {v1, p1}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    sget v5, Lcom/mimikko/mimikkoui/task/d$h;->ic_prompt_success_100dp:I

    .line 234
    invoke-virtual {v1, v5}, Ldef/bfz$a;->nR(I)Ldef/bfz$a;

    move-result-object v1

    const-string v5, "\u606d\u559c\u60a8\u590d\u4e60\u5b8c\u8be5\u4efb\u52a1\uff0c\u662f\u5426\u56de\u5230\u4efb\u52a1\u4e2d\u5fc3\uff1f"

    .line 235
    invoke-virtual {v1, v5}, Ldef/bfz$a;->n(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object v1

    .line 236
    invoke-virtual {v1, v4, v3}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v1

    new-instance v3, Lcom/mimikko/mimikkoui/task/-$$Lambda$b$VlztRNvrSFchGeoHokw4S1WeE-I;

    invoke-direct {v3, p0, p1}, Lcom/mimikko/mimikkoui/task/-$$Lambda$b$VlztRNvrSFchGeoHokw4S1WeE-I;-><init>(Lcom/mimikko/mimikkoui/task/b;Landroid/content/Context;)V

    .line 237
    invoke-virtual {v1, v2, v3}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    .line 241
    invoke-virtual {p1}, Ldef/bfz$a;->atN()Ldef/bfz;

    .line 242
    invoke-virtual {p0, p2}, Lcom/mimikko/mimikkoui/task/b;->d(Lcom/mimikko/mimikkoui/task/TaskEvent;)Z

    :goto_0
    return v0

    :cond_2
    const/4 p1, 0x0

    return p1
.end method

.method private a(Lcom/mimikko/mimikkoui/task/TaskEvent;)Z
    .locals 2
    .param p1    # Lcom/mimikko/mimikkoui/task/TaskEvent;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 196
    iget v0, p1, Lcom/mimikko/mimikkoui/task/TaskEvent;->max:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    invoke-virtual {p0, p1, v0}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskEvent;I)Z

    return v1
.end method

.method private a(Lcom/mimikko/mimikkoui/task/TaskEvent;Landroid/content/Context;)Z
    .locals 0
    .param p1    # Lcom/mimikko/mimikkoui/task/TaskEvent;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 174
    :cond_0
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskEvent;)Z

    if-eqz p2, :cond_1

    .line 176
    invoke-direct {p0, p2, p1}, Lcom/mimikko/mimikkoui/task/b;->a(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)Z

    move-result p1

    return p1

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method public static asG()Lcom/mimikko/mimikkoui/task/b;
    .locals 1

    .line 27
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b$a;->asK()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    return-object v0
.end method

.method private asI()V
    .locals 4

    .line 56
    invoke-static {}, Lcom/mimikko/mimikkoui/task/h;->asN()V

    .line 57
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/b;->cOS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 60
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 61
    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/b;->cOS:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/mimikkoui/task/TaskEvent;

    .line 62
    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/task/TaskEvent;->isFinished()Z

    move-result v3

    if-eqz v3, :cond_2

    iget-boolean v3, v2, Lcom/mimikko/mimikkoui/task/TaskEvent;->awardTask:Z

    if-nez v3, :cond_1

    .line 63
    :cond_2
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 66
    :cond_3
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "GuideTaskManager"

    .line 67
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "clearUnFinishedTask: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 68
    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/b;->cOS:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    :cond_4
    return-void
.end method

.method private synthetic b(Landroid/content/Context;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 238
    iget-object p2, p0, Lcom/mimikko/mimikkoui/task/b;->cOU:Lcom/mimikko/mimikkoui/task/e;

    if-eqz p2, :cond_0

    .line 239
    iget-object p2, p0, Lcom/mimikko/mimikkoui/task/b;->cOU:Lcom/mimikko/mimikkoui/task/e;

    invoke-interface {p2, p1}, Lcom/mimikko/mimikkoui/task/e;->goTaskCenter(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method private synthetic c(Landroid/content/Context;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 227
    iget-object p2, p0, Lcom/mimikko/mimikkoui/task/b;->cOU:Lcom/mimikko/mimikkoui/task/e;

    if-eqz p2, :cond_0

    .line 228
    iget-object p2, p0, Lcom/mimikko/mimikkoui/task/b;->cOU:Lcom/mimikko/mimikkoui/task/e;

    invoke-interface {p2, p1}, Lcom/mimikko/mimikkoui/task/e;->goTaskCenter(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method private c(Lcom/mimikko/mimikkoui/task/TaskEvent;)Z
    .locals 1
    .param p1    # Lcom/mimikko/mimikkoui/task/TaskEvent;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 301
    iget v0, p1, Lcom/mimikko/mimikkoui/task/TaskEvent;->progress:I

    iget p1, p1, Lcom/mimikko/mimikkoui/task/TaskEvent;->max:I

    if-ne v0, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public static synthetic lambda$N7FVkYFRNnN4QNapiHTyw2otpkw(Lcom/mimikko/mimikkoui/task/b;Landroid/content/Context;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/task/b;->c(Landroid/content/Context;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$VlztRNvrSFchGeoHokw4S1WeE-I(Lcom/mimikko/mimikkoui/task/b;Landroid/content/Context;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/task/b;->b(Landroid/content/Context;Landroid/content/DialogInterface;I)V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;IZ)Lcom/mimikko/mimikkoui/task/TaskEvent;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 80
    invoke-static {}, Lcom/mimikko/mimikkoui/task/h;->asN()V

    .line 81
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/task/b;->asI()V

    .line 83
    invoke-static {p2}, Lcom/mimikko/mimikkoui/task/TaskType;->fromId(I)Lcom/mimikko/mimikkoui/task/TaskType;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 85
    new-instance v0, Lcom/mimikko/mimikkoui/task/TaskEvent;

    invoke-direct {v0, p1, p2}, Lcom/mimikko/mimikkoui/task/TaskEvent;-><init>(Ljava/lang/String;Lcom/mimikko/mimikkoui/task/TaskType;)V

    .line 86
    iget-object p1, p0, Lcom/mimikko/mimikkoui/task/b;->cOS:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    .line 89
    iput-boolean p3, v0, Lcom/mimikko/mimikkoui/task/TaskEvent;->awardTask:Z

    :cond_1
    return-object v0
.end method

.method public a(Lcom/mimikko/mimikkoui/task/c;)V
    .locals 0

    .line 372
    iput-object p1, p0, Lcom/mimikko/mimikkoui/task/b;->cOT:Lcom/mimikko/mimikkoui/task/c;

    return-void
.end method

.method public a(Lcom/mimikko/mimikkoui/task/e;)V
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/mimikko/mimikkoui/task/b;->cOU:Lcom/mimikko/mimikkoui/task/e;

    return-void
.end method

.method public a(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskType;)Z
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/mimikko/mimikkoui/task/TaskType;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 208
    invoke-virtual {p0, p2}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object p2

    if-nez p2, :cond_0

    const/4 p1, 0x0

    return p1

    .line 212
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/task/b;->a(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)Z

    move-result p1

    return p1
.end method

.method public a(Lcom/mimikko/mimikkoui/task/TaskEvent;I)Z
    .locals 2
    .param p1    # Lcom/mimikko/mimikkoui/task/TaskEvent;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 260
    :cond_0
    iput p2, p1, Lcom/mimikko/mimikkoui/task/TaskEvent;->progress:I

    .line 261
    invoke-static {}, Lcom/mimikko/mimikkoui/task/h;->asM()Z

    move-result v0

    if-nez v0, :cond_1

    .line 262
    invoke-static {p1, p2}, Lcom/mimikko/mimikkoui/task/g;->b(Lcom/mimikko/mimikkoui/task/TaskEvent;I)Z

    move-result p1

    return p1

    .line 264
    :cond_1
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/task/TaskEvent;->isFinished()Z

    move-result p2

    if-eqz p2, :cond_2

    iget-boolean p2, p1, Lcom/mimikko/mimikkoui/task/TaskEvent;->isAutoGuide:Z

    if-eqz p2, :cond_2

    .line 266
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/task/b;->d(Lcom/mimikko/mimikkoui/task/TaskEvent;)Z

    const-string p2, "GuideTaskManager"

    .line 267
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateTaskEventProgress auto shown guide remove taskEvent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 269
    iget p1, p1, Lcom/mimikko/mimikkoui/task/TaskEvent;->taskId:I

    invoke-static {p1}, Lcom/mimikko/mimikkoui/task/h;->nx(I)V

    :cond_2
    const/4 p1, 0x1

    return p1
.end method

.method public a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z
    .locals 2
    .param p1    # Lcom/mimikko/mimikkoui/task/TaskType;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 142
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/task/b;->asJ()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const-string p1, "GuideTaskManager"

    .line 143
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "shouldShowTask: allready has taskEvent= "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/b;->cOT:Lcom/mimikko/mimikkoui/task/c;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/task/c;->asL()Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    .line 146
    :cond_0
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object p1

    if-nez p1, :cond_1

    return v1

    .line 150
    :cond_1
    iget p1, p1, Lcom/mimikko/mimikkoui/task/TaskEvent;->progress:I

    const/4 v0, 0x1

    add-int/2addr p1, v0

    if-ne p1, p2, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public a(Lcom/mimikko/mimikkoui/task/TaskType;Landroid/content/Context;)Z
    .locals 0
    .param p1    # Lcom/mimikko/mimikkoui/task/TaskType;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 161
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskEvent;Landroid/content/Context;)Z

    move-result p1

    return p1
.end method

.method public asH()V
    .locals 1

    .line 51
    invoke-static {}, Lcom/mimikko/mimikkoui/task/h;->asN()V

    .line 52
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/b;->cOS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public asJ()Z
    .locals 1

    .line 356
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/b;->cOT:Lcom/mimikko/mimikkoui/task/c;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public b(Lcom/mimikko/mimikkoui/task/c;)V
    .locals 1

    .line 376
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/b;->cOT:Lcom/mimikko/mimikkoui/task/c;

    if-ne p1, v0, :cond_0

    const/4 p1, 0x0

    .line 377
    iput-object p1, p0, Lcom/mimikko/mimikkoui/task/b;->cOT:Lcom/mimikko/mimikkoui/task/c;

    :cond_0
    return-void
.end method

.method public b(Lcom/mimikko/mimikkoui/task/TaskEvent;)Z
    .locals 3

    .line 281
    invoke-static {}, Lcom/mimikko/mimikkoui/task/h;->asN()V

    .line 282
    iget v0, p1, Lcom/mimikko/mimikkoui/task/TaskEvent;->taskId:I

    invoke-static {v0}, Lcom/mimikko/mimikkoui/task/TaskType;->fromId(I)Lcom/mimikko/mimikkoui/task/TaskType;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, "GuideTaskManager"

    .line 284
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateTaskEvent: can not find taskEvent = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1

    .line 287
    :cond_0
    iget v1, p1, Lcom/mimikko/mimikkoui/task/TaskEvent;->progress:I

    iput v1, v0, Lcom/mimikko/mimikkoui/task/TaskEvent;->progress:I

    .line 288
    iget-boolean v1, p1, Lcom/mimikko/mimikkoui/task/TaskEvent;->isTiped:Z

    iput-boolean v1, v0, Lcom/mimikko/mimikkoui/task/TaskEvent;->isTiped:Z

    .line 289
    iget-object v1, p1, Lcom/mimikko/mimikkoui/task/TaskEvent;->missionId:Ljava/lang/String;

    iput-object v1, v0, Lcom/mimikko/mimikkoui/task/TaskEvent;->missionId:Ljava/lang/String;

    .line 290
    iget v1, p1, Lcom/mimikko/mimikkoui/task/TaskEvent;->max:I

    iput v1, v0, Lcom/mimikko/mimikkoui/task/TaskEvent;->max:I

    .line 291
    iget-boolean v1, p1, Lcom/mimikko/mimikkoui/task/TaskEvent;->awardTask:Z

    iput-boolean v1, v0, Lcom/mimikko/mimikkoui/task/TaskEvent;->awardTask:Z

    .line 292
    iget-object p1, p1, Lcom/mimikko/mimikkoui/task/TaskEvent;->path:Ljava/lang/String;

    iput-object p1, v0, Lcom/mimikko/mimikkoui/task/TaskEvent;->path:Ljava/lang/String;

    const/4 p1, 0x1

    return p1
.end method

.method public b(Lcom/mimikko/mimikkoui/task/TaskType;Landroid/content/Context;)Z
    .locals 1
    .param p1    # Lcom/mimikko/mimikkoui/task/TaskType;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 312
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 313
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 314
    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskEvent;Landroid/content/Context;)Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;
    .locals 5
    .param p1    # Lcom/mimikko/mimikkoui/task/TaskType;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 99
    :cond_0
    invoke-static {}, Lcom/mimikko/mimikkoui/task/h;->asM()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 101
    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/b;->cOS:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/mimikkoui/task/TaskEvent;

    .line 102
    iget v3, v2, Lcom/mimikko/mimikkoui/task/TaskEvent;->taskId:I

    iget v4, p1, Lcom/mimikko/mimikkoui/task/TaskType;->taskId:I

    if-ne v3, v4, :cond_1

    return-object v2

    .line 107
    :cond_2
    iget-boolean v1, p1, Lcom/mimikko/mimikkoui/task/TaskType;->showFirst:Z

    if-eqz v1, :cond_3

    iget v1, p1, Lcom/mimikko/mimikkoui/task/TaskType;->taskId:I

    invoke-static {v1}, Lcom/mimikko/mimikkoui/task/h;->nw(I)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v0, "GuideTaskManager"

    .line 108
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "findTaskEvent auto shown guide taskId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Lcom/mimikko/mimikkoui/task/TaskType;->taskId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 109
    new-instance v0, Lcom/mimikko/mimikkoui/task/TaskEvent;

    invoke-direct {v0, p1}, Lcom/mimikko/mimikkoui/task/TaskEvent;-><init>(Lcom/mimikko/mimikkoui/task/TaskType;)V

    const/4 p1, 0x1

    .line 110
    iput-boolean p1, v0, Lcom/mimikko/mimikkoui/task/TaskEvent;->isAutoGuide:Z

    .line 111
    iget-object p1, p0, Lcom/mimikko/mimikkoui/task/b;->cOS:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0

    :cond_3
    return-object v0

    .line 116
    :cond_4
    invoke-static {p1}, Lcom/mimikko/mimikkoui/task/g;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object p1

    return-object p1
.end method

.method public d(Lcom/mimikko/mimikkoui/task/TaskEvent;)Z
    .locals 3

    const-string v0, "GuideTaskManager"

    .line 334
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "removeTask TaskEvent="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 335
    invoke-static {}, Lcom/mimikko/mimikkoui/task/h;->asM()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 336
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/b;->cOS:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result p1

    return p1

    .line 338
    :cond_0
    invoke-static {p1}, Lcom/mimikko/mimikkoui/task/g;->e(Lcom/mimikko/mimikkoui/task/TaskEvent;)Z

    move-result p1

    return p1
.end method

.method public d(Lcom/mimikko/mimikkoui/task/TaskType;)Z
    .locals 0
    .param p1    # Lcom/mimikko/mimikkoui/task/TaskType;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 188
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 192
    :cond_0
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskEvent;)Z

    move-result p1

    return p1
.end method

.method public e(Lcom/mimikko/mimikkoui/task/TaskType;)Z
    .locals 0
    .param p1    # Lcom/mimikko/mimikkoui/task/TaskType;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 320
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 322
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskEvent;)Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public fJ(Landroid/content/Context;)Z
    .locals 1

    .line 360
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/b;->cOT:Lcom/mimikko/mimikkoui/task/c;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/b;->cOT:Lcom/mimikko/mimikkoui/task/c;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/task/c;->getContext()Landroid/content/Context;

    move-result-object v0

    if-ne v0, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public fK(Landroid/content/Context;)Lcom/mimikko/mimikkoui/task/c;
    .locals 0

    .line 364
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/task/b;->fJ(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 365
    iget-object p1, p0, Lcom/mimikko/mimikkoui/task/b;->cOT:Lcom/mimikko/mimikkoui/task/c;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public hT(Ljava/lang/String;)V
    .locals 3

    .line 343
    invoke-static {}, Lcom/mimikko/mimikkoui/task/h;->asN()V

    .line 345
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/b;->cOS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/task/TaskEvent;

    .line 346
    iget-object v2, v1, Lcom/mimikko/mimikkoui/task/TaskEvent;->missionId:Ljava/lang/String;

    invoke-static {v2, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 351
    :goto_0
    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/task/b;->d(Lcom/mimikko/mimikkoui/task/TaskEvent;)Z

    return-void
.end method

.method public nt(I)Z
    .locals 0

    .line 39
    invoke-static {p1}, Lcom/mimikko/mimikkoui/task/TaskType;->hasSupportedTask(I)Z

    move-result p1

    return p1
.end method

.method public nu(I)Z
    .locals 0

    .line 127
    invoke-static {p1}, Lcom/mimikko/mimikkoui/task/TaskType;->fromId(I)Lcom/mimikko/mimikkoui/task/TaskType;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 131
    :cond_0
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/task/TaskEvent;->isFinished()Z

    move-result p1

    return p1
.end method
