Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798437463;
	b=M8TIemqsf2ZeDhLaGjYi7QB8jZ/ag7k9peTDQxlJZkQS4+MNeeRt4eqpHPQU3VA+VYGR
	 Qpl1XbGDMuk2Y43L4SqmP+cyYhyd7OHgKuSHFRlf9RI3oeI8IdOOzTIhKDRdkcgaD3pa8
	 s1MO57EoviyObyuh7qXgVpRexJq5vh7yIXhAI32LMbGHgJfAM/3XUOLQWf4xEXCW86Sh0
	 LVYONAhTPEFqZrd/9SOj/Stl5DiI9PF8Wdg8fScKBYxUAwIUwwDQUAGgQj36cjzpYWw4y
	 kGN/TsKPWpxfz95U0tyvk/3Dbj4TBkJVZ4cUBZvZBfQwUmCjdIqs1GNS7CqLuD4UWww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798437463;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wAw7EHQTxY2mrG0RNZuTpfgk5jlaIfQ4+bT+enKZW5o=;
	b=uD0sPyWBdkommkNSb77LXXWAbcJ//SQGnVjQ03xsX/BKb38bT8afEYJDjPyLrcXHaCNf
	 fTecGVwSlaGI20+fekNUVx6FxnuY8ksF7IYKT9Kj/uIbVeQIGJk3R9+acor7+zay98Eiv
	 rCCBRpaT6yxvL/OSkOBTIONjyts7thF2NZTZd8Tz8aw8qJWlEmop5EnqAdfCBQApM5Wbg
	 EGXrWSB+ZvJf48Jvz+TFaK97rHEStXLDfS9SQeVgr8AWGyl30M9ualBWt/RBI0HHDre4a
	 5IKW5WlEQKKFJXhRCayIrUPTKrHeusB01hsi9wLy717eEcgr4Hz6a6GdQEhY5ps45Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E99B606A684
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 05:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E99B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3bbfd658606so2643276a91.0
        for <virtualization@lists.linux.dev>; Sun, 27 Dec 2026 21:57:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798437462; x=1799042262;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wAw7EHQTxY2mrG0RNZuTpfgk5jlaIfQ4+bT+enKZW5o=;
        b=QSI0LQPKw8BxeIhhhC6H0X30nweAh6S8whHjQZoqopCpHVDhI1lLZI9RlGuDCPpkOF
         /QxPbIIe6HruFVLUDAsfMlq0lOYl9UXyRi69aTN1MZ4B8wOqN/HN7aZZ75W6xWTYteQL
         sm1T8bSSoDs2x6QRknyUCq1Sn6MH6hIHxdCy5XdB1GV8ILTIdMR6YrKVz6KBE82SUm+S
         IO3fvnGbwa/WKB+QfAfs6JNDhpXlFudGUs2VqZquA4GnhB1R03ZAKgh4s09VqiduUEcN
         dvpwKVZRluJkWaswF9rZWgXbh9BjcVc39PGfiV3h47Blr8NrUyjlNywUzRSwztKib9hX
         y/5w==
X-Forwarded-Encrypted: i=1; AL+hErHZGXLPjhoQ220Ss83pGEI9nrY+j0/FaA/07+r/gEzFYGfQdCuQ4zsjMEqlR1CFP+CAXSWudmvTJKuGtdurZA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEq/nX+8HL7PE2rrvQHlocFMBYXoIcnnIi2Jg2FmN95SuJSAfbB
	sgHWxCJH2vjjK3ZQ5eNkJRJPUKxh+MhvdTl/VSvqPisk79dOXYiBB8WS
X-Gm-Gg: AZFdTZdC+l+OeITgueKcg6EZ95bFc5nhWoP8BRCpoE5MQu31sqwQ20o/tNX8rvKuw/v
	jD8tEIpMUwL/9EluW70Bm9BLfBQWjjjkEmnZtDD5UMhA4u1mpm1fLubDfCrg851aofKyDezjcs5
	vfLUDFgPgK/P/fZOQUXxBGAyxs9ExZzfQt58PR08FL7PrAioDy7cTrHHP7XEu+RIlALSD/Iqhyz
	YlTH74fKaxxDcI616hTvkYYybscfZX2lmCOXzrA7t5A2I77uAgjVJGQJ5VUGv2VGjjWxB0iQCty
	cpCz0+wOyQ4+oZ45qZc/lmQIQnnvVzxZQ0rtMToMDgKTuhoazO/EyvUf2ArIXcGkyaOxQd9iqTp
	PwKgGqAsLC+Pj4In5sLJpKknuehx53V2YBNCGneMm/Ct+UdQX0wyZDpI30PE+j3j2wpRQV/EBus
	5PryA3nEoA9rRTK7UHd4SgOOw3e8FuN70muh/HCJzWX/wL21CgWiwdlimcZWqKTiXu8EblfAvvz
	OCSOFZuQ2M+5taK62xU8yOu1I8GdzS1jlN0SHU1+doRAytfVLBaI3goVmk6qqoZCYPf8YjvQE1E
	NbTlGq5eIi4st+7B2tWJpqNa5o6jw/sKyh1s2fOfy3hLmgxVV0p72Brg4wqvtt5ClVDvySpQI2g
	G
