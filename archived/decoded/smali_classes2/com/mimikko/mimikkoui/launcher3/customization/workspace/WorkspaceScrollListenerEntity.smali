.class public Lcom/mimikko/mimikkoui/launcher3/customization/workspace/WorkspaceScrollListenerEntity;
.super Ljava/lang/Object;
.source "WorkspaceScrollListenerEntity.java"


# instance fields
.field private screenIndex:I

.field private workspaceScrollListener:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/b;


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/b;I)V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/WorkspaceScrollListenerEntity;->workspaceScrollListener:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/b;

    .line 14
    iput p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/WorkspaceScrollListenerEntity;->screenIndex:I

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 1

    .line 35
    check-cast p1, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/WorkspaceScrollListenerEntity;

    .line 36
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/WorkspaceScrollListenerEntity;->getWorkspaceScrollListener()Lcom/mimikko/mimikkoui/launcher3/customization/workspace/b;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/WorkspaceScrollListenerEntity;->getWorkspaceScrollListener()Lcom/mimikko/mimikkoui/launcher3/customization/workspace/b;

    move-result-object p1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/WorkspaceScrollListenerEntity;->getWorkspaceScrollListener()Lcom/mimikko/mimikkoui/launcher3/customization/workspace/b;

    move-result-object v0

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public getScreenIndex()I
    .locals 1

    .line 26
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/WorkspaceScrollListenerEntity;->screenIndex:I

    return v0
.end method

.method public getWorkspaceScrollListener()Lcom/mimikko/mimikkoui/launcher3/customization/workspace/b;
    .locals 1

    .line 18
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/WorkspaceScrollListenerEntity;->workspaceScrollListener:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/b;

    return-object v0
.end method

.method public hashCode()I
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/WorkspaceScrollListenerEntity;->workspaceScrollListener:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/b;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 47
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/WorkspaceScrollListenerEntity;->workspaceScrollListener:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/b;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method

.method public setScreenIndex(I)V
    .locals 0

    .line 30
    iget p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/WorkspaceScrollListenerEntity;->screenIndex:I

    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/WorkspaceScrollListenerEntity;->screenIndex:I

    return-void
.end method

.method public setWorkspaceScrollListener(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/b;)V
    .locals 0

    .line 22
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/WorkspaceScrollListenerEntity;->workspaceScrollListener:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/b;

    return-void
.end method
