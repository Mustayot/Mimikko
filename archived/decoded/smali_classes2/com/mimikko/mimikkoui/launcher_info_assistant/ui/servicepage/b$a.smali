.class Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b$a;
.super Ljava/lang/Object;
.source "ServiceCardManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# static fields
.field private static cwN:Ljava/lang/String; = "-"

.field private static cwO:Ljava/lang/String; = ","


# instance fields
.field final aVL:I

.field final subType:I

.field final type:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(II)V
    .locals 2

    .line 245
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 246
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b$a;->type:I

    .line 247
    iput p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b$a;->subType:I

    const/4 v0, 0x2

    .line 248
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v1, 0x0

    aput-object p1, v0, v1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v0, p2

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b$a;->aVL:I

    return-void
.end method

.method public constructor <init>(Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;)V
    .locals 2

    .line 251
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 252
    iget v0, p1, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->type:I

    iput v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b$a;->type:I

    .line 253
    iget p1, p1, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->subType:I

    iput p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b$a;->subType:I

    const/4 p1, 0x2

    .line 254
    new-array p1, p1, [Ljava/lang/Object;

    iget v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b$a;->type:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x0

    aput-object v0, p1, v1

    iget v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b$a;->subType:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    aput-object v0, p1, v1

    invoke-static {p1}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b$a;->aVL:I

    return-void
.end method

.method static synthetic anJ()Ljava/lang/String;
    .locals 1

    .line 238
    sget-object v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b$a;->cwO:Ljava/lang/String;

    return-object v0
.end method

.method public static gJ(Ljava/lang/String;)Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b$a;
    .locals 3

    .line 276
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 279
    :cond_0
    sget-object v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b$a;->cwN:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 280
    array-length v0, p0

    const/4 v2, 0x2

    if-eq v0, v2, :cond_1

    return-object v1

    :cond_1
    const/4 v0, 0x0

    .line 283
    aget-object v0, p0, v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    .line 284
    aget-object p0, p0, v1

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    .line 285
    new-instance v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b$a;

    invoke-direct {v1, v0, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b$a;-><init>(II)V

    return-object v1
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

    .line 260
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_1

    .line 261
    :cond_1
    check-cast p1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b$a;

    .line 262
    iget v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b$a;->type:I

    iget v3, p1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b$a;->type:I

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b$a;->subType:I

    iget p1, p1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b$a;->subType:I

    if-ne v2, p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_3
    :goto_1
    return v1
.end method

.method public gh()Ljava/lang/String;
    .locals 2

    .line 272
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b$a;->type:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b$a;->cwN:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b$a;->subType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public hashCode()I
    .locals 1

    .line 268
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b$a;->aVL:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 290
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CardType{type="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b$a;->type:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", subType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b$a;->subType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", hash="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b$a;->aVL:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
