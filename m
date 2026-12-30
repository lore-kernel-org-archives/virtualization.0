Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798594137;
	b=t+t07eG6sWctqQYM4ePJIEguq3tAGOcEzQo5qAbswOZhKx13cHioCMZnyyySKgD73lq2
	 eDc4lri5KtA+izDZCrMZPr+dBMfLflqssqJ2xZs5hnqdlJ5a06isfWfTAbf9BpvpsJgkU
	 fSXF9LwacdvdHdKr6i7938uJok1pHJycFEEhTpWgvW+MGszgMJYwZcWtmioVfLcoAJH/x
	 rZmi2YlH+9JWHzNya/TNADOa7E+Vgx/ULU2pm5C+9ZWbKD8yevBFILxczBWipkp+RFn6T
	 6U5BvdKac7iHOidUyvGdKmMZP6bEQAhgG5UfOHc7GwlrzSPJZKmwbLr1NNvBfeJPHUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798594137;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=whTOakL4bVACbLI8q0g2SoOJv3eFhWpbLJvPCjleOmM=;
	b=YjZhMeZ5393mwWSboNK+Gk7EDRZTB82d4lhim9mqp0trf5mCSn5pAEpxKkpS/hGN1KtM
	 GwX5+W2cQklbPo5O+BbWRZo1PSURi5TmfyLl8xV/oVSKA2iji/to5FdBh0a2v0FlEeXSm
	 zpMvpja+IV66drnBtDsRkef6aUHT8jL4UUD5ij4IwX2JoVNhfvq8pshyN0tnXQXcrXeDK
	 U0mF29gQ78Z8m7uxb0Lu2fepgPZvdH4DxAdN4KGLHarRX99X6H/BWidlac15UFJLl38Ln
	 CrF2C4a7ddkvZZO60my3iwsjzMBDEhSCApxr3VPxZ1LPAcE+qPTH6JRto7GkKkKo/9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hNMRtNWQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 357D0606A31F
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 01:28:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hNMRtNWQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2CD01F000D9;
	Wed, 30 Dec 2026 01:28:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798594136;
	bh=whTOakL4bVACbLI8q0g2SoOJv3eFhWpbLJvPCjleOmM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hNMRtNWQW3NTmmbmvSwtMj4GdS06p/UcFCbFGPCMH4NYYkw+4ciJr7oaftQcv2qgi
	 kGO0IGPJmVec1f+OkewuRTLRMny47/Sp2ISMmOrp9NAMEJVfLdQMukBy8hSkGdAL/K
	 TMKshVvk9fSONlzVfEggmKmDtchl5m+MsU+pKg81CiFvf80/dfLhKzaijbGWredqjA
	 x6P5PWibK+/P61CiqocJb35wLp6p3JQj0TFP2IzExVEl3CKZkXASC9CDLGj2mipdBO
	 /HMmnlnWzhHNGR2H9IYPJxzkpt58exZ48xmZfVAfALnZYt/CO0XbWBeth/7RqNkehb
	 DeJ3ujkaB2spw==
Message-ID: <sashiko-outbox-292227@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] virtio_balloon: only collect stats when a buffer is
 available
Reply-To: sashiko-reviews@lists.linux.dev
To: lirongqing <lirongqing@baidu.com>, virtualization@lists.linux.dev
Cc: "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261230012317.2255-1-lirongqing@baidu.com>
References: <20261230012317.2255-1-lirongqing@baidu.com>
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
Date: Wed, 30 Dec 2026 01:28:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] virtio_balloon: missing Fixes trailer for stats_handle_request()
  fix
--

commit bb9240a801ee7df38d6f956364c1f2499349f1ef
Author: Li RongQing <lirongqing@baidu.com>

> virtio_balloon: only collect stats when a buffer is available
>
> stats_handle_request() snapshots vmstat and meminfo before it looks
> whether the previously queued stats buffer has been completed.  If the
> host asks for stats while the work item is already running, the second
> invocation finds no completed buffer and returns immediately, throwing
> the whole snapshot away.
>
> That snapshot is expensive: all_vm_events() takes the global
> cpus_read_lock() and sums counters over every online CPU, while
> si_meminfo() and si_mem_available() walk all zones and the block
> device list.  It also writes to vb->stats, which at that point is
> still owned by the device.  Fetch the completed buffer first and
> return early when there is none, so no work is done and the buffer is
> not touched unless the driver owns it again.
>
> Filling vb->stats before virtqueue_add_outbuf() is unchanged, so the
> buffer is still filled before it is re-submitted.
>
> Signed-off-by: Li RongQing <lirongqing@baidu.com>

[Severity: Low]
Since this fixes writing to device-owned vb->stats before
virtqueue_get_buf() reclaims it (introduced when virtqueue_get_buf() was
moved after update_balloon_stats()), should this include:

  Fixes: 9c378abc5c0c ("virtio-balloon: fix add/get API use")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230012317.2255=
-1-lirongqing@baidu.com?part=3D1
