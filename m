Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796247508;
	b=n1vXExhIaztNpXZnapHm8ZhNePqbnrcvCi406HFv9DcqIgeCwR81siK0CW2IFmLIRF0j
	 873EkegatO2tfANpdc68QGSiFmhx8xUqfpHJpL+gDp5CzlCFbL6j0Vxxw0Jcqz7xqUKSB
	 Minj1KGt6LV8sc4kpUQtRtrfvzux0m3foH3T7canf5zmchqop5dQ8GVg1R6yb9xqnRsT0
	 sllLcrD2enffeJHjjlhxs5lsuavyl/YE+GrzLxc63YHdamP/ua6AkRsB5GmEZW/2CI45z
	 47+rgK/OsOa523+VyDRxFo/6k8bQrHt29te9bBKpfxk+AyAjwZczcuIc6U4FM9+QUxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796247508;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=wytb47+Ucx84Dri6rmNIzZzVxFMGgOyiAPF+ftgGAWE=;
	b=nojzCkuaig8NC6SyvYWU7Vu5gZ7d4T8JUUv251g0q0BItJ3TBPVGmtpReipgfX9aK3Ll
	 NTh1VOZezefKBN3HIQk2buHotgQ8EBNnzQXsNN1cUWHk6jOoPRNTf6jYk5/2Tqs3fvVU9
	 /MChYe1YUFXQFQKDPqmvM6sL9It+I304r9a15kE1Cbr2MzTx+rSzf0M4jmIf7uj8RJ2hn
	 0hqkXIrphuyRTZQyM5+gxBkadvzUoandfBWf6sJ8B9yoj+HcnWpjclCTBBnrGFA42CNQ+
	 xoeWWeoTxLkaQ4ql0BwSY16PbG8fqj5b0wEATX6QnnNyLXTfFk8YKBoC3vYOHDerCLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WzII9X4V;
	arc=none smtp.remote-ip=209.85.221.227
