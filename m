Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796812337;
	b=vfpw+qyMWCLE1p04FeO2D5vdKr62u1IvIWCfZqAigJJrxjpvR99WcDb8oUuEOAoBQZdo
	 mGfPDcZMdHYCJt+TqXr5+zAPBak1241B08IELtaSzB6iBTspjCY4R1n9WHLlkTw0/LTi3
	 XQAg8Kh0kkp/yiE/7V2jAlBRh8/F0Cq8gj6+S741saroylaXNY5mkcem/12XYRV3MCH19
	 J7DEPKZKCdCOZUj1/wR9dvKoRnGWavEvCXErigOGSJJTUJfKtAVZabtfDiciiX8oV95gs
	 s3O1hoKGOYldWfFFVvv1EX3/q5t74ND3kXzTQQxctYTcaugSZsODSnQpnyGC9cV1yDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gkN155gwbo9USeKlRR+EwHw0/JjEalP/gH5/OAEuyUY=;
	b=Togo9CYGgO4weoenCzn7ehdK2TzO2XIxofbBFIu/kl7d5v2mJCcHZPzrE8xIwn9h/M84
	 2d2RzbvmZ339HqfTAMmbZT3wHJwpdiOw3JQEyHR6ChLHYZPFfuw8lbAmIFYAC3J72ywcZ
	 MRJw29BsKnYdWP0WPyGgy/sdKqI7x6+MgfuRpxouTOVGeIUnZgltTgGWqmPJDuah+8uQA
	 5iPDffDJTJxvTJEO6FUmE9VEk4+NbmssuKHaw5Z4iff7eQf6hRgpAMw6HyZGMV4P2/WoZ
	 eq90J/pp2TY3tBBISJBUbDVpern/3H6pLxPoLubh34omaG+RYYd73pbJyhKZM1tUBPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=anoWEItq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27921606A338
	for <virtualization@lists.linux.dev>; Wed,  9 Dec 2026 10:32:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27921606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=anoWEItq
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67db6d4054eso729553d50.1
        for <virtualization@lists.linux.dev>; Wed, 09 Dec 2026 02:32:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796812335; cv=none;
        d=google.com; s=arc-20260327;
        b=f6ph1vJdwCo5OdIXQ8Gc9gknRIkaGQ1XzYin5wT39r3Xpcs7u0caQ9nKwPJ2EDWmZl
         +yvoh4XxboP36IuX6iDDeczUm5WnTXpj1Y/W4scEotp3k5Gmbwl5g0nW4lg/Rfr3P1I3
         jcxZOnWgb+TT9JuiCVL7dapINrroT0BZJExqzdR6yB73HsPTmmLG1uXRxUB1VdKDoI0G
         R/6akTB9cnxcGP2fOAplo4bVIEfNx6iV9S3HM8HhY/Ohj4cJcASuGeId8Bcmq0SyfFFB
         3Y7nYf0/5LLsg6vFPaps61XvEKl0UOoNjwlAmduq7RKxVIhuqPigvD31uRIIkCBdke1y
         Wesw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gkN155gwbo9USeKlRR+EwHw0/JjEalP/gH5/OAEuyUY=;
        fh=lKIdqpWhz/VjZZ7ZtB/H67253WLHKq9+1Q9Upc70PP8=;
        b=nQJbk4ykHnxInOZGcWdD4GG10sTgwhUu8Rw/0vKDCI7NQel9I8L2gdZAciBJFwex/u
         +UesgPM0peZ4X5g7GaBPj921rtkoaVAi8MtkeMu/nyXqgh6yYSPIiSQFhribXBkGEq0M
         Z+WRR8WXoujtYTIJo+OPb0GEtjGPexCfuw8kGEnoaIxataOKQWi2AhR9/vkkt+JhQc1C
         /vz/aoRo3bP7YjMlkMizcoldINJdmx0o7BXe8ddyEinW+uxTaESrWDo3C5LznLncosMX
         JQR8EwQT72JwAK418GFxrcZ7vIDGQvglWi7IrKaBL2ZTzLSHKlATsokgPvVAgx34URen
         6npQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796812335; x=1797417135; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gkN155gwbo9USeKlRR+EwHw0/JjEalP/gH5/OAEuyUY=;
        b=anoWEItqKhO7LVPqyEByJ8HoHQWLItixjdsv7TUtBQ42OrAcc7eZCBxsgMYzfO/EUw
         w2XzDelbCuyC5My+A7sxah/Lh+qYxF/wAxLloKkJLew1ftuR9PH/DRuaWujkbhdMJNMz
         8IOwDkpc8dLh0119ZLgHyYgmiAmuFS3Wpalqukk5HrX1fLdCr1nBqYHS/HjpRzghaGAK
         703JoXN4HPJeWVvRjIAhQTRXy2XPA/qJe2r9csqwgVHU44s0VlkjjPDGRex3gtownviG
         faLVqFKWLortHD+AV9GfbBtgCRTWqqIhP9sW/UtSqUoMUssHXqz7AuMZ7bRzsQB2ciH9
         b9vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812335; x=1797417135;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gkN155gwbo9USeKlRR+EwHw0/JjEalP/gH5/OAEuyUY=;
        b=T2Eq1B92dFOuaobA9hkkDLlDdZ6gWZOR4usiNgVsGKai+53FCgPCYK5Bb9viQ8Vh5Z
         ALUohQeB4vn2MZdU5CY2Lbr9YzgL6UYJuzKk2Fkuh4L+0ubx4GX2ohb6sXX3wJvB1SB5
         XQkqTA+ODnk8HsQK5NnBT/t8ntNHboakN0vOMKXiuqLVuCPHhG2JJc3DogCZs1HuyZPt
         pJ6SwXpkvT8g1+8AWMac3kFSnHZHNvIgiC0BlxrZgosqnQHkBD2vS87S62MmGttxMm6k
         zM7GqkpZShFEysFkW0/4+ocMBi6c4wnh6RPc/Rj9iiFV3UR3rg78lxqrznEQiebEhvWF
         0hWQ==
