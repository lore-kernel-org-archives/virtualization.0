Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798457024;
	b=kK2o7fycAr1sT1ok9bTNdtLZNh/0ZJ+RmN285BONcjk8U3+7LLj44HBd/Iry+tF5gumD
	 FhgJdP78iZc/5yfGJF6vf+4cm8/XyCO4y29fbwlOmi8U2uDE9lkMBikgaVYPk7nRcvb90
	 7Z2M/cYKPXvAMt9ck9O7YqID0E1nq1x1VWmBTF2KMYXauZ3Gk3oJrf4hNvPZHYOdPBQB3
	 yqcQMKvTyOivXWLBwKCuaBkN4eki0FjKLOwmP3by/IDSsvj37rZgUkrnpAb7LWhZrFosv
	 tShyqDlhosw9I6Pkj35Vi4PPIJbCw3Jxc+vn+aYI3oEgr+psnPYBJmy+7MTMNarGaAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457024;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ejNJdqYncCdBoVS9jUxaca0hmAccqAg8L2w2YsX0HP8=;
	b=kEJE2w6BvbzDdIew1phBhmFSKoH+wkTSWaKx1m+HKl5nPYrZXB+jvRDkzltuaUbHQmG7
	 EeEglino9JUHS020b0xMtmZr69focAgcsy1j5h/3ZvaJQeJiSqw8Tq6Ow3V1LV2Vet5vq
	 BNpEJnEq1KU3j2fzx8EnSM7TF6R5JPSYAD/s74yd5l+TnAEgDesHiJmlqkSso2fSlZd+7
	 MWt40fDmscpGMW9QsTFY4KMAsTuiGD9IAk/t61tD9QoyNi8w4p6mafW4E1NN6Gd36HKiJ
	 eWcc9HirdG8pYepGEo0afASlWAg0VIRu/E8kgvuj19LmV8+1x7rDxx6mufkjW+V+gRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9FB0606A687
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 11:23:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9FB0606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3bb719a2acdso3168794a91.1
        for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 03:23:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798457023; x=1799061823;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ejNJdqYncCdBoVS9jUxaca0hmAccqAg8L2w2YsX0HP8=;
        b=rf+8Mnlsw/TuI8rsZ++gleQ0NFBQbOxj/K3e9ayAdXB3zRQC4ZDFc6iyv9Wl3A81Gz
         s5w83uM2Ly9RhLFkKuV+1e3HTxw6S9VtSI2RzJyOoepm3OtaXQaszzNQ2tkFMM5zxMh/
         Se4/yaXE+rN6IVHfSxkazPeBlL9Y/GkH0QjJwoJvW+T2imSts4UYYjDCrpwYtxrLwLk5
         WEI/vNbzT7hHU6vCenwz2kscq4KJ/3D7V5hHOClwBkiXLNmFhIQphtYWWOI02BI+PGh4
         YZL85WHdWxhpUOyk8eJUjvHtQTACD5iuWHWNSLTW+EShaEXlSWQfwv/XJKQmgLqDU14G
         SULQ==
X-Forwarded-Encrypted: i=1; AL+hErFdrpNC1QRtYMdzeX/gibCVhZa/k/OKOPfntMAtS24n8dh/TDz5s3WHxzLQlnOAYYv4qpClGQM1ZerOmGpixg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFB07kqfEzW+MZPKNP1eJq2S35qVrWvdsh7gsP0ylZ/wrLPzhaG
	w78h0KQO77BeU4GPJjVfg3mu4ksgKGtTEC5VFOaLmxv1JWzRVyovzFse
X-Gm-Gg: AZFdTZdmIwtXGyWhF15uVEx7Md3GCEgYijEikgHlwfWlRIxUHA6fRFJuFakL2SfpCaU
	p9GnKyofqAYiIjzk+vPFrOp82UuB/SEin7g0UPddoa4nJc1yPKMiPWXkJMS7gwnmy+887xhR8vc
	KM0u/2i6LJXZdXfKYwpWSzGNvRnNQkGWXcDpHTu3jYvFYPAd4VtvQNI0mrslxYDLJ3lxJ7xMcLW
	zoVC6Uja/9j1350ByZwVqNQmG1l7aH0LWwvlL91i5H7ixc5fOO/wMDTQxO4ZPLNxPEPOxCsitmg
	cy27gzNlEKW2P/E8ZmeiOB7I1DOaHPHT3V8C1bRDNExJCl+NBM5xD8vRaRqmMAxDN+aJUqUZdM+
	7xWEjv7GvUyFahf7JORZJBEbmAo97CcQl4GDb319szkliZHW6bj38XM61O6fU9T9yHhGvvklr1Y
	mRHdURjHfdn5XQFnoUpNPbZuMXPEUTvOCwsthgrJJp3pa3LQ+te43frQcT6TPqkxGnoV+o0dtCK
	68UpAHIz4zsiW0oprI1ZnWwYQfTeS1K3YdtmpZkgmprAeZBoNVy1Ok9Gdn56qFFd+ggOZ1fxv7K
	HoykvZ/FTNJlMS/Uf0D+XW1/NmL2Jrp8b8pOmvDY+kRITsfMqQdGKi3XTW29vPt2J1rQFRp7F/r
	GoQtrDiFf23Zz011SzMgnOQ==
