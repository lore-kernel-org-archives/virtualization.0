Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797216330;
	b=GTSYnNfSvOOEs/XHNpwCj/Tda6N0+5KL4pBsWTLDjeFQPaOKao5cwiGCove72QCxlCb0
	 uQMOUrMBDJ3te6WMNDOqQ5kAV3AgtypuzI/zrAlPhRAbuzAhWylhYGMMSmMKYE9Inh7mi
	 alEqNW82bMljimvFS5Ov2p6wCashGsAGxTIqRRvc/SMVBjIKqnKlj1Oihp53a8tdGNf42
	 c2IZ8+dxZqT+GF39o20ZH5vxAYtEfgadUw8fmBencdMCZDCUFEEw1HqYnTRrzb27AVDNC
	 MglMvmZarpK6oTHXrjuDc2U3zFxBGADH0qT8J0A2mkbaiZ4HJpzJXN49/WkG4HH2hsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216330;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hUdk1r/TUTJ/IP53pMIp0cFBdenfFhIHWZnLsa3ueGk=;
	b=uNOwRZ38zYJZ6F3u+wD8BRRYNwGt3iXZ4rQu7xWmy+iE2BwOVbNCsqLZL+7KU+Pi0zsz
	 OOrEhC9hj1DaLlwkSvrAGqn1OGTsSea3XPPq/WZC4OsOwC9NhawgPhqV//wsbzEVvnKBo
	 mSLFL3zQ5dbnN1g3dJMQXM2kJZohTdPHgdWWM48LGYxVuOFjCkQoyiJpkoyShhcQpSlnB
	 2jXyw4SPtagflLjti2BjLbIVYoPrMTGOa87FQzMMZqLOW6rja2N/lktTi3Jn5e8l39vr0
	 sjQCXqfLGGTKQ0gIXZ7LrpTQc4ViDxSHEoswnhyHMetRWXf8YWYXgZUHP4THQuSqGaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SRe2htrw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEEDA606A32E
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 02:45:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SRe2htrw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 266741F00936;
	Mon, 14 Dec 2026 02:45:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216330;
	bh=hUdk1r/TUTJ/IP53pMIp0cFBdenfFhIHWZnLsa3ueGk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SRe2htrw4HQuzMmiYz2RM8kgIWHMW/3/rsMVGoBM0i4YP1yDNY6IOkVHD16rLmBGS
	 LAn2LsU2+1PAP+K5F0jRHRMdQomPhxxQhIzrKLZzAHdqmkUd9nE5JUHceVFHApvVrW
	 mcmF45J7u5rcfV8OIud9GdLgDaqo65f9xtkI5QfwsDTB9O6WBK3XECDTGw1/LSLR3W
	 kyVEduPedr2802InKPLtNcHR8Gtq1cszZhnmkh8C9RMppQRyW7tuPPzt8cZ4QIIxOF
	 F2QjWt7kFon7/3e2eUQOa4Jkj71zArfX/V9yqhtwOJOrFfCMHdI8ffUqAf4N3+gpjh
	 NoHTmKPn6dPnw==
Message-ID: <sashiko-outbox-267698@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] virtio_console: treat the ports as unplugged after a
 failed restore
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mingbing Zhai" <zhaimingbing@cmss.chinamobile.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261214023313.477-1-zhaimingbing@cmss.chinamobile.com>
References: <20261209071029.1626-1-zhaimingbing@cmss.chinamobile.com>
 <20261214023313.477-1-zhaimingbing@cmss.chinamobile.com>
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
Date: Mon, 14 Dec 2026 02:45:29 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] virtio_console: NULL deref in unplug_port() on remove after
  failed restore
- [High] virtio_console: subsequent restore leaves port->portdev NULL on
  live ports
- [High] virtio_console: NULL deref in resize_console() on HVC open
  post-failure
- [Low] virtio_console: unlocked plain port->portdev store in
  virtcons_restore()
--

commit 08f63dc27b5969dc47bbea4def86d732a8705312
Author: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>

virtio_console: treat the ports as unplugged after a failed restore

This commit marks ports as unplugged when virtcons_restore() fails in
init_vqs(), makes remove_vqs() and virtcons_freeze() handle NULL virtqueue
arrays, and adds a port->portdev check to port_fops_splice_write().

> diff --git a/drivers/char/virtio_console.c b/drivers/char/virtio_console.c
> index 69046ae583ba0..80aee982d371a 100644
> --- a/drivers/char/virtio_console.c
> +++ b/drivers/char/virtio_console.c

[ ... ]

> @@ -2245,8 +2256,13 @@ static int virtcons_restore(struct virtio_device *=
vdev)
>  	portdev =3D vdev->priv;
> =20
>  	ret =3D init_vqs(portdev);
> -	if (ret)
> +	if (ret) {
> +		list_for_each_entry(port, &portdev->ports, list)
> +			port->portdev =3D NULL;
> +		portdev->in_vqs =3D NULL;
> +		portdev->out_vqs =3D NULL;
>  		return ret;
> +	}
> =20
>  	virtio_device_ready(portdev->vdev);

[Severity: High]
Can clearing port->portdev while leaving the ports linked on portdev->ports
cause a NULL pointer dereference in unplug_port()?

When virtcons_restore() fails, virtio_device_restore_priv() leaves the
driver bound.  On a later unbind or device removal, virtcons_remove()
iterates portdev->ports and calls unplug_port(port), which immediately
dereferences port->portdev in spin_lock_irq(&port->portdev->ports_lock).

[Severity: High]
Does a subsequent suspend/resume cycle leave port->portdev NULL on live
ports?

After a failed restore, the next virtcons_freeze() returns 0 on
!portdev->in_vqs, and a following virtcons_restore() that succeeds in
init_vqs() calls virtio_device_ready() and refills the virtqueues without
restoring port->portdev =3D portdev.

Incoming data on a closed port then triggers in_intr() ->
is_rproc_serial(port->portdev->vdev), causing a NULL pointer dereference
in hardirq context.  The send_control_msg() calls in virtcons_restore()
also silently no-op.

[Severity: High]
Will opening an HVC console after a failed restore hit a NULL pointer
dereference in resize_console()?

Unlike unplug_port(), this error path clears port->portdev without
removing console ports from pdrvdata.consoles or calling hvc_remove().
Opening /dev/hvcN runs hvc_open() -> notifier_add_vio() ->
resize_console(port), which unconditionally dereferences port->portdev.

[Severity: Low]
Should port->portdev =3D NULL use WRITE_ONCE() and take port->outvq_lock?

Under no_console_suspend, put_chars() concurrently reads port->portdev
via READ_ONCE(port->portdev), so this plain unlocked store is a data race
under KCSAN and breaks the port->outvq_lock contract used by
unplug_port().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214023313.477-=
1-zhaimingbing@cmss.chinamobile.com?part=3D1
