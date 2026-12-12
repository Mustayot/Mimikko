.class public Lcom/mimikko/user/beans/VipViewProfile;
.super Ljava/lang/Object;
.source "VipViewProfile.java"


# instance fields
.field public cardCharaDrawableRes:I
    .annotation build Landroid/support/annotation/DrawableRes;
    .end annotation
.end field

.field public cardEndColor:I
    .annotation build Landroid/support/annotation/ColorInt;
    .end annotation
.end field

.field public cardShadowColor:I
    .annotation build Landroid/support/annotation/ColorInt;
    .end annotation
.end field

.field public cardStartColor:I
    .annotation build Landroid/support/annotation/ColorInt;
    .end annotation
.end field

.field public headerMaskColor:I

.field public iconColorTint:I

.field public iconTextTint:I

.field public isDark:Z

.field public level:I


# direct methods
.method public constructor <init>(IIIIIIIIZ)V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput p1, p0, Lcom/mimikko/user/beans/VipViewProfile;->level:I

    .line 31
    iput p2, p0, Lcom/mimikko/user/beans/VipViewProfile;->cardStartColor:I

    .line 32
    iput p3, p0, Lcom/mimikko/user/beans/VipViewProfile;->cardEndColor:I

    .line 33
    iput p4, p0, Lcom/mimikko/user/beans/VipViewProfile;->cardShadowColor:I

    .line 34
    iput p5, p0, Lcom/mimikko/user/beans/VipViewProfile;->cardCharaDrawableRes:I

    .line 35
    iput p6, p0, Lcom/mimikko/user/beans/VipViewProfile;->headerMaskColor:I

    .line 36
    iput p7, p0, Lcom/mimikko/user/beans/VipViewProfile;->iconColorTint:I

    .line 37
    iput p8, p0, Lcom/mimikko/user/beans/VipViewProfile;->iconTextTint:I

    .line 38
    iput-boolean p9, p0, Lcom/mimikko/user/beans/VipViewProfile;->isDark:Z

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 43
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "VipViewProfile{level="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/user/beans/VipViewProfile;->level:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", cardStartColor=#"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/user/beans/VipViewProfile;->cardStartColor:I

    .line 45
    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", cardEndColor=#"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/user/beans/VipViewProfile;->cardEndColor:I

    .line 46
    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", cardShadowColor=#"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/user/beans/VipViewProfile;->cardShadowColor:I

    .line 47
    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", cardCharaDrawableRes=0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/user/beans/VipViewProfile;->cardCharaDrawableRes:I

    .line 48
    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", headerMaskColor=#"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/user/beans/VipViewProfile;->headerMaskColor:I

    .line 49
    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", iconColorTint=#"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/user/beans/VipViewProfile;->iconColorTint:I

    .line 50
    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", iconTextTint=#"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/user/beans/VipViewProfile;->iconTextTint:I

    .line 51
    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
