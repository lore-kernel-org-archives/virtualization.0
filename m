Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401481;
	b=XeZTnXtVaLtAQLtXZ9F5hvSLAXqeWXW+BpHIizAPC7OzfS/WZ6RCxs2wvqt3TVb/R1Qx
	 3e7OZF6jMSPPy2oGAk45K1tWUxfNubQFa7dJCuLtW1Jgrv2FYDbostC3+wAlNuSTg2hbo
	 KLQLCB4kPHhhf0ie1nf9iVVZL+KFvslXxKdQFtGoOMMhtLipRJkoMSHSRU5wGZhTRmKwh
	 vDDCBe5dUlo2CKPCsxanQtDcTVmz4yjSCj3BlVafJSqdGJNi4+LKLbmgMAzvZk5DW5ZDr
	 tIXX626o14E/fi7RbniP3DtOwgYN35Au77E+erWFqGCVfESFSd1j4c6o5MK1fz+O4zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lL0mP8EeV8M48/X5MdxCl6fsLvy3JpI3Uh+NFtPF0fk=;
	b=3laCv1FfymDSICwzQaUZUeSWEB4oK3ldC7xU0zR6FSu0VXQ54EI5MBRPwrR/uI5XpnFL
	 1e4j3fGVcu6LeOGoJbp090dyOBoZc0PvLtNkwu64n2plO+dTEpS9zlz88aXOtaX8lqXRI
	 DXCaWAFw3h1R1h9OtIXJ155HCE7Sf81OXIppn6ZmdjbdUFuE7PBoL3EXsLUfkjie4f/a2
	 YW8nl4okjPZXte9vLg2wPCBy+bpaPKSzXho0Wu759unsN2RaFsD56kAzKKoEJeG1ttFqf
	 6qTCSXbr1tJkAcrJM96Hddu/ktIFfJI1d29/rP15vkNtj6Qk376zBtjdT7ldvHrFMXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m89Pfkvk;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EC96606A322
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 06:11:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EC96606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m89Pfkvk
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5ffcf1681so2056795c88.1
        for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 22:11:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797401480; x=1798006280; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lL0mP8EeV8M48/X5MdxCl6fsLvy3JpI3Uh+NFtPF0fk=;
        b=m89PfkvkS+/ntB/bolh8C4TWQAbvNj6xInJxSjV0v6W/L+c2dkR4f9OG2nFNUpvLtY
         KE0KHEJxrsCFNXayQp2ledqBud2iNhYeXfNAlcc0HM/QplDtN+xGfrS9RtQ6a+pt0zQD
         X+Y7ZiihY27Mhhtc0VkL1XX8Q07KGXKgtMPmcr/lr78mBApvX70BWz3VDyA45w24AJBw
         67Oesl5CDl5fjtIklKNkY6AjIvcPw6vjOTMAsW5vACbQwEZgMV1Po4zp3QxmK5mVeR6k
         /04KCDUXO5NryqF3QVLEu0wUejbAyVd1EF0u1NTNohiegPtouKGyn2PkbwBogfsMBWxc
         tKSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401480; x=1798006280;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lL0mP8EeV8M48/X5MdxCl6fsLvy3JpI3Uh+NFtPF0fk=;
        b=l4SpbHiDbFyF+h0uGGwgF0qXJy+9Oy05Ga5IshRKUGKjoDBnYSs6xIKR7HDJhWeFWu
         OlJeDG4TFunt3SOg4gF/yR0IvHvVLlyv1XVXh2Sb8QsZP4whIb0Ab35EqnJqWqyX/opX
         sodro9hJ5NSohXbo0NnFV1tl8K+8NyBDvkSQySSRKqVxr7Rx/3emA3wOcaPGXD2p0ZtY
         wJjo+CC0DlYYhV9EX0yqZrqi3wZDYLfK4OGcvhWvWv7MfysmDAh1FTqcHmJR2C4KZ0q7
         kcpOUctuNxjeRWK4jf3QbZn4FTCq7bT44JatujR+7iwKSfaLfXvb7NUfIFDPinrxzc0I
         sEaA==
