Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801265;
	b=47vEwiQwFLATRuPPTLEPUvGw/ke0MNLTQazPiw/jpTXuVT4SE1aMsPKxUnOPZDakRxH6
	 HlNoVBQOLfDecZo3VflYzY9Rp+RWw5ZapBHX+l0OX8JTzhz+iAD9hj+DVB57qJCjF1Jnf
	 rmxvW5BiWRS5M47ybEouTWVxR0+FitNhge1LnyicD8na924svO4WJvREPa4bhoTc7NPgT
	 k9S6NPG7qWjCLPnLedWiY7HgIdBm8SaHwMjcuj2GOTZ3J5sl3u82iIe9HQs/zQJzqpqFa
	 mCaAjusex3cgDYeQqV2SKpj5MxAIyOUp2MkezYdKt4kTP/Am5S6WhRcCJOuC2UY3Bog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801265;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ChgizF8rRKB18DY2xO+kUOiEGi7M3R3UQw3uV1XqEfI=;
	b=NQE2dQPLhi6L3BghBtNC1ViPgDndIHEEaMbcYTmuUh4f4FQy8u+thCF+0WXmvr1PFiUi
	 GXRzzumULQH0York5qBKFViq235A803VAv7139c94JveRpLtnYyPdnaIlyZp246eKDogV
	 fTFyphPDcw2K53urGpEvbzLxhsTIYArvtTOPlpgxZ9lWAiSFo8k4PTBZCNbjXg5O8qlR6
	 QDqADpET1l/sKh/FEaunQa0Zha04VII6W/Ggv27OaUrJLYGZRqpI0YMROjKdwtsH79e+K
	 5SIQSiW4PEY9yPfXo1uta3Jnd3x70/oVfkwZeKaynAf0ROnwVSiubnzKD4GqWTm5eSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G4f1CsJn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C4C1606A31D
	for <virtualization@lists.linux.dev>; Wed,  9 Dec 2026 07:27:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G4f1CsJn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E4431F00936;
	Wed,  9 Dec 2026 07:27:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796801265;
	bh=ChgizF8rRKB18DY2xO+kUOiEGi7M3R3UQw3uV1XqEfI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G4f1CsJn3SjGINAgf/uRazIgHq2aSZjxahw/hrdSwPmxFeD94hs9c8KmFKnDu2prp
	 C51LE2JB6a+YkPcB6plyCMxkFe7a2yPiUzf7+Ul9GR1kZoaH6KiXQSfQs4kKFJQDYA
	 /nSUlyfqV0nZDh3HgD0iOcskNtj5v55uQrqpa7TkUj7UnQnqWGIy1MEYSwvtWhpAOH
	 t27vxP3aT0FKPJESFCuw4WJ4OiWZvmhO2jsPoS+6TZ5FgU/VcqhZVIeEqBPHH6wRgs
	 A9YEVAyLedQyPLYQoOdQlfwncbD8JoQh0NfQ0iGHYZynI/IKFX3C1hSCnwEuBh4gYE
	 KEIJU3smLtxWg==
Message-ID: <sashiko-outbox-258246@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] virtio_console: don't leave dangling virtqueues after a
 failed restore
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mingbing Zhai" <zhaimingbing@cmss.chinamobile.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261209071029.1626-1-zhaimingbing@cmss.chinamobile.com>
References: <20261209071029.1626-1-zhaimingbing@cmss.chinamobile.com>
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
Date: Wed, 09 Dec 2026 07:27:44 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] virtio_console: init_vqs() error leaves dangling vq arrays,
  double free
- [High] virtio_console: NULL dereference of port->out_vq in
  port_fops_splice_write()
- [Low] virtio_console: uninitialized portdev->c_ivq read in
  virtcons_freeze()
--

commit 6835c9d82cf79eefdc3a24b92e64ba5fe907ba7b
Author: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>

virtio_console: don't leave dangling virtqueues after a failed restore

This commit clears the port and portdev virtqueue pointers during
virtcons_freeze(), makes remove_vqs() return early when portdev->in_vqs is
NULL, and adds NULL queue checks in buffer and control-message paths so a
failed virtcons_restore() does not leave dangling virtqueue pointers.

> diff --git a/drivers/char/virtio_console.c b/drivers/char/virtio_console.c
> index 69046ae583ba0..44c931f4b5a35 100644
> --- a/drivers/char/virtio_console.c
> +++ b/drivers/char/virtio_console.c

