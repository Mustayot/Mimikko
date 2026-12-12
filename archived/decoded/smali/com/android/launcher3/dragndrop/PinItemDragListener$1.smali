.class Lcom/android/launcher3/dragndrop/PinItemDragListener$1;
.super Lcom/android/launcher3/widget/b;
.source "PinItemDragListener.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/dragndrop/PinItemDragListener;->ph()Lcom/android/launcher3/widget/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic WO:Lcom/android/launcher3/dragndrop/PinWidgetFlowHandler;

.field final synthetic WP:Lcom/android/launcher3/dragndrop/PinItemDragListener;


# direct methods
.method constructor <init>(Lcom/android/launcher3/dragndrop/PinItemDragListener;Lcom/android/launcher3/LauncherAppWidgetProviderInfo;Lcom/android/launcher3/dragndrop/PinWidgetFlowHandler;)V
    .locals 0

    .line 98
    iput-object p1, p0, Lcom/android/launcher3/dragndrop/PinItemDragListener$1;->WP:Lcom/android/launcher3/dragndrop/PinItemDragListener;

    iput-object p3, p0, Lcom/android/launcher3/dragndrop/PinItemDragListener$1;->WO:Lcom/android/launcher3/dragndrop/PinWidgetFlowHandler;

    invoke-direct {p0, p2}, Lcom/android/launcher3/widget/b;-><init>(Lcom/android/launcher3/LauncherAppWidgetProviderInfo;)V

    return-void
.end method


# virtual methods
.method public pG()Lcom/android/launcher3/widget/WidgetAddFlowHandler;
    .locals 1

    .line 101
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/PinItemDragListener$1;->WO:Lcom/android/launcher3/dragndrop/PinWidgetFlowHandler;

    return-object v0
.end method
