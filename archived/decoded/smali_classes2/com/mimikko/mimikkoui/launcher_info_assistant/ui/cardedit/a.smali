.class public Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;
.super Ljava/lang/Object;
.source "CardEditModel.java"

# interfaces
.implements Lcom/chad/library/adapter/base/entity/MultiItemEntity;


# static fields
.field public static final CONTENT:I = 0x2

.field public static final TITLE:I = 0x1

.field public static final cwa:I = 0x10

.field public static final cwb:I = 0x20

.field public static final cwc:I = 0x30

.field public static final cwd:I = 0x40


# instance fields
.field public bVH:I
    .annotation build Landroid/support/annotation/StringRes;
    .end annotation
.end field

.field public cwe:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation
.end field

.field public cwf:Z

.field public cwg:Z

.field public flag:I

.field public ze:I


# direct methods
.method public constructor <init>(II)V
    .locals 0
    .param p1    # I
        .annotation build Landroid/support/annotation/StringRes;
        .end annotation
    .end param

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->bVH:I

    const/4 p1, 0x1

    .line 42
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->ze:I

    const/4 p1, 0x0

    .line 43
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->cwf:Z

    .line 44
    iput p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->flag:I

    return-void
.end method

.method public constructor <init>(Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;I)V
    .locals 0
    .param p1    # Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->cwe:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;

    const/4 p1, 0x2

    .line 49
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->ze:I

    const/16 p1, 0x30

    if-ne p2, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 50
    :goto_0
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->cwf:Z

    .line 51
    iput p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->flag:I

    return-void
.end method


# virtual methods
.method public anp()Z
    .locals 1

    .line 60
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->cwf:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->cwg:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public anq()Z
    .locals 2

    .line 64
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->flag:I

    const/16 v1, 0x10

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public anr()Z
    .locals 2

    .line 68
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->flag:I

    const/16 v1, 0x20

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public ans()Z
    .locals 2

    .line 72
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->flag:I

    const/16 v1, 0x30

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public ant()Z
    .locals 2

    .line 76
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->flag:I

    const/16 v1, 0x40

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public anu()Z
    .locals 2

    .line 80
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->ze:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public anv()Z
    .locals 2

    .line 84
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->ze:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_3

    .line 103
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_1

    .line 105
    :cond_1
    check-cast p1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;

    .line 106
    iget v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->bVH:I

    iget v3, p1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->bVH:I

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->ze:I

    iget v3, p1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->ze:I

    if-ne v2, v3, :cond_2

    iget-boolean v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->cwf:Z

    iget-boolean v3, p1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->cwf:Z

    if-ne v2, v3, :cond_2

    iget-boolean v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->cwg:Z

    iget-boolean v3, p1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->cwg:Z

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->flag:I

    iget v3, p1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->flag:I

    if-ne v2, v3, :cond_2

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->cwe:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;

    iget-object p1, p1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->cwe:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;

    .line 111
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

.method public getItemType()I
    .locals 1

    .line 56
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->ze:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    const/4 v0, 0x6

    .line 117
    new-array v0, v0, [Ljava/lang/Object;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->cwe:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->bVH:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->ze:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    iget-boolean v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->cwf:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    iget-boolean v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->cwg:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x4

    aput-object v1, v0, v2

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->flag:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x5

    aput-object v1, v0, v2

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 89
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CardEditModel{model="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->cwe:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", titleResId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->bVH:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", itemType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->ze:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", isDrag="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->cwf:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", isMainPanel="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->cwg:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", flag="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->flag:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
