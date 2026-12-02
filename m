Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796247509;
	b=uX5k0u+VXJ8NziQu5QO02sZb1VTrLEVSWLbFmy2qTzMkNoUPzu5elTCfLwBpc1n8ivVr
	 hXBaZY3/4nYg8fpnWd4QoPHYqQYOXwpUqMjL51ovWuCExzr9U8LqT1fURl3HMrFNjY5Ze
	 e6tc2Z0I9gNchThSpaIVhLAP15seAUwfZAGcsi0uS2+JLrbciAqpYEaqKtX7OtBaJXfcO
	 TesPo9zwtB6h+4V4r9nmD9nHgoec73gexWfX+ZzVVh9IE2V+GDURjtQHdToAYwiH9KJ17
	 lvSnUXn/U50U/TTAe0DUtfqdYT3vAq5CcOHEN0ZubRjPOmCrMGM3T6kjqqBeSs6nG2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796247509;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=+hpVL9n1/kG+HvxvRvygUsCuM1vwevwXeSVBFuV0rro=;
	b=MX1eRw51zs+ZfdO08iFoxvCcBqGTYeFrQJr7bHReviPjvhrn/1tMoUs7L/8MsrxBMkkM
	 ggxTlTPzgO1YLI4bQFA1kcAi5QNlXciXVL8HMWQQI8wTx8pj2jLQmj7b4uruZd/D0ZHT1
	 y6GYlX3/xu5NIBQQ9LmHpIlj2pzkWpvpQILmeOlBlRM8XOOohcxDgbUfFrDcM2lmt92AZ
	 7An/yVeiHtYIqOB6y1w7GxWALfFGKBS/CcA09lmVjQ32PZ6VOQ/znQKEy1LmKCVSgarOZ
	 SW+SmqSsqr/4V4QzEE/ew98CXo76S84eGZ8UzotGvsClroEjn6Hr68quuI5xuzB/mOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Fegxhx3q;
	arc=none smtp.remote-ip=209.85.210.227
