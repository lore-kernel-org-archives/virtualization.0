Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798437417;
	b=p0KrqwFBqHLNyizwl920bXK19YBAci5IE16OEPZfbwbXVtYe+J1LXNJDTBdmbLj5yrkz
	 n77xqtkmGOUNQEvKy5ckFqec/hatAyRSKMAUwsv76xI+cZRwLLABh7psDx1zN6BgJ+JO3
	 CVLQeZ0WKI/ebBTY8pzl/QmUYpx0Z/G+KLbNKXpy2ax8x6H6h1buQ6MVzzo4EmUfOpjUa
	 OgQFreY66ouf+1pzd+vzmtkmu4WS3r6VtuUvhx1ndaj4/fZ2VkAnfAwYabNYMlMmg6FSx
	 d0e8W1g6RR5pmpC+ZR02EUwLpvxzcrEfC3QP3EgMUmuj5Oj/rsH1pgNX26nvNVCD4xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798437417;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2WCjlRwKBktbkuUpf4W4o/c5c2H0brmaiL76kQOcbl4=;
	b=CnSYygkjDThEYKjgAUhM5hQy+o1PoCmWIZEkbIMtjRlgMwTlQ7oqctsfFIJWYMM35JAd
	 sDCoJHbD50WsFc5aq/TCXKl1QWrCOGIYtRWPYi0CMFIc/HrBVdAN9HG8WWmG5Kw3yNRhP
	 JYex8aHPmaWqujx/XxueeGRMzO459eom6a5LuUDG/TDbuPZktrKet1CFStCEy04w1nrd8
	 SqUgE0b1W9Wd/6YHUgCZicYdH7wrP74UeEarfohf3hcr3USw6MhNghCGGrW5C8HkJi/FQ
	 ZK3t5A6uGdjDtGu/NcIySMOx3R0g1+WtThzzcKA8Tf1lnPXXK2+JBJ+3TmJAzPbwcag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC1D0606A31F
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 05:56:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC1D0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f7726a6457so23111485ad.2
        for <virtualization@lists.linux.dev>; Sun, 27 Dec 2026 21:56:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798437416; x=1799042216;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2WCjlRwKBktbkuUpf4W4o/c5c2H0brmaiL76kQOcbl4=;
        b=wn3zlBfdRBTMo9Q1PfpYa1ml3oYz1dmjP7dR0dhFsWkiH3M+AjuG+kfb917NuGeT83
         /v9GpBeyFQ6RWxBfRB8EnVzUSJZcGl+ZX/kBy0GVXBxHZ4XJHTtcyfLWgwad429EFJH6
         uTq1kfqzwqnwcqceCL0zx71oYUfKD7a7tW9HsF4tXTUK+GtZ4uyk7tw+QlHRqg/8DdIA
         Ow4cnUNspeNBcxB5sMEBZUHM4yCcr6rdWbMT9wqZ4Oz2zw3lADfuLAvFzaXY8s3PrrdR
         N5hib9cLNvVRa+tlg1LO7gkQesCV35yWZsqx5bqor7rCJVoIB9aXdLZ32a0oEOgv8eZz
         qOIA==
X-Forwarded-Encrypted: i=1; AL+hErFMlXcDdpmIKvsw8PzmJpMsDAHTWy1GLtR/ys8mwVy6v7x0CzNb5vnC8Xqu6zFIvw9zIkvS54/0R1RR0OmgtQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGbyBZx2WgcHMcgi/H3bd8vlZSF/2+qjefkjdcb8uEZr8egjfMk
	3gQG68WwEOHv2QbKE9qLCcpAl4LG1r8jhp0dwQwwBCj1jrUOtLUapHC2
