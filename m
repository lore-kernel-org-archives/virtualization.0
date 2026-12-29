Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798526209;
	b=xSx1bwPKN7pvK+dYIF8LmkNGlCt2zGHL4WSQ/p+dKYqPF7IHYDHZ/s5k7gXS4qTT2jUI
	 YHk986jtBD0enxrtT+RteTsMW3/QWLDeege3StaP6TDzNb8TRWQdlN+ZEWzorBSdMQXA9
	 n9gtL9j6oOUxcAjx1DhwiwPzI+w6yR3Ftj5ZSAs+RPrggEO+OYJV5yw293qquaz9WOpgI
	 x6f47GRp8j3KAT2/QqJ5Sfelgv4xN08hIbSR8BDV0d3nc6p2hSFL8w+Lu3lotNrMnhPtA
	 shjmhc4XaMq8q1yd52lwDCDr4jjOZOAltIXJMk/WoqNCbZV2PjHdNn6qLc+P6MUHl1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798526209;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SfxfkSP1Gnp7Un7QC2qURnzonZU/DColp5/Ayn7SWXY=;
	b=aYAE73K925S0ddwIJ0IbrZIjzNgjOu0DVEagT5RxT8EnHNODql5UQf1d/gMUFDjXBwaC
	 ybFbULAvBYUlsvbeYrKQIQ1p4TTOWfG7/JImhPxR9XkRDUr3zWEgNOOJ8u2DUFK4A2wOY
	 MY3SNrCVKe7eEeWDsRqiuqh9QO7mPwvxmbBr8oVdKlieLadtIWTkg7bQQP1+nj8ILEMJj
	 9JlrMZl+cbO3xeIS+traxtwh7FZ8z8ihgR5SVhVMaMADGdV8y6JYJYh32Qdvow6s1m9Av
	 Z5rKioBIe9ej47rp+Eehi8sD6CD4A//oDMEhYjC7T+rWc1hC31GKcKF9Fz1JdRa7WTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FD30606A31F
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 06:36:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FD30606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso4046498b3a.0
        for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 22:36:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798526207; x=1799131007;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SfxfkSP1Gnp7Un7QC2qURnzonZU/DColp5/Ayn7SWXY=;
        b=EBVDYx/79qWn73vSIXEVCgJftEehsafM+q7S+WP4U76KGtpDEkjGMOKGMci9Dn1wUQ
         6q5EjvVVtzttP0KiB9EqWwsS0VomDTW2XM+xD6jdJcE8Bt1CLreJItblDFSYVX+b+7Tj
         5h5lflUn8Y8DTyhME2Pkx+6ql1SVm58OyrfEq9i7RrvQp250SQx4yHgiMqYBPRMyiHNk
         giukiN/hjIJ0wcNzF18wOaQWI3UPVuryQzLsit5VVVYGocx9KyIA2wSpgtAP2q4KXTap
         cs5kBwsVGrA08iNh86ZQpHbVwrN37+vmhkrmRNmX1Z3XCLtVKlqHpeP7PvIUWrjdTu3G
         BN3w==
X-Forwarded-Encrypted: i=1; AL+hErF5MZtSYzKetBuO1OqM7ymug/4S1DhhCBdBl2wYYIKsJggfFwJ/0kEsh2HtkS9h0Vlns69AV09gWM1Ei8SX2A==@lists.linux.dev
X-Gm-Message-State: AB4q+uHrXShQG/7lU+/YCYVg6sISjgiaUIvpsvddXAcIrAGTOd/CwCtW
	aJkOy+LiqMRiXy4zRlyeQMYS3cn6S4G/dKjjrgYBVCjs7G3A5LwYyyuS
X-Gm-Gg: AZFdTZf+nYx/j17QRv8KkHQrM9SL4racHE4B/GkciyRw8CLPYaRqSVkgY5c72fmLpPr
	oFUWT2IgORsrVFyZ6o0NSRR1bz+9SA9UM4GigAi5DtogLK4QMAEPDQuWCS7DiHARnCehv8cBWAs
	dzd8PecqsHKpYGZrKuqmAy8WSHhrRvd7VZjwfutk2aB4zJSx7IwTG+Qo6HrYd+vkQnXt9+EiP8D
	rps5FHz2Yko8b9Pxq79UXINpAgX7fTE3uIt4m/nFBMy2E1p69d5QMkWkfHe2ICOjh/fgH4YusnL
	K7y//7wSOluKloQmnWOrvSU88FaLYNj3i7ddKXWowFP4tbckKfV0sFmFYkoJh8JPXhGbfnGZD87
	r4wCaOW1qACHNEaJMgspv59GhrFSe7mK+mgOE/863UOuM8iX0VUFVfVFfXNVVgPNlpvXHw+60zv
	blb9495cKOz12VP8mq3HS/PxuUaYjObWv/Q06DN7XjLNjCA6uSbuL44Ur9PBi0I1480ZjQWKnNN
	py49sSANqcH7hNgADtO8f8y3OSKEztoPbD7szOLSaWQ9bcf+nKTb1/AcVQgUV11f4KM09LKXgd0
	onfwY51VDRXf7a/36JCCkuMuHm8ZGYbpOioal0+ErIuHMpJWQ3+pzxCF/pZ0TB/jnSpOouEQk7m
	f
