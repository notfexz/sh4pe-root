.class Ldev/verlari/relapse/MainActivity$1;
.super Landroid/content/BroadcastReceiver;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/verlari/relapse/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/verlari/relapse/MainActivity;


# direct methods
.method constructor <init>(Ldev/verlari/relapse/MainActivity;)V
    .locals 0

    .line 238
    iput-object p1, p0, Ldev/verlari/relapse/MainActivity$1;->this$0:Ldev/verlari/relapse/MainActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    .line 241
    const-string p1, "android.content.pm.extra.STATUS"

    const/4 v0, -0x1

    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 242
    const-string v1, "android.content.pm.extra.STATUS_MESSAGE"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 243
    if-ne p1, v0, :cond_1

    .line 244
    const-string p1, "android.content.pm.extra.INTENT"

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/content/Intent;

    .line 245
    if-eqz p1, :cond_0

    .line 247
    :try_start_0
    iget-object p2, p0, Ldev/verlari/relapse/MainActivity$1;->this$0:Ldev/verlari/relapse/MainActivity;

    invoke-virtual {p2, p1}, Ldev/verlari/relapse/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 250
    goto :goto_0

    .line 248
    :catchall_0
    move-exception p1

    .line 249
    iget-object p2, p0, Ldev/verlari/relapse/MainActivity$1;->this$0:Ldev/verlari/relapse/MainActivity;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[x] update prompt: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const v0, -0xa394

    invoke-virtual {p2, p1, v0}, Ldev/verlari/relapse/MainActivity;->log(Ljava/lang/String;I)V

    .line 252
    :cond_0
    :goto_0
    goto :goto_2

    :cond_1
    if-nez p1, :cond_2

    .line 253
    iget-object p1, p0, Ldev/verlari/relapse/MainActivity$1;->this$0:Ldev/verlari/relapse/MainActivity;

    iget-object p1, p1, Ldev/verlari/relapse/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "update_pending"

    const/4 v0, 0x0

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 254
    iget-object p1, p0, Ldev/verlari/relapse/MainActivity$1;->this$0:Ldev/verlari/relapse/MainActivity;

    const-string p2, "[ok] Sh4pe updated - reopen the app"

    iget v0, p1, Ldev/verlari/relapse/MainActivity;->ACCENT:I

    invoke-virtual {p1, p2, v0}, Ldev/verlari/relapse/MainActivity;->log(Ljava/lang/String;I)V

    goto :goto_2

    .line 256
    :cond_2
    iget-object p2, p0, Ldev/verlari/relapse/MainActivity$1;->this$0:Ldev/verlari/relapse/MainActivity;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[!] update install failed ("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "): "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 257
    if-nez v1, :cond_3

    const-string v0, ""

    goto :goto_1

    :cond_3
    invoke-static {v1}, Ldev/verlari/relapse/MainActivity;->oneLine(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_1
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 256
    const v0, -0xd47b5

    invoke-virtual {p2, p1, v0}, Ldev/verlari/relapse/MainActivity;->log(Ljava/lang/String;I)V

    .line 259
    :goto_2
    return-void
.end method
