Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798457157;
	b=ZZqn1hfaw7BgktEe0a/LRUAzguCDTrEse4B0E3UujQSs8QyjZQ36NX6yzcIRblFo5Osy
	 U0GFnsIVGl9549osVEys1kDhU9OWBSg6AOj3xZGvH0uwi6+YGv8HGZ7TXJHyDsvx/2kKi
	 JUsqa3t74oV1PJeQn/Ed2/VvRJhHd/LrTuttMLaoZZ+HRfOq/KPauVr5E9V78QCO2puvl
	 53LsioV8HziVvgyiV5IChCsZrGrci0bLj7vaGA0kbnq/0ClnrtF1O23zuMGsixyw5Y7Hy
	 hRZH2vmaaAlpkCBRprqOVydmCAL/BZLvL0/bE4bZ0yiRNC4lUDPs87JxJo9NkB1DxNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457157;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Aq/lncOHFMJZekXBqobMZrysJGNSYSlwTtPD7ZjZquQ=;
	b=RIjspggquFCQCbGekrGGMtJb5Eu6aO4b763Z42kVWu7iccScbsW7Qk1XsTUXDxmUXACE
	 ll/c/H8wN2K7C6GSKmVCHWq6uQ1hjgRHt4ofrQ+d93FjutPo8LvCd9kCm4qa9/2pZPq6Y
	 ncheUMz5qhnxn/KKvJhvZb6OkW1eSYYDQjwl3NqOvfecb3SXetwvpZwt0gsatuzzp4qTy
	 jIhb1vSY517kYrExpiDO6OyuFRcILAcKqu32h6OwYA2c/msXGyWNFL26u4sCthAbR2D6j
	 Fupf6veMF2fM4+bA905d7LKyd+AcqghYHTrHaUTWI+idvq9u5G8AcIcfwEmMD0zUhMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DF6B606A31F
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 11:25:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DF6B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bbfd658606so2840706a91.0
        for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 03:25:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798457156; x=1799061956;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Aq/lncOHFMJZekXBqobMZrysJGNSYSlwTtPD7ZjZquQ=;
        b=x81x2Kw31XOdzB2q6RfLN5mzLi6sDqEGYX1OkR+PXFDUNS4cmto6gZvi9zgXLpLCr6
         mpSSp6AaeVinUb1qDz13n8SG3QaurCz7DW14/rhLOosZ5RAK19iUs8bb6ZKOqHNUQ/W/
         DS196dJpYzXclbue/XUcLOQvHaGH0sXqzGiumNJNQLdjMiRCPX8Yd7QuOk3GUokMMAHu
         DXqvjuwYwy2U6HM+AjWwiHzSKbGVaD4xQffYtO4ZwsWdoLxV8ipi10P2hofD3e8C0ome
         VfMrF44WZ2aM1O1RXP5fECY5R6LiofM1EMSirVbcze0+yqCSSFmDitgPXEhb/fYyD0gw
         4zyw==
X-Forwarded-Encrypted: i=1; AL+hErFV9cx7khUW/b0FxaIFLSKZqcer2q2RCNZyz6rVQSA0umvWkpN61PLn6wpfbpk4+RvEkzby+/d6vTNzRtrvvw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFsS9kaWWBGb/J9o7+gtYoFSfo7CfrnrQZF0PCbluyj469Wcdco
	4dJX+qyPFLmf1qcEbrd07Zb96GXdD8j6bJXx9WPGxuWhPs0AX7w0Yzy6
