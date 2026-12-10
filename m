Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874480;
	b=YC2DZEpr4B6aApuyEwpeHd1eSVE+Xjx+7bBQtVozGQ5ha7l55dINwaqFU9dCN7al9v72
	 rKfNZpDajYBFv81M/ZlU7I1VPEx5+sWzZXEE4lde7jOoPayCZGu5/9Ay38xsNNf5kMb6C
	 6T1SPIAUjfFnMTCEefIQz4u6AcLQErwUruRr1fofqU5MvAby4x00+jYBlKYKCZKAhDBrD
	 m/Mz7rkAfrYQjYWPPWlZjJXdLEiM4XMJfCG+MzBkNEzeFPvb2e5nFj2ykcDaOcMJ2V5BC
	 L6gfAMfFRxDxrpVWsXHTaC1lFcvGX7Db1hGXCCptZs3/cIpGFSxHqjmrFf6fqbLzXXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874480;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=l7mkDTm2Fypzwpeu5SSc2RaXdiPsu6iRe7tXHh/uido=;
	b=zc2GyscTLOxSP0VFjqfdQNnEF54b4kseYciJOtF5vdhTAORwZ5sbKC9WxiWEVt3y/Rqb
	 5tCbyeCLLG30Pd6/CqhUaHc7CojYBvspDYrhA0BnlvgIOCEu9CVqAYqzAuIJpyi8R1y5b
	 rePJzFd3UYh2W11LYsOF9Ym1ydwfpi+BAXmlcUJtm8+yItYFy3NfBTrnUYQI+zFxqHibk
	 71hpO6+EBoIHFW4iLYbPVCg4c6O/tdl8xbpF6JYOoN2MXj+lv1UH3Y0BMif985QD5/KDO
	 hdzXkiR46bgPmXVEhTb88y9fpH3kooo32tjGmzUPKan3GERXbTe00TKS3vZ7cK4HyKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=me78d1Xc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8F10606A31A
	for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 03:48:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=me78d1Xc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D3DD1F00936;
	Thu, 10 Dec 2026 03:48:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796874480;
	bh=l7mkDTm2Fypzwpeu5SSc2RaXdiPsu6iRe7tXHh/uido=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=me78d1XcJGtqV9HvcdKnTA++xu9E2NCJa5bbcnmZEGe74qwTEoFgFvTgAQ0w6Fxpm
	 yqMvHIu/yjiXrV9MwanO97YchRTjCTxS/KccXWoqm4ly4zWkHy+yWcpqFmWHECiflm
	 RP8FshyINe0Wtl12zk+Gd7Xle832ITyTavk1r4Sk2icRTDVQfIcOdTrDoFvix99tkO
	 1VZ5vPCNPrPKTNsUAhePB5WFjT1obDzVbimGywuTLBZuoO5P4uhVx/YWmt9iYWJXSp
	 joY4MqO8AQEg8Imu1htYHA5VIqPtsQFnMZ6qIWVLWwJfTtLlAHlTjWlDh0tTZ8M+9h
	 77Flm0snY1M4g==
Message-ID: <sashiko-outbox-260108@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] virtio-balloon: extend stats with composition and psi
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?R3JlZ29yeSBQcmljZSAoTWV0YSk=?= <gourry@gourry.net>, virtualization@lists.linux.dev
Cc: "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261210033414.3591225-1-gourry@gourry.net>
References: <20261210033414.3591225-1-gourry@gourry.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 03:47:59 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] virtio-balloon: update_balloon_stats() emits zero PSI stats
  when PSI disabled
- [Medium] virtio-balloon: workingset refault stats expose guest
  PAGE_SIZE page counts
- [Medium] virtio_balloon: unlocked psi_system.total reads in
  update_balloon_stats()
- [Low] virtio-balloon: workingset refaults clamp to zero past LONG_MAX
  on 32-bit SMP
--

commit d9a024202a3bd1205a9195c4e4bdf237b197975a
Author: Gregory Price (Meta) <gourry@gourry.net>

virtio-balloon: extend stats with composition and psi

This commit adds 11 new statistics tags to the virtio-balloon stats
virtqueue covering memory composition, workingset refaults, and system
PSI totals, and exports psi_system for modular builds.

Link: https://lore.kernel.org/all/20260513165006.2790857-1-gourry@gourry.ne=
t/