X-Received: by 2002:a05:6a00:1708:b0:882:d8c4:17c9 with SMTP id d2e1a72fcca58-8f274d7911cmr18332576b3a.23.1798526206710;
        Mon, 28 Dec 2026 22:36:46 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm22178098b3a.21.2026.12.28.22.36.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:36:46 -0800 (PST)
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
Subject: [PATCH v4 3/7] watchdog: add WDOG_STOP_ON_PANIC support and wire up sbsa_gwdt
Date: Tue, 29 Dec 2026 14:36:03 +0800
Message-Id: <20261229063607.31193-4-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20261229063607.31193-1-xiehongyu1@kylinos.cn>
References: <20261229063607.31193-1-xiehongyu1@kylinos.cn>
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

During a kernel panic on arm64 servers, an active short-timeout
hardware watchdog such as ARM SBSA GWDT can assert a WS1 reset before
pstore/ramoops flushes, panic console output, panic_timeout delay, or
crash_kexec_post_notifiers kdump transitions complete.

Introduce WDOG_ATOMIC_PANIC_STOP (marking lockless, atomic-safe
ops->stop() callbacks), WDOG_STOP_ON_PANIC, watchdog_stop_on_panic(),
and a high-priority (INT_MAX) atomic panic_notifier_list hook (plus
the global watchdog.stop_on_panic override parameter) in watchdog_core
so opted-in or atomic-safe hardware watchdogs are stopped early on
panic without risking deadlocks or sleeping calls from non-atomic
drivers. Publish WDOG_HW_RUNNING before invoking ops->start() (clearing
it on error) so a panic racing with cold watchdog start is still caught.
Expose sbsa_gwdt.stop_on_panic to opt into stopping SBSA GWDT on panic,
and document both parameters along with the crash_kexec_post_notifiers
requirement for kdump.

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 .../admin-guide/kernel-parameters.txt         | 20 +++++
 .../watchdog/watchdog-parameters.rst          | 11 +++
 drivers/watchdog/sbsa_gwdt.c                  | 12 ++-
 drivers/watchdog/watchdog_core.c              | 76 +++++++++++++++++++
 drivers/watchdog/watchdog_dev.c               | 10 ++-
 include/linux/watchdog.h                      | 30 ++++++++
 6 files changed, 157 insertions(+), 2 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index a8a29f046812..e2aa90614d71 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -6882,6 +6882,15 @@ Kernel parameters
 			cost of significant additional memory use for tables.
 
 
+	sbsa_gwdt.stop_on_panic=
+			[HW,WDT,ARM64]
+			Format: <bool>
+			Opt in to WDOG_STOP_ON_PANIC so ARM SBSA Generic
+			Watchdog is stopped atomically on kernel panic
+			(default: N). When using kdump, also specify
+			crash_kexec_post_notifiers so panic_notifier_list
+			runs before __crash_kexec().
+
 	sched_proxy_exec= [KNL]
 			Enables or disables "proxy execution" style
 			solution to mutex-based priority inversion.
@@ -8607,6 +8616,17 @@ Kernel parameters
 			or other driver-specific files in the
 			Documentation/watchdog/ directory.
 
+	watchdog.stop_on_panic=
+			[HW,WDT]
+			Format: <-1|0|1>
+			Override WDOG_STOP_ON_PANIC policy across registered
+			watchdog devices (-1 = honour per-driver opt-in
+			[default], 0 = never stop on panic, 1 = force stop
+			on panic for drivers marked atomic-safe via
+			WDOG_ATOMIC_PANIC_STOP). Non-atomic drivers are
+			skipped to avoid deadlocks in atomic panic context.
+			Combine with crash_kexec_post_notifiers for kdump.
+
 	watchdog_thresh=
 			[KNL]
 			Set the hard lockup detector stall duration