X-Gm-Gg: AZFdTZer0iCkuu9FbUWC4T4/lDO3CAnCVpPm012tni4vQdUtQN8V5BZEdldodguncJA
	couhVdqofEBZar5qgr7UcyJSdemLC4KWGRr33+qdoGH9i+hiE2oiYtAZf5LawHrpzf0FgsPu/oP
	5ii7ZkaxnDNf6WbeeICx0pbRrvPrr1e5lZMhfgBdKkx6zKR6OeD1xe8QH5k1KdjjPP4FLTuYYyg
	ufXF9ugRryKAUtohuZ22kFBeeYEy18+l5SwUrZVI4oDfy3DtLL4Cst6m/cpdgYBuRpNX6CDwHgp
	nk4A7sCzlOZPzVaga9HucS0wahHoGITx2but0uDIu077zSEyZ6CadTyPujthVMsQ0P/7WNQKAzl
	t67bIB57jcf/Mhrah/ofA4Bu7mXCWrN7CyjntD7ucXC8EdT4XK8k0eWvVvJOoN2YD3SNR7aUzVC
	rmopk5c6PDf8QMh8ZJwCWkjfymjxJDa2WVXLwbIwHuJxiyYwQBv4nbCDZyTcU8Uz/zaRRJenM0r
	XTJ9u8auuuQszyi4dYJ5YSsDFn5PkM0sy2LGWiVHwLBlO0JYdBxqii+6aecuZVuNSKT41YVXnor
	jDoquRsFruJT8Tfhd51n5VJmiqmFWT6P9GpClv1qZASrBVq83kyR3y1qNP6p0gXlwsDEM2SWDwI
	B
X-Received: by 2002:a17:90b:588d:b0:3bb:9176:cfbd with SMTP id 98e67ed59e1d1-3bbbb5bf91emr15341580a91.30.1798437415960;
        Sun, 27 Dec 2026 21:56:55 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc0099250bsm22276555a91.2.2026.12.27.21.56.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:56:55 -0800 (PST)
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
Subject: [PATCH 0/7] arm64/watchdog: close hardlockup detection and debuggability blind spots
Date: Mon, 28 Dec 2026 13:56:39 +0800
Message-Id: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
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