X-Forwarded-Encrypted: i=1; AL+hErHRm3/7WZ+gt33rw+bLX5a9cb8CC8sre0aMKmC2rFEPYCJrgtRQldLJBN0G5ivEqYCihQU9P/ts27Xpl3v11Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uFeFQf/V3BPGeT2YrWQehODuP1BHLaII4OdZDwNytMbAnDiO5Wg
	NBRjtMqGdbFBMRluPXlgEz5Vsl++VxwkLsZG/yV7ZSxJH+WC/bwJAwc3
X-Gm-Gg: AZFdTZcdoifdDqjNA85N5vtuobcpiFfVoUdlNwJirjkZ0QT7fAHO7XzD70kRwgBE10L
	McdxPzERli+MNMZAd8TLcvUVZZMqZ5gZowvYQhyiO+HDyTovf0PBwpXMYjPuNjYUMq1FxsyjnIj
	zvdok2r5L7gYDwQ3gpNfI/uufR5tVF5+e3NrH2Lw67CMyTSKs9AmkNFoS8b5NCHhuv6NeAjddGn
	Bk6zn1sbtpPPuzTdMW5k++5d7ktWBpxOcXer3yUWiSr90YloNi3WeOuw9SETVGU+UNPKfyCSD8l
	GJCKGBoO60y/SLMnT9u12Q+DIAvK2hiFN/62SWjKWRgOfdPPsvF6Zw1CNcju2GlashQJ0HDeoe6
	8a6VNNdXYC3SlRA1kxeNHQ638tM/NDQ+21F4S53ZgFMyY5IDLBSs6NkhsUGGPCxGj7hKfhMjZMa
	MbEwbTSNy+MLthmmGVhNiG54V2b8KAL+g46x3P+psRTPkg1Tsr5Ytnp5nGVRDSFch6NU9Ct+/I8
	mUTRtiwpyN27xo9kJ6bfGMxdXIJfriwJR0m/zm+uxmQUWIeJOQw+r+wxcj2J835/A/+RMYwg4br
	k9hDLOoiLS4TlwPGTechYATNZ5wZgl+mVxPIvqnjBjLKaJfWH9Z0w9YjInDHyshCDKmCBbw5Xl/
	KoHPWlbUFWqSwtqEKZ9UsjUuhObE=
X-Received: by 2002:a05:701b:2401:b0:1b3:a89c:c456 with SMTP id a92af1059eb24-1b85744c72emr1684055c88.6.1797401480063;
        Tue, 15 Dec 2026 22:11:20 -0800 (PST)
Received: from Nidara (host86.190-225-170.telecom.net.ar. [190.225.170.86])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841bdb5csm8669802c88.9.2026.12.15.22.11.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:11:19 -0800 (PST)
From: Paulneja <paulnejaoff@gmail.com>
To: mst@redhat.com,
	Jason Wang <jasowangio@gmail.com>,
	Mike Christie <michael.christie@oracle.com>,
	mkp@kernel.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	Paulneja <paulnejaoff@gmail.com>
Subject: [PATCH 0/2] vhost-scsi, target: validate T10 PI scatterlists supplied by the guest
Date: Wed, 16 Dec 2026 03:11:01 -0300
Message-ID: <20261216061103.2950294-1-paulnejaoff@gmail.com>
X-Mailer: git-send-email 2.56.1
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

With VIRTIO_SCSI_F_T10_PI negotiated, a vhost-scsi guest hands over a PI
buffer with each command, and vhost-scsi maps it into the protection
scatterlist without looking at its layout. The DIF code in the target
core walks that list in tuples of 8 bytes and assumes each entry holds
whole tuples, and the block layer integrity code does not expect a PI
payload that ends in the middle of a tuple.

So a guest can send a PI segment whose size or offset is not a multiple
of 8 and make the host kernel access memory past the end of a
scatterlist entry. What happens depends on the LUN setup:

 1. An out-of-bounds write in sbc_dif_generate(), for a READ with
    fabric_prot_type set or a WRITE to a LUN with PI.
 2. An out-of-bounds read in sbc_dif_verify().
 3. With an iblock LUN on a disk formatted with PI, where LIO turns PI
    on by itself, a KASAN slab-out-of-bounds read in
    blk_integrity_copy_to_tuple() followed by an endless loop in a
    target_submission kworker on 7.3 and later. On 6.12 and 6.18 it is a
    conditional write past the PI buffer from
    t10_pi_type1_prepare()/_complete() instead.