X-Gm-Gg: AZFdTZfC6ezd7GpMaFE4UcLl+B3WbnrKTEhucghlHe7HbqfRYXz7Tj1iaoE+PeEj59z
	R0eozOS0GD22uwbMqyGrAFmlJhBW66J6glQirklPaAfOhq7+HwPwrOr1EOiAsWdcwli8427Dxjg
	2vOV//ZVoXnjYwc2LsPSM/C3O3N8Ee1dXug+0O23WEFGnk/BM6rh1CrYtUAprOQUZV5DQ5tzt/0
	b67KpIwTuYuozd1INy81mrb/9QdnWBVA60ZDZHwdhmIKQF9e3MVjj6WwYev5ZSmmByEuqd97op0
	3T0dwIh3HcIvXu+p2iqw4V7upqRQKSWJs+PX55zdbaUu2eiL8RXvEa1aJmFyChxrfcVqos6kCsD
	6QqzcKpFWt1K5uPrSyvpNjaXtV6Lr+3KEKXcqBOZj516CEvTxG9oNbUcQTfK/Fd51q/RnbZAWaB
	CCgFxejpNCOj4A4kJAtJ24pKue2UL8aTTaN1qwChIuuJRn1JwTRadKb2ZuTIDlKm816oWK2K2o6
	6RGCQS5OSO6hbLx27X+TR996mjjd5d1atUQSHcHHUMji08RW7s3Tf8n7MnL4qWs78DwZaoUro6A
	N+pCzwtpscH7ptQxFhOIgkgl8ljdmlRINX0Ixvqjk64Cz6TDW+F8XeMHUOpc1HDlm4cw9fJz2qC
	d
X-Received: by 2002:a17:90a:e70d:b0:3b9:4926:7df2 with SMTP id 98e67ed59e1d1-3bbbb6b57ccmr18410394a91.31.1798457155220;
        Mon, 28 Dec 2026 03:25:55 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc453f585dsm15611552a91.7.2026.12.28.03.25.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:25:54 -0800 (PST)
From: Hongyu Xie <xiehongyu1@kylinos.cn>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Kees Cook <kees@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Juergen Gross <jgross@suse.com>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G . Piccoli" <gpiccoli@igalia.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-watchdog@vger.kernel.org,
	kvmarm@lists.linux.dev,
	virtualization@lists.linux.dev,
	linux-perf-users@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hongyu Xie <xiehongyu1@kylinos.cn>
Subject: [PATCH v2 4/7] cpu/hotplug: add AP state transition stall timeout and backtrace diagnostics
Date: Mon, 28 Dec 2026 19:23:06 +0800
Message-Id: <20261228112309.71726-5-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20261228112309.71726-1-xiehongyu1@kylinos.cn>
References: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
 <20261228112309.71726-1-xiehongyu1@kylinos.cn>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

During CPU hotplug bringup or teardown, the lockup detector on the
target AP is offline or not yet active. Because wait_for_ap_thread()
waits indefinitely with wait_for_completion(), an AP wedged in a
CPUHP_AP_* callback causes a silent hang on the control CPU without
identifying the stuck state or capturing the AP's stack.

Add a configurable core parameter cpuhp_ap_timeout (default 15 seconds,
0 disables) and poll completion in wait_for_ap_thread() using
wait_for_completion_timeout() with overflow-safe clamping. Upon
timeout, log the exact CPU number, state ID, step name, direction, and
elapsed seconds, dump st->thread via sched_show_task() (covering
sleepable callbacks), and invoke trigger_single_cpu_backtrace(cpu)
when cpu_online(cpu) is true (capped to 3 attempts so an unresponsive
AP does not stall the control CPU indefinitely), while preserving state
machine integrity until the AP completes.

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 .../admin-guide/kernel-parameters.txt         |   8 ++
 include/linux/cpuhotplug.h                    |   7 ++
 kernel/cpu.c                                  | 118 +++++++++++++++---
 3 files changed, 117 insertions(+), 16 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index e2aa90614d71..a6869aca7697 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -1050,6 +1050,14 @@ Kernel parameters
 				  keep the firmware configuration (default)
 			An unrecognized value is ignored with a warning.
 
+	cpuhp_ap_timeout=
+			[KNL,SMP]
+			Format: <uint>
+			Timeout interval in seconds for waiting on a target
+			AP thread to complete a CPU hotplug state transition
+			before logging the stuck cpuhp step and triggering a
+			single-CPU backtrace (default: 15, 0 disables).
+
 	cpuidle.off=1	[CPU_IDLE]
 			disable the cpuidle sub-system
 
