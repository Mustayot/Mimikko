.class public Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;
.super Ljava/lang/Object;
.source "CardModel.java"


# static fields
.field public static final cyd:I = 0x0

.field public static final cye:I = 0x1

.field public static final cyf:I = 0x2


# instance fields
.field public final cyg:Ljava/lang/String;

.field public final desc:Ljava/lang/String;

.field public final iconResId:I

.field public final subType:I

.field public title:Ljava/lang/String;

.field public final type:I


# direct methods
.method public constructor <init>(IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->type:I

    .line 36
    iput p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->subType:I

    .line 37
    iput p3, p0, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->iconResId:I

    .line 38
    iput-object p4, p0, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->title:Ljava/lang/String;

    .line 39
    iput-object p5, p0, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->cyg:Ljava/lang/String;

    .line 40
    iput-object p6, p0, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->desc:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(IILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->type:I

    const/4 p1, 0x0

    .line 46
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->subType:I

    .line 47
    iput p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->iconResId:I

    .line 48
    iput-object p3, p0, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->title:Ljava/lang/String;

    .line 49
    iput-object p3, p0, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->cyg:Ljava/lang/String;

    .line 50
    iput-object p4, p0, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->desc:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_3

    .line 68
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_1

    .line 69
    :cond_1
    check-cast p1, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;

    .line 70
    iget v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->type:I

    iget v3, p1, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->type:I

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->subType:I

    iget v3, p1, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->subType:I

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->iconResId:I

    iget v3, p1, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->iconResId:I

    if-ne v2, v3, :cond_2

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->title:Ljava/lang/String;

    iget-object v3, p1, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->title:Ljava/lang/String;

    .line 73
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->cyg:Ljava/lang/String;

    iget-object v3, p1, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->cyg:Ljava/lang/String;

    .line 74
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->desc:Ljava/lang/String;

    iget-object p1, p1, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->desc:Ljava/lang/String;

    .line 75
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

.method public hashCode()I
    .locals 3

    const/4 v0, 0x6

    .line 80
    new-array v0, v0, [Ljava/lang/Object;

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->type:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->subType:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->title:Ljava/lang/String;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->cyg:Ljava/lang/String;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->iconResId:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x4

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->desc:Ljava/lang/String;

    const/4 v2, 0x5

    aput-object v1, v0, v2

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 55
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CardModel{type="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->type:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", subType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->subType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", title=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", previewTitle=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->cyg:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", iconResId="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->iconResId:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", desc=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->desc:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