On arm64 servers running Linux mainline (v7.4-20045-ga79543c10b20, commit
a79543c10b20) with the Buddy hardlockup detector, SDEI cross-CPU NMI
service (drivers/firmware/arm/sdei_nmi.c), and SBSA GWDT resume WOR
restoration (commit 2c79eb9cc6b6 ("watchdog: sbsa_gwdt: restore WOR on
resume")), several structural blind spots and lifecycle gaps remain:

  - Touch livelocks: IRQ-disabled loops calling touch_nmi_watchdog()
    can blind the hardlockup detector indefinitely.
  - Virtualized guests: arm64 lacks kvm_check_and_clear_guest_paused()
    and can emit false-positive lockups after host pause/steal bursts.
  - Panic/kdump window: hardware watchdogs such as sbsa_gwdt lack
    WDOG_STOP_ON_PANIC to avoid resetting the machine mid-kdump after
    a kernel panic.
  - CPU hotplug stalls: wait_for_ap_thread() waits indefinitely without
    reporting the stuck cpuhp step name or dumping the wedged AP stack.
  - PMU counter contention: pinned userspace cycle events can steal
    PMCCNTR_EL0 when CONFIG_HARDLOCKUP_DETECTOR_PERF is enabled.
  - Idle / nohz_full blind spots: remote hardlockup reports omit target
    idle/tick context to flag illegal WFI hangs, and isolated nohz_full
    cores lack a zero-jitter external heartbeat watchdog.

This 7-patch series closes each gap without touching steady-state hot
paths, updates sysctl/kernel-parameter documentation, and adds 12
per-patch KUnit unit/white-box tests plus deterministic LKDTM
fault-injection triggers.

Architecture compatibility:
  - Baseline: complies with the arm64 single-image model and runs on
    ARMv8.0-A and later without compile-time architecture version gates.
  - FEAT_PMUv3p5 (ARMv8.5+): arm_pmuv3 probes 64-bit counter support at
    runtime via armv8pmu_has_long_event(). On pre-ARMv8.5 PMUs, standard
    CPU_CYCLES events fall back to 32-bit GP counters while 64-bit
    direct user-access cycle events return -EOPNOTSUPP/-EAGAIN rather
    than truncating; arm_pmuv3.reserve_cycle_for_watchdog=0 restores the
    legacy PMCCNTR_EL0 allocation policy if needed.
  - PV_TIME_ST / firmware / GIC: kvm_check_and_clear_guest_paused()
    short-circuits via static_branch_unlikely(&paravirt_steal_enabled)
    on bare metal or hypervisors without SMCCC PV_TIME_ST. GICv3
    Pseudo-NMI, EL3 SDEI v1.0, and SBSA GWDT are probed/enabled on
    demand and do not block platforms lacking them.

Testing:
  - Platform & configs: qemu-system-aarch64 8.2.2 (virt with EL3 SDEI
    v1.0 / PV_TIME_ST and sbsa-ref with SBSA GWDT) across Buddy+SDEI,
    Perf+GICv3 Pseudo-NMI, nmi_watchdog=0, and nohz_full=2-3.
  - KUnit: watchdog-hardlockup-debug 12/12 passed.
  - Fault injection (LKDTM + QMP):
      * touch_nmi_watchdog() livelock caught at budget=2 (0 alerts at
        budget=0 legacy control).
      * PV_TIME_ST + QMP stop/cont VM pause suppressed false lockups.
      * sbsa_gwdt WDOG_STOP_ON_PANIC prevented hardware reset during
        panic (wdt=10s < panic=15s) and preserved ramoops across reboot.
      * cpuhp AP stall reported the exact step name at 3s with an SDEI
        backtrace and completed cleanly once unblocked.
      * arm_pmuv3 PMCCNTR_EL0 reservation kept 4 concurrent userspace
        pinned cycle events working via GP counter fallback.
      * Illegal WFI, PSTATE.I=1, and nohz_full heartbeat stalls were
        detected with accurate SDEI cross-CPU backtraces.
  - Sanity performance check: 5 interleaved A/B QEMU TCG runs (base vs
    patched) across getpid, clock_gettime, pipe context switch, 4-vCPU
    compute, perf_event_open(CPU_CYCLES), and CPU hotplug completed
    with 0 errors and no measurable regression; all added logic sits on
    0.25-1 Hz slow paths or behind static branches. In-kernel
    microbenchmark medians (debugfs watchdog_bench): touch_budget_allow
    123.94 ns/call, kvm_guest_paused 3882.08 ns/call, nohz_hb_kick
    183.64 ns/call, nohz_hb_check_one 111.41 ns/call.
  - Static checks: scripts/checkpatch.pl --strict passed with 0 errors,
    0 warnings, and 0 checks (except the 2 expected FILE_PATH_CHANGES
    MAINTAINERS notices for newly added arch/arm64/include/asm/kvm_para.h
    and kernel/watchdog_kunit.c); scripts/kernel-doc -none reported 0
    warnings.

Hongyu Xie (7):
  watchdog: add touch budget limit to detect touch_nmi_watchdog()
    livelocks
  arm64: paravirt: implement kvm_check_and_clear_guest_paused() via
    PV_TIME_ST
  watchdog: add WDOG_STOP_ON_PANIC support and wire up sbsa_gwdt
  cpu/hotplug: add AP state transition stall timeout and backtrace
    diagnostics
  perf: arm_pmuv3: reserve cycle counter for kernel hardlockup watchdog
  watchdog: add cross-CPU idle diagnostics and nohz_full heartbeat
    monitor
  lkdtm/bugs & watchdog: add KUnit white-box and arm64 hardlockup
    fault-injection tests

 .../admin-guide/kernel-parameters.txt         |  46 ++
 Documentation/admin-guide/sysctl/kernel.rst   |  28 +
 .../watchdog/watchdog-parameters.rst          |  11 +
 arch/arm64/include/asm/kvm_para.h             |  32 ++
 arch/arm64/include/asm/paravirt.h             |   7 +
 arch/arm64/kernel/paravirt.c                  | 110 ++++
 drivers/misc/lkdtm/bugs.c                     | 103 +++++
 drivers/perf/arm_pmuv3.c                      |  41 +-
 drivers/watchdog/sbsa_gwdt.c                  |  10 +-
 drivers/watchdog/watchdog_core.c              |  62 +++
 include/linux/cpuhotplug.h                    |   7 +
 include/linux/nmi.h                           |  18 +
 include/linux/perf/arm_pmuv3.h                |   5 +
 include/linux/watchdog.h                      |  15 +
 kernel/Makefile                               |   1 +
 kernel/cpu.c                                  | 102 +++-
 kernel/watchdog.c                             | 326 +++++++++++-
 kernel/watchdog_kunit.c                       | 485 ++++++++++++++++++
 lib/Kconfig.debug                             |  14 +
 19 files changed, 1397 insertions(+), 26 deletions(-)
 create mode 100644 arch/arm64/include/asm/kvm_para.h
 create mode 100644 kernel/watchdog_kunit.c

-- 
2.32.0

