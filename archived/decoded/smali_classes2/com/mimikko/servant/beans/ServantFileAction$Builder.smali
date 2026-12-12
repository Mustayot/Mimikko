.class public final Lcom/mimikko/servant/beans/ServantFileAction$Builder;
.super Ljava/lang/Object;
.source "ServantFileAction.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/servant/beans/ServantFileAction;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private handler:Ljava/lang/String;

.field private language:Ljava/lang/String;

.field private level:I

.field private md5:Ljava/lang/String;

.field private nickName:Ljava/lang/String;

.field private servantId:Ljava/lang/String;

.field private tag:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 161
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/mimikko/servant/beans/ServantFileAction$1;)V
    .locals 0

    .line 152
    invoke-direct {p0}, Lcom/mimikko/servant/beans/ServantFileAction$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lcom/mimikko/servant/beans/ServantFileAction;
    .locals 2

    .line 200
    new-instance v0, Lcom/mimikko/servant/beans/ServantFileAction;

    invoke-direct {v0}, Lcom/mimikko/servant/beans/ServantFileAction;-><init>()V

    .line 201
    iget-object v1, p0, Lcom/mimikko/servant/beans/ServantFileAction$Builder;->handler:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/beans/ServantFileAction;->setHandler(Ljava/lang/String;)V

    .line 202
    iget-object v1, p0, Lcom/mimikko/servant/beans/ServantFileAction$Builder;->language:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/beans/ServantFileAction;->setLanguage(Ljava/lang/String;)V

    .line 203
    iget v1, p0, Lcom/mimikko/servant/beans/ServantFileAction$Builder;->level:I

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/beans/ServantFileAction;->setLevel(I)V

    .line 204
    iget-object v1, p0, Lcom/mimikko/servant/beans/ServantFileAction$Builder;->tag:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/beans/ServantFileAction;->setTag(Ljava/lang/String;)V

    .line 205
    iget-object v1, p0, Lcom/mimikko/servant/beans/ServantFileAction$Builder;->md5:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/beans/ServantFileAction;->setMd5(Ljava/lang/String;)V

    .line 206
    iget-object v1, p0, Lcom/mimikko/servant/beans/ServantFileAction$Builder;->servantId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/beans/ServantFileAction;->setServantId(Ljava/lang/String;)V

    .line 207
    iget-object v1, p0, Lcom/mimikko/servant/beans/ServantFileAction$Builder;->nickName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/beans/ServantFileAction;->setNickName(Ljava/lang/String;)V

    return-object v0
.end method

.method public setHandler(Ljava/lang/String;)Lcom/mimikko/servant/beans/ServantFileAction$Builder;
    .locals 0

    .line 165
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantFileAction$Builder;->handler:Ljava/lang/String;

    return-object p0
.end method

.method public setLanguage(Ljava/lang/String;)Lcom/mimikko/servant/beans/ServantFileAction$Builder;
    .locals 0

    .line 170
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantFileAction$Builder;->language:Ljava/lang/String;

    return-object p0
.end method

.method public setLevel(I)Lcom/mimikko/servant/beans/ServantFileAction$Builder;
    .locals 0

    .line 175
    iput p1, p0, Lcom/mimikko/servant/beans/ServantFileAction$Builder;->level:I

    return-object p0
.end method

.method public setMd5(Ljava/lang/String;)Lcom/mimikko/servant/beans/ServantFileAction$Builder;
    .locals 0

    .line 185
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantFileAction$Builder;->md5:Ljava/lang/String;

    return-object p0
.end method

.method public setNickname(Ljava/lang/String;)Lcom/mimikko/servant/beans/ServantFileAction$Builder;
    .locals 0

    .line 195
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantFileAction$Builder;->nickName:Ljava/lang/String;

    return-object p0
.end method

.method public setServantId(Ljava/lang/String;)Lcom/mimikko/servant/beans/ServantFileAction$Builder;
    .locals 0

    .line 190
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantFileAction$Builder;->servantId:Ljava/lang/String;

    return-object p0
.end method

.method public setTag(Ljava/lang/String;)Lcom/mimikko/servant/beans/ServantFileAction$Builder;
    .locals 0

    .line 180
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantFileAction$Builder;->tag:Ljava/lang/String;

    return-object p0
.end method
