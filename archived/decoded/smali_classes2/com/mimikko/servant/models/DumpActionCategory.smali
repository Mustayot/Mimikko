.class public Lcom/mimikko/servant/models/DumpActionCategory;
.super Ljava/lang/Object;
.source "DumpActionCategory.java"


# instance fields
.field public id:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "id"
    .end annotation
.end field

.field public machineName:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "machineName"
    .end annotation
.end field

.field public name:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "name"
    .end annotation
.end field

.field public priority:I
    .annotation runtime Ldef/zt;
        value = "priority"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/mimikko/servant/models/ActionCategory;)V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    invoke-virtual {p1}, Lcom/mimikko/servant/models/ActionCategory;->getId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/models/DumpActionCategory;->id:Ljava/lang/String;

    .line 34
    invoke-virtual {p1}, Lcom/mimikko/servant/models/ActionCategory;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/models/DumpActionCategory;->name:Ljava/lang/String;

    .line 35
    invoke-virtual {p1}, Lcom/mimikko/servant/models/ActionCategory;->getMachineName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/models/DumpActionCategory;->machineName:Ljava/lang/String;

    .line 36
    invoke-virtual {p1}, Lcom/mimikko/servant/models/ActionCategory;->getPriority()I

    move-result p1

    iput p1, p0, Lcom/mimikko/servant/models/DumpActionCategory;->priority:I

    return-void
.end method

.method public constructor <init>(Lcom/mimikko/servant/models/ServantActionCategory;)V
    .locals 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    invoke-interface {p1}, Lcom/mimikko/servant/models/ServantActionCategory;->getId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/models/DumpActionCategory;->id:Ljava/lang/String;

    .line 27
    invoke-interface {p1}, Lcom/mimikko/servant/models/ServantActionCategory;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/models/DumpActionCategory;->name:Ljava/lang/String;

    .line 28
    invoke-interface {p1}, Lcom/mimikko/servant/models/ServantActionCategory;->getMachineName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/models/DumpActionCategory;->machineName:Ljava/lang/String;

    .line 29
    invoke-interface {p1}, Lcom/mimikko/servant/models/ServantActionCategory;->getPriority()I

    move-result p1

    iput p1, p0, Lcom/mimikko/servant/models/DumpActionCategory;->priority:I

    return-void
.end method
