Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796713235;
	b=YBRrJI3OuxvL7CVsUvxyJhRh+DjygQpWZGc+PhIxtbM150maLm+wLwL/EJjzlDlgINIs
	 9wnv5l9lGkJn+n6KSsNExbD3yPV0Bl2TYZHSMlLRWA8HHvLyt8thgUX8mHpzdbIp1NK5l
	 eGrHJmgkBCI/mcFLPHWNFvajP93YvkEpzsFLzVtuvL3uU3af0NYoMKVe/YEuE4ubTGAyh
	 Wq/p0n9toszzRWsQkXt4TUrBeriyXd37de/vnsK1GjqeCnrBYn/Eb0stWJlGUpTNMmrPN
	 tym6SJ7e/2FB0Ua8ev/xkA18Z6n5sZzmZf1MSJH9wR9V5xv5UHrg6RBaqcCEn4CpVkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713235;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=KYqgK6SZTz+Pe6w4d2zfw/Ox1mrO2pRrt+uveydmrLs=;
	b=BA+d7rurUTHsVubhveFelGq3oysj2UzschILQPbVU9ydKoOzzJ04VDTHmoOz9mjnmiuN
	 L80qN2EpE/tZNZUpVQ3K3on6oNugahbzoiVmNjyKmZTMu0Owqnc4gTas+YjKVl0DKnzHE
	 +Q5BFyqHBWCoLbERDX9+apywUdzEfzr8LoLAU4fOT7b3/I+27rJbqF8Kp7C9KaGdbn9XA
	 ENBUrQ7c8HqRe/L8ERAXksKrOXbVHbIIHKtgArkNVciwNtee91gx8M/K2NaVGsNcZoyKv
	 HHl7jKyL6xf8vqvhtrq+4Sbk8HPF0pzFpBt+RhOJJpWHzgg8GgV5a4JmYJLejaogwZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=U2IMVsb4;
	arc=none smtp.remote-ip=209.85.160.228
