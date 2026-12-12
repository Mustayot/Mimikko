.class public Lcom/mimikko/user/beans/OSSBean;
.super Ljava/lang/Object;
.source "OSSBean.java"


# instance fields
.field private accessKeyId:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "AccessKeyId"
    .end annotation
.end field

.field private accessKeySecret:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "AccessKeySecret"
    .end annotation
.end field

.field private errorCode:I
    .annotation runtime Ldef/zt;
        value = "ErrorCode"
    .end annotation
.end field

.field private errorMessgae:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "ErrorMessage"
    .end annotation
.end field

.field private expiration:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Expiration"
    .end annotation
.end field

.field private securityToekn:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "SecurityToken"
    .end annotation
.end field

.field private statusCode:I
    .annotation runtime Ldef/zt;
        value = "StatusCode"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAccessKeyId()Ljava/lang/String;
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/mimikko/user/beans/OSSBean;->accessKeyId:Ljava/lang/String;

    return-object v0
.end method

.method public getAccessKeySecret()Ljava/lang/String;
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/mimikko/user/beans/OSSBean;->accessKeySecret:Ljava/lang/String;

    return-object v0
.end method

.method public getErrorCode()I
    .locals 1

    .line 65
    iget v0, p0, Lcom/mimikko/user/beans/OSSBean;->errorCode:I

    return v0
.end method

.method public getErrorMessgae()Ljava/lang/String;
    .locals 1

    .line 73
    iget-object v0, p0, Lcom/mimikko/user/beans/OSSBean;->errorMessgae:Ljava/lang/String;

    return-object v0
.end method

.method public getExpiration()Ljava/lang/String;
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/mimikko/user/beans/OSSBean;->expiration:Ljava/lang/String;

    return-object v0
.end method

.method public getSecurityToekn()Ljava/lang/String;
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/mimikko/user/beans/OSSBean;->securityToekn:Ljava/lang/String;

    return-object v0
.end method

.method public getStatusCode()I
    .locals 1

    .line 25
    iget v0, p0, Lcom/mimikko/user/beans/OSSBean;->statusCode:I

    return v0
.end method

.method public setAccessKeyId(Ljava/lang/String;)V
    .locals 0

    .line 37
    iput-object p1, p0, Lcom/mimikko/user/beans/OSSBean;->accessKeyId:Ljava/lang/String;

    return-void
.end method

.method public setAccessKeySecret(Ljava/lang/String;)V
    .locals 0

    .line 45
    iput-object p1, p0, Lcom/mimikko/user/beans/OSSBean;->accessKeySecret:Ljava/lang/String;

    return-void
.end method

.method public setErrorCode(I)V
    .locals 0

    .line 69
    iput p1, p0, Lcom/mimikko/user/beans/OSSBean;->errorCode:I

    return-void
.end method

.method public setErrorMessgae(Ljava/lang/String;)V
    .locals 0

    .line 77
    iput-object p1, p0, Lcom/mimikko/user/beans/OSSBean;->errorMessgae:Ljava/lang/String;

    return-void
.end method

.method public setExpiration(Ljava/lang/String;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lcom/mimikko/user/beans/OSSBean;->expiration:Ljava/lang/String;

    return-void
.end method

.method public setSecurityToekn(Ljava/lang/String;)V
    .locals 0

    .line 53
    iput-object p1, p0, Lcom/mimikko/user/beans/OSSBean;->securityToekn:Ljava/lang/String;

    return-void
.end method

.method public setStatusCode(I)V
    .locals 0

    .line 29
    iput p1, p0, Lcom/mimikko/user/beans/OSSBean;->statusCode:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 82
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "OSSBean{statusCode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/user/beans/OSSBean;->statusCode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", accessKeyId=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/user/beans/OSSBean;->accessKeyId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", accessKeySecret=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/OSSBean;->accessKeySecret:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", securityToekn=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/OSSBean;->securityToekn:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", expiration=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/OSSBean;->expiration:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", errorCode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/user/beans/OSSBean;->errorCode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", errorMessgae="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/user/beans/OSSBean;->errorMessgae:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