diff --git a/Documentation/watchdog/watchdog-parameters.rst b/Documentation/watchdog/watchdog-parameters.rst
index f648be2b77e2..8fd5a4368521 100644
--- a/Documentation/watchdog/watchdog-parameters.rst
+++ b/Documentation/watchdog/watchdog-parameters.rst
@@ -31,6 +31,14 @@ watchdog core:
     stop_on_reboot:
 	Stops watchdogs on reboot (0 = keep watching, 1 = stop).
 
+    stop_on_panic:
+	Controls stopping running watchdogs via panic_notifier_list
+	(-1 = follow driver WDOG_STOP_ON_PANIC opt-in [default],
+	0 = keep watching, 1 = force stop on panic for drivers marked
+	atomic-safe via WDOG_ATOMIC_PANIC_STOP). Non-atomic drivers are
+	left untouched; pass crash_kexec_post_notifiers if kdump should
+	run after panic notifiers.
+
 -------------------------------------------------
 
 aaeon_mcu_wdt:
@@ -518,6 +526,9 @@ sbsa_gwdt:
 	(default=kernel config parameter)
     early_enable:
 	Watchdog is started on module insertion (default=0)
+    stop_on_panic:
+	Stop SBSA GWDT on kernel panic via WDOG_STOP_ON_PANIC to
+	preserve crash logs or post-notifier kdump (default=0)
 
 -------------------------------------------------
 
diff --git a/drivers/watchdog/sbsa_gwdt.c b/drivers/watchdog/sbsa_gwdt.c
index b91f4c372783..b1b4aab9c4fb 100644
--- a/drivers/watchdog/sbsa_gwdt.c
+++ b/drivers/watchdog/sbsa_gwdt.c
@@ -132,6 +132,11 @@ module_param(early_enable, bool, 0);
 MODULE_PARM_DESC(early_enable,
 		 "Watchdog is started on module insertion (default=0)");
 
+static bool stop_on_panic;
+module_param(stop_on_panic, bool, 0444);
+MODULE_PARM_DESC(stop_on_panic,
+		 "Stop watchdog on kernel panic to preserve kdump/crash logs");
+
 /*
  * Arm Base System Architecture 1.0 introduces watchdog v1 which
  * increases the length watchdog offset register to 48 bits.
@@ -408,6 +413,9 @@ static int sbsa_gwdt_probe(struct platform_device *pdev)
 	}
 
 	watchdog_stop_on_reboot(wdd);
+	watchdog_set_atomic_panic_stop(wdd);
+	if (stop_on_panic)
+		watchdog_stop_on_panic(wdd);
 	ret = devm_watchdog_register_device(dev, wdd);
 	if (ret) {
 		if (early_action)
@@ -415,8 +423,10 @@ static int sbsa_gwdt_probe(struct platform_device *pdev)
 		return ret;
 	}
 
-	dev_info(dev, "Initialized with %ds timeout @ %u Hz, action=%d.%s\n",
+	dev_info(dev, "Initialized with %ds timeout @ %u Hz, action=%d%s.%s\n",
 		 wdd->timeout, gwdt->clk, action,
+		 test_bit(WDOG_STOP_ON_PANIC, &wdd->status) ?
+		 ", stop_on_panic=1" : "",
 		 watchdog_hw_running(wdd) ? " [enabled]" : "");
 
 	return 0;
diff --git a/drivers/watchdog/watchdog_core.c b/drivers/watchdog/watchdog_core.c
index 2948fe52e093..e9ead5922a44 100644
--- a/drivers/watchdog/watchdog_core.c
+++ b/drivers/watchdog/watchdog_core.c
@@ -35,6 +35,8 @@
 #include <linux/err.h>		/* For IS_ERR macros */
 #include <linux/of.h>		/* For of_alias_get_id */
 #include <linux/property.h>	/* For device_property_read_u32 */
+#include <kunit/visibility.h>
+#include <linux/panic_notifier.h>
 #include <linux/suspend.h>
 
 #include "watchdog_core.h"	/* For watchdog_dev_register/... */
@@ -48,6 +50,11 @@ static int stop_on_reboot = -1;
 module_param(stop_on_reboot, int, 0444);
 MODULE_PARM_DESC(stop_on_reboot, "Stop watchdogs on reboot (0=keep watching, 1=stop)");
 
