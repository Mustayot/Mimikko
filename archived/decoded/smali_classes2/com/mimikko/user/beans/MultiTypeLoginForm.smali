.class public Lcom/mimikko/user/beans/MultiTypeLoginForm;
.super Ljava/lang/Object;
.source "MultiTypeLoginForm.java"

# interfaces
.implements Lcom/mimikko/common/network/d;


# instance fields
.field private id:Ljava/lang/String;

.field private password:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput-object p1, p0, Lcom/mimikko/user/beans/MultiTypeLoginForm;->id:Ljava/lang/String;

    .line 15
    iput-object p2, p0, Lcom/mimikko/user/beans/MultiTypeLoginForm;->password:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getId()Ljava/lang/String;
    .locals 1

    .line 19
    iget-object v0, p0, Lcom/mimikko/user/beans/MultiTypeLoginForm;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getPassword()Ljava/lang/String;
    .locals 1

    .line 27
    iget-object v0, p0, Lcom/mimikko/user/beans/MultiTypeLoginForm;->password:Ljava/lang/String;

    return-object v0
.end method

.method public setId(Ljava/lang/String;)V
    .locals 0

    .line 23
    iput-object p1, p0, Lcom/mimikko/user/beans/MultiTypeLoginForm;->id:Ljava/lang/String;

    return-void
.end method

.method public setPassword(Ljava/lang/String;)V
    .locals 0

    .line 31
    iput-object p1, p0, Lcom/mimikko/user/beans/MultiTypeLoginForm;->password:Ljava/lang/String;

    return-void
.end method

.method public toJson()Ljava/lang/String;
    .locals 4

    const-string v0, "{\"id\": \"%s\", \"password\":\"%s\"}"

    const/4 v1, 0x2

    .line 36
    new-array v1, v1, [Ljava/lang/Object;

    iget-object v2, p0, Lcom/mimikko/user/beans/MultiTypeLoginForm;->id:Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    iget-object v2, p0, Lcom/mimikko/user/beans/MultiTypeLoginForm;->password:Ljava/lang/String;

    const/4 v3, 0x1

    aput-object v2, v1, v3

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