> diff --git a/drivers/virtio/virtio_balloon.c b/drivers/virtio/virtio_ball=
oon.c
> index b30a0ca262926..8b2dc68c46fed 100644
> --- a/drivers/virtio/virtio_balloon.c
> +++ b/drivers/virtio/virtio_balloon.c
[ ... ]
> @@ -417,6 +419,37 @@ static unsigned int update_balloon_stats(struct virt=
io_balloon *vb)
[ ... ]
> +	update_stat(vb, idx++, VIRTIO_BALLOON_S_WS_REFAULT_A,
> +		    global_node_page_state(WORKINGSET_REFAULT_ANON));
> +	update_stat(vb, idx++, VIRTIO_BALLOON_S_WS_REFAULT_F,
> +		    global_node_page_state(WORKINGSET_REFAULT_FILE));

[Severity: Medium]
Should VIRTIO_BALLOON_S_WS_REFAULT_A and VIRTIO_BALLOON_S_WS_REFAULT_F
convert their values with pages_to_bytes() instead of reporting raw
guest page counts?

workingset_refault() and lru_gen_refault() increment these counters by
folio_nr_pages(folio), not by event count.  Because the host does not
know the guest PAGE_SIZE, the same volume of refaulted memory differs
by 4x to 16x across 4 KiB, 16 KiB, and 64 KiB guests.

Converting them with pages_to_bytes() and documenting them in bytes in
include/uapi/linux/virtio_balloon.h would match the other page-counted
balloon stats and avoid locking in a page-size-dependent UAPI.

[Severity: Low]
Can global_node_page_state() clamp WORKINGSET_REFAULT_ANON and
WORKINGSET_REFAULT_FILE to zero on 32-bit SMP guests?

Both counters are monotonically incremented, while
global_node_page_state() clamps negative signed long values to 0 under
CONFIG_SMP.  Once refaults pass LONG_MAX, the stat sticks at 0 for the
next 2^31 increments; global_node_page_state_monotonic() avoids this.

> +
> +#ifdef CONFIG_PSI
> +	update_stat(vb, idx++, VIRTIO_BALLOON_S_PSI_MEM_SOME,
> +		    div_u64(psi_system.total[PSI_AVGS][PSI_MEM_SOME],
> +			    NSEC_PER_USEC));
> +	update_stat(vb, idx++, VIRTIO_BALLOON_S_PSI_MEM_FULL,
> +		    div_u64(psi_system.total[PSI_AVGS][PSI_MEM_FULL],
> +			    NSEC_PER_USEC));
> +	update_stat(vb, idx++, VIRTIO_BALLOON_S_PSI_IO_SOME,
> +		    div_u64(psi_system.total[PSI_AVGS][PSI_IO_SOME],
> +			    NSEC_PER_USEC));
> +	update_stat(vb, idx++, VIRTIO_BALLOON_S_PSI_IO_FULL,
> +		    div_u64(psi_system.total[PSI_AVGS][PSI_IO_FULL],
> +			    NSEC_PER_USEC));
> +#endif

[Severity: Medium]
Does this report all four VIRTIO_BALLOON_S_PSI_* tags as zero when PSI
is disabled at runtime via CONFIG_PSI_DEFAULT_DISABLED or psi=3D0?

When psi_enable is false, psi_init() enables psi_disabled and returns
before group_init(&psi_system), leaving psi_system.total permanently
zero and psi_system.avgs_lock uninitialized.  A host controller then
cannot tell disabled PSI from zero pressure and may over-inflate.

Standard PSI consumers such as psi_show() check psi_disabled first;
omitting the four tags when PSI is disabled at runtime would match the
CONFIG_PSI=3Dn behavior.

[Severity: Medium]
Can reading psi_system.total[PSI_AVGS] without psi_system.avgs_lock
race with collect_percpu_times() and return torn or inconsistent PSI
totals?

CPU0                                  CPU1
update_balloon_stats()                psi_avgs_work()
  read psi_system.total[...MEM_SOME]    mutex_lock(&group->avgs_lock)
                                        collect_percpu_times(...)
                                          group->total[...][s] +=3D ...
  read psi_system.total[...MEM_FULL]  <-- data race / torn u64 on 32-bit
                                        mutex_unlock(&group->avgs_lock)

collect_percpu_times() updates the 64-bit group->total[PSI_AVGS]
fields with plain +=3D under avgs_lock.  Since CONFIG_VIRTIO_BALLOON
allows 32-bit SMP, unlocked u64 reads can tear across 2^32 ns (~4.3 s)
boundaries and trigger KCSAN data races on any SMP system.

An intervening update between the some and full reads can also report
full advancing past some, and skipping collect_percpu_times() leaves
PSI totals lagging live vmstat counters by up to PSI_FREQ (~2 s).

Since update_balloon_stats() runs in sleepable process context,
kernel/sched/psi.c could export a helper that checks psi_disabled,
takes psi_system.avgs_lock, calls collect_percpu_times(), and returns
a consistent snapshot instead of exporting raw psi_system.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210033414.3591=
225-1-gourry@gourry.net?part=3D1
