Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798457185;
	b=u1Q42nbULGuBDFEqOfHt8n/lc4cgou7VO+E4Aymc0fHpsKCBTbe3g4S1lg9Yum0eJmRO
	 32pjju0pnJUIfmamhMZuEusTYFrYY3PLVYWuDApSNF9u/mJjiUvycdnQR/gFNWt6PX4Td
	 9G4/57KcQFqwBvHeuZYnXt1p8XKop8eZdqTXd+t9WtnlGX6Bxk8HcJZtDdE/6xmhKKyk0
	 j7lJD+y0eTUH9QV8A3c6r619QpI+RJdYzeLn1QFpIQlxJNdzblFB3JdKLKxqZv5sRdlFg
	 WHNw2CqtAM+EqxIoNJRMW8zn36gji/R8+oyAPg/sAIbAQa9wBnljB2WnoA/voZ1w2FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457185;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZamRFQn+TH4bOS0cGZ9qzxrw45VNMI67p3QVFyS0ARs=;
	b=bJLYxzF5ax0z7GQMEAfsyr/yGEoYqq8rcip4FEwKUIXNIY93My5SPcRonEqBRkOqFepn
	 /5OpfVkhSoHHwOnKvogpd6aZgsG0wsdHIduuKhNcJ1XJ3HP2iRAtpFV4uCrDAPYNNzOJC
	 MIH1TXoohqplTfAcx1YlcLroDAmT83r6dezxd1njHP4wJ04ErLeoSJIHc2gRgAE2jbuLX
	 DHyN5qe7CtlZCy/j1CVYi8M3GRT21a/iacfT5H6RsXqwND45ku2DuFBlYTWeJuLjwmtZt
	 RTErGeGLJ979RjufHH8MusTBlKZ2ZEL8nviS4DZ3RrIpLbd0674cqT9c8fNktRWD1Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2EFF606A69A
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 11:26:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2EFF606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so2140582a12.1
        for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 03:26:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798457184; x=1799061984;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZamRFQn+TH4bOS0cGZ9qzxrw45VNMI67p3QVFyS0ARs=;
        b=FoFi/ZDKq9NazIDpc2epw4bZo7PZWQ/C5opvNoRw3nSLv6ieWQHKzaGquvvsYW2pVD
         IcOyJbeZcjPYqzXrTl4WbMbM9h/hOxl0Gs5HdywJI2zg4BBlPdHlDx/RK1L5xhwxVG/s
         ycdlzu+HaEU7GQvqxvxVfIay8wLJvNVcEyj2JhhTcyU4NJp36QZhumQ1ukot7bf5KUIX
         r/giTYCGWWirkFiUDkiJ3VA7krMbUE8UF6FL3LI9OUAyuT2t1kvJ/CszmaVXDOSRoiQE
         69Lceiz3YdtZfXP1aStb20Urpqe2S79DziA2eisS4w7edujZAID/iQBsO80oFrcHrWuH
         xEDw==
X-Forwarded-Encrypted: i=1; AL+hErFE3eKT8RyVrHwH3+Fg9ne3iBCpNyWyRwx7kUF420oJuCpLmcO5xUcXp9exjJBcI+B8bRE+ksZ+MoRJ/NduXA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGiQpshnI6UO1a9/aL3WVmKuJkIgBUcmk0py99uPgswVvY36pWH
	rDuwflhv1dwdoX2XzVJEeTjSU0nEPPNfm6GIBx0J0JR/cI95gCRcGKAv
X-Gm-Gg: AZFdTZdXY065FGfI+W8GmOwJfivDu4C/hXBkMHbecQY8hl+mY6Hnc8IIPNfMQPDUrEn
	xMkR1Ok7pZGejkUF0IaqSPbnYoe4+l4RyyFmbUAnvnkER0Ds4PyuWpjPaw/dwh3FL2bKEEp/k4b
	e+utjXsoHQOkCWL0/rXRWt8x2mU0L8Rc3pfRcfbddNZAhe/gwpm1tHPP2snTYBLjcrKSAw1Yg2r
	iZbj97SAkKFmvh0U0KtqB8TyHiPW20JZfozJT1j/DvYy7LDDnvK0lfb55rLwHYaOaTjXR02f6Tg
	iJ16L4Jk6MlCd+4/TwkB2d72nVr4bVigZq82657b7N/rjIjqophRewshz6/8k3a0Q+xu9GDsW7m
	I7cG1nBwV6I3fdMRGszl9amhyD1KJcblr4jU0dJEGYpsNIenKT1mDmZOHE1Yw7YemIfjj4TWW7s
	UT7kUtUvYNOv3SR4iy7oBtu/67h3ymldWn8k4Luq1Xw9GP6l7HY2HPIpEA+uPQ7d9pS/x7W0Hae
	UmmXnOhub5CywqTA4RY8SSkmLX9mGw0zKxX9M5tmCASPi0miCVRVQVBZevil5Yq2UqRh/l4H5AW
	lERYkz9Ojve7MlRweFVZFUc2+ejaYPImJnDGyH1xbDjvB9EngUgGhrQd2mXj+bqrRfettcjj1Yp
	S