Received: from mail-qt1-f228.google.com (mail-qt1-f228.google.com [209.85.160.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04482606A691
	for <virtualization@lists.linux.dev>; Tue,  8 Dec 2026 07:00:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04482606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=U2IMVsb4
Received: by mail-qt1-f228.google.com with SMTP id d75a77b69052e-55c38cdd5b7so55128621cf.2
        for <virtualization@lists.linux.dev>; Mon, 07 Dec 2026 23:00:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796713234; x=1797318034;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KYqgK6SZTz+Pe6w4d2zfw/Ox1mrO2pRrt+uveydmrLs=;
        b=nj3Ek68wPJ0SXy5jfiUXBCSJ9Eg2mTy9H0HWn0iU+5LI18d8xgqODil7juDIonPoYD
         WBde/MGSbd9S1fbzE/YPLBWSyhJK+HG2n1t78QeNUqzlbvH07eR00T/ZKZn8NCoERtsq
         qeYgczh1BjQ7D7pDE6+fo2C+YWXcbi3rnkoDShq/aA6zWL5XBbBXmQ/+Beaiy1xDi7uw
         ovbXhLDnajd3Q4A1Ur967BWyzRQgH/dLu1fZtQLMD8jiOTNhHKropFkKbwdfjJkU0t+L
         7cJHBd883tGzjKVyrjdfeSEr2l28iEQjBEhnWeOqG+X4tp83xLPRIJr5bU3ioGwXAB0s
         +FiQ==
X-Forwarded-Encrypted: i=1; AL+hErFOZcmNswn7JLLpEC2/71ImUtBg6I+7GMgH+UHrjD0bClMPwCtqTU3mVcWiSkqPhODrTCxkwK+eW5JsyQyPrA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8EWEXu6ekMgW6EG+L90F7g7A8HPkhF7DscTxTF1dgME3sXA/vD
	u9g2Tl/J/KZr/K1Ei7i2vH1H4Z6y+sPYBwNwblB8kDlaFW0UJgBBE5+2mXw/1nzny7Q4kFjNqbW
	wwDzoiKpzSV8Kd8VRqZGr1IVGJqC0HNN1WMEMqagm7WgmCe7GNlTyOJIZNeRzY3g3wL9Fp6mjLO
	loXPnb5SDRMYgxqyQfl3r6dGkYvniQc9xjwKIRYjgQEBS+y9061lmQ2N7OVwwdw8KcmiyA5gazq
	bXziPoO/pbMnFmr94l2FlWmGzT1s+I=
X-Gm-Gg: AZFdTZepuhReGbtspLU2Qm2X7ig2HC9AS0GRj6tqXa+X+dMuNL1kfySvPwbq/Nw7C3O
	uUyq4lL/LbCgoho0iYGpP9abUrdpLnxw2LrYqff0qjZ/OZ4q2QFFmLKl4/+vOEqBA0EZVe1yqTi
	rRXuYpJBmZuvBJbkCwPRir+aXvBffL//v4+SY+wCiXqVz+ZuSFblQYLu2f7yYZm+LtK6K5453kZ
	0FjEAYD/ArfRpFqSkOv2qNzPGF8wb5TslF7XsPyV+ti6/AX47Xswa502KUMjGi99DjfjauAuXbC
	ZuF71x5PiUazraku8Ca7f9Cpx4FHZORnlBCn0AnPI5/JXZeT8CkTZQYw59CPaNwra5/2BOlCDLx
	EylgrYkzbU0YrVdyYN+ghTfeKbnxRn8/tzNxMuJQrfYI/uOh///l0zVRPsVxg4n/wV9jtZc8TpH
	FjZYeJvie4cBCN4zFvspMtJWDH04st3qdYPoxji523bkhz
X-Received: by 2002:a05:622a:a1a:b0:535:8519:6ebb with SMTP id d75a77b69052e-55e385b09cdmr189620861cf.4.1796713233632;
        Mon, 07 Dec 2026 23:00:33 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-26.dlp.protect.broadcom.com. [144.49.247.26])
        by smtp-relay.gmail.com with ESMTPS id d75a77b69052e-55e366061c1sm733421cf.11.2026.12.07.23.00.32
        for <virtualization@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 23:00:33 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f26dd2165so1110842685a.3
        for <virtualization@lists.linux.dev>; Mon, 07 Dec 2026 23:00:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796713231; x=1797318031; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KYqgK6SZTz+Pe6w4d2zfw/Ox1mrO2pRrt+uveydmrLs=;
        b=U2IMVsb4Fa15KB7TrOoy/dmB4VROyJHgi5TgI0JXJEoP1u/11gJUnuLS424EkcAEb5
         BZm5t9k4JfGxaKfpdxg+c9Tf44LIL8XfkbAiwmRM1410G8R5Q5Kjk3DSqqBncYfQJILa
         E5Szef1RAiqhjMO534N2DmwLsnFSCY69hRbGQ=
X-Forwarded-Encrypted: i=1; AL+hErGLCy4OKIyfQeGl14Gld3Rb97QN443Xk9ShEmxi6URZiWGUYe5eyzdpLiWbZpU/4+o7VoL3ePvgb03ckGmzUw==@lists.linux.dev
X-Received: by 2002:a05:620a:2610:b0:949:402b:f1b3 with SMTP id af79cd13be357-94a82f18f2amr1827188085a.70.1796713231357;
        Mon, 07 Dec 2026 23:00:31 -0800 (PST)
X-Received: by 2002:a05:620a:2610:b0:949:402b:f1b3 with SMTP id af79cd13be357-94a82f18f2amr1827182385a.70.1796713230734;
        Mon, 07 Dec 2026 23:00:30 -0800 (PST)
Received: from vmware (c-73-71-201-56.hsd1.ca.comcast.net. [73.71.201.56])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e24efsm108428446d6.6.2026.12.07.23.00.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 23:00:29 -0800 (PST)
From: Jerrin Shaji George <jerrin.shaji-george@broadcom.com>
To: gregkh@linuxfoundation.org,
	arnd@arndb.de,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Cyprien Laplace <cyprien.laplace@broadcom.com>,
	Keerthana K <keerthana.kalyanasundaram@broadcom.com>,
	Jerrin Shaji George <jerrin.shaji-george@broadcom.com>,
	Ajay Kaher <ajay.kaher@broadcom.com>,
	Alexey Makhalov <alexey.makhalov@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-kernel@vger.kernel.org,
	virtualization@lists.linux.dev,
	x86@kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v2 1/2] arm64: Add VMware hypervisor detection and I/O port helpers
Date: Tue,  8 Dec 2026 07:00:12 +0000
Message-ID: <20261208070013.24933-2-jerrin.shaji-george@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208070013.24933-1-jerrin.shaji-george@broadcom.com>
References: <20261208070013.24933-1-jerrin.shaji-george@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

VMware's hypervisor lets arm64 guests use x86 I/O port interfaces by
executing HVC #0x86. The guest places the x86 registers AX through BP
in x0-x6 and describes the instruction to emulate in w7. This is not
an SMCCC call: SMCCC uses HVC #0, and the hypervisor handles the two
separately.

Add arch/arm64/include/asm/vmware.h with:

 - the definitions needed to build the w7 value,
 - vmware_x86_inl(), which asks the hypervisor to emulate a 32-bit IN
   with the port number in DX,
 - vmware_hypervisor_detected(), which checks the ACPI FADT Hypervisor
   Vendor Identity field (ACPI 6.0+). VMware's arm64 firmware sets it
   to "VMware", the same way arm64 Hyper-V identifies itself.

These will be used by the VMware balloon driver.

