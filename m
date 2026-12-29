Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798577477;
	b=QbguNsZMSt94FlycTe1EoBtU1RTq65LfGLGmJhwcPF1GDrhkijLdpeStvzwamqRw/RLs
	 NOmM1BzgAGlNGEuyj4eYnU6rh+T67un8fZGNIFKTDubDEJPE8VGUR6Qk09Weq2mwte7qX
	 VAUKafDuK+IHB8IBePFfF2ZEwnT2JCCP3BqupIxwGSzTj3PILTvZA5hUxRszoBXMWwuUx
	 PrZmhC1gch15jhDL3GtQZoMvYVYvxcdZqUiIjRSn9l1fU02G6dZIrKUfQ39V0q8NFYUuv
	 G4JIDFouji1//VWhwd55AuR2sEYe/FiUyrQwSbP98mrrEoVyNOH91N90nGD0fW3ueIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798577477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aIlllHnG38U3z9ntai1wQZnbXGo3oUUVM3y9WScVFS8=;
	b=q4Fnm3fUNKRp1nzmxd7txs+Hs1bCx4c1bo+QiRcwwo6+7AfkwZChdWbk7Y5HmLIbyKzY
	 rYphSXBWKAk2THC7jqlPPpH268FjNEfVA1rEZFthipEjQ36Ua50oX9b5UcyuAbgaz0D0d
	 qaADPPO8mqcJnX79/ct1kSqR8gHmJgpUTLasI788214veyCli1Ih/Ltczx/mcMQ7byrv3
	 4Q7rHieZqFRbJlYoFUlJ9aY7zfW96w/bEHobd4pqt9xl+MCU34BtbbAjzzi9Kg3WYEtGh
	 Yy46dF5t5EevLUvnSQj0oU0mgHMb0uTuF43WpSNjZTI4Sd4pM+qQPkbEUlqe3GZyDnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HOFmnR5Q;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC27606A31F
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 20:51:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CC27606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HOFmnR5Q
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38ab58f2d41so15623551eec.0
        for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 12:51:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798577476; x=1799182276; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aIlllHnG38U3z9ntai1wQZnbXGo3oUUVM3y9WScVFS8=;
        b=HOFmnR5QUEsdakdjtnl03r28mF1g74+phNadTWe4QAu+bEoKNY7e1hxQmcgX5SIlvF
         2awrQC6EBKX+0Jdd5nkvK2c1LjwweVyt1uwFGl5sKr4aTC+DpHqge+axV3vlkwquneop
         tbrqdH48PemWXairz6UUZXCevUd4RXmVfYgFJfTGaAlJUe57e+4EUKqxCIFqZCR+oyda
         asvZ3cK/65g4JVKFF6chvSU2RLOyZbUPjwAwd+4UxJFQeK8bFl0vT2WFYpzfTRdVSwwi
         eDwVBrUkzIAVxLzgPmtNEbdLRQmNEJUibWciesPALB5Vr2hWIJezdAJmSJHzzJFpSXuL
         MHxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798577476; x=1799182276;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aIlllHnG38U3z9ntai1wQZnbXGo3oUUVM3y9WScVFS8=;
        b=KqWvC43YYk4gMVUt7shEBtr7+6D8BVfn5z99O4ZCoGOCmTCavfPpNwgWqPLY+8YUpY
         tgiSa4bah8895AsXyr3reO4dVjdMfgAJwHUtCUW/fSsn2AxrEBx9g+rLZ1Zv0F4zsdWC
         wfQNZkX3EM8pd+VsEA/I0sMkLIyhyK6O39XXTuXB3yguLfiIwAV2kEsKUszHR/DpT/cz
         /HNKJrPvpZTEOEmvMadQuBpk6RUJd4atYQArSq4rfd22qRYRHmLGRxWfBgwc0YeAIYNS
         6RL8BTi7df93+mctiRQB6J5PTKZdqDzOBozPhfjLpBBD79ls+qvI6nvcf9qh41PSzdbs
         ffmA==
X-Forwarded-Encrypted: i=1; AL+hErGsdzcwiqhlHXrv61IrAB3+FB32K/9JgVf8yE8ZJAaVrFFOyPBo8Z2My+WNgD0pcJBVJgWoyx544Y1LOifSzQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHlU6X/ZCNpXF0mlRczonwuLmXNVGrC1MBjFfjQAVZdx6zHeTjw
	zCLjXMedqezznaP+tMJwQ+p2zoJbWt8JCv1eWwk4X0DbXS5fXRvYGMdj
