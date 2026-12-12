.class public Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a$a;
.super Landroid/support/v7/widget/RecyclerView$ViewHolder;
.source "ServiceCardAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field cwG:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/c;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 0

    .line 240
    invoke-direct {p0, p1}, Landroid/support/v7/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/c;)V
    .locals 1

    .line 235
    iget-object v0, p1, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/c;->cyh:Landroid/view/View;

    invoke-direct {p0, v0}, Landroid/support/v7/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 236
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a$a;->cwG:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/c;

    return-void
.end method
