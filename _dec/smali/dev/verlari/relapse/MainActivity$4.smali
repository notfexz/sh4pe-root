.class Ldev/verlari/relapse/MainActivity$4;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/verlari/relapse/MainActivity;->numericField(Ljava/lang/String;IF)Landroid/widget/EditText;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/verlari/relapse/MainActivity;

.field final synthetic val$e:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Ldev/verlari/relapse/MainActivity;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1297
    iput-object p1, p0, Ldev/verlari/relapse/MainActivity$4;->this$0:Ldev/verlari/relapse/MainActivity;

    iput-object p2, p0, Ldev/verlari/relapse/MainActivity$4;->val$e:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 2

    .line 1305
    iget-object v0, p0, Ldev/verlari/relapse/MainActivity$4;->val$e:Landroid/widget/EditText;

    iget-object v1, p0, Ldev/verlari/relapse/MainActivity$4;->this$0:Ldev/verlari/relapse/MainActivity;

    iget-object v1, v1, Ldev/verlari/relapse/MainActivity;->portView:Landroid/widget/EditText;

    if-ne v0, v1, :cond_0

    .line 1306
    iget-object v0, p0, Ldev/verlari/relapse/MainActivity$4;->this$0:Ldev/verlari/relapse/MainActivity;

    iget-object v0, v0, Ldev/verlari/relapse/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string v1, "port"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1308
    :cond_0
    iget-object p1, p0, Ldev/verlari/relapse/MainActivity$4;->this$0:Ldev/verlari/relapse/MainActivity;

    invoke-virtual {p1}, Ldev/verlari/relapse/MainActivity;->updateBig()V

    .line 1309
    iget-object p1, p0, Ldev/verlari/relapse/MainActivity$4;->this$0:Ldev/verlari/relapse/MainActivity;

    invoke-virtual {p1}, Ldev/verlari/relapse/MainActivity;->updatePairButton()V

    .line 1310
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 1299
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 1302
    return-void
.end method
