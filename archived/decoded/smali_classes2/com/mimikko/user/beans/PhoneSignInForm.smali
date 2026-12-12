.class public Lcom/mimikko/user/beans/PhoneSignInForm;
.super Ljava/lang/Object;
.source "PhoneSignInForm.java"

# interfaces
.implements Lcom/mimikko/common/network/d;


# instance fields
.field private code:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Code"
    .end annotation
.end field

.field private confirmPassword:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "ConfirmPassword"
    .end annotation
.end field

.field private invitationCode:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "InvitationCode"
    .end annotation
.end field

.field private password:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Password"
    .end annotation
.end field

.field private phone:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "PhoneNumber"
    .end annotation
.end field

.field private username:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "UserName"
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/mimikko/user/beans/PhoneSignInForm;->phone:Ljava/lang/String;

    .line 32
    iput-object p2, p0, Lcom/mimikko/user/beans/PhoneSignInForm;->username:Ljava/lang/String;

    .line 33
    iput-object p3, p0, Lcom/mimikko/user/beans/PhoneSignInForm;->password:Ljava/lang/String;

    .line 34
    iput-object p4, p0, Lcom/mimikko/user/beans/PhoneSignInForm;->confirmPassword:Ljava/lang/String;

    .line 35
    iput-object p5, p0, Lcom/mimikko/user/beans/PhoneSignInForm;->code:Ljava/lang/String;

    .line 36
    iput-object p6, p0, Lcom/mimikko/user/beans/PhoneSignInForm;->invitationCode:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getCode()Ljava/lang/String;
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/mimikko/user/beans/PhoneSignInForm;->code:Ljava/lang/String;

    return-object v0
.end method

.method public getConfirmPassword()Ljava/lang/String;
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/mimikko/user/beans/PhoneSignInForm;->confirmPassword:Ljava/lang/String;

    return-object v0
.end method

.method public getInvitationCode()Ljava/lang/String;
    .locals 1

    .line 81
    iget-object v0, p0, Lcom/mimikko/user/beans/PhoneSignInForm;->invitationCode:Ljava/lang/String;

    return-object v0
.end method

.method public getPassword()Ljava/lang/String;
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/mimikko/user/beans/PhoneSignInForm;->password:Ljava/lang/String;

    return-object v0
.end method

.method public getPhone()Ljava/lang/String;
    .locals 1

    .line 40
    iget-object v0, p0, Lcom/mimikko/user/beans/PhoneSignInForm;->phone:Ljava/lang/String;

    return-object v0
.end method

.method public getUsername()Ljava/lang/String;
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/mimikko/user/beans/PhoneSignInForm;->username:Ljava/lang/String;

    return-object v0
.end method

.method public setCode(Ljava/lang/String;)V
    .locals 0

    .line 60
    iput-object p1, p0, Lcom/mimikko/user/beans/PhoneSignInForm;->code:Ljava/lang/String;

    return-void
.end method

.method public setConfirmPassword(Ljava/lang/String;)V
    .locals 0

    .line 76
    iput-object p1, p0, Lcom/mimikko/user/beans/PhoneSignInForm;->confirmPassword:Ljava/lang/String;

    return-void
.end method

.method public setInvitationCode(Ljava/lang/String;)V
    .locals 0

    .line 85
    iput-object p1, p0, Lcom/mimikko/user/beans/PhoneSignInForm;->invitationCode:Ljava/lang/String;

    return-void
.end method

.method public setPassword(Ljava/lang/String;)V
    .locals 0

    .line 52
    iput-object p1, p0, Lcom/mimikko/user/beans/PhoneSignInForm;->password:Ljava/lang/String;

    return-void
.end method

.method public setPhone(Ljava/lang/String;)V
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/mimikko/user/beans/PhoneSignInForm;->phone:Ljava/lang/String;

    return-void
.end method

.method public setUsername(Ljava/lang/String;)V
    .locals 0

    .line 68
    iput-object p1, p0, Lcom/mimikko/user/beans/PhoneSignInForm;->username:Ljava/lang/String;

    return-void
.end method

.method public toJson()Ljava/lang/String;
    .locals 1

    .line 90
    new-instance v0, Lcom/google/gson/e;

    invoke-direct {v0}, Lcom/google/gson/e;-><init>()V

    invoke-virtual {v0, p0}, Lcom/google/gson/e;->W(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