diff --git a/include/linux/cpuhotplug.h b/include/linux/cpuhotplug.h
index 1b6dba159bb2..3906a79ae967 100644
--- a/include/linux/cpuhotplug.h
+++ b/include/linux/cpuhotplug.h
@@ -496,6 +496,13 @@ static inline int cpuhp_state_remove_instance_nocalls(enum cpuhp_state state,
 
 #ifdef CONFIG_SMP
 void cpuhp_online_idle(enum cpuhp_state state);
+#if IS_ENABLED(CONFIG_KUNIT)
+enum cpuhp_state cpuhp_ap_stall_state(bool single,
+				      enum cpuhp_state active_state,
+				      enum cpuhp_state cb_state,
+				      enum cpuhp_state cur_state);
+const char *cpuhp_ap_stall_step_name(enum cpuhp_state state);
+#endif
 #else
 static inline void cpuhp_online_idle(enum cpuhp_state state) { }
 #endif
diff --git a/kernel/cpu.c b/kernel/cpu.c
index cb08b1784f54..f2aa690411fc 100644
--- a/kernel/cpu.c
+++ b/kernel/cpu.c
@@ -8,6 +8,7 @@
 #include <linux/init.h>
 #include <linux/notifier.h>
 #include <linux/sched/signal.h>
+#include <linux/sched/debug.h>
 #include <linux/sched/hotplug.h>
 #include <linux/sched/isolation.h>
 #include <linux/sched/task.h>
@@ -27,6 +28,8 @@
 #include <linux/lockdep.h>
 #include <linux/tick.h>
 #include <linux/irq.h>
+#include <kunit/visibility.h>
+#include <linux/moduleparam.h>
 #include <linux/nmi.h>
 #include <linux/smpboot.h>
 #include <linux/relay.h>
@@ -58,6 +61,7 @@
  *		single entry callback for install/remove
  * @last:	For multi-instance rollback, remember how far we got
  * @cb_state:	The state for a single callback (install/uninstall)
+ * @active_state: Currently executing callback state, or CPUHP_INVALID
  * @result:	Result of the operation
  * @ap_sync_state:	State for AP synchronization
  * @done_up:	Signal completion to the issuer of the task for cpu-up
@@ -76,6 +80,7 @@ struct cpuhp_cpu_state {
 	struct hlist_node	*node;
 	struct hlist_node	*last;
 	enum cpuhp_state	cb_state;
+	enum cpuhp_state	active_state;
 	int			result;
 	atomic_t		ap_sync_state;
 	struct completion	done_up;
@@ -85,6 +90,9 @@ struct cpuhp_cpu_state {
 
 static DEFINE_PER_CPU(struct cpuhp_cpu_state, cpuhp_state) = {
 	.fail = CPUHP_INVALID,
+#ifdef CONFIG_SMP
+	.active_state = CPUHP_INVALID,
+#endif
 };
 
 #ifdef CONFIG_SMP
@@ -154,6 +162,19 @@ static bool cpuhp_step_empty(bool bringup, struct cpuhp_step *step)
 	return bringup ? !step->startup.single : !step->teardown.single;
 }
 
+#ifdef CONFIG_SMP
+static inline void cpuhp_set_active_state(struct cpuhp_cpu_state *st,
+					  enum cpuhp_state state)
+{
+	WRITE_ONCE(st->active_state, state);
+}
+#else
+static inline void cpuhp_set_active_state(struct cpuhp_cpu_state *st,
+					  enum cpuhp_state state)
+{
+}
+#endif
+
 /**
  * cpuhp_invoke_callback - Invoke the callbacks for a given state
  * @cpu:	The cpu for which the callback should be invoked
@@ -186,6 +207,8 @@ static int cpuhp_invoke_callback(unsigned int cpu, enum cpuhp_state state,
 		return 0;
 	}
 
+	cpuhp_set_active_state(st, state);
+
 	if (!step->multi_instance) {
 		WARN_ON_ONCE(lastp && *lastp);
 		cb = bringup ? step->startup.single : step->teardown.single;
@@ -193,7 +216,7 @@ static int cpuhp_invoke_callback(unsigned int cpu, enum cpuhp_state state,
 		trace_cpuhp_enter(cpu, st->target, state, cb);
 		ret = cb(cpu);
 		trace_cpuhp_exit(cpu, st->state, state, ret);
-		return ret;
+		goto out;
 	}
 	cbm = bringup ? step->startup.multi : step->teardown.multi;
 
@@ -203,7 +226,7 @@ static int cpuhp_invoke_callback(unsigned int cpu, enum cpuhp_state state,
 		trace_cpuhp_multi_enter(cpu, st->target, state, cbm, node);
 		ret = cbm(cpu, node);
 		trace_cpuhp_exit(cpu, st->state, state, ret);
-		return ret;
+		goto out;
 	}
 
 	/* State transition. Invoke on all instances */
@@ -220,18 +243,19 @@ static int cpuhp_invoke_callback(unsigned int cpu, enum cpuhp_state state,
 				goto err;
 
 			*lastp = node;
-			return ret;
+			goto out;
 		}
 		cnt++;
 	}
 	if (lastp)
 		*lastp = NULL;
-	return 0;
+	ret = 0;
+	goto out;
 err:
 	/* Rollback the instances if one failed */
 	cbm = !bringup ? step->startup.multi : step->teardown.multi;
 	if (!cbm)
-		return ret;
+		goto out;
 
 	hlist_for_each(node, &step->list) {
 		if (!cnt--)
@@ -245,6 +269,8 @@ static int cpuhp_invoke_callback(unsigned int cpu, enum cpuhp_state state,
 		 */
 		WARN_ON_ONCE(rollback_ret);
 	}
+out:
+	cpuhp_set_active_state(st, CPUHP_INVALID);
 	return ret;
 }
 
@@ -266,10 +292,70 @@ static bool cpuhp_is_ap_state(enum cpuhp_state state)
 	return state > CPUHP_BRINGUP_CPU && state != CPUHP_TEARDOWN_CPU;
 }
 
