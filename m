Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798437426;
	b=KSu+5G/XQEV09JVrA8kxRq5QSsRjeriPfTTbd4eTU+b++sGkEj/LikVg8O4A2riBSbsH
	 Ku5kll6hXVIHH/Vi0wgQs3Av6aUF8C9bdCKWsjj/NDsoO1lmXBMZXc1k1J+0D7jUuAd+d
	 duBNnmAxoShF700KA5toZDtiSmh2efXe0NxL9wJN47YT5p/ubL8fSLD9MsZvPzGW2vn+2
	 5XmKKgGwF6GiZl670jdAiHL4Hv8bWyliAKQtA4ut8xFQTWZ8y0TajGUyNSWZ4qpY8FTMZ
	 QbffpWjrbeyN88BZ1oIN4nhyfHvYVP14i95EXigIsG47ozHzMpYwSJ9lRC9L5Hb6SdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798437426;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5lxaXJ5/h0UIj9PIXA0IpHs4sZqpoqIe4glpTWRjFc4=;
	b=4TiFuMN6zLJ9vowPLbL1bBIA4ckEDoG0EPX8QPZJLze2fB5CiJ5qLJdL3mPbekp5sNGo
	 MYLvVXJ6/p/ABMIgDqpS/49gMBWXGqFSrABpQpUNBmiGuGlKTnXJ3CtoOs7g8s0OXFtnz
	 rVDrT4n6Ml08ygSpeK7j4yttwffJLiI8Ko4bXuC8AeFXGheuNPqRPNDRMOgCX3xPisHlb
	 h+U3kqO3CHHagP/JKrzNPm0XyzZWTVE6dA1GVT4GDJinsdH70WtXVzUd5a0kc3FQaVf9G
	 +sG73wlpBptix/0SofV4HS0IPD6u7lPzz9je5xY/dEYJOjUOnS8apRyYJLLTuG+hbAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2346D606A689
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 05:57:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2346D606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3bb73409ab1so3314306a91.3
        for <virtualization@lists.linux.dev>; Sun, 27 Dec 2026 21:57:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798437425; x=1799042225;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5lxaXJ5/h0UIj9PIXA0IpHs4sZqpoqIe4glpTWRjFc4=;
        b=KzM+WSWsh4swwkI7I4UtFjAr0MjTf5xS/HCef3DvdmZKULU4Wz2JnRBIEjtQda02Su
         y33PGPf9S7xCdcOBhh3XOVhF6HOrxL9CSaDOZI0BqSSclJuff5jq6tOykWd/8VZNl27m
         65ka1uXMIu4WTXF0OTwjAqYuysowS6hmR0ID+nidzBDxvTdkuTL858q9aMzZBQc6o0me
         4TourNc4bE/n4TGmzJP2oawqgpUuJC6AT3WGOYFdRcYQrDW/TLVvB7XAXMq32XIAtSqz
         wF3UWd91lnYIQ04UoBoQv5wwu0t/pom52yYTBVU40Te0aKAvVJEenox9dUmrcKXL1CzA
         LSqg==
X-Forwarded-Encrypted: i=1; AL+hErHwo4lI1exLjOW0w0NJB6PT8WyOq+I9yGekbKErl1kmmk3lAtybg91Stwhj9WbvtBpgg1HIroZjHXnnzqU8ZQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFL0a3ByD+n+NrJby+dyD3B+yj8Owrc6YheiRmWBR+zEyDXg9mi
	3xvl7UpwhgsPXeGn2eMIahReVpwK8zv3LE9qG26cnoGJTUOkytaJeMrj
X-Gm-Gg: AZFdTZfG/RgWraKWzS9RravXv9QTRcXhV2af8ZyU4DuOLN76QLUEJVHfik/Xv+mOOYm
	YmyvR2tecW3F/UNAYF88drfv/Mom9k97bMSeFhimCy57Zc0vvOwNWMAuvTzuER5uNFiMlzPa1jS
	Mw4c3Y6kndOG2EHcP/UYda59ip05QwEUK1fXU5bX2653TW1wo5WbzexombPyjbu7Zitk41PFfsq
	MTkEV+NIeCMWoQWls/pK0MiqYFd6ul9/CRG6Qsqzuc1jtgWiWWcCkNIcfQIhnEBy3iXbP5+dB40
	6kVjcdh5isfzmgJZrXrEotBBd24D1MtaeIiDQH3frnEp4AF2GtLfn/Zwz9zkbmf1PRlEKA3G2WJ
	MxAF+JT4tDNIcgCmS7BNV3N/p69gMkWJ1No/YVOAZHPO7LfRsfna/0qqp4kKgowTc9Yp+5ohvBv
	8ja6+mdqRbLrgvFomRibZ1H4CIgb+mIVO3PD8QqPaBdgjmewlhmTgvQOQjl0Ma7tQl/cnm0uzHK
	nkZfEXdPfZtn7Lr0kI+bz+b0q8837MvhG7I3CwI04CSsDecxrjbrHeBRKeTSfy+aLUUBsTb5DQd
	hHNyAI4wVwn9e1fAcjssxl+U/ML13kQISANldEcIPiLi3cbWAK0H9iMe+nGXs+dg36O7YefnoTd
	S