X-Received: by 2002:a17:90b:570e:b0:3bb:9909:b837 with SMTP id 98e67ed59e1d1-3bbbb7c6c97mr14544359a91.40.1798437461273;
        Sun, 27 Dec 2026 21:57:41 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc0099250bsm22276555a91.2.2026.12.27.21.57.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:57:40 -0800 (PST)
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
Subject: [PATCH 5/7] perf: arm_pmuv3: reserve cycle counter for kernel hardlockup watchdog
Date: Mon, 28 Dec 2026 13:56:44 +0800
Message-Id: <20261228055646.13626-6-xiehongyu1@kylinos.cn>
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

On arm64 platforms using CONFIG_HARDLOCKUP_DETECTOR_PERF, pinned
userspace or profiling CPU_CYCLES events can occupy PMCCNTR_EL0 and
exhaust hardware counters, causing hardlockup watchdog registration or
hotplug re-enablement to fail with -ENOSPC (Scenario S5).

Add a module parameter reserve_cycle_for_watchdog (enabled by default
when CONFIG_HARDLOCKUP_DETECTOR_PERF=y) in arm_pmuv3 and document
arm_pmuv3.reserve_cycle_for_watchdog= in kernel-parameters.txt. When
enabled, non-watchdog CPU_CYCLES events decline PMCCNTR_EL0 in
armv8pmu_can_use_pmccntr() and fall back to general-purpose programmable
counters (while rejecting 64-bit direct user-access cycle events on
pre-ARMv8.5 PMUs lacking FEAT_PMUv3p5 long event counters rather than
misplacing them onto a single 32-bit PMEVCNTR<n>_EL0 counter), keeping
PMCCNTR_EL0 available for the kernel hardlockup watchdog.

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 .../admin-guide/kernel-parameters.txt         | 11 +++++
 drivers/perf/arm_pmuv3.c                      | 41 ++++++++++++++++---
 include/linux/perf/arm_pmuv3.h                |  5 +++
 3 files changed, 52 insertions(+), 5 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index a32aaaf75b5a..9316c5d04930 100644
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
index 6dff978deca3..75f0d4fc700c 100644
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
+module_param(reserve_cycle_for_watchdog, bool, 0644);
+MODULE_PARM_DESC(reserve_cycle_for_watchdog,
+		 "Reserve PMCCNTR_EL0 for kernel hardlockup watchdog cycle event");
+
 /* ARMv8 Cavium ThunderX specific event types. */
 #define ARMV8_THUNDER_PERFCTR_L1D_CACHE_MISS_ST			0xE9
 #define ARMV8_THUNDER_PERFCTR_L1D_CACHE_PREF_ACCESS		0xEA
@@ -983,6 +991,24 @@ static int armv8pmu_get_chain_idx(struct pmu_hw_events *cpuc,
 	return -EAGAIN;
 }
 
+VISIBLE_IF_KUNIT bool
+armv8pmu_is_watchdog_cycle_event(const struct perf_event *event)
+{
+	return !(event->attach_state & PERF_ATTACH_TASK) &&
+	       event->attr.pinned &&
+	       event->overflow_handler &&
+	       event->attr.type == PERF_TYPE_HARDWARE &&
+	       event->attr.config == PERF_COUNT_HW_CPU_CYCLES;
+}
+EXPORT_SYMBOL_IF_KUNIT(armv8pmu_is_watchdog_cycle_event);
+
+static bool armv8pmu_cycle_reserved_for_watchdog(const struct perf_event *event)
+{
+	return IS_ENABLED(CONFIG_HARDLOCKUP_DETECTOR_PERF) &&
+	       READ_ONCE(reserve_cycle_for_watchdog) &&
+	       !armv8pmu_is_watchdog_cycle_event(event);
+}
+
 static bool armv8pmu_can_use_pmccntr(struct pmu_hw_events *cpuc,
 				     struct perf_event *event)
 {
@@ -993,6 +1019,9 @@ static bool armv8pmu_can_use_pmccntr(struct pmu_hw_events *cpuc,
 	if (evtype != ARMV8_PMUV3_PERFCTR_CPU_CYCLES)
 		return false;
 
+	if (armv8pmu_cycle_reserved_for_watchdog(event))
+		return false;
+
 	/*
 	 * A CPU_CYCLES event with threshold counting cannot use PMCCNTR_EL0
 	 * since it lacks threshold support.
@@ -1024,12 +1053,13 @@ static int armv8pmu_get_event_idx(struct pmu_hw_events *cpuc,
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
@@ -1250,7 +1280,8 @@ static int __armv8_pmuv3_map_event(struct perf_event *event,
 			return -EINVAL;
 		if (armv8pmu_event_is_64bit(event) &&
 		    (hw_event_id != ARMV8_PMUV3_PERFCTR_CPU_CYCLES ||
-		     armpmu->avoid_pmccntr) &&
+		     armpmu->avoid_pmccntr ||
+		     armv8pmu_cycle_reserved_for_watchdog(event)) &&
 		    !armv8pmu_has_long_event(armpmu))
 			return -EOPNOTSUPP;
 
diff --git a/include/linux/perf/arm_pmuv3.h b/include/linux/perf/arm_pmuv3.h
index d698efba28a2..ad0177be0549 100644
--- a/include/linux/perf/arm_pmuv3.h
+++ b/include/linux/perf/arm_pmuv3.h
@@ -315,4 +315,9 @@
 
 #include <asm/arm_pmuv3.h>
 
+#if IS_ENABLED(CONFIG_KUNIT)
+struct perf_event;
+bool armv8pmu_is_watchdog_cycle_event(const struct perf_event *event);
+#endif
+
 #endif
-- 
2.32.0