-static inline void wait_for_ap_thread(struct cpuhp_cpu_state *st, bool bringup)
+static unsigned int cpuhp_ap_timeout = 15;
+core_param(cpuhp_ap_timeout, cpuhp_ap_timeout, uint, 0644);
+
+VISIBLE_IF_KUNIT enum cpuhp_state
+cpuhp_ap_stall_state(bool single, enum cpuhp_state active_state,
+		     enum cpuhp_state cb_state, enum cpuhp_state cur_state)
+{
+	if (active_state != CPUHP_INVALID)
+		return active_state;
+	return single ? cb_state : cur_state;
+}
+EXPORT_SYMBOL_IF_KUNIT(cpuhp_ap_stall_state);
+
+VISIBLE_IF_KUNIT const char *cpuhp_ap_stall_step_name(enum cpuhp_state state)
+{
+	struct cpuhp_step *step;
+
+	if (state < CPUHP_OFFLINE || state > CPUHP_ONLINE)
+		return "unnamed";
+	step = cpuhp_get_step(state);
+	return (step && step->name) ? step->name : "unnamed";
+}
+EXPORT_SYMBOL_IF_KUNIT(cpuhp_ap_stall_step_name);
+
+static inline void wait_for_ap_thread(unsigned int cpu,
+				      struct cpuhp_cpu_state *st, bool bringup)
 {
 	struct completion *done = bringup ? &st->done_up : &st->done_down;
-	wait_for_completion(done);
+	unsigned int bt_count = 0;
+	u64 elapsed = 0;
+
+	for (;;) {
+		unsigned int timeout_sec = READ_ONCE(cpuhp_ap_timeout);
+		enum cpuhp_state state;
+
+		if (!timeout_sec) {
+			wait_for_completion(done);
+			return;
+		}
+
+		timeout_sec = min_t(unsigned int, timeout_sec,
+				    INT_MAX / HZ - 1);
+		if (wait_for_completion_timeout(done,
+						secs_to_jiffies(timeout_sec)))
+			return;
+
+		elapsed += timeout_sec;
+		state = cpuhp_ap_stall_state(READ_ONCE(st->single),
+					     READ_ONCE(st->active_state),
+					     READ_ONCE(st->cb_state),
+					     /* AP updates st->state with plain writes */
+					     data_race(READ_ONCE(st->state)));
+
+		pr_emerg("cpuhp: CPU%u stuck in state %d (%s) during %s for %llus\n",
+			 cpu, state, cpuhp_ap_stall_step_name(state),
+			 bringup ? "bringup" : "teardown", elapsed);
+		if (bt_count < 3) {
+			bt_count++;
+			if (st->thread)
+				sched_show_task(st->thread);
+			if (cpu_online(cpu))
+				trigger_single_cpu_backtrace(cpu);
+		}
+	}
 }
 
 static inline void complete_ap_thread(struct cpuhp_cpu_state *st, bool bringup)
