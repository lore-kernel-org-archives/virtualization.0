Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356188;
	b=wgmQxEKW7wXD3ealmfSemXRFSpF3a+o3T5in3XelssP8A8gLM9Hc43tSS6aL5qbG9Btu
	 pTAt9eqy4tKilvTzBnrBrxOXcYfoJLah8UmE4+DFcaKpwsEH/d6raYk963b44hZTC9jz2
	 UYA8sXI0Qy/0yTaMWFYnKINHYaFcoY75miGsChX4tiMRE7QidsZUncDaYTcNc67r72U0n
	 nEb+e62aROMBwzJQbnax4aR8QQrIBah7xfTvmjOW8lPoldXeS+2/f6hPtC52dMY882y0N
	 Jha7xLcVTR4igapDZjKmgfFAz6jA+6JHucCwkuA8l9NuD5muBoyhjEmnurKM1bHrdyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356188;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=t4CzDrsLsYYaa84wKeSQR9At5+XhxPdCP3za/vhFFyk=;
	b=H3qNJW0R0Q3x+ngf96IDSD7Fjc2XmCdqxrYUd0eVBuKOk5Xj8M4MBFNQx79K85pX5uxv
	 NBkSTdlOIu68cZhS2hV6R9pTG2MwkrqNmah9NTCaptmYD2agTTc8FybG+qDa8grf1pDgC
	 Ewpj9zmvMwfuAxg2gNjo6BGfjHFS2BeSw8vSJhdKroTDAsDTlZEVYbLGcAG4l+LCh0hFZ
	 vzK27c34DZxBgvvzdboeybIvmWrPX59xNE4R3/QGO/QeEEgjPTcIdEji+oucCrq/S3tk0
	 GIST3qlNv4L4EFAU0Q7/Z+qNFAnzb5f6r2Jm0cVKianDzHW2QaTQnXB96ZKeVGpoe9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nXLLGFC/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0138606A68F;
	Tue, 15 Dec 2026 17:36:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nXLLGFC/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 472401F00936;
	Tue, 15 Dec 2026 17:36:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797356188;
	bh=t4CzDrsLsYYaa84wKeSQR9At5+XhxPdCP3za/vhFFyk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nXLLGFC/OhI3kQ1ziSbpkvIvimOz7UuuLnEYkpfbwfxukE1aMD/7DMv+t/tokm+1t
	 gYSLOyvNGEkx0nQXDsdhqnyxRwNbJ3Vlvrm/fX7VWjQCmuV7clZvadJMCjvw7ICtYj
	 pYOpPknQYUcae86jLtGxG+li9IGfxXvxlCINnyGeLzF1H1i6XbEjI52ELX60A99xv5
	 m+eGnj4kWnOHMrIoncrznd+tIIv7is7Uss+UabFSO34ErCNOxLR3ZGRW6PxrzUGgH/
	 1ePnefWAwHubjabIx4DBbAHp0HwE4SWRri5i7ZNsDxULMJS7kYuL1MKbKUCMwoJsqB
	 4AcUXZ1KxJx1g==
Message-ID: <sashiko-outbox-271168@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3 3/4] vhost/vsock: charge the TX worker's
 allocations to the owner in kthread mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jonathan Bastari Thamrin" <thamrinjonathan@gmail.com>
Cc: virtualization@lists.linux.dev, kvm@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261215-vsock-l2-v3-3-5baf349c006b@gmail.com>
References: <20261215-vsock-l2-v3-0-5baf349c006b@gmail.com>
 <20261215-vsock-l2-v3-3-5baf349c006b@gmail.com>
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
Date: Tue, 15 Dec 2026 17:36:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] vhost/vsock: memcg bypass on owner exit/exec in
  vhost_vsock_handle_tx_kick()
--

commit 3bedf7820f8a5f8f2727b0b2a354c71282200dab
Author: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>

vhost/vsock: charge the TX worker's allocations to the owner in kthread mode

This commit makes vhost_vsock_handle_tx_kick() look up the device owner's
memcg from vsock->dev.mm and set it as the active memcg when running in a
kthread worker.

> diff --git a/drivers/vhost/vsock.c b/drivers/vhost/vsock.c
> index 88a310390eb0a..9948cd2314c7a 100644
> --- a/drivers/vhost/vsock.c
> +++ b/drivers/vhost/vsock.c

[ ... ]

> @@ -522,9 +524,21 @@ static void vhost_vsock_handle_tx_kick(struct vhost_=
work *work)
>  						 dev);
>  	int head, pkts =3D 0, total_len =3D 0;
>  	unsigned int out, in;
> +	struct mem_cgroup *memcg =3D NULL, *old_memcg =3D NULL;
> +	bool kthread =3D current->flags & PF_KTHREAD;
>  	struct sk_buff *skb;
>  	bool added =3D false;
> =20
> +	/* A kthread worker (fork_owner disabled) has no memcg of its own, so
> +	 * charge the device owner explicitly, as the vhost_task worker is
> +	 * charged implicitly. This covers the skbs allocated here and any
> +	 * receive-queue collapse done while delivering them.
> +	 */
> +	if (kthread) {
> +		memcg =3D get_mem_cgroup_from_mm(vsock->dev.mm);
> +		old_memcg =3D set_active_memcg(memcg);
> +	}

[Severity: High]
Can get_mem_cgroup_from_mm(vsock->dev.mm) fall back to root_mem_cgroup and
bypass the owner's memcg limits if the owner task calls execve()?

When the owner calls execve() with /dev/vhost-vsock and the kick eventfd
open, exec_mm_put_old() -> mm_update_next_owner() skips PF_KTHREAD tasks
and clears mm->owner to NULL.  Because vsock->dev.mm still pins the old mm,
its shared vring mappings and the kthread worker stay alive.

On later TX kicks, get_mem_cgroup_from_mm() sees a NULL mm->owner and
returns root_mem_cgroup, so set_active_memcg() bills queued vsock skbs to
the root cgroup instead of the confined memcg, bypassing memory.max and
memory.high.

Since vhost_kthread_worker_create() already attaches the kthread to the
owner's cgroups via vhost_attach_task_to_cgroups(), obtaining the memcg
from current instead of vsock->dev.mm would keep the worker charged to the
confined memcg even after mm->owner is cleared.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-vsock-l2-v=
3-0-5baf349c006b@gmail.com?part=3D3