X-Forwarded-Encrypted: i=1; AL+hErHrNIcsMXVCMG08CcW7ufj6MUKmTvg2XEmw0sWiQw2/a7criK4BVaoy60RRxDki1ZJ2MEPyJbOkkp1l4mUkow==@lists.linux.dev
X-Gm-Message-State: APuU4Z/WGBHWR31usByy+P/3rDGo5sLzdDWCJw3f8UH8uNNi3A96go8d
	POF5UiqPLIjns05zGTIJiWBfF7j8HYxobAEZ+oNepjiNRZZ/TKNxf5b9Eb1r7cFnFdpqyy5WD/e
	QA0VlZXij1AYkcitTk0x9SJIpPy9ayVg=
X-Gm-Gg: AZFdTZcHMCjnYYK+1vrX8YzCnGtT+r892ZLf1s7UtoVAh6V2JUDMEaUKdp5XoFLNEIR
	6H/yNTv3DZ9QdaqScUBd1iJeL1kcTcSvTNncNm+p06kMISLZ/yYB5hdIy6cxn1fxj5E8eVDKKwQ
	Bd34q8y50NrXe1HcwmGOzDNjJ2utbUGAeqejw7k3eJacPUk3qkhzpxAXGeP1SzvLn6YpoVmPoQc
	CGEp+S3Yr1XnLN37BYuRrWkk0yv5mQivi0Wt21o/L9N4nHOoFq1PlrRJ79sTg/2YP3lBLheLl60
	my5uNnNCj2V4zk0vexHLAWY+NLR7gir7JjyCffxqCdsUd00JQCDR9cz8OQieM9TxXFXntE/0Gx4
	wEuNxl/5p5XYAk7udpfeiVf0tA2wBE67EuLq8A3/8jpDSI4KpwarQTtEWNw==
X-Received: by 2002:a05:690e:11c8:b0:67d:c1e5:9094 with SMTP id
 956f58d0204a3-6802dad85fdmr929346d50.34.1796812334864; Wed, 09 Dec 2026
 02:32:14 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209062621.899997-1-K.Prabhakarr84@gmail.com> <7731AE53-4B9D-48DA-B969-C34EE5BD9393@linux.dev>
