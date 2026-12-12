.class public final synthetic Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$a$2aoisbQPwBbJ61MwX9n3TJsTjW0;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field private final synthetic f$0:Lcom/tbruyelle/rxpermissions2/b;

.field private final synthetic f$1:Landroid/app/Activity;

.field private final synthetic f$2:Ljava/lang/String;

.field private final synthetic f$3:[I


# direct methods
.method public synthetic constructor <init>(Lcom/tbruyelle/rxpermissions2/b;Landroid/app/Activity;Ljava/lang/String;[I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$a$2aoisbQPwBbJ61MwX9n3TJsTjW0;->f$0:Lcom/tbruyelle/rxpermissions2/b;

    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$a$2aoisbQPwBbJ61MwX9n3TJsTjW0;->f$1:Landroid/app/Activity;

    iput-object p3, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$a$2aoisbQPwBbJ61MwX9n3TJsTjW0;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$a$2aoisbQPwBbJ61MwX9n3TJsTjW0;->f$3:[I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 6

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$a$2aoisbQPwBbJ61MwX9n3TJsTjW0;->f$0:Lcom/tbruyelle/rxpermissions2/b;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$a$2aoisbQPwBbJ61MwX9n3TJsTjW0;->f$1:Landroid/app/Activity;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$a$2aoisbQPwBbJ61MwX9n3TJsTjW0;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$a$2aoisbQPwBbJ61MwX9n3TJsTjW0;->f$3:[I

    move-object v4, p1

    move v5, p2

    invoke-static/range {v0 .. v5}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->lambda$2aoisbQPwBbJ61MwX9n3TJsTjW0(Lcom/tbruyelle/rxpermissions2/b;Landroid/app/Activity;Ljava/lang/String;[ILandroid/content/DialogInterface;I)V

    return-void
.end method
