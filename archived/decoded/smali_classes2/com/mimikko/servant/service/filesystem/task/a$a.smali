.class public Lcom/mimikko/servant/service/filesystem/task/a$a;
.super Ljava/lang/Object;
.source "AbstractFileTask.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/servant/service/filesystem/task/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private djC:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

.field private mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 146
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 147
    iput-object p1, p0, Lcom/mimikko/servant/service/filesystem/task/a$a;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;)Lcom/mimikko/servant/service/filesystem/task/a$a;
    .locals 1
    .param p1    # Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 166
    iget-object v0, p0, Lcom/mimikko/servant/service/filesystem/task/a$a;->djC:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    invoke-virtual {v0, p1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->b(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;)V

    return-object p0
.end method

.method public ayA()Lcom/mimikko/servant/service/filesystem/task/a;
    .locals 3

    .line 177
    iget-object v0, p0, Lcom/mimikko/servant/service/filesystem/task/a$a;->djC:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    invoke-virtual {v0}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/servant/service/filesystem/task/a$a;->djC:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    invoke-virtual {v0}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->getTag()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/servant/service/filesystem/task/a$a;->djC:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    invoke-virtual {v0}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayC()Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 178
    sget-object v0, Lcom/mimikko/servant/service/filesystem/task/a$1;->djy:[I

    iget-object v1, p0, Lcom/mimikko/servant/service/filesystem/task/a$a;->djC:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    invoke-virtual {v1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayC()Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 183
    :pswitch_0
    new-instance v0, Ldef/bla;

    iget-object v1, p0, Lcom/mimikko/servant/service/filesystem/task/a$a;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/mimikko/servant/service/filesystem/task/a$a;->djC:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    invoke-direct {v0, v1, v2}, Ldef/bla;-><init>(Landroid/content/Context;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)V

    goto :goto_1

    .line 180
    :pswitch_1
    new-instance v0, Ldef/blb;

    iget-object v1, p0, Lcom/mimikko/servant/service/filesystem/task/a$a;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/mimikko/servant/service/filesystem/task/a$a;->djC:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    invoke-direct {v0, v1, v2}, Ldef/blb;-><init>(Landroid/content/Context;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)V

    goto :goto_1

    :cond_0
    :goto_0
    const/4 v0, 0x0

    :goto_1
    return-object v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public j(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)Lcom/mimikko/servant/service/filesystem/task/a$a;
    .locals 0

    .line 171
    iput-object p1, p0, Lcom/mimikko/servant/service/filesystem/task/a$a;->djC:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    return-object p0
.end method

.method public jK(Ljava/lang/String;)Lcom/mimikko/servant/service/filesystem/task/a$a;
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 151
    iget-object v0, p0, Lcom/mimikko/servant/service/filesystem/task/a$a;->djC:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    invoke-virtual {v0, p1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->setUrl(Ljava/lang/String;)V

    return-object p0
.end method

.method public jL(Ljava/lang/String;)Lcom/mimikko/servant/service/filesystem/task/a$a;
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 156
    iget-object v0, p0, Lcom/mimikko/servant/service/filesystem/task/a$a;->djC:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    invoke-virtual {v0, p1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->setTag(Ljava/lang/String;)V

    return-object p0
.end method

.method public jM(Ljava/lang/String;)Lcom/mimikko/servant/service/filesystem/task/a$a;
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 161
    iget-object v0, p0, Lcom/mimikko/servant/service/filesystem/task/a$a;->djC:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    invoke-virtual {v0, p1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->jN(Ljava/lang/String;)V

    return-object p0
.end method