X-Received: by 2002:a17:90b:3144:b0:3bb:7591:4a9a with SMTP id 98e67ed59e1d1-3bbbb7bf3a4mr15320869a91.33.1798457183980;
        Mon, 28 Dec 2026 03:26:23 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc453f585dsm15611552a91.7.2026.12.28.03.25.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:26:23 -0800 (PST)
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
Subject: [PATCH v2 5/7] perf: arm_pmuv3: reserve cycle counter for kernel hardlockup watchdog
Date: Mon, 28 Dec 2026 19:23:07 +0800
Message-Id: <20261228112309.71726-6-xiehongyu1@kylinos.cn>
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

On arm64 platforms using CONFIG_HARDLOCKUP_DETECTOR_PERF with NMI-capable
PMU interrupts, pinned userspace or profiling CPU_CYCLES events can
occupy PMCCNTR_EL0 and exhaust hardware counters, causing hardlockup
watchdog scheduling or hotplug re-enablement to fail with -EAGAIN and
move into PERF_EVENT_STATE_ERROR.

Add a read-only (0444) module parameter reserve_cycle_for_watchdog
(enabled by default when CONFIG_HARDLOCKUP_DETECTOR_PERF=y) in
arm_pmuv3 and document arm_pmuv3.reserve_cycle_for_watchdog= in
kernel-parameters.txt. When enabled and arm_pmu_irq_is_nmi() is true
on PMUs with general-purpose counters available, non-watchdog
CPU_CYCLES events (distinguished via !is_default_overflow_handler()
while permitting both PERF_TYPE_HARDWARE and PERF_TYPE_RAW watchdog
events) decline PMCCNTR_EL0 in armv8pmu_can_use_pmccntr() and fall back
to general-purpose programmable counters (while rejecting 64-bit
direct user-access cycle events on pre-ARMv8.5 PMUs lacking
FEAT_PMUv3p5 long event counters rather than misplacing them onto a
single 32-bit PMEVCNTR<n>_EL0 counter), keeping PMCCNTR_EL0 available
for the kernel hardlockup watchdog.

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 .../admin-guide/kernel-parameters.txt         | 11 ++++
 drivers/perf/arm_pmuv3.c                      | 53 +++++++++++++++++--
 include/linux/perf/arm_pmuv3.h                |  5 ++
 3 files changed, 64 insertions(+), 5 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index a6869aca7697..73a2abd2fc04 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -595,6 +595,17 @@ Kernel parameters
 	arm64.nowfxt    [ARM64] Unconditionally disable Wait For Event with
 			Timeout and Wait For Interrupt with Timeout support
 
+	arm_pmuv3.reserve_cycle_for_watchdog=
+			[ARM64,PERF]
+			Format: <bool>
+			Reserve the dedicated 64-bit cycle counter
+			(PMCCNTR_EL0) for the kernel perf hardlockup
+			watchdog when CONFIG_HARDLOCKUP_DETECTOR_PERF is
+			enabled so non-watchdog CPU_CYCLES events allocate
+			general-purpose programmable counters instead
+			(default: Y if CONFIG_HARDLOCKUP_DETECTOR_PERF=y,
+			otherwise N).
+
 	ataflop=	[HW,M68k]
 
 	atkbd.extra=	[HW] Enable extra LEDs and keys on IBM RapidAccess,
diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
index 6dff978deca3..92b42d4368d1 100644
--- a/drivers/perf/arm_pmuv3.c
+++ b/drivers/perf/arm_pmuv3.c
@@ -18,6 +18,8 @@
 #include <linux/acpi.h>
 #include <linux/bitfield.h>
 #include <linux/clocksource.h>
+#include <kunit/visibility.h>
+#include <linux/moduleparam.h>
 #include <linux/of.h>
 #include <linux/perf/arm_pmu.h>
 #include <linux/perf/arm_pmuv3.h>
@@ -31,6 +33,12 @@
 /* ARMv8 Cortex-A53 specific event types. */
 #define ARMV8_A53_PERFCTR_PREF_LINEFILL				0xC2
 
