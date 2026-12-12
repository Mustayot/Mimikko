.class public Lcom/mimikko/mimikkoui/share_feature/ShareActivity$$ARouter$$Autowired;
.super Ljava/lang/Object;
.source "ShareActivity$$ARouter$$Autowired.java"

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

    iput-object v0, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity$$ARouter$$Autowired;->serializationService:Ldef/fq;

    .line 17
    check-cast p1, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;

    .line 18
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "shareInfo"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/mimikko/common/bean/ShareInfo;

    iput-object v0, p1, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->shareInfo:Lcom/mimikko/common/bean/ShareInfo;

    .line 19
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "imagePath"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->imagePath:Ljava/lang/String;

    .line 20
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "message"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->message:Ljava/lang/String;

    return-void
.end method