X-Received: by 2002:a17:90b:442c:b0:3b0:968f:fdef with SMTP id 98e67ed59e1d1-3bbbb7dc4e1mr17103285a91.49.1798437424940;
        Sun, 27 Dec 2026 21:57:04 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc0099250bsm22276555a91.2.2026.12.27.21.56.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:57:04 -0800 (PST)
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
Subject: [PATCH 1/7] watchdog: add touch budget limit to detect touch_nmi_watchdog() livelocks
Date: Mon, 28 Dec 2026 13:56:40 +0800
Message-Id: <20261228055646.13626-2-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
References: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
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

Currently, if kernel code loops with interrupts disabled while
repeatedly calling touch_nmi_watchdog(), watchdog_hardlockup_check()
unconditionally resets hrtimer_interrupts_saved and returns without
ever reporting a hardlockup. This creates a livelock blind spot
(Scenario S8) where the detector appears active yet remains blind to
stuck slow-path loops.

Introduce a per-CPU consecutive touch exemption counter
(watchdog_hardlockup_touch_consec) bounded by a new sysctl
/proc/sys/kernel/watchdog_touch_budget and boot parameter
watchdog_touch_budget= (default: 3, range 0..100). The counter resets
whenever real hrtimer_interrupts progress is observed. Setting the
budget to 0 preserves legacy unlimited exemptions, and active KGDB
debugger sessions remain automatically exempted. Once consecutive
exemptions without hrtimer progress exceed the budget, log exhaustion
and proceed directly to standard hardlockup reporting and stack dump.

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 .../admin-guide/kernel-parameters.txt         |   7 ++
 Documentation/admin-guide/sysctl/kernel.rst   |  15 +++
 include/linux/nmi.h                           |   4 +
 kernel/watchdog.c                             | 117 +++++++++++++++++-
 4 files changed, 140 insertions(+), 3 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 674db46c694d..de5236193de1 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -8615,6 +8615,13 @@ Kernel parameters
 			disables both lockup detectors. Default is 10
 			seconds.
 
+	watchdog_touch_budget=
+			[KNL]
+			Maximum number of consecutive hard lockup check
+			intervals exempted by touch_nmi_watchdog() without
+			any hrtimer interrupt progress (0..100, default 3).
+			Setting 0 restores legacy unlimited exemptions.
+
 	workqueue.unbound_cpus=
 			[KNL,SMP] Specify to constrain one or some CPUs
 			to use in unbound workqueues.
diff --git a/Documentation/admin-guide/sysctl/kernel.rst b/Documentation/admin-guide/sysctl/kernel.rst
index 608055d7ccc4..dfa9b06c03de 100644
--- a/Documentation/admin-guide/sysctl/kernel.rst
+++ b/Documentation/admin-guide/sysctl/kernel.rst
@@ -1741,3 +1741,18 @@ is 10 seconds.
 
 The softlockup threshold is (``2 * watchdog_thresh``). Setting this
 tunable to zero will disable lockup detection altogether.
+
+
+watchdog_touch_budget
+=====================
+
+Maximum number of consecutive hardlockup watchdog check intervals that
+``touch_nmi_watchdog()`` may suppress without observing any hrtimer
+interrupt progress on the target CPU. This prevents buggy IRQ-disabled
+loops that repeatedly call ``touch_nmi_watchdog()`` from blinding the
+hardlockup detector indefinitely.
+
+The counter resets automatically whenever hrtimer interrupts advance.
+Valid values are 0 through 100 (default: 3). Setting this tunable to 0
+restores legacy unlimited exemptions. KGDB debugger sessions are
+exempted automatically.
diff --git a/include/linux/nmi.h b/include/linux/nmi.h
index af69712df5f4..805449f1fa79 100644
--- a/include/linux/nmi.h
+++ b/include/linux/nmi.h
@@ -99,6 +99,10 @@ static inline void arch_touch_nmi_watchdog(void) { }
 #if defined(CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER)
 void watchdog_hardlockup_touch_cpu(unsigned int cpu);
 void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs);