X-Received: by 2002:a17:90b:2681:b0:3b9:5ce0:fe90 with SMTP id 98e67ed59e1d1-3bbbbbc887dmr14536624a91.64.1798457022639;
        Mon, 28 Dec 2026 03:23:42 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc453f585dsm15611552a91.7.2026.12.28.03.23.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:23:42 -0800 (PST)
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
Subject: [PATCH v2 0/7] arm64/watchdog: close hardlockup detection and debuggability blind spots
Date: Mon, 28 Dec 2026 19:23:02 +0800
Message-Id: <20261228112309.71726-1-xiehongyu1@kylinos.cn>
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

On arm64 servers running Linux mainline (v7.4-20045-ga79543c10b20, commit
a79543c10b20) with the Buddy hardlockup detector, SDEI cross-CPU NMI
service (drivers/firmware/arm/sdei_nmi.c), and SBSA GWDT resume WOR
restoration (commit 2c79eb9cc6b6 ("watchdog: sbsa_gwdt: restore WOR on
resume")), several structural blind spots and lifecycle gaps remain:

  - Touch livelocks: IRQ-disabled loops calling touch_nmi_watchdog()
    can blind the hardlockup detector indefinitely.
  - Virtualized guests: arm64 lacks kvm_check_and_clear_guest_paused()
    and can emit false-positive lockups after host steal bursts.
  - Panic/kdump window: hardware watchdogs such as sbsa_gwdt lack
    WDOG_STOP_ON_PANIC to avoid resetting the machine mid-kdump after
    a kernel panic.
  - CPU hotplug stalls: wait_for_ap_thread() waits indefinitely without
    reporting the stuck cpuhp step name or dumping the wedged AP stack.
  - PMU counter contention: pinned userspace cycle events can steal
    PMCCNTR_EL0 when CONFIG_HARDLOCKUP_DETECTOR_PERF is enabled.
  - Idle / nohz_full blind spots: remote hardlockup reports omit target
    idle/tick context, and isolated nohz_full cores lack a zero-jitter
    external heartbeat watchdog.

This v2 7-patch series closes each gap without touching steady-state hot
paths, updates sysctl/kernel-parameter documentation, and adds 12
per-patch KUnit unit/white-box tests plus deterministic LKDTM
fault-injection triggers.

Changes since v1 (addressing Sashiko AI review feedback):
  - Patch 1: Default watchdog_touch_budget to 0 (opt-in) to preserve
    the legacy touch_nmi_watchdog() contract; scale the budget by
    watchdog_hardlockup_miss_thresh so buddy and perf modes align;
    avoid 3x hardlockup_count inflation after exhaustion; clear
    watchdog_hardlockup_warned on touch recovery/grace handoff; remove
    remote touch_consec write race; pass sampled hrint to update_reset;
    use SYSCTL_ONE_HUNDRED.
  - Patch 2: Provide arch/arm64/include/uapi/asm/kvm_para.h instead of
    generic-y wrapper; guard with CONFIG_PARAVIRT; call
    paravirt_steal_clock() for Xen compatibility; initialize/reset
    per-CPU steal baseline at CPU online/down_prepare under
    local_irq_save(); require >80% steal burst (overflow-safe) so
    moderate overcommit does not mask real stalls; reset only local CPU
    watchdogs to avoid O(N^2) resume storms; re-touch once after
    jiffies advances past the pre-pause value so wq_watchdog_touch()
    does not record stale jiffies.
  - Patch 3: Separate WDOG_ATOMIC_PANIC_STOP from WDOG_STOP_ON_PANIC so
    watchdog.stop_on_panic=1 never invokes sleeping/locking ops->stop()
    callbacks; register panic_nb at priority INT_MAX; set
    WDOG_HW_RUNNING before ops->start() and check
    watchdog_hw_running() || watchdog_active() in panic stop to close
    start/stop transition windows; clear WDOG_HW_RUNNING before
    ops->stop() matching watchdog_stop(); log effective
    WDOG_STOP_ON_PANIC status in sbsa_gwdt_probe().
  - Patch 4: Re-read cpuhp_ap_timeout inside the loop with overflow-safe
    clamping; guard trigger_single_cpu_backtrace() on cpu_online(cpu)
    and cap retries to 3; also dump st->thread via sched_show_task();
    annotate st->state read with data_race().
  - Patch 5: Make reserve_cycle_for_watchdog read-only (0444); gate on
    arm_pmu_irq_is_nmi() and presence of GP counters; use
    !is_default_overflow_handler() and permit PERF_TYPE_RAW cycles
    (nmi_watchdog=r11).
  - Patch 6: Decouple nohz_full heartbeat monitoring from
    watchdog_timer_fn() and CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER
    into an on-demand 1 Hz delayed_work under CONFIG_LOCKUP_DETECTOR so
    polling works independently of sample_period/watchdog_thresh and
    runs in process context (avoiding hardirq backtrace stalls and
    32-bit jiffies wraparound); track registered CPUs in a
    hotplug-gated cpumask with unified lock ordering; use per-CPU
    WRITE_ONCE() instead of atomic64_inc(); guard KUnit-only helpers
    with #if IS_ENABLED(CONFIG_KUNIT) for CONFIG_KUNIT=n + -Werror
    builds; add proc_watchdog_nohz_thresh() to rearm/cancel on writes.
  - Patch 7: Update KUnit tests for v2 overcommit, atomic-stop, and
    raw watchdog cycle event checks.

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
  - Build: arm64 cross-compile with KCFLAGS="-Werror" passed for all
    modified translation units under both CONFIG_KUNIT=y (buddy and
    perf detector configs) and CONFIG_KUNIT=n.
  - KUnit: watchdog-hardlockup-debug suite passed 12/12 on QEMU arm64
    (pass:12 fail:0 skip:0 total:12).
  - Fault injection: QEMU arm64 EL3/SDEI/SBSA-GWDT fault-injection
    scenarios verified touch-budget exhaustion & zero control,
    no-pseudo-NMI buddy+SDEI, nmi_watchdog=0 sysrq/GWDT, nohz_full
    heartbeat stall, PMU pinned-buddy & perf cycle-counter reservation,
    early-boot GWDT handoff, cpuhp AP stall backtrace, suspend/resume
    GWDT, panic stop_on_panic + ramoops, DAIF.I SDEI penetration, and
    all-CPU freeze WS0/EL3 FIQ/BERT recovery.
  - Static checks: scripts/checkpatch.pl --strict (ignoring
    FILE_PATH_CHANGES) passed with 0 errors, 0 warnings, 0 checks;
    scripts/kernel-doc -none reported 0 warnings.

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

 .../admin-guide/kernel-parameters.txt         |  48 ++
 Documentation/admin-guide/sysctl/kernel.rst   |  32 ++
 .../watchdog/watchdog-parameters.rst          |  11 +
 arch/arm64/include/asm/kvm_para.h             |  33 ++
 arch/arm64/include/asm/paravirt.h             |   9 +
 arch/arm64/include/uapi/asm/Kbuild            |   2 -
 arch/arm64/include/uapi/asm/kvm_para.h        |   2 +
 arch/arm64/kernel/paravirt.c                  | 151 ++++++
 drivers/misc/lkdtm/bugs.c                     | 103 +++++
 drivers/perf/arm_pmuv3.c                      |  53 ++-
 drivers/watchdog/sbsa_gwdt.c                  |  12 +-
 drivers/watchdog/watchdog_core.c              |  75 ++++
 drivers/watchdog/watchdog_dev.c               |   4 +-
 include/linux/cpuhotplug.h                    |   7 +
 include/linux/nmi.h                           |  23 +
 include/linux/perf/arm_pmuv3.h                |   5 +
 include/linux/watchdog.h                      |  30 ++
 kernel/Makefile                               |   1 +
 kernel/cpu.c                                  | 118 +++++-
 kernel/watchdog.c                             | 416 +++++++++++++++++-
 kernel/watchdog_kunit.c                       | 521 ++++++++++++++++++
 lib/Kconfig.debug                             |  14 +
 22 files changed, 1639 insertions(+), 31 deletions(-)
 create mode 100644 arch/arm64/include/asm/kvm_para.h
 create mode 100644 arch/arm64/include/uapi/asm/kvm_para.h
 create mode 100644 kernel/watchdog_kunit.c

-- 
2.32.0