Received: from mail-vk1-f227.google.com (mail-vk1-f227.google.com [209.85.221.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F4E1606A338
	for <virtualization@lists.linux.dev>; Wed,  2 Dec 2026 21:38:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F4E1606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WzII9X4V
Received: by mail-vk1-f227.google.com with SMTP id 71dfb90a1353d-5eae1276409so4880989e0c.3
        for <virtualization@lists.linux.dev>; Wed, 02 Dec 2026 13:38:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796247506; x=1796852306;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wytb47+Ucx84Dri6rmNIzZzVxFMGgOyiAPF+ftgGAWE=;
        b=ctZvkJOSURKx2577VljgdlL+XdvwaFBCjAJ66zqEkN0qTnm63/4WO+UgNwf7SyRq2R
         SBBCSepuMc4xGsdWAmHKyArRxi/BUTSOyrmNtMGy8zTXijNzawvMYCARx2UfOyb9ld3K
         NeIlvanTBdUevj+R1Y2ukXogaazMz6qw/Hf29++k7Z6CLBxaZfzhHc3zofCHP6Cvte84
         lta1o9LaQXLeq2jRX49fK67ZFfNank7taa4RxgWesRcCSdCQyrulHeAnZuNstAqKGiz2
         9kOOCKfevv7la9XUKkLCc97F+URHV6XJG2R7tzHeUeE8qu8FuYbqqsNLj3JnO3YlmAUM
         gHAg==
X-Forwarded-Encrypted: i=1; AL+hErHfOM1A274FKwh7d9/94bkgI9RhGUmz+vXdnOh2KQuQ3aj4+bqN5KrNIg2Nfzo/KB+nYRzIIUINWtyvhce3wg==@lists.linux.dev
X-Gm-Message-State: APuU4Z/LWrCDX2+ynq7cSMqiWSxAILq0+Vo5x2Hek6sfcIwTyFMK+c66
	ij12iq14am2MNAVSgxotZJrIL1wWEJsqwR8xm6e/8nTjfAlqkWgeOV1LWXoRPbbDVAtSSLpSAAq
	iV6C/3UURF+n+4/0ueDSGQ9kVHVXO6CW5kFoQmU7QIB0OHzjPRIoaLui+8CHRCdIqILkEfbn+EF
	9XyB0SVpP0Nzqt7I0FoBNDCY0avb2CJDTkAG54fOQ+/VdkUUJ3uFvf8cfR/a7lPlPmFMq8jrx6T
	jwBeY+KC42mRQhuxMzqOyzZYTTPuhc=
X-Gm-Gg: AZFdTZdM3D6voO0zpvhTgtc2o+9Wzr1I8RBhZoQ+k4l27psKHMWlUQCX709bPeJDflW
	w/iaFJdbPxZ35vJGyejNzLFRv9JMzS/KvsEaIH83YvW7ikNKB49dn2Wae4eEUqa+JljS8cjX6Tq
	8qt/TvMXC/Xx/0xs+KPc1GSGzfOiEsxU2tiVSZlQgTi8hRRailBtzisVrFea/V0bxczG2zRfLyY
	45Qyw65vhMkNIKIXWfdAZhw8bmdkO9NOwxl0WWGhIi7AQFz3ezWCjLnpe0zSuot8fBUrH9E28Vl
	hFVfnUbGLg6YLn6MN8fM+Pg8EY47bPVyduYlGCyDuv9h5acZO36/h2jPCTN041WHL8e3BqgNQR9
	uUFYi505R/8ySYI9O00gJlLtvNwZnoEQb6iY6w7L5tcgMHnhvv5P0O1hyt8geJwVH8EQtCBNOm/
	cerEQpH8xpkUwT/lderACqn0rJBvRIN3MLxE42XMDt6VvFkbA=
X-Received: by 2002:a05:6122:1348:b0:5ea:c214:b5cf with SMTP id 71dfb90a1353d-5ee8adf3624mr27879920e0c.1.1796247506071;
        Wed, 02 Dec 2026 13:38:26 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 71dfb90a1353d-5eff62b115fsm32812e0c.12.2026.12.02.13.38.25
        for <virtualization@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 02 Dec 2026 13:38:26 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38355b03cb8so12748906eec.0
        for <virtualization@lists.linux.dev>; Wed, 02 Dec 2026 13:38:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796247505; x=1796852305; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wytb47+Ucx84Dri6rmNIzZzVxFMGgOyiAPF+ftgGAWE=;
        b=WzII9X4VwNHKjmkg+9y6LxJKXJIr41QYAey3abQ0aaUOCP3aL1lVS+FqYhR30FTuR4
         uVRA33m5q3Y6tzQyFvFfNmMlwcueQcvp5cOwEGeA2gweM/48+xJQKQP+Qm7vq1iwhQ0z
         luTdZdMiqy58htdKI4Noh5Xv3fVitMdE6UcQo=
X-Forwarded-Encrypted: i=1; AL+hErGshnKYPzYC18LziDuy2H6Hs8gpDNk9Qic9Ma3IqqCGoWr4+G4dT76wPzUGBWn65q39/LrhbB+/wmTyocbEWg==@lists.linux.dev
X-Received: by 2002:a05:701b:21cd:b0:1b2:4871:b1f7 with SMTP id a92af1059eb24-1b5568fbfcbmr35525018c88.39.1796247504628;
        Wed, 02 Dec 2026 13:38:24 -0800 (PST)
X-Received: by 2002:a05:701b:21cd:b0:1b2:4871:b1f7 with SMTP id a92af1059eb24-1b5568fbfcbmr35524965c88.39.1796247503730;
        Wed, 02 Dec 2026 13:38:23 -0800 (PST)
Received: from vmware ([192.19.50.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567ff27bsm113416487c88.6.2026.12.02.13.38.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:38:23 -0800 (PST)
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
	Mark Rutland <mark.rutland@arm.com>,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	virtualization@lists.linux.dev,
	x86@kernel.org
Subject: [PATCH v1 0/2] vmw_balloon: Add arm64 support
Date: Wed,  2 Dec 2026 21:38:19 +0000
Message-ID: <20261202213821.22333-1-jerrin.shaji-george@broadcom.com>
X-Mailer: git-send-email 2.53.0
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

VMware's hypervisor lets arm64 guests use the same I/O port based
backdoor interfaces as x86 guests by executing HVC #0x86, which asks
the hypervisor to emulate an x86 I/O port instruction. This series uses
that mechanism to run the VMware balloon driver in arm64 guests, so that
VMware can reclaim memory from them the way it already does for x86.

Patch 1 adds arch/arm64/include/asm/vmware.h with the definitions
needed to build the w7 value that tells the hypervisor which I/O
instruction to emulate. Patch 2 adds the arm64 transport and VMware
detection to the balloon driver.

The interface is as follows. Registers x0-x6 correspond to the x86
AX, BX, CX, DX, SI, DI and BP, and w7 describes the instruction to
emulate: bits [1:0] hold the access size, bit 2 selects IN rather than
OUT, and bit 3 says the port number is in DX rather than an immediate.
The balloon uses a 32-bit IN with the port in DX.

Notes on the design:

 - Only the single hypervisor call is architecture specific. The x86
   "inl" sequence moves into __vmballoon_call() and an arm64 variant is
   added next to it. The x86 behavior is unchanged.

 - The vmware_hypercall*() helpers in arch/x86/include/asm/vmware.h do
   not fit the balloon, which uses its own magic and port and needs
   full-width outputs, so the driver keeps a local call.

 - arm64 has no equivalent of x86_hyper_type, so the driver returns
   -ENODEV unless the SMCCC conduit is HVC and the DMI system vendor is
   "VMware, Inc.", which VMware's arm64 firmware reports in SMBIOS.

 - The hypervisor assumes 4 KiB pages, so on arm64 the driver depends
   on ARM64_4K_PAGES. Big-endian is excluded as well.

Testing:

 - Built with W=1 and KCFLAGS=-Werror on v7.4-rc4 with GCC 15.2.0:
   arm64 defconfig with VMWARE_BALLOON=m, and x86_64 defconfig with
   HYPERVISOR_GUEST and VMWARE_BALLOON=m.

 - Ran the driver in an arm64 guest with 4 KiB pages on ESX 9.1. The
   guest has 8 GiB of memory, about 6 GiB of it clean page cache. With
   a 5 GiB memory limit set on the VM, the balloon inflated to its
   target of 777216 pages (about 3 GiB), reclaiming the page cache.
   After the limit was removed it deflated back to 0 and free memory
   returned.

 - VMware's internal ESX balloon test group was also run against an
   arm64 guest with this series, and passed.

 - x86 was only build tested.

Origin: this is based on the VMware Photon OS arm64 patches by Cyprien
Laplace and Keerthana K, linked from the individual patches.

AI assistance: parts of this series were prepared with the help of LLM
coding assistants, namely porting the Photon patches to current
mainline, and reviewing the hypervisor call interface and register
usage. I have reviewed all of the code and take responsibility for it.

Jerrin Shaji George (2):
  arm64: Add VMware virtual I/O port definitions
  vmw_balloon: Add arm64 support

 MAINTAINERS                     |  1 +
 arch/arm64/include/asm/vmware.h | 26 +++++++++++
 drivers/misc/Kconfig            |  4 +-
 drivers/misc/vmw_balloon.c      | 82 +++++++++++++++++++++++++++------
 4 files changed, 98 insertions(+), 15 deletions(-)
 create mode 100644 arch/arm64/include/asm/vmware.h


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.52.0