+static int stop_on_panic = -1;
+module_param(stop_on_panic, int, 0444);
+MODULE_PARM_DESC(stop_on_panic,
+		 "Stop watchdogs on panic (-1=driver default, 0=keep watching, 1=stop atomic-safe watchdogs)");
+
 /*
  * Deferred Registration infrastructure.
  *
@@ -176,6 +183,51 @@ static int watchdog_reboot_notifier(struct notifier_block *nb,
 	return NOTIFY_DONE;
 }
 
+VISIBLE_IF_KUNIT void
+watchdog_apply_stop_on_panic_policy(struct watchdog_device *wdd,
+				    int param_override)
+{
+	if (param_override == 0) {
+		clear_bit(WDOG_STOP_ON_PANIC, &wdd->status);
+	} else if (param_override == 1) {
+		if (test_bit(WDOG_ATOMIC_PANIC_STOP, &wdd->status))
+			set_bit(WDOG_STOP_ON_PANIC, &wdd->status);
+	} else if (param_override != -1) {
+		pr_warn_once("ignoring invalid stop_on_panic=%d\n",
+			     param_override);
+	}
+}
+EXPORT_SYMBOL_IF_KUNIT(watchdog_apply_stop_on_panic_policy);
+
+VISIBLE_IF_KUNIT int watchdog_handle_panic_device(struct watchdog_device *wdd)
+{
+	if ((watchdog_hw_running(wdd) || watchdog_active(wdd)) &&
+	    wdd->ops && wdd->ops->stop) {
+		int ret;
+
+		clear_bit(WDOG_HW_RUNNING, &wdd->status);
+		ret = wdd->ops->stop(wdd);
+		if (ret < 0)
+			set_bit(WDOG_HW_RUNNING, &wdd->status);
+		else
+			clear_bit(WDOG_ACTIVE, &wdd->status);
+		return ret;
+	}
+
+	return 0;
+}
+EXPORT_SYMBOL_IF_KUNIT(watchdog_handle_panic_device);
+
+static int watchdog_panic_notifier(struct notifier_block *nb,
+				   unsigned long code, void *data)
+{
+	struct watchdog_device *wdd;
+
+	wdd = container_of(nb, struct watchdog_device, panic_nb);
+	watchdog_handle_panic_device(wdd);
+	return NOTIFY_DONE;
+}
+
 static int watchdog_restart_notifier(struct notifier_block *nb,
 				     unsigned long action, void *data)
 {
@@ -352,6 +404,26 @@ static int ___watchdog_register_device(struct watchdog_device *wdd)
 				wdd->id, ret);
 	}
 
+	/* Module parameter to force watchdog policy on panic. */
+	watchdog_apply_stop_on_panic_policy(wdd, stop_on_panic);
+
+	if (test_bit(WDOG_STOP_ON_PANIC, &wdd->status)) {
+		if (!wdd->ops->stop) {
+			pr_warn("watchdog%d: stop_on_panic not supported\n", wdd->id);
+		} else {
+			wdd->panic_nb.notifier_call = watchdog_panic_notifier;
+			wdd->panic_nb.priority = INT_MAX;
+
+			ret = atomic_notifier_chain_register(&panic_notifier_list,
+							     &wdd->panic_nb);
+			if (ret) {
+				clear_bit(WDOG_STOP_ON_PANIC, &wdd->status);
+				pr_warn("watchdog%d: Cannot register panic notifier (%d)\n",
+					wdd->id, ret);
+			}
+		}
+	}
+
 	return 0;
 }
 
@@ -411,6 +483,10 @@ static void __watchdog_unregister_device(struct watchdog_device *wdd)
 	if (test_bit(WDOG_NO_PING_ON_SUSPEND, &wdd->status))
 		unregister_pm_notifier(&wdd->pm_nb);
 
+	if (test_bit(WDOG_STOP_ON_PANIC, &wdd->status) && wdd->ops->stop)
+		atomic_notifier_chain_unregister(&panic_notifier_list,
+						 &wdd->panic_nb);
+
 	watchdog_dev_unregister(wdd);
 	ida_free(&watchdog_ida, wdd->id);
 }