Received: from mail-pf1-f227.google.com (mail-pf1-f227.google.com [209.85.210.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CBE2606A33C
	for <virtualization@lists.linux.dev>; Wed,  2 Dec 2026 21:38:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CBE2606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Fegxhx3q
Received: by mail-pf1-f227.google.com with SMTP id d2e1a72fcca58-8d2d4cdb478so3217503b3a.1
        for <virtualization@lists.linux.dev>; Wed, 02 Dec 2026 13:38:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796247508; x=1796852308;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+hpVL9n1/kG+HvxvRvygUsCuM1vwevwXeSVBFuV0rro=;
        b=1d6thP1LzdV8Fs+IN3fVOclnQu96XMkG62ygyk0eDkCtbRxkj3VwNARjvphedYheCu
         C7hvlw2q2NN3RoladjkuUg/WKeoRmhn6bqNMX40+2Kmp+zzpekSmLRVT7qbWGTvm/t2F
         7qWsKYmIISDobLE6Cbpn1qZzL47iqwym7TFMb9uNt9RZ0ppMIa9Ww2ehzOClfrqoy++q
         P5q2S3NuT6BLliUuinO8S3O+V/b4xnizPuHWrQY9Cpr8VwQD5UpnLEmv4vevp8WMrbk9
         n1zSU1Us9hMcDddnXNr9Cae0+Sj2uztIogWwhqAtvDtG97addJfXJz6PkR8D0XnUFryU
         9y2A==
X-Forwarded-Encrypted: i=1; AL+hErGt6jnnhsbYvliEwmztz0fnaia45Y43mIyU59nvkJbjatyz7oq8SIqgF34ga02tebB/HGqkeaF3JsUc+3ZoVg==@lists.linux.dev
X-Gm-Message-State: APuU4Z91gePynOEj+Pu0fhk47h1sBbHCUKWoVjoLnA5LV0vPW2GVkUUe
	4pp91F7ZUx9bG2aIwRLo3xBlPOd7oJeNebkunLTcnVo9cQ12Ow3HxJHR/1W+OqXVoB9ILup6XVx
	7gyJ4bzCWvX4JvMemoMm6U2eeaNmNB7oIn+YRkHyIxzjOYMwuY+MH7tpBrcubgzHAHaDbdnE0RX
	jsvUJnxjjNkkge97RGWvL81+WJ44SXnn9NRiieZDHhg+k0AP4LAoqsV7EttnMDmHqR0sT4igUJ0
	YH+uIaMV9N8hbfkpB7a0WUjqRyn9HQ=
X-Gm-Gg: AZFdTZcPjjlLW+VU/zGBLKaNe0DLY/uCqHNT3g8S/xmKMUNrIa2GgC+L5s0jS9+oif4
	Nrzl56ThvVcQ4H68siSxXpIqCYR+DjsXVV9OPtYtVjCy/D7oJCC/ggoFveCSw7+fLXetdofHP5y
	b9zh6zdZ6bzFaxl0uAKDMDZgLc0nzjqPITbT3UwT9jC4ff8ETPRJH1p31beO/gXdpcQT9wPVqA3
	xqd7ajmZJokIPDkJbS28XbzWr+cvSCfBkp6FYvF46q5Dpul7eaA1SESTzQD9o9iATJYXBBA4+23
	TSZMU9jUzquHrHqUUS1tVLRkTQaXOoqW98dLz2HOqYBqTujjrbS19wsTx30jhO/uxGs2qsVK7Jp
	2Pws0GhOlBB0usVTDK4DazZdr++hu4hXdk/yoCVOLyS8PrVhf5jyUGJdJU4OVq9X3NO4LHs/lt2
	ySLKWR8UWD5GD7//f8hetMuH6LJPe9Z+CRb+LPtfcFgvOuf+o=
X-Received: by 2002:a17:90a:d885:b0:3b4:6094:2f9e with SMTP id 98e67ed59e1d1-3b4609433d7mr35977629a91.46.1796247508473;
        Wed, 02 Dec 2026 13:38:28 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c7cdc65asm406791a91.7.2026.12.02.13.38.28
        for <virtualization@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 02 Dec 2026 13:38:28 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b59be340dbso4988076c88.1
        for <virtualization@lists.linux.dev>; Wed, 02 Dec 2026 13:38:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796247507; x=1796852307; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+hpVL9n1/kG+HvxvRvygUsCuM1vwevwXeSVBFuV0rro=;
        b=Fegxhx3qXd7rLJqA/HHEPpqHighcbEpHpaXfCtzbXraHsKL1enmXrhT0nbUQqfZ9vM
         hn5NGJi9a30eIqL1b/9hCZH1FLGTeQlcFlf1E8yrDvH3g5ZMjCbpz58ieYXUAPQIjD/E
         izEAzybGs1/jOLTsk8hTGHMjBwHqNqk2v/7SE=
X-Forwarded-Encrypted: i=1; AL+hErF3k887iHWSLEPragPExQOEskbhT4SXgTzwnviQb6ZAeZbG2LuaqQmBINhCNe39JmF84kaXp8EzUDTngvehBw==@lists.linux.dev
X-Received: by 2002:a05:701b:4506:10b0:18d:9eec:e0be with SMTP id a92af1059eb24-1b562a82cffmr35077247c88.2.1796247506243;
        Wed, 02 Dec 2026 13:38:26 -0800 (PST)
X-Received: by 2002:a05:701b:4506:10b0:18d:9eec:e0be with SMTP id a92af1059eb24-1b562a82cffmr35077203c88.2.1796247505459;
        Wed, 02 Dec 2026 13:38:25 -0800 (PST)
Received: from vmware ([192.19.50.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567ff27bsm113416487c88.6.2026.12.02.13.38.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:38:25 -0800 (PST)
From: Jerrin Shaji George <jerrin.shaji-george@broadcom.com>
To: gregkh@linuxfoundation.org,
	arnd@arndb.de
Cc: Cyprien Laplace <cyprien.laplace@broadcom.com>,
	Keerthana K <keerthana.kalyanasundaram@broadcom.com>,
	Jerrin Shaji George <jerrin.shaji-george@broadcom.com>,
	Ajay Kaher <ajay.kaher@broadcom.com>,
	Alexey Makhalov <alexey.makhalov@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-kernel@vger.kernel.org,
	virtualization@lists.linux.dev,
	x86@kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v1 1/2] arm64: Add VMware virtual I/O port definitions
Date: Wed,  2 Dec 2026 21:38:20 +0000
Message-ID: <20261202213821.22333-2-jerrin.shaji-george@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202213821.22333-1-jerrin.shaji-george@broadcom.com>
References: <20261202213821.22333-1-jerrin.shaji-george@broadcom.com>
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
in x0-x6 and describes the instruction to emulate in w7.

Add arch/arm64/include/asm/vmware.h with the definitions needed to
build the w7 value. This will be used by the VMware balloon driver.
Based on the VMware Photon OS arm64 patches by Cyprien Laplace and
Keerthana K.

Link: https://github.com/vmware/photon/blob/5.0/SPECS/92/linux/aarch64/0004-arm64-kmsg-dumper-for-VMware-hypervisor.patch
Co-developed-by: Keerthana K <keerthana.kalyanasundaram@broadcom.com>
Signed-off-by: Keerthana K <keerthana.kalyanasundaram@broadcom.com>
Signed-off-by: Jerrin Shaji George <jerrin.shaji-george@broadcom.com>
---
 MAINTAINERS                     |  1 +
 arch/arm64/include/asm/vmware.h | 26 ++++++++++++++++++++++++++
 2 files changed, 27 insertions(+)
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
index 000000000000..2b92a8f87011
--- /dev/null
+++ b/arch/arm64/include/asm/vmware.h
@@ -0,0 +1,26 @@
+/* SPDX-License-Identifier: GPL-2.0 OR MIT */
+/*
+ * Copyright (C) 2021, VMware, Inc.
+ */
+#ifndef _ASM_ARM64_VMWARE_H
+#define _ASM_ARM64_VMWARE_H
+
+#include <linux/bits.h>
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
+#endif /* _ASM_ARM64_VMWARE_H */
-- 
2.52.0

