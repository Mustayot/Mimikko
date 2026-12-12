.class public Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;
.super Ljava/lang/Object;
.source "ShortcutMenuItem.java"

# interfaces
.implements Lcom/chad/library/adapter/base/entity/MultiItemEntity;


# static fields
.field public static final ADD:I = 0x3

.field public static final cqp:I = 0x1

.field public static final cqq:I = 0x2


# instance fields
.field private bgColor:I
    .annotation build Landroid/support/annotation/ColorInt;
    .end annotation
.end field

.field private className:Ljava/lang/String;

.field private cqr:Z

.field private iconResId:I
    .annotation build Landroid/support/annotation/DrawableRes;
    .end annotation
.end field

.field private id:Ljava/lang/String;

.field private label:Ljava/lang/String;

.field private packageName:Ljava/lang/String;

.field private path:Ljava/lang/String;

.field private span:I

.field private ze:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->id:Ljava/lang/String;

    .line 41
    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->label:Ljava/lang/String;

    .line 42
    iput p3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->iconResId:I

    .line 43
    iput p4, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->bgColor:I

    .line 44
    iput-object p5, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->packageName:Ljava/lang/String;

    .line 45
    iput-object p6, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->className:Ljava/lang/String;

    .line 46
    iput-object p7, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->path:Ljava/lang/String;

    .line 47
    iput p8, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->span:I

    .line 48
    iput-boolean p9, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->cqr:Z

    return-void
.end method


# virtual methods
.method public alf()Z
    .locals 1

    .line 117
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->cqr:Z

    return v0
.end method

.method public alg()Z
    .locals 1

    .line 125
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->alh()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->ali()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public alh()Z
    .locals 2

    .line 129
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->ze:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public ali()Z
    .locals 2

    .line 133
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->ze:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public alj()Z
    .locals 2

    .line 137
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->ze:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public dQ(Z)V
    .locals 0

    .line 121
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->cqr:Z

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_3

    .line 143
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_1

    .line 144
    :cond_1
    check-cast p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    .line 145
    iget v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->iconResId:I

    iget v3, p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->iconResId:I

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->bgColor:I

    iget v3, p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->bgColor:I

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->span:I

    iget v3, p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->span:I

    if-ne v2, v3, :cond_2

    iget-boolean v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->cqr:Z

    iget-boolean v3, p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->cqr:Z

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->ze:I

    iget v3, p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->ze:I

    if-ne v2, v3, :cond_2

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->id:Ljava/lang/String;

    iget-object v3, p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->id:Ljava/lang/String;

    .line 150
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->label:Ljava/lang/String;

    iget-object v3, p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->label:Ljava/lang/String;

    .line 151
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->packageName:Ljava/lang/String;

    iget-object v3, p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->packageName:Ljava/lang/String;

    .line 152
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->className:Ljava/lang/String;

    iget-object v3, p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->className:Ljava/lang/String;

    .line 153
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->path:Ljava/lang/String;

    iget-object p1, p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->path:Ljava/lang/String;

    .line 154
    invoke-static {v2, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_3
    :goto_1
    return v1
.end method

.method public getClassName()Ljava/lang/String;
    .locals 1

    .line 85
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->className:Ljava/lang/String;

    return-object v0
.end method

.method public getIconResId()I
    .locals 1

    .line 69
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->iconResId:I

    return v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getItemType()I
    .locals 1

    .line 109
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->ze:I

    return v0
.end method

.method public getLabel()Ljava/lang/String;
    .locals 1

    .line 61
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->label:Ljava/lang/String;

    return-object v0
.end method

.method public getPackageName()Ljava/lang/String;
    .locals 1

    .line 77
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->packageName:Ljava/lang/String;

    return-object v0
.end method

.method public getPath()Ljava/lang/String;
    .locals 1

    .line 184
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->path:Ljava/lang/String;

    return-object v0
.end method

.method public getSpan()I
    .locals 1

    .line 101
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->span:I

    return v0
.end method

.method public gy(Ljava/lang/String;)V
    .locals 0

    .line 81
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->packageName:Ljava/lang/String;

    return-void
.end method

.method public hashCode()I
    .locals 3

    const/16 v0, 0xa

    .line 159
    new-array v0, v0, [Ljava/lang/Object;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->id:Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->label:Ljava/lang/String;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->iconResId:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->packageName:Ljava/lang/String;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->className:Ljava/lang/String;

    const/4 v2, 0x4

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->path:Ljava/lang/String;

    const/4 v2, 0x5

    aput-object v1, v0, v2

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->bgColor:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x6

    aput-object v1, v0, v2

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->span:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x7

    aput-object v1, v0, v2

    iget-boolean v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->cqr:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/16 v2, 0x8

    aput-object v1, v0, v2

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->ze:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x9

    aput-object v1, v0, v2

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public lF(I)V
    .locals 0

    .line 105
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->span:I

    return-void
.end method

.method public lG(I)V
    .locals 0

    .line 113
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->ze:I

    return-void
.end method

.method public qF()I
    .locals 1

    .line 93
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->bgColor:I

    return v0
.end method

.method public setBgColor(I)V
    .locals 0

    .line 97
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->bgColor:I

    return-void
.end method

.method public setClassName(Ljava/lang/String;)V
    .locals 0

    .line 89
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->className:Ljava/lang/String;

    return-void
.end method

.method public setIconResId(I)V
    .locals 0

    .line 73
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->iconResId:I

    return-void
.end method

.method public setId(Ljava/lang/String;)V
    .locals 0

    .line 57
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->id:Ljava/lang/String;

    return-void
.end method

.method public setLabel(Ljava/lang/String;)V
    .locals 0

    .line 65
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->label:Ljava/lang/String;

    return-void
.end method

.method public setPath(Ljava/lang/String;)V
    .locals 0

    .line 180
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->path:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 165
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ShortcutMenuItem{id=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", label=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->label:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", iconResId="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->iconResId:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", packageName=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", className=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->className:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", path=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->path:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", bgColor="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->bgColor:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", span="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->span:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", isBgWhite="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->cqr:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", itemType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->ze:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