In-Reply-To: <7731AE53-4B9D-48DA-B969-C34EE5BD9393@linux.dev>
From: Prabhakar Reddy <k.prabhakarr84@gmail.com>
Date: Wed, 9 Dec 2026 16:02:02 +0530
X-Gm-Features: Aa3M54qG5CtcP_4YuYVeCTKhL3lAUNg9tdXTeMaQlQSj668npePjrSD0GDZW-d0
Message-ID: <CAPrLsA4re1ywXH+mj74yBA6szFk9zMJD9ZvOUaH57NGdmKAeZg@mail.gmail.com>
Subject: Re: [PATCH v3] vhost_task: don't wait for frozen worker in vhost_task_stop()
To: Bradley Morgan <bradley.morgan@linux.dev>
Cc: eperezma@redhat.com, jasowang@gmail.com, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mst@redhat.com, netdev@vger.kernel.org, 
	syzbot+f59eab881ec20d423ab0@syzkaller.appspotmail.com, 
	virtualization@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Bradley,

Thanks for pointing those out. I agree on both: IN_SIGNAL is a state
rather than a call, and the !stopped check should clearly explain that
vtsk->data may already be freed after an early vhost_task_stop() return.

I'll update both comments in v4.

Thanks,
Prabhakar


On Wed, Dec 9, 2026 at 1:09=E2=80=AFPM Bradley Morgan <bradley.morgan@linux=
.dev> wrote:
>
> On 9 December 2026 06:26:21 GMT, Prabhakar Reddy K
> <k.prabhakarr84@gmail.com> wrote:
> >vhost_task_stop() currently waits for the worker thread to exit by calli=
ng
> >wait_for_completion(&vtsk->exited). However, vhost_task workers run as
> >PF_USER_WORKER threads and call get_signal() when a signal or freeze
> >request is pending.
> >
> >This causes an indefinite hang in the following scenario:
> >1. A process holding a vhost_task worker (for example, KVM's
> >   kvm-nx-lpage-recovery thread) is frozen via cgroup v1 (__refrigerator=
),
> >   cgroup v2 (do_freezer_trap), or stopped via SIGSTOP (do_signal_stop).
> >2. Another unfrozen process closes the last reference to the VM/device a=
nd
> >   calls vhost_task_stop().
> >3. vhost_task_stop() sets VHOST_TASK_FLAGS_STOP and wakes the worker, bu=
t
> >   get_signal() immediately loops back into the freeze/stop trap without
> >   returning to vhost_task_fn().
> >4. complete(&vtsk->exited) is never reached, so vhost_task_stop() blocks
> >   forever in D state.
> >
> >Fix this strictly in the signal_pending() slow path by adding
> >VHOST_TASK_FLAGS_IN_SIGNAL (serialized under the existing exit_mutex) an=
d
> >reference-counting struct vhost_task with refcount_t:
> >
> >- Initialize vtsk->refcnt to 2 in vhost_task_create() (one reference for
> >  vhost_task_stop() and one for vhost_task_fn()), releasing vtsk->task
> >  and freeing vtsk via vhost_task_put() only when the last reference is
> >  dropped.
> >- Before entering get_signal(), vhost_task_fn() acquires exit_mutex. If
> >  VHOST_TASK_FLAGS_STOP is already set, it breaks out without entering
> >  get_signal(); otherwise it sets VHOST_TASK_FLAGS_IN_SIGNAL and unlocks=
.
> >- When get_signal() returns (after thaw, SIGCONT, or SIGKILL),
> >  vhost_task_fn() re-acquires exit_mutex, clears
> >  VHOST_TASK_FLAGS_IN_SIGNAL, and checks VHOST_TASK_FLAGS_STOP. If a
> >  fatal signal was received and STOP is not set, it marks
> >  VHOST_TASK_FLAGS_KILLED and invokes handle_sigkill(). If either fatal
> >  or STOP is set, it breaks out, calls complete(&vtsk->exited), drops it=
s
> >  reference via vhost_task_put(), and calls do_exit(0) without touching
> >  vtsk->data again.
> >- In vhost_task_stop(), while holding exit_mutex, check
> >  VHOST_TASK_FLAGS_IN_SIGNAL. If set, set VHOST_TASK_FLAGS_STOP, skip
> >  wake-up and wait_for_completion(&vtsk->exited), and drop its reference
> >  via vhost_task_put() after unlocking exit_mutex.
> >
> >Keeping a reference on both sides across mutex_unlock(&vtsk->exit_mutex)
> >and complete()/wait_for_completion() prevents a use-after-free if the
> >worker wakes from get_signal(), contends on exit_mutex, and exits while
> >vhost_task_stop() is still finishing __mutex_unlock_slowpath(). The
> >!signal_pending() hot path remains completely untouched.
> >
> >Reported-by: syzbot+f59eab881ec20d423ab0@syzkaller.appspotmail.com
> >Closes: https://syzkaller.appspot.com/bug?extid=3Df59eab881ec20d423ab0
> >Fixes: f9010dbdce91 ("fork, vhost: Use CLONE_THREAD to fix freezer/ps re=
gression")
> >Signed-off-by: Prabhakar Reddy K <K.Prabhakarr84@gmail.com>
> >---
> >Changes in v3:
> >- Add refcount_t refcnt (initialized to 2) and vhost_task_put() so struc=
t
> >  vhost_task stays alive until both vhost_task_stop() and vhost_task_fn(=
)
> >  finish mutex_unlock(&vtsk->exit_mutex), fixing a use-after-free in
> >  __mutex_unlock_slowpath() when the resuming worker contends on exit_mu=
tex.
> >- Verified with KASAN + Lockdep across cgroup v1/v2 freezer, SIGSTOP/SIG=
CONT,
> >  SIGSTOP/SIGKILL, ptrace, multi-CPU unlock contention races, and the sy=
zbot
> >  reproducer.
> >
> >Changes in v2:
> >- Avoid locking exit_mutex on the !signal_pending() hot path by tracking
> >  VHOST_TASK_FLAGS_IN_SIGNAL strictly around get_signal().
> > kernel/vhost_task.c | 68 +++++++++++++++++++++++++++++++++------------
> > 1 file changed, 50 insertions(+), 18 deletions(-)
> >
> >diff --git a/kernel/vhost_task.c b/kernel/vhost_task.c
> >index 3717885a5..622de71af 100644
> >--- a/kernel/vhost_task.c
> >+++ b/kernel/vhost_task.c
> >@@ -4,6 +4,7 @@
> >  */
> > #include <linux/slab.h>
> > #include <linux/completion.h>
> >+#include <linux/refcount.h>
> > #include <linux/sched/task.h>
> > #include <linux/sched/vhost_task.h>
> > #include <linux/sched/signal.h>
> >@@ -11,6 +12,7 @@
> > enum vhost_task_flags {
> >       VHOST_TASK_FLAGS_STOP,
> >       VHOST_TASK_FLAGS_KILLED,
> >+      VHOST_TASK_FLAGS_IN_SIGNAL,
> > };
> >
> > struct vhost_task {
> >@@ -20,10 +22,19 @@ struct vhost_task {
> >       struct completion exited;
> >       unsigned long flags;
> >       struct task_struct *task;
> >-      /* serialize SIGKILL and vhost_task_stop calls */
> >+      /* serialize SIGKILL, IN_SIGNAL, and vhost_task_stop calls */
>
> ???
>
> IN_SIGNAL isnt a call! its a state. e.g. serialize SIGKILL and
> stop, and guard IN_SIGNAL
>
> >       struct mutex exit_mutex;
> >+      refcount_t refcnt;
> > };
> >
> >+static void vhost_task_put(struct vhost_task *vtsk)
> >+{
> >+      if (refcount_dec_and_test(&vtsk->refcnt)) {
> >+              put_task_struct(vtsk->task);
> >+              kfree(vtsk);
> >+      }
> >+}
> >+
> > static int vhost_task_fn(void *data)
> > {
> >       struct vhost_task *vtsk =3D data;
> >@@ -33,8 +44,33 @@ static int vhost_task_fn(void *data)
> >
> >               if (signal_pending(current)) {
> >                       struct ksignal ksig;
> >+                      bool stopped, fatal;
> >+
> >+                      mutex_lock(&vtsk->exit_mutex);
> >+                      stopped =3D test_bit(VHOST_TASK_FLAGS_STOP, &vtsk=
->flags);
> >+                      if (!stopped)
> >+                              set_bit(VHOST_TASK_FLAGS_IN_SIGNAL, &vtsk=
->flags);
> >+                      mutex_unlock(&vtsk->exit_mutex);
> >+                      if (stopped)
> >+                              break;
> >
> >-                      if (get_signal(&ksig))
> >+                      fatal =3D get_signal(&ksig);
> >+
> >+                      mutex_lock(&vtsk->exit_mutex);
> >+                      clear_bit(VHOST_TASK_FLAGS_IN_SIGNAL, &vtsk->flag=
s);
> >+                      stopped =3D test_bit(VHOST_TASK_FLAGS_STOP, &vtsk=
->flags);
> >+                      if (fatal && !stopped) {
> >+                              /*
> >+                               * If a vhost_task_stop and SIGKILL race,=
 we
> >+                               * can ignore the SIGKILL. When the vhost=
 layer
> >+                               * has called vhost_task_stop it's alread=
y
> >+                               * stopped new work and flushed.
> >+                               */
> >+                              set_bit(VHOST_TASK_FLAGS_KILLED, &vtsk->f=
lags);
>
> You would be wondering why that !stopped matters, its not just
> the old race comment any more. If stop already set STOP and
> returned, worker is already freed, so handle_sigkill must not
> run, or it touches freed data. The changelog says do_exit
> without touching data again, but the code does not say why.
> Can you put that in a comment, e.g.
>
>                 /*
>                  * STOP wins over SIGKILL here, and it has to.
>                  * stop may already have returned and freed
>                  * the worker, so data must not be touched
>                  * after this point.
>                  */
>
> >+                              vtsk->handle_sigkill(vtsk->data);
> >+                      }
> >+                      mutex_unlock(&vtsk->exit_mutex);
> >+                      if (fatal || stopped)
> >                               break;
> >               }
> >
> >@@ -51,18 +87,8 @@ static int vhost_task_fn(void *data)
> >                       schedule();
> >       }
> >
> >-      mutex_lock(&vtsk->exit_mutex);
> >-      /*
> >-       * If a vhost_task_stop and SIGKILL race, we can ignore the SIGKI=
LL.
> >-       * When the vhost layer has called vhost_task_stop it's already s=
topped
> >-       * new work and flushed.
> >-       */
> >-      if (!test_bit(VHOST_TASK_FLAGS_STOP, &vtsk->flags)) {
> >-              set_bit(VHOST_TASK_FLAGS_KILLED, &vtsk->flags);
> >-              vtsk->handle_sigkill(vtsk->data);
> >-      }
> >-      mutex_unlock(&vtsk->exit_mutex);
> >       complete(&vtsk->exited);
> >+      vhost_task_put(vtsk);
> >
> >       do_exit(0);
> > }
> >@@ -88,20 +114,25 @@ EXPORT_SYMBOL_GPL(vhost_task_wake);
> >  */
> > void vhost_task_stop(struct vhost_task *vtsk)
> > {
> >+      bool in_signal;
> >+
> >       mutex_lock(&vtsk->exit_mutex);
> >+      in_signal =3D test_bit(VHOST_TASK_FLAGS_IN_SIGNAL, &vtsk->flags);
> >       if (!test_bit(VHOST_TASK_FLAGS_KILLED, &vtsk->flags)) {
> >               set_bit(VHOST_TASK_FLAGS_STOP, &vtsk->flags);
> >-              vhost_task_wake(vtsk);
> >+              if (!in_signal)
> >+                      vhost_task_wake(vtsk);
> >       }
> >       mutex_unlock(&vtsk->exit_mutex);
> >
> >       /*
> >        * Make sure vhost_task_fn is no longer accessing the vhost_task =
before
> >-       * freeing it below.
> >+       * returning, unless it is blocked in get_signal() (e.g. frozen o=
r
> >+       * stopped), in which case it will drop its ref and exit upon res=
uming.
> >        */
> >-      wait_for_completion(&vtsk->exited);
> >-      put_task_struct(vtsk->task);
> >-      kfree(vtsk);
> >+      if (!in_signal)
> >+              wait_for_completion(&vtsk->exited);
> >+      vhost_task_put(vtsk);
> > }
> > EXPORT_SYMBOL_GPL(vhost_task_stop);
> >
> >@@ -136,6 +167,7 @@ struct vhost_task *vhost_task_create(bool (*fn)(void=
 *),
> >               return ERR_PTR(-ENOMEM);
> >       init_completion(&vtsk->exited);
> >       mutex_init(&vtsk->exit_mutex);
> >+      refcount_set(&vtsk->refcnt, 2);
> >       vtsk->data =3D arg;
> >       vtsk->fn =3D fn;
> >       vtsk->handle_sigkill =3D handle_sigkill;
> >
>
> --- Thanks!