X-Gm-Gg: AZFdTZfNe9BdkPEcGLfUMqhiopqbC1+nJjW60OuUxlscd6+qCRTThOOn5remCGI75Rw
	T9q2FZpTmI0mVdYPGeETbkeo/6Vrv4r7em6JYs6SFfsVevszBu+bg3UsrEPGMh0thfZjOFgsVvN
	LWZ4RDKx5lqISo6gRgY42RunztmLQ4/iTBu1b9Txia1PM38zibqRtajz9Qe2mu8NjPBs3B2/U6H
	1XUVmnOr0I8bBDxadkM0CCNSonEfSJZfNylSt7kZkMnQ7OFJLlnoYsgKtH+VSFehYM4gBv6Si9W
	muDxIC4QcPbnFssk8NwweSctxcL1Rj0hZI21MGVByIhXBLttIEehMPNm2QinoHbAFG6qz9xBDW6
	V26KjIpIcWEmhz1jG427GpvyluZJY6FQCK/e/KmWg2iPqbNBseydwXyWLalezX/dSYS3b/T6drn
	MiZ2Li4+jpKsBM7lhMhucxSf8YdK3y96Zqsufb4/3Ixe9DnI6JvRFTa/+bKOkl58/wEu80jbmbN
	Yu9hTfU8Zxc8iqcLGyZEaJLBTaoyMmN9tqEQdvou6ITxhLtY3n778fcOcX+1gftFM+ROQsgTGoF
	8LEIgAGGyGzsp1247eAHfBSCJtvNlgYaC3upedgoTyjBlmeZLGdOgPsbFZUPR+a1u0pkJfKSjmC
	sJYQQqE8LLH6N
X-Received: by 2002:a05:7300:80d0:b0:38d:9b2:6eb4 with SMTP id 5a478bee46e88-38d09b2715fmr30733567eec.1.1798577475525;
        Tue, 29 Dec 2026 12:51:15 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm33117185eec.17.2026.12.29.12.51.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:51:15 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: airlied@redhat.com,
	kraxel@redhat.com,
	dmitry.osipenko@collabora.com
Cc: gurchetansingh@chromium.org,
	olvaffe@gmail.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	simona@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wahid Khan <wahidzk0091@gmail.com>
Subject: [PATCH v7 0/4] drm/virtio: fix failed resume and suspend races
Date: Wed, 30 Dec 2026 02:21:02 +0530
Message-ID: <20261229205106.3376485-1-wahidzk0091@gmail.com>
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

Patch 1 is the v3 patch, extended. A resume which fails leaves the driver
bound with pointers to freed virtqueues, which an unprivileged client of
the render node can then use. Patches 2 and 3 fix older problems on the same
path which the reviews of v3 pointed out. Patch 4 makes the ioctls fail on a
device which did not come back. Patch 3 is now in the DRM core.

v6: https://lore.kernel.org/r/20261229194259.3341229-1-wahidzk0091@gmail.com
v5: https://lore.kernel.org/r/20261229184237.3310076-1-wahidzk0091@gmail.com
v4: https://lore.kernel.org/r/20261229170049.3268035-1-wahidzk0091@gmail.com
v3: https://lore.kernel.org/r/20261229092616.2927058-1-wahidzk0091@gmail.com

Changes since v6:

 - 1/4: if a capset request is dropped after its cache entry was added,
   return the error and stop using the entry.
 - 3/4: release the state in drm_modeset_unregister_all() instead of
   drm_atomic_helper_shutdown(), which not every driver calls. The Fixes
   tag now names the commit which added the reference. New title.
 - 4/4: fail modesets which use no plane too, and check handles opened on
   imported buffers.

Changes since v5:

 - 2/4: check for free space under RCU, not under the queue lock.
 - 3/4: release the suspended state in drm_atomic_helper_shutdown(), so
   that it is not left to each driver.
 - 4/4: fail display updates and dma-buf exports too.

Changes since v4:

 - 1/4: sync a dropped transfer through the drm_device's parent, as
   vgdev->vdev may be gone after unbind.
 - 2/4: wait for the workers before a queue is stopped. v4 could lose the
   release of a resource on a normal suspend.
 - 2/4: wait for running kicks before the device reset, not after it.
 - 2/4: drop the unlocked looks at the virtqueue pointers which a stopped
   queue covers, and make virtio_gpu_wait_queue() static.
 - 4/4: fail opening a buffer handle too.

Changes since v3:

 - 1/4: a resume which failed now stays failed. v3 let a later suspend and
   resume bring the device back, although the guest and the host no longer
   agreed about which resources and contexts existed.
 - 1/4: end the waits of dropped commands. mmap() of a blob slept forever
   and blocked the next suspend. A UUID request would do the same.
 - 1/4: do not cache a capset which can never become valid, give the pages
   of a dropped transfer back to the CPU, keep the panic handler out of the
   missing virtqueues.
 - 2/4, 3/4, 4/4: new.

Not handled here:

 - obj_restore_lock can be used after mutex_destroy() when an object is
   freed after unbind. That is older than this series and is already
   addressed by other patches on the list.
 - Bin Luo's "fix teardown workqueue UAF and unplug BO leak" also releases
   the objects of dropped commands. I will rebase on it if it goes in first.

Tested with KASAN and lockdep in QEMU on virtio-gpu and virtio-gpu-gl, with
failslab failing virtio_gpu_find_vqs() during resume, and with hibernation
without the fault. The lost release was reproduced with a debug patch which
holds back a completion: v4 dropped RESOURCE_UNREF in 3 of 3 runs, this
series in none of 3. The other races closed by 2/4 were not reproduced, and
the UUID, panic, PRIME import, dropped transfer and dropped capset paths are
checked by reading the code only. Patch 3 was tested with virtio-gpu only.