[ ... ]

> @@ -1962,6 +1970,9 @@ static void remove_vqs(struct ports_device *portdev)
>  	struct virtqueue *vq;
>  	bool multiport =3D use_multiport(portdev);
> =20
> +	if (!portdev->in_vqs)
> +		return;
> +
>  	virtio_device_for_each_vq(portdev->vdev, vq) {
>  		struct port_buffer *buf;
>  		unsigned int len;

[Severity: High]
Can this guard still be bypassed after a failed virtcons_restore(), causing=
 a
double free of portdev->in_vqs and portdev->out_vqs?

When init_vqs() fails (for example in virtio_find_vqs()), its free: path fr=
ees
portdev->in_vqs and portdev->out_vqs without clearing either pointer:

drivers/char/virtio_console.c:init_vqs() {
	...
	portdev->in_vqs =3D kmalloc_objs(struct virtqueue *, nr_ports);
	portdev->out_vqs =3D kmalloc_objs(struct virtqueue *, nr_ports);
	...
free:
	kfree(portdev->out_vqs);
	kfree(portdev->in_vqs);
	...
}

Because portdev->in_vqs remains non-NULL, a later virtcons_remove() or
virtcons_freeze() will enter remove_vqs(), call del_vqs() a second time
(freeing an already-freed IRQ in vm_del_vqs() on virtio-mmio), and double f=
ree
both arrays.  Clearing portdev->in_vqs and portdev->out_vqs to NULL on the
init_vqs() error path would make the guard work as intended.

[ ... ]

> @@ -2210,7 +2223,7 @@ static int virtcons_freeze(struct virtio_device *vd=
ev)
> =20
>  	virtio_reset_device(vdev);
> =20
> -	if (use_multiport(portdev))
> +	if (portdev->c_ivq && use_multiport(portdev))
>  		virtqueue_disable_cb(portdev->c_ivq);
>  	cancel_work_sync(&portdev->control_work);
>  	cancel_work_sync(&portdev->config_work);
> @@ -2218,12 +2231,14 @@ static int virtcons_freeze(struct virtio_device *=
vdev)
>  	 * Once more: if control_work_handler() was running, it would
>  	 * enable the cb as the last step.
>  	 */
> -	if (use_multiport(portdev))
> +	if (portdev->c_ivq && use_multiport(portdev))
>  		virtqueue_disable_cb(portdev->c_ivq);

[Severity: Low]
Does checking portdev->c_ivq before use_multiport(portdev) read uninitializ=
ed
memory on non-multiport devices?

virtcons_probe() allocates portdev with kmalloc_obj(), and init_vqs() only
assigns portdev->c_ivq when use_multiport(portdev) is true.  Freezing a
non-multiport device will read uninitialized slab memory at both checks,
triggering KMSAN reports.  Reversing the operands to check
use_multiport(portdev) first avoids the uninitialized read.

[ ... ]

> @@ -2233,6 +2248,13 @@ static int virtcons_freeze(struct virtio_device *v=
dev)
>  	}
>  	remove_vqs(portdev);
> =20
> +	list_for_each_entry(port, &portdev->ports, list) {
> +		port->in_vq =3D NULL;
> +		port->out_vq =3D NULL;
> +	}
> +	portdev->c_ivq =3D NULL;
> +	portdev->c_ovq =3D NULL;
> +
>  	return 0;
>  }

[Severity: High]
Can clearing port->out_vq here lead to a NULL pointer dereference in
port_fops_splice_write()?

If virtcons_restore() fails, open port file descriptors remain usable (and =
new
opens still succeed), while port->out_vq stays NULL.  When userspace calls
splice() into such a descriptor with CONFIG_REMOTEPROC enabled,
port_fops_splice_write() dereferences port->out_vq->vdev before checking
port->out_vq or wait_port_writable():

drivers/char/virtio_console.c:port_fops_splice_write() {
	...
	if (is_rproc_serial(port->out_vq->vdev))
		return -EINVAL;
	...
}

That immediately crashes the kernel.  Checking port->out_vq (or checking
port->portdev and passing port->portdev->vdev) before dereferencing it would
avoid the crash.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209071029.1626=
-1-zhaimingbing@cmss.chinamobile.com?part=3D1