+static bool reserve_cycle_for_watchdog =
+	IS_ENABLED(CONFIG_HARDLOCKUP_DETECTOR_PERF);
+module_param(reserve_cycle_for_watchdog, bool, 0444);
+MODULE_PARM_DESC(reserve_cycle_for_watchdog,
+		 "Reserve PMCCNTR_EL0 for kernel hardlockup watchdog cycle event");
+
 /* ARMv8 Cavium ThunderX specific event types. */
 #define ARMV8_THUNDER_PERFCTR_L1D_CACHE_MISS_ST			0xE9
 #define ARMV8_THUNDER_PERFCTR_L1D_CACHE_PREF_ACCESS		0xEA
@@ -983,6 +991,36 @@ static int armv8pmu_get_chain_idx(struct pmu_hw_events *cpuc,
 	return -EAGAIN;
 }
 
+VISIBLE_IF_KUNIT bool
+armv8pmu_is_watchdog_cycle_event(struct perf_event *event)
+{
+	if ((event->attach_state & PERF_ATTACH_TASK) || !event->attr.pinned ||
+	    !event->overflow_handler || is_default_overflow_handler(event))
+		return false;
+
+	if (event->attr.type == PERF_TYPE_HARDWARE &&
+	    event->attr.config == PERF_COUNT_HW_CPU_CYCLES)
+		return true;
+
+	if (event->attr.type == PERF_TYPE_RAW &&
+	    event->attr.config == ARMV8_PMUV3_PERFCTR_CPU_CYCLES)
+		return true;
+
+	return false;
+}
+EXPORT_SYMBOL_IF_KUNIT(armv8pmu_is_watchdog_cycle_event);
+
+static bool armv8pmu_cycle_reserved_for_watchdog(struct arm_pmu *armpmu,
+						 struct perf_event *event)
+{
+	return IS_ENABLED(CONFIG_HARDLOCKUP_DETECTOR_PERF) &&
+	       reserve_cycle_for_watchdog &&
+	       arm_pmu_irq_is_nmi() &&
+	       (find_first_bit(armpmu->cntr_mask, ARMV8_PMU_CYCLE_IDX) <
+		ARMV8_PMU_CYCLE_IDX) &&
+	       !armv8pmu_is_watchdog_cycle_event(event);
+}
+
 static bool armv8pmu_can_use_pmccntr(struct pmu_hw_events *cpuc,
 				     struct perf_event *event)
 {
@@ -993,6 +1031,9 @@ static bool armv8pmu_can_use_pmccntr(struct pmu_hw_events *cpuc,
 	if (evtype != ARMV8_PMUV3_PERFCTR_CPU_CYCLES)
 		return false;
 
+	if (armv8pmu_cycle_reserved_for_watchdog(cpu_pmu, event))
+		return false;
+
 	/*
 	 * A CPU_CYCLES event with threshold counting cannot use PMCCNTR_EL0
 	 * since it lacks threshold support.
@@ -1024,12 +1065,13 @@ static int armv8pmu_get_event_idx(struct pmu_hw_events *cpuc,
 	if (armv8pmu_can_use_pmccntr(cpuc, event)) {
 		if (!test_and_set_bit(ARMV8_PMU_CYCLE_IDX, cpuc->used_mask))
 			return ARMV8_PMU_CYCLE_IDX;
-		else if (armv8pmu_event_is_64bit(event) &&
-			   armv8pmu_event_want_user_access(event) &&
-			   !armv8pmu_has_long_event(cpu_pmu))
-				return -EAGAIN;
 	}
 
+	if (armv8pmu_event_is_64bit(event) &&
+	    armv8pmu_event_want_user_access(event) &&
+	    !armv8pmu_has_long_event(cpu_pmu))
+		return -EAGAIN;
+
 	/*
 	 * Always prefer to place a instruction counter into the instruction counter,
 	 * but don't expose the instruction counter to userspace access as userspace
@@ -1250,7 +1292,8 @@ static int __armv8_pmuv3_map_event(struct perf_event *event,
 			return -EINVAL;
 		if (armv8pmu_event_is_64bit(event) &&
 		    (hw_event_id != ARMV8_PMUV3_PERFCTR_CPU_CYCLES ||
-		     armpmu->avoid_pmccntr) &&
+		     armpmu->avoid_pmccntr ||
+		     armv8pmu_cycle_reserved_for_watchdog(armpmu, event)) &&
 		    !armv8pmu_has_long_event(armpmu))
 			return -EOPNOTSUPP;
 
diff --git a/include/linux/perf/arm_pmuv3.h b/include/linux/perf/arm_pmuv3.h
index d698efba28a2..500d256474cd 100644
--- a/include/linux/perf/arm_pmuv3.h
+++ b/include/linux/perf/arm_pmuv3.h
@@ -315,4 +315,9 @@
 
 #include <asm/arm_pmuv3.h>
 
+#if IS_ENABLED(CONFIG_KUNIT)
+struct perf_event;
+bool armv8pmu_is_watchdog_cycle_event(struct perf_event *event);
+#endif
+
 #endif
-- 
2.32.0

