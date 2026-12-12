.class Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider$a;
.super Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;
.source "QuickMenuCardProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# instance fields
.field public final cww:Z

.field public final path:Ljava/lang/String;


# direct methods
.method public constructor <init>(IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    .line 146
    invoke-direct/range {p0 .. p6}, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;-><init>(IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 147
    iput-object p7, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider$a;->path:Ljava/lang/String;

    .line 148
    iput-boolean p8, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider$a;->cww:Z

    return-void
.end method
