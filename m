Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304585;
	b=nL7D4b8sir6Uws3mnjTyXVfrgBKkx1ZW88vVkwM0nPF6T+2/2Sycl52RIKbrNwAdjMsU
	 XxB8dFSfJoAnxTef50wPvGHurGXvnG6wwzsQwQh22PDyJPUG360XRH+9s9n8vQ8BSTaK6
	 zJSBV0UmUT7uucegXTtSbfw9QQYl8igTS1gOsEJBBzOil4qP0hKFsdtASlxKQ34gr4InQ
	 jfuvAAW3oD2wZW/nl2Uv3Svv9s4B55OAfmby4oReSm/NjX6hNXGD/qB5T/Y8qOLTCX+dg
	 Itmp/9NnQ+aSmYBdi5LQZ6u/b41Gn3VfXiyy8dDIxnNZ4mPB31/YAkg4l5o9AohRB1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304585;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EK6sBR5DdiDBcGWXAfyDge96yrv9fW76zS31FprydrA=;
	b=A4clpn4r+PPQuceQLqhuaZvLrBhWW9cnJ6dnlwhhEaYpdvSIb1VgDgSpsYLkIJcrJYO8
	 3DtrXBlYKdU4BVkMLe6k9iEtCkmJFcV/GpuCTy3WUqEmw2zNW0NBnptyDv2d+u4JIkOhR
	 ePW/Uh4g4ssrjYpKutsudSrvZuL2C1viWZQCjx2Ka6HdNeiKmM92yc4K+7vdh48pjwbjE
	 e02rtxmkXvRzeeYo2JXgoVjLrvjNYWiVTZ3dr7N4mbTBxYx1s3qL9IhKv7G+z8ypBf6p2
	 MM1RrCSsG4UZELKEAjygprnZQ341SQLueYtVS95tcMLOynYdpNPnDK6StbbIL42gKEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W6Vwzh1L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD28606A31D
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 03:16:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W6Vwzh1L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE45E1F00936;
	Tue, 15 Dec 2026 03:16:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797304585;
	bh=EK6sBR5DdiDBcGWXAfyDge96yrv9fW76zS31FprydrA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W6Vwzh1LCEHuGFc/h/gLCxKMyhoYLx89iBWzclh/NPE/Kzcw5BHPVfdQ2ghE0wIHF
	 3qU/y/gyxjHfcIsLhCKnf/sSDDkhXKlL8ggwr4wNDvM7Kz9CBYKSOYkk8WhPuwJ61N
	 CVmQMU3gPp82tG1z3207FsIaoFDwY9l+HDA5eKlV6C07Ky3n6/hLtQxV5iDmrrnLQd
	 MQyfyg9IXhXfFPM/ocukATZrZEuELyIAwoEHBMoLcPpckNPtDmvwFazho2rctm3Dn0
	 Y5DhCeEQDPUl1Y6Cxcy2PILyjYTXzFLvUYFsHn6kNpH9IsHJi2VY8v0YuUSaJcAsVZ
	 Dxs2ob3+vtV4A==
Message-ID: <sashiko-outbox-269907@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] virtio_console: treat the ports as unplugged after a
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mingbing Zhai" <zhaimingbing@cmss.chinamobile.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261215030407.370-1-zhaimingbing@cmss.chinamobile.com>
References: <20261214023313.477-1-zhaimingbing@cmss.chinamobile.com>
 <20261215030407.370-1-zhaimingbing@cmss.chinamobile.com>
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
Date: Tue, 15 Dec 2026 03:16:24 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] virtio_console: dangling port->in_vq UAF in get_inbuf() after
  failed restore
- [High] virtio_console: dangling vq UAF if restore fails before
  virtcons_restore()
- [Medium] virtio_console: virtcons_restore() enables device before
  re-plugging ports
- [Low] virtio_console: commit subject line is truncated mid-sentence
--

commit d8053802838fbca35474007d723325193ade4a96
Author: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>

virtio_console: treat the ports as unplugged after a