+#if IS_ENABLED(CONFIG_KUNIT)
+bool watchdog_touch_budget_allow(bool hrint_advanced, unsigned int *consec,
+				 unsigned int budget, bool in_debugger);
+#endif
 #endif
 
 #if defined(CONFIG_HARDLOCKUP_DETECTOR_PERF)
diff --git a/kernel/watchdog.c b/kernel/watchdog.c
index b75564260562..e665d567f775 100644
--- a/kernel/watchdog.c
+++ b/kernel/watchdog.c
@@ -17,7 +17,9 @@
 #include <linux/irq.h>
 #include <linux/irqdesc.h>
 #include <linux/kernel_stat.h>
+#include <linux/kgdb.h>
 #include <linux/kvm_para.h>
+#include <kunit/visibility.h>
 #include <linux/math64.h>
 #include <linux/mm.h>
 #include <linux/module.h>
@@ -142,11 +144,39 @@ __setup("nmi_watchdog=", hardlockup_panic_setup);
 
 #if defined(CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER)
 
+/*
+ * Maximum number of consecutive hardlockup watchdog checks exempted by
+ * touch_nmi_watchdog() without any intervening hrtimer progress.
+ * Setting to 0 restores legacy unlimited touch exemptions.
+ */
+static unsigned int __read_mostly sysctl_watchdog_touch_budget = 3;
+
+static int __init watchdog_touch_budget_setup(char *str)
+{
+	unsigned int val;
+
+	if (!kstrtouint(str, 0, &val) && val <= 100)
+		sysctl_watchdog_touch_budget = val;
+	return 1;
+}
+__setup("watchdog_touch_budget=", watchdog_touch_budget_setup);
+
+static inline bool watchdog_kgdb_active(void)
+{
+#ifdef CONFIG_KGDB
+	return atomic_read(&kgdb_active) != -1;
+#else
+	return false;
+#endif
+}
+
 static DEFINE_PER_CPU(atomic_t, hrtimer_interrupts);
 static DEFINE_PER_CPU(int, hrtimer_interrupts_saved);
 static DEFINE_PER_CPU(int, hrtimer_interrupts_missed);
 static DEFINE_PER_CPU(bool, watchdog_hardlockup_warned);
 static DEFINE_PER_CPU(bool, watchdog_hardlockup_touched);
+static DEFINE_PER_CPU(bool, watchdog_hardlockup_buddy_grace);
+static DEFINE_PER_CPU(unsigned int, watchdog_hardlockup_touch_consec);
 static unsigned long hard_lockup_nmi_warn;
 
 notrace void arch_touch_nmi_watchdog(void)
@@ -164,7 +194,20 @@ EXPORT_SYMBOL(arch_touch_nmi_watchdog);
 
 void watchdog_hardlockup_touch_cpu(unsigned int cpu)
 {
-	per_cpu(watchdog_hardlockup_touched, cpu) = true;
+	/*
+	 * Internal buddy-ring hotplug handoff grace touch: grant a baseline
+	 * reset on the next buddy check without consuming the target CPU's
+	 * touch_nmi_watchdog() livelock budget.
+	 */
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_touch_consec, cpu), 0);
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_buddy_grace, cpu), true);
+}
+
+static void watchdog_hardlockup_reset_touch_state(unsigned int cpu)
+{
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_touched, cpu), false);
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_buddy_grace, cpu), false);
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_touch_consec, cpu), 0);
 }
 
 static void watchdog_hardlockup_update_reset(unsigned int cpu)
@@ -185,6 +228,7 @@ static bool is_hardlockup(unsigned int cpu)
 	int hrint = atomic_read(&per_cpu(hrtimer_interrupts, cpu));
 
 	if (per_cpu(hrtimer_interrupts_saved, cpu) != hrint) {
+		per_cpu(watchdog_hardlockup_touch_consec, cpu) = 0;
 		watchdog_hardlockup_update_reset(cpu);
 		return false;
 	}
@@ -196,6 +240,50 @@ static bool is_hardlockup(unsigned int cpu)
 	return true;
 }
 
