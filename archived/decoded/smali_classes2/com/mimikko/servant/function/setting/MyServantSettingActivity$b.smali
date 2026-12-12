.class Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;
.super Ljava/lang/Object;
.source "MyServantSettingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/servant/function/setting/MyServantSettingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "b"
.end annotation


# static fields
.field public static final dhO:I = 0x1

.field public static final dhP:I = 0x2


# instance fields
.field public bVH:I

.field public cate:I

.field public dhQ:I

.field public dhR:Z

.field public key:Ljava/lang/String;


# direct methods
.method public constructor <init>(IILjava/lang/String;I)V
    .locals 6

    const/4 v5, 0x1

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v3, p3

    move v4, p4

    .line 282
    invoke-direct/range {v0 .. v5}, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;-><init>(IILjava/lang/String;IZ)V

    return-void
.end method

.method public constructor <init>(IILjava/lang/String;IZ)V
    .locals 0

    .line 273
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 274
    iput p1, p0, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;->bVH:I

    .line 275
    iput p2, p0, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;->dhQ:I

    .line 276
    iput-object p3, p0, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;->key:Ljava/lang/String;

    .line 277
    iput p4, p0, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;->cate:I

    .line 278
    iput-boolean p5, p0, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;->dhR:Z

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 287
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ServantSettingInfo{titleResId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;->bVH:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", summaryResId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;->dhQ:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", key=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", cate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;->cate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", isSwitch="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;->dhR:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
