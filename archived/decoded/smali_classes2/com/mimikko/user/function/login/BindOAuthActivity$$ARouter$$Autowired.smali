.class public Lcom/mimikko/user/function/login/BindOAuthActivity$$ARouter$$Autowired;
.super Ljava/lang/Object;
.source "BindOAuthActivity$$ARouter$$Autowired.java"

# interfaces
.implements Ldef/fz;


# instance fields
.field private serializationService:Ldef/fq;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public inject(Ljava/lang/Object;)V
    .locals 2

    .line 16
    invoke-static {}, Ldef/ga;->ff()Ldef/ga;

    move-result-object v0

    const-class v1, Ldef/fq;

    invoke-virtual {v0, v1}, Ldef/ga;->n(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/fq;

    iput-object v0, p0, Lcom/mimikko/user/function/login/BindOAuthActivity$$ARouter$$Autowired;->serializationService:Ldef/fq;

    .line 17
    check-cast p1, Lcom/mimikko/user/function/login/BindOAuthActivity;

    .line 18
    invoke-virtual {p1}, Lcom/mimikko/user/function/login/BindOAuthActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "payload"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/mimikko/user/beans/OAuthPayload;

    iput-object v0, p1, Lcom/mimikko/user/function/login/BindOAuthActivity;->dpO:Lcom/mimikko/user/beans/OAuthPayload;

    return-void
.end method