Based on the VMware Photon OS arm64 patches by Cyprien Laplace and
Keerthana K.

Link: https://github.com/vmware/photon/blob/5.0/SPECS/92/linux/aarch64/0004-arm64-kmsg-dumper-for-VMware-hypervisor.patch
Co-developed-by: Keerthana K <keerthana.kalyanasundaram@broadcom.com>
Signed-off-by: Keerthana K <keerthana.kalyanasundaram@broadcom.com>
Signed-off-by: Jerrin Shaji George <jerrin.shaji-george@broadcom.com>
---
 MAINTAINERS                     |  1 +
 arch/arm64/include/asm/vmware.h | 82 +++++++++++++++++++++++++++++++++
 2 files changed, 83 insertions(+)
 create mode 100644 arch/arm64/include/asm/vmware.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 44540a1eb2b8..055ac1a3229d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -29966,6 +29966,7 @@ L:	virtualization@lists.linux.dev
 L:	x86@kernel.org
 S:	Supported
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git x86/vmware
+F:	arch/arm64/include/asm/vmware.h
 F:	arch/x86/include/asm/vmware.h
 F:	arch/x86/kernel/cpu/vmware.c
 
diff --git a/arch/arm64/include/asm/vmware.h b/arch/arm64/include/asm/vmware.h
new file mode 100644
index 000000000000..202f822c1b4a
--- /dev/null
+++ b/arch/arm64/include/asm/vmware.h
@@ -0,0 +1,82 @@
+/* SPDX-License-Identifier: GPL-2.0 OR MIT */
+/*
+ * Copyright (C) 2021, VMware, Inc.
+ */
+#ifndef _ASM_ARM64_VMWARE_H
+#define _ASM_ARM64_VMWARE_H
+
+#include <linux/acpi.h>
+#include <linux/bits.h>
+#include <linux/string.h>
+#include <linux/types.h>
+
+/*
+ * VMware virtualizes x86 I/O port instructions on arm64 using HVC #0x86.
+ * Registers x0 through x6 correspond to x86 AX, BX, CX, DX, SI, DI and BP.
+ * Register w7 describes the I/O instruction to emulate.
+ */
+#define X86_IO_MAGIC		0x86
+
+/* Transfer size in w7[1:0]: 0 = byte, 1 = word, 2 = doubleword. */
+#define X86_IO_W7_SIZE_SHIFT	0
+
+/* Read from the port (IN), rather than write to it (OUT). */
+#define X86_IO_W7_DIR		BIT(2)
+
+/* Use the port number in DX (w3), rather than an immediate port number. */
+#define X86_IO_W7_WITH		BIT(3)
+
+/* x86 general purpose registers passed to and returned by the hypervisor. */
+struct vmware_x86_regs {
+	u64 ax, bx, cx, dx, si, di, bp;
+};
+
+/*
+ * Ask the hypervisor to emulate "inl (%dx), %eax". The port number is in
+ * regs->dx. All registers are passed in and updated with the values
+ * returned by the hypervisor.
+ */
+static inline void vmware_x86_inl(struct vmware_x86_regs *regs)
+{
+	register u64 x0 asm("x0") = regs->ax;
+	register u64 x1 asm("x1") = regs->bx;
+	register u64 x2 asm("x2") = regs->cx;
+	register u64 x3 asm("x3") = regs->dx;
+	register u64 x4 asm("x4") = regs->si;
+	register u64 x5 asm("x5") = regs->di;
+	register u64 x6 asm("x6") = regs->bp;
+	register u32 w7 asm("w7") = X86_IO_W7_WITH | X86_IO_W7_DIR |
+				  (2 << X86_IO_W7_SIZE_SHIFT);
+
+	asm volatile ("hvc %[magic]"
+		: "+r" (x0), "+r" (x1), "+r" (x2), "+r" (x3),
+		  "+r" (x4), "+r" (x5), "+r" (x6)
+		: "r" (w7), [magic] "i" (X86_IO_MAGIC)
+		: "cc", "memory");
+
+	regs->ax = x0;
+	regs->bx = x1;
+	regs->cx = x2;
+	regs->dx = x3;
+	regs->si = x4;
+	regs->di = x5;
+	regs->bp = x6;
+}
+
+/*
+ * VMware's arm64 firmware identifies the hypervisor in the ACPI FADT
+ * Hypervisor Vendor Identity field (ACPI 6.0+) as "VMware".
+ */
+static inline bool vmware_hypervisor_detected(void)
+{
+#ifdef CONFIG_ACPI
+	if (acpi_disabled || acpi_gbl_FADT.header.revision < 6)
+		return false;
+
+	return !strncmp((char *)&acpi_gbl_FADT.hypervisor_id, "VMware", 8);
+#else
+	return false;
+#endif
+}
+
+#endif /* _ASM_ARM64_VMWARE_H */
-- 
2.52.0