Patch 1 rejects misaligned PI segments in vhost-scsi, where the
untrusted buffer comes in. That alone stops every malformed request in
the tests below. Patch 2 adds a similar check in target_submit_prep()
for any fabric that passes a protection scatterlist: every entry must
hold whole tuples, and the list must not be shorter than
cmd->prot_length. It is the counterpart, for the protection scatterlist,
of Jia Jia's "scsi: target: reject undersized passthrough data
scatterlists" and does not depend on it.

Affected versions:

The PI mapping goes back to v3.16 (95e7c4341b8e), the READ path to v4.1.
Reproduced under QEMU/KVM on v6.6, v6.12, v6.18, v7.3, 6.12.122,
6.18.68, 7.3.9, v7.4-rc7 and next-20261215.

WRITE with WRPROTECT=0 to a LUN with PI only became affected with
1f5bc40e33d ("vhost-scsi: do not count PI bytes in the data length"),
which is in 7.4-rc2 and in the stable releases above. Before that, such
commands failed the transfer length check, and reverting it on 7.4-rc7
brings that failure back while READ stays affected. WRITE with WRPROTECT
set goes through sbc_dif_verify() and is affected either way.

The code is unchanged in mainline as of d74658b96e25 and in
next-20261215, and the series applies cleanly to d74658b96e25.

Exposure is limited to hosts running vhost-scsi with T10 PI offered to
the guest. QEMU's vhost-scsi "t10_pi" property is off by default.

Backporting:

Patch 2 applies cleanly to 6.12.y, 6.18.y and 7.3.y. Patch 1 uses an
error label that is called revert_iter_get_pages before 7.4. On 6.18.y
and 7.3.y that rename is the only change needed. On 6.12.y the context
differs too. See the note in patch 1.

Testing:

x86_64 under QEMU/KVM, no network, 7.4-rc7 with KASAN, lockdep and
UBSAN. The reproducer is a small userspace vhost-scsi frontend: it opens
/dev/vhost-scsi, negotiates T10 PI and sends READ(10)/WRITE(10) with
malformed and valid PI. A configfs script sets up the fileio and iblock
backends (scsi_debug dif=1 dix=1 for the latter).

Without the series the out-of-bounds write hits 1000 times out of 1000,
and the test fails 4 of 11 cases on the fabric setup, 1 of 4 on fileio
with PI, and 1 of 5 on iblock, the last one with KASAN and an RCU stall.
With it, all 20 cases pass, with no KASAN report and no stall. Malformed
PI is rejected without touching memory outside the PI buffer, and valid
PI still works: 1 and 4 blocks, a buffer crossing a page boundary at an
aligned offset, PI split over two descriptors, WRPROTECT checks with a
good and a bad guard tag, and reading stored PI back.

I also ran it on bare metal: an x86_64 box with a distribution 7.3.8
build whose drivers/vhost and drivers/target match v7.3.8. Only the
cases whose out-of-bounds accesses stay inside the test's own hugepage
ran there, so no iblock. Three module sets: stock vhost_scsi and
target_core_mod, both rebuilt from v7.3.8 without the series, and both
rebuilt with it (patch 1 with the label renamed). Stock and rebuilt
unpatched behave the same, failing 4 of 11 on fabric and 1 of 4 on
fileio with PI, so WRITE with WRPROTECT=0 is affected on that stable
kernel as shipped. With the series everything passes and dmesg stays
clean.

With both patches, malformed requests are dropped by patch 1 like any
other vhost-scsi mapping failure and never reach the target core. Patch
2 alone, with vhost-scsi unpatched, also passes all 20 cases, and
malformed requests then fail with CHECK CONDITION.

Not tested: architectures other than x86_64, a real guest driver with
QEMU t10_pi=on (the frontend stands in for it), and real PI hardware.

I'm not posting the reproducer here. I'll send it to the maintainers
privately.

Tool disclosure:

This work was assisted by an LLM. I reviewed the series and the test
results, reproduced the problem under QEMU/KVM and ran the test on bare
metal myself, and take responsibility for the changes.

Paulneja (2):
  vhost-scsi: reject misaligned T10 PI segments
  scsi: target: reject malformed passthrough protection scatterlists

 drivers/target/target_core_transport.c | 33 ++++++++++++++++++++++++++
 drivers/vhost/scsi.c                   |  8 +++++++
 2 files changed, 41 insertions(+)


base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c
