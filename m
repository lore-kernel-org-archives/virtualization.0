Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796713231;
	b=VimceQuWxX+trEMQIfDHiDiUyUdh2PRHPRxswYJU5oHHK5f/InwEdUImh5MQBQind4ds
	 oSoaXPc1EJFwNY4wwozKzmk5ntUUaap4DIbHL07NdMCUSWx/FheruxajafYMYwJXj2Fox
	 /bxjVEpzS6VjZmJi8gWYBuID5WoCwo/xBaoWSDeVmN4FXD92tRu7PpgLJWYr7zPZvXRpW
	 Pc/S7g1bDiXcFy14n8QckRy+iXgq4UsQphgMoI5d8rcRZfgn24ta4NeUpKP0fZeh5wzgN
	 pjN4HJ7e/iX4mgQGev0hW6dlm6fEHwC9OfoSMVcP+H9ATQUFZWJn0dTBcfkVqE3e1Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713231;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=C4DifhWDPj8QHoRN3AweuN8rcbANaizwUqXnEYhDLkI=;
	b=XobwI6YECbyyitIa3/In5IkooAq0G+5ctS+qDSjhUoIjFRgbSeErAw1dMmsPiJ84xsg0
	 CJvezsZqFCmD5jcPf8F152wYXEQBMPaNAHOJaZxvwvoB+njQIvvH99hZzhQ9jcZ2mqu0m
	 Ok5ErZdc8KnTfp7WIM6zqB3uu8mwpuKk7Vcp/TK9E2k6dgurN1WPjwwdrnY0woV6lsyx5
	 r3TBICeTD5NdsukAsGGVF3HlbXMP43wZUg+ddSrf5SehN6H1WR6YM2CiLcXdUb0ZbJXSe
	 wGChx4BsQ+3ZDMd6+6m2RbTFV75GkxjlW09oEfZ0DSl+DgETwgHH9FXWoHIOLw4ZxYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=A0ng7sDu;
	arc=none smtp.remote-ip=209.85.215.227
