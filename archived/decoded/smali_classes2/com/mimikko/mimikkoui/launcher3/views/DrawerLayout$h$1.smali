.class Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h$1;
.super Ljava/lang/Object;
.source "DrawerLayout.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cuM:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;)V
    .locals 0

    .line 2061
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h$1;->cuM:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 2063
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h$1;->cuM:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->peekDrawer()V

    return-void
.end method
