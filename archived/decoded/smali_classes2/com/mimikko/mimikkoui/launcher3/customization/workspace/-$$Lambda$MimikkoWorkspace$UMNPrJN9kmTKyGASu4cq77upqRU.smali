.class public final synthetic Lcom/mimikko/mimikkoui/launcher3/customization/workspace/-$$Lambda$MimikkoWorkspace$UMNPrJN9kmTKyGASu4cq77upqRU;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;

.field private final synthetic f$1:Lcom/android/launcher3/CellLayout;

.field private final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;Lcom/android/launcher3/CellLayout;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/-$$Lambda$MimikkoWorkspace$UMNPrJN9kmTKyGASu4cq77upqRU;->f$0:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;

    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/-$$Lambda$MimikkoWorkspace$UMNPrJN9kmTKyGASu4cq77upqRU;->f$1:Lcom/android/launcher3/CellLayout;

    iput-boolean p3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/-$$Lambda$MimikkoWorkspace$UMNPrJN9kmTKyGASu4cq77upqRU;->f$2:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/-$$Lambda$MimikkoWorkspace$UMNPrJN9kmTKyGASu4cq77upqRU;->f$0:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/-$$Lambda$MimikkoWorkspace$UMNPrJN9kmTKyGASu4cq77upqRU;->f$1:Lcom/android/launcher3/CellLayout;

    iget-boolean v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/-$$Lambda$MimikkoWorkspace$UMNPrJN9kmTKyGASu4cq77upqRU;->f$2:Z

    invoke-static {v0, v1, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->lambda$UMNPrJN9kmTKyGASu4cq77upqRU(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;Lcom/android/launcher3/CellLayout;Z)V

    return-void
.end method
