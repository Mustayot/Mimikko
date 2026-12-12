.class public Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/b;
.super Landroid/support/v7/util/DiffUtil$Callback;
.source "DiffCallback.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "DiffCallback"


# instance fields
.field cpn:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;",
            ">;"
        }
    .end annotation
.end field

.field cpo:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;",
            ">;"
        }
    .end annotation
.end field

.field cwh:I


# direct methods
.method public constructor <init>(Ljava/util/List;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;",
            ">;",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;",
            ">;)V"
        }
    .end annotation

    .line 21
    invoke-direct {p0}, Landroid/support/v7/util/DiffUtil$Callback;-><init>()V

    .line 22
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/b;->cpn:Ljava/util/List;

    .line 23
    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/b;->cpo:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Ljava/util/List;Ljava/util/List;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;",
            ">;",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;",
            ">;I)V"
        }
    .end annotation

    .line 26
    invoke-direct {p0}, Landroid/support/v7/util/DiffUtil$Callback;-><init>()V

    .line 27
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/b;->cpn:Ljava/util/List;

    .line 28
    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/b;->cpo:Ljava/util/List;

    .line 29
    iput p3, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/b;->cwh:I

    return-void
.end method


# virtual methods
.method public areContentsTheSame(II)Z
    .locals 3

    const-string v0, "DiffCallback"

    .line 63
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " areContentsTheSame oldItemPosition = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " newItemPosition = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 65
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/b;->cwh:I

    const/4 v1, 0x1

    if-ge p1, v0, :cond_0

    iget v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/b;->cwh:I

    if-ge p2, v0, :cond_0

    return v1

    .line 69
    :cond_0
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/b;->cwh:I

    if-lt p1, v0, :cond_3

    iget v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/b;->cwh:I

    if-ge p2, v0, :cond_1

    goto :goto_0

    .line 73
    :cond_1
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/b;->cwh:I

    sub-int/2addr p1, v0

    .line 74
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/b;->cwh:I

    sub-int/2addr p2, v0

    .line 75
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/b;->cpn:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_2

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/b;->cpo:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p2, v0, :cond_2

    .line 76
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/b;->cpn:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;

    .line 77
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/b;->cpo:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;

    .line 78
    invoke-static {p1, p2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_2
    return v1

    :cond_3
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public areItemsTheSame(II)Z
    .locals 3

    const-string v0, "DiffCallback"

    .line 44
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " areItemsTheSame oldItemPosition = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " newItemPosition = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 47
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/b;->cwh:I

    if-ge p1, v0, :cond_0

    iget v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/b;->cwh:I

    if-ge p2, v0, :cond_0

    const/4 p1, 0x1

    return p1

    .line 51
    :cond_0
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/b;->cwh:I

    if-lt p1, v0, :cond_2

    iget v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/b;->cwh:I

    if-ge p2, v0, :cond_1

    goto :goto_0

    .line 55
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/b;->cpn:Ljava/util/List;

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/b;->cwh:I

    sub-int/2addr p1, v1

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;

    .line 56
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/b;->cpo:Ljava/util/List;

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/b;->cwh:I

    sub-int/2addr p2, v1

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;

    .line 58
    iget-object p1, p1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->cwe:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;

    iget-object p2, p2, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->cwe:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;

    invoke-static {p1, p2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_2
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public getNewListSize()I
    .locals 2

    .line 39
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/b;->cpo:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/b;->cwh:I

    add-int/2addr v0, v1

    return v0
.end method

.method public getOldListSize()I
    .locals 2

    .line 34
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/b;->cpn:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/b;->cwh:I

    add-int/2addr v0, v1

    return v0
.end method