+VISIBLE_IF_KUNIT bool watchdog_touch_budget_allow(bool hrint_advanced,
+						  unsigned int *consec,
+						  unsigned int budget,
+						  bool in_debugger)
+{
+	if (hrint_advanced) {
+		*consec = 0;
+		return true;
+	}
+
+	if (!budget || in_debugger)
+		return true;
+
+	if (++(*consec) <= budget)
+		return true;
+
+	return false;
+}
+EXPORT_SYMBOL_IF_KUNIT(watchdog_touch_budget_allow);
+
+static bool watchdog_hardlockup_consume_touch(unsigned int cpu)
+{
+	int hrint = atomic_read(&per_cpu(hrtimer_interrupts, cpu));
+	unsigned int budget = READ_ONCE(sysctl_watchdog_touch_budget);
+	unsigned int *consec = per_cpu_ptr(&watchdog_hardlockup_touch_consec, cpu);
+	bool advanced = (per_cpu(hrtimer_interrupts_saved, cpu) != hrint);
+
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_touched, cpu), false);
+
+	if (watchdog_touch_budget_allow(advanced, consec, budget,
+					watchdog_kgdb_active())) {
+		watchdog_hardlockup_update_reset(cpu);
+		return true;
+	}
+
+	if (!per_cpu(watchdog_hardlockup_warned, cpu))
+		pr_emerg("CPU%u: Watchdog touch budget (%u) exhausted on cpu %u\n",
+			 smp_processor_id(), budget, cpu);
+
+	/* Force immediate lockup reporting on the following is_hardlockup() check. */
+	per_cpu(hrtimer_interrupts_missed, cpu) = watchdog_hardlockup_miss_thresh - 1;
+	return false;
+}
+
 static void watchdog_hardlockup_kick(void)
 {
 	int new_interrupts;
@@ -210,12 +298,19 @@ void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs)
 	unsigned int this_cpu;
 	unsigned long flags;
 
-	if (per_cpu(watchdog_hardlockup_touched, cpu)) {
+	if (READ_ONCE(per_cpu(watchdog_hardlockup_buddy_grace, cpu))) {
+		WRITE_ONCE(per_cpu(watchdog_hardlockup_buddy_grace, cpu), false);
+		WRITE_ONCE(per_cpu(watchdog_hardlockup_touched, cpu), false);
+		WRITE_ONCE(per_cpu(watchdog_hardlockup_touch_consec, cpu), 0);
 		watchdog_hardlockup_update_reset(cpu);
-		per_cpu(watchdog_hardlockup_touched, cpu) = false;
 		return;
 	}
 
+	if (READ_ONCE(per_cpu(watchdog_hardlockup_touched, cpu))) {
+		if (watchdog_hardlockup_consume_touch(cpu))
+			return;
+	}
+
 	hardlockup_all_cpu_backtrace = (hardlockup_si_mask & SYS_INFO_ALL_BT) ?
 					1 : sysctl_hardlockup_all_cpu_backtrace;
 	/*
@@ -299,6 +394,7 @@ void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs)
 #else /* CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER */
 
 static inline void watchdog_hardlockup_kick(void) { }
+static inline void watchdog_hardlockup_reset_touch_state(unsigned int cpu) { }
 
 #endif /* !CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER */
 
@@ -938,6 +1034,7 @@ static void watchdog_enable(unsigned int cpu)
 
 	/* Initialize timestamp */
 	update_touch_ts();
+	watchdog_hardlockup_reset_touch_state(cpu);
 	/* Enable the hardlockup detector */
 	if (watchdog_enabled & WATCHDOG_HARDLOCKUP_ENABLED)
 		watchdog_hardlockup_enable(cpu);
@@ -1216,6 +1313,9 @@ static int proc_watchdog_cpumask(const struct ctl_table *table, int write,
 }
 
 static const int sixty = 60;
+#if defined(CONFIG_HARDLOCKUP_DETECTOR) && defined(CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER)
+static const int one_hundred = 100;
+#endif
 
 static const struct ctl_table watchdog_sysctls[] = {
 	{
@@ -1282,6 +1382,17 @@ static const struct ctl_table watchdog_sysctls[] = {
 #endif /* CONFIG_SMP */
 #endif
 #ifdef CONFIG_HARDLOCKUP_DETECTOR
+#ifdef CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER
+	{
+		.procname	= "watchdog_touch_budget",
+		.data		= &sysctl_watchdog_touch_budget,
+		.maxlen		= sizeof(unsigned int),
+		.mode		= 0644,
+		.proc_handler	= proc_douintvec_minmax,
+		.extra1		= SYSCTL_ZERO,
+		.extra2		= (void *)&one_hundred,
+	},
+#endif
 	{
 		.procname	= "hardlockup_panic",
 		.data		= &hardlockup_panic,
-- 
2.32.0