@@ -763,7 +849,7 @@ cpuhp_reset_state(int cpu, struct cpuhp_cpu_state *st,
 }
 
 /* Regular hotplug invocation of the AP hotplug thread */
-static void __cpuhp_kick_ap(struct cpuhp_cpu_state *st)
+static void __cpuhp_kick_ap(unsigned int cpu, struct cpuhp_cpu_state *st)
 {
 	if (!st->single && st->state == st->target)
 		return;
@@ -776,7 +862,7 @@ static void __cpuhp_kick_ap(struct cpuhp_cpu_state *st)
 	smp_mb();
 	st->should_run = true;
 	wake_up_process(st->thread);
-	wait_for_ap_thread(st, st->bringup);
+	wait_for_ap_thread(cpu, st, st->bringup);
 }
 
 static int cpuhp_kick_ap(int cpu, struct cpuhp_cpu_state *st,
@@ -786,10 +872,10 @@ static int cpuhp_kick_ap(int cpu, struct cpuhp_cpu_state *st,
 	int ret;
 
 	prev_state = cpuhp_set_state(cpu, st, target);
-	__cpuhp_kick_ap(st);
+	__cpuhp_kick_ap(cpu, st);
 	if ((ret = st->result)) {
 		cpuhp_reset_state(cpu, st, prev_state);
-		__cpuhp_kick_ap(st);
+		__cpuhp_kick_ap(cpu, st);
 	}
 
 	return ret;
@@ -800,7 +886,7 @@ static int bringup_wait_for_ap_online(unsigned int cpu)
 	struct cpuhp_cpu_state *st = per_cpu_ptr(&cpuhp_state, cpu);
 
 	/* Wait for the CPU to reach CPUHP_AP_ONLINE_IDLE */
-	wait_for_ap_thread(st, true);
+	wait_for_ap_thread(cpu, st, true);
 	if (WARN_ON_ONCE((!cpu_online(cpu))))
 		return -ECANCELED;
 
@@ -1159,7 +1245,7 @@ cpuhp_invoke_ap_callback(int cpu, enum cpuhp_state state, bool bringup,
 	st->cb_state = state;
 	st->single = true;
 
-	__cpuhp_kick_ap(st);
+	__cpuhp_kick_ap(cpu, st);
 
 	/*
 	 * If we failed and did a partial, do a rollback.
@@ -1168,7 +1254,7 @@ cpuhp_invoke_ap_callback(int cpu, enum cpuhp_state state, bool bringup,
 		st->rollback = true;
 		st->bringup = !bringup;
 
-		__cpuhp_kick_ap(st);
+		__cpuhp_kick_ap(cpu, st);
 	}
 
 	/*
@@ -1330,7 +1416,7 @@ static int takedown_cpu(unsigned int cpu)
 	 *
 	 * Wait for the stop thread to go away.
 	 */
-	wait_for_ap_thread(st, false);
+	wait_for_ap_thread(cpu, st, false);
 	BUG_ON(st->state != CPUHP_AP_IDLE_DEAD);
 
 	/* Interrupts are moved away from the dying cpu, reenable alloc/free */
@@ -1457,7 +1543,7 @@ static int __ref _cpu_down(unsigned int cpu, int tasks_frozen,
 	if (ret && st->state < prev_state) {
 		if (st->state == CPUHP_TEARDOWN_CPU) {
 			cpuhp_reset_state(cpu, st, prev_state);
-			__cpuhp_kick_ap(st);
+			__cpuhp_kick_ap(cpu, st);
 		} else {
 			WARN(1, "DEAD callback error for CPU%d", cpu);
 		}
-- 
2.32.0