Received: from mail-pg1-f227.google.com (mail-pg1-f227.google.com [209.85.215.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCDD2606A686
	for <virtualization@lists.linux.dev>; Tue,  8 Dec 2026 07:00:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCDD2606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=A0ng7sDu
Received: by mail-pg1-f227.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so2002931a12.0
        for <virtualization@lists.linux.dev>; Mon, 07 Dec 2026 23:00:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796713230; x=1797318030;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=C4DifhWDPj8QHoRN3AweuN8rcbANaizwUqXnEYhDLkI=;
        b=n5jXDvEn+A+8VbD3SxF78ReQFSn0lShWRHJ2h4W+88fytAlL0uFkvPZhDY4rOTyQbl
         WqTqkcvBl4O3PI8/5b1VW1G2hoXWu2c8EuQA18PfJXg1B7qYW7tqrLG9W8ulIyC0dPpz
         90gEI/nJmsvd2/nwq7ePOeGHQbF/8Gk1JZ0an+CQr0L4mJ3t7ayp+nVYaVZCQVgmU9oP
         b5qZHzr3lFCR+pGgYqvf6Q5cjs3mLYxOrs9Pt33RwPYyOSjsXyP2aXk9wHCy4z+SivVJ
         9qWUDN0fLzX32pRBs/QZueRpcnQsfsY+lBBpKVIqsfe86MSOdpsZ6INW7Ei7ewIOqsil
         dKAQ==
X-Forwarded-Encrypted: i=1; AL+hErFiKvhml9l1y/FZwZLMTtfn71CNh5hIfAXNwPQWmsL8qBIJkjPVx11UP6Bl3wSkJrNPVvEIqAJPh9ABcPZRbg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFOt7fEE4vH6dT/xhQHsJ9xl9moir1uUXDfYKcbMdhHIJ/LE/ZL
	6oEDzgc/XooDkNqIbF3sHPosxQfpC7PV+PSGHXFs25fZ7O8+T3xrnZrrF1MuhhX592qknYf/Vuz
	LhriGrb4YK1kSSj43R0+flQTvGW3+O61OSYri3fdKbLdiTh2csmyUSDqCK9L4o1+tsJ8sTeeXmR
	IEln2MPq18jzHsCSO/uHgvM125AcrNd3HYg6gZzF7eFLxSjGad2vOD8wQL5Z6XcGFFWeejXKBo0
	MF1gqGj/HBfXgK4FgoFRyLkn6bJB/4=
X-Gm-Gg: AZFdTZc8M3TPD3XBjuKXFFfQZYBnJtrFueBvCGEST8qaSpj/qtzjFkO0IZYtXOHsj+9
	rB0MfcFuEDV2oVH0zqM7o80zXc3ZOEjmk0tLDFcEke7T/tzfoMo5YbycZB5MO2d7SKYjENR2FHQ
	09oRZeRuruULaKSrsg40QT6936mM1RGwNBk06IJ6Ud3FuT9M/gWFWNTBjpm+fWIskqVIlO0Zqeb
	JLEz5zFB2gfPf0P3XXO2vcCWWENF0lqcvOJUnzmEwyOnS3e3wmOj4IEfJs6OMO5hOXdNlmzG94P
	9V8mcBfZd3SgOwTOLSUlRE+03GyjOcxUHF7YhRtQIHPO800lzKp2Uj9SJLrR9N9ZLJ/9+E9+Wdv
	FC+jVZ6I082gvRGVK8A3jPQfPQHAjPHmwDjE0AlogD+z84sm2SWHU/rHmrxPhIrsVoaoQpnKwud
	yRxy2mryHBh/ESkODEZs+9PXMKNuxQCwzB+JZ1OdwEwk63
X-Received: by 2002:a17:90b:3881:b0:3b3:fd13:683d with SMTP id 98e67ed59e1d1-3b5e064f71emr10101185a91.55.1796713229942;
        Mon, 07 Dec 2026 23:00:29 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84e1081f0sm989920a91.5.2026.12.07.23.00.29
        for <virtualization@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 23:00:29 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921dd972129so89585876d6.3
        for <virtualization@lists.linux.dev>; Mon, 07 Dec 2026 23:00:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796713229; x=1797318029; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=C4DifhWDPj8QHoRN3AweuN8rcbANaizwUqXnEYhDLkI=;
        b=A0ng7sDuCV3BXbIfpyiZpJm3AD6mP/WtBA4JmIA9dGxZNPdiRy3UFMONvpb8QXZog7
         gZsn6Z8VoDmqqtbSjanZRoBbWUSSvQRkbNLGeVSBaPJ99MwoI4caOY4B6rfW9uHLQbDc
         VeRDDl70kjwRkaUUMhwE1tdoYLeffXJXVK64M=
X-Forwarded-Encrypted: i=1; AL+hErHkmhwamPdbBSNPuE3SaCFYRiYTi+6YfEPVcVOJBJIUQ244ZYRt8RAkW4l8bvnQbdnpi8DAr+G4kKktjU3Beg==@lists.linux.dev
X-Received: by 2002:a05:6214:29ee:b0:921:a41c:8c5c with SMTP id 6a1803df08f44-921e247a622mr171557366d6.38.1796713228494;
        Mon, 07 Dec 2026 23:00:28 -0800 (PST)
X-Received: by 2002:a05:6214:29ee:b0:921:a41c:8c5c with SMTP id 6a1803df08f44-921e247a622mr171556886d6.38.1796713227846;
        Mon, 07 Dec 2026 23:00:27 -0800 (PST)
Received: from vmware (c-73-71-201-56.hsd1.ca.comcast.net. [73.71.201.56])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e24efsm108428446d6.6.2026.12.07.23.00.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 23:00:27 -0800 (PST)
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
Subject: [PATCH v2 0/2] vmw_balloon: Add arm64 support
Date: Tue,  8 Dec 2026 07:00:11 +0000
Message-ID: <20261208070013.24933-1-jerrin.shaji-george@broadcom.com>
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

Patch 1 adds arch/arm64/include/asm/vmware.h with the HVC #0x86
definitions, a vmware_x86_inl() helper that issues the call, and
vmware_hypervisor_detected(). Patch 2 uses them in the balloon driver.

The interface is as follows. Registers x0-x6 correspond to the x86
AX, BX, CX, DX, SI, DI and BP, and w7 describes the instruction to
emulate: bits [1:0] hold the access size, bit 2 selects IN rather than
OUT, and bit 3 says the port number is in DX rather than an immediate.
The balloon uses a 32-bit IN with the port in DX. This is not an SMCCC
call: SMCCC uses HVC #0, and the hypervisor handles the two separately,
so the arm_smccc helpers cannot be used.

Notes on the design:

 - Detection: VMware's arm64 firmware does not describe a balloon
   device in ACPI, but it identifies the hypervisor in the ACPI 6.0
   FADT Hypervisor Vendor Identity field as "VMware", the same way
   arm64 Hyper-V does. vmware_hypervisor_detected() checks that field,
   and the driver returns -ENODEV unless it reports a VMware guest.
   The hypervisor does not implement the SMCCC vendor hypervisor UID
   call, so arm_smccc_hypervisor_has_uuid() cannot be used. If a future
   version adds it, vmware_hypervisor_detected() can check it as well,
   as Hyper-V does.

 - The balloon protocol works in 4 KiB pages (each batch entry is a
   4 KiB-aligned address with status in the low 12 bits), so on arm64
   the driver depends on ARM64_4K_PAGES.

 - On x86 the driver keeps its existing "inl" sequence, moved into
   __vmballoon_call() next to the arm64 variant. The x86 behavior is
   unchanged.

Changes in v2 (addressing Arnd's review of v1):

 - Move detection out of the driver into vmware_hypervisor_detected()
   in asm/vmware.h, which checks the ACPI FADT Hypervisor Vendor
   Identity field. Drop the DMI system vendor and SMCCC conduit checks.
 - Move the HVC #0x86 asm out of the driver into vmware_x86_inl() in
   asm/vmware.h.
 - Drop the !CPU_BIG_ENDIAN dependency, which no longer exists on arm64.
 - Explain the 4 KiB page requirement in the Kconfig help and commit
   message.
 - Retitle patch 1 to match its new contents.

v1: https://lore.kernel.org/all/20261202213821.22333-1-jerrin.shaji-george@broadcom.com/

Catalin, Will: are you OK with patch 1 going through char-misc together
with patch 2, which depends on it?

Testing:

 - Built with W=1 and KCFLAGS=-Werror on v7.4-rc4 with GCC 15.2.0:
   arm64 defconfig with VMWARE_BALLOON=m, and x86_64 defconfig with
   HYPERVISOR_GUEST and VMWARE_BALLOON=m.

 - Ran the driver in an arm64 guest with 4 KiB pages on ESX 9.1. The
   guest has 8 GiB of memory. With a 5 GiB memory limit set on the VM
   and a process allocating 5.5 GiB, the balloon inflated to about
   771k pages (about 2.9 GiB). Once the guest was below the limit it
   deflated back to 0, and it stayed at 0 after the limit was removed.

 - VMware's internal ESX balloon test group was run against an arm64
   guest with v1 of this series, and passed.

 - x86 was only build tested.

Origin: this is based on the VMware Photon OS arm64 patches by Cyprien
Laplace and Keerthana K, linked from the individual patches.

AI assistance: parts of this series were prepared with the help of LLM
coding assistants, namely porting the Photon patches to current
mainline, and reviewing the hypervisor call interface and register
usage. I have reviewed all of the code and take responsibility for it.

Jerrin Shaji George (2):
  arm64: Add VMware hypervisor detection and I/O port helpers
  vmw_balloon: Add arm64 support

 MAINTAINERS                     |  1 +
 arch/arm64/include/asm/vmware.h | 82 +++++++++++++++++++++++++++++++++
 drivers/misc/Kconfig            |  6 ++-
 drivers/misc/vmw_balloon.c      | 69 +++++++++++++++++++++------
 4 files changed, 143 insertions(+), 15 deletions(-)
 create mode 100644 arch/arm64/include/asm/vmware.h


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.52.0