This commit marks ports as unplugged by clearing port->portdev when
init_vqs() fails in virtcons_restore(), re-attaches them on a later
restore, and guards paths that dereference port->portdev or tear down
virtqueues twice.

> virtio_console: treat the ports as unplugged after a

[Severity: Low]
The subject line looks truncated mid-phrase after "after a".

> diff --git a/drivers/char/virtio_console.c b/drivers/char/virtio_console.c
> index 69046ae583ba0..9cc7dd98165b9 100644
> --- a/drivers/char/virtio_console.c
> +++ b/drivers/char/virtio_console.c

[ ... ]

> @@ -2245,12 +2260,18 @@ static int virtcons_restore(struct virtio_device =
*vdev)
>  	portdev =3D vdev->priv;
> =20
>  	ret =3D init_vqs(portdev);
> -	if (ret)
> +	if (ret) {
> +		list_for_each_entry(port, &portdev->ports, list)
> +			WRITE_ONCE(port->portdev, NULL);
> +		portdev->in_vqs =3D NULL;
> +		portdev->out_vqs =3D NULL;
>  		return ret;
> +	}

[Severity: High]
Does clearing only port->portdev here leave port->in_vq open to a
use-after-free in get_inbuf()?

virtcons_freeze() drains port->inbuf and frees the virtqueues while
leaving port->in_vq dangling and port->guest_connected set.  get_inbuf()
only checks port->inbuf before calling virtqueue_get_buf(port->in_vq,
&len), without checking port->portdev.  Once tasks thaw after a failed
restore, khvcd -> __hvc_poll() -> get_chars() -> fill_readbuf() ->
port_has_data() -> get_inbuf() dereferences the freed virtqueue on
registered console ports (and port_fops_read() / port_fops_poll() hit the
same path on open ports).

[Severity: High]
What happens if PM restore fails before virtcons_restore() is reached?

virtcons_freeze() frees the virtqueues via remove_vqs() while leaving
port->portdev non-NULL.  If restore aborts earlier, for example in
virtio_device_restore_priv() on finalize_features() or
virtio_features_ok() failure, virtcons_restore() never runs, so
port->portdev stays non-NULL and paths like virtcons_remove() ->
unplug_port() -> remove_port_data() hit a use-after-free on the freed
port->in_vq and port->out_vq.

Clearing port->portdev in virtcons_freeze() when tearing down the
virtqueues would cover these early restore failures as well.

> =20
>  	virtio_device_ready(portdev->vdev);
> =20
>  	list_for_each_entry(port, &portdev->ports, list) {
> +		port->portdev =3D portdev;
>  		port->in_vq =3D portdev->in_vqs[port->id];
>  		port->out_vq =3D portdev->out_vqs[port->id];

[Severity: Medium]
Can calling virtio_device_ready() before re-attaching the ports trigger a
NULL pointer dereference in in_intr()?

After an earlier failed restore, ports have port->portdev =3D=3D NULL while
retaining stale port->in_vq pointers.  On a later successful restore,
init_vqs() can allocate a new virtqueue at a reused address matching a
not-yet-updated port's stale port->in_vq:

CPU0                                  <hardirq>
virtcons_restore()
  init_vqs()  (reuses freed vq addr)
  virtio_device_ready()
  list_for_each_entry(...)
    /* port N still has portdev=3DNULL,
       stale in_vq =3D=3D new vq */
                                      in_intr(vq)
                                        find_port_by_vq() -> port N
                                        is_rproc_serial(
                                          port->portdev->vdev)
                                          <-- NULL pointer dereference

Inside the loop, assigning port->portdev with a plain unlocked store
before port->in_vq and port->out_vq also reverses the publication order
and races with READ_ONCE(port->portdev) in put_chars() and with
find_port_by_vq() reading the vq pointers under portdev->ports_lock.

Updating port->in_vq and port->out_vq under portdev->ports_lock and
publishing port->portdev with WRITE_ONCE() before virtio_device_ready()
would prevent both races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215030407.370-=
1-zhaimingbing@cmss.chinamobile.com?part=3D1