diff --git a/drivers/watchdog/watchdog_dev.c b/drivers/watchdog/watchdog_dev.c
index 9b175730fa98..28abcc635ffb 100644
--- a/drivers/watchdog/watchdog_dev.c
+++ b/drivers/watchdog/watchdog_dev.c
@@ -274,15 +274,23 @@ static int watchdog_start(struct watchdog_device *wdd)
 			watchdog_update_worker(wdd);
 		}
 	} else {
+		bool hw_running = test_and_set_bit(WDOG_HW_RUNNING, &wdd->status);
+
+		/*
+		 * Advertise WDOG_HW_RUNNING before arming the hardware so an
+		 * atomic panic notifier cannot miss a cold-starting watchdog
+		 * between ops->start() and bit publication.
+		 */
 		err = wdd->ops->start(wdd);
 		trace_watchdog_start(wdd, err);
 		if (err == 0) {
 			set_bit(WDOG_ACTIVE, &wdd->status);
-			set_bit(WDOG_HW_RUNNING, &wdd->status);
 			wd_data->last_keepalive = started_at;
 			wd_data->last_hw_keepalive = started_at;
 			watchdog_update_worker(wdd);
 			watchdog_hrtimer_pretimeout_start(wdd);
+		} else if (!hw_running) {
+			clear_bit(WDOG_HW_RUNNING, &wdd->status);
 		}
 	}
 
diff --git a/include/linux/watchdog.h b/include/linux/watchdog.h
index 5a3c35968cc8..d8692993b12b 100644
--- a/include/linux/watchdog.h
+++ b/include/linux/watchdog.h
@@ -87,6 +87,7 @@ struct watchdog_ops {
  * @restart_nb:	The notifier block to register a restart function.
  * @pm_nb:	The notifier block to stop watchdog on suspend and restart it
  *		on resume.
+ * @panic_nb:	The notifier block to stop watchdog on panic.
  * @driver_data:Pointer to the drivers private data.
  * @wd_data:	Pointer to watchdog core internal data.
  * @status:	Field that contains the devices internal status bits.
@@ -116,6 +117,7 @@ struct watchdog_device {
 	struct notifier_block reboot_nb;
 	struct notifier_block restart_nb;
 	struct notifier_block pm_nb;
+	struct notifier_block panic_nb;
 	void *driver_data;
 	struct watchdog_core_data *wd_data;
 	unsigned long status;
@@ -126,6 +128,8 @@ struct watchdog_device {
 #define WDOG_HW_RUNNING		3	/* True if HW watchdog running */
 #define WDOG_STOP_ON_UNREGISTER	4	/* Should be stopped on unregister */
 #define WDOG_NO_PING_ON_SUSPEND	5	/* Ping worker should be stopped on suspend */
+#define WDOG_STOP_ON_PANIC	6	/* Should be stopped on panic */
+#define WDOG_ATOMIC_PANIC_STOP	7	/* ops->stop is lockless & atomic-safe */
 	struct list_head deferred;
 };
 
@@ -172,6 +176,26 @@ static inline void watchdog_stop_ping_on_suspend(struct watchdog_device *wdd)
 	set_bit(WDOG_NO_PING_ON_SUSPEND, &wdd->status);
 }
 
+/*
+ * Mark ops->stop() as lockless and safe to invoke in atomic panic context
+ * (IRQs disabled, other CPUs halted, without holding wd_data->lock).
+ */
+static inline void watchdog_set_atomic_panic_stop(struct watchdog_device *wdd)
+{
+	set_bit(WDOG_ATOMIC_PANIC_STOP, &wdd->status);
+}
+
+/*
+ * Opt in to stopping the watchdog on kernel panic. Drivers calling this
+ * helper must provide a lockless, non-sleeping ops->stop() implementation
+ * safe in atomic panic context without wd_data->lock.
+ */
+static inline void watchdog_stop_on_panic(struct watchdog_device *wdd)
+{
+	set_bit(WDOG_ATOMIC_PANIC_STOP, &wdd->status);
+	set_bit(WDOG_STOP_ON_PANIC, &wdd->status);
+}
+
 /* Use the following function to check if a timeout value is invalid */
 static inline bool watchdog_timeout_invalid(const struct watchdog_device *wdd,
 					    unsigned int t)
@@ -235,4 +259,10 @@ int watchdog_set_last_hw_keepalive(struct watchdog_device *, unsigned int);
 /* devres register variant */
 int devm_watchdog_register_device(struct device *dev, struct watchdog_device *);
 
+#if IS_ENABLED(CONFIG_KUNIT)
+void watchdog_apply_stop_on_panic_policy(struct watchdog_device *wdd,
+					 int param_override);
+int watchdog_handle_panic_device(struct watchdog_device *wdd);
+#endif
+
 #endif  /* ifndef _LINUX_WATCHDOG_H */
-- 
2.32.0

