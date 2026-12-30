Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652766;
	b=Yg8pLf7tKcpBWFOAtTBDqjJu7W6Fi4b+N/ZL1eKkNYy0unS765EVxnkxAJS23R3I33fT
	 CIr5uqByePsxjb01eg72KJNQf0aZex5NnN5kErFwqA62aHmGp/lHpBP31flpoumXV2Gnr
	 BLQ/ivUh2kH7kGlASZ2ZMZ9ycrFPOiUYNzP6E+nuwmk63S+MLfqnjtOb3G6W+9FKzWigM
	 Y6Ma0JY/DnRrpf/XExRenIPV4A5ttgWJWecd33AlQb7GzXN/MU6nPGzUcPENNXygB0/Sc
	 UJS81Cleuom+E8glRKy4yGDl0tq234twyQrxe9G1jtiw3fh37owqZOhrz+W9hwTr1pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652766;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UzD+0khp4cZ1dU2OSEPkrbBFspztwhsVRec9cOXOscs=;
	b=YQ+DcSl7jsx9skZGNTmc2Gpt5HyqcJBad5inLNIk2VtpfO8YacQJiqM4xVyrXqO9A2Gx
	 Flv476wfv/ORO8dXVxIdh7gYtn0uhiQUcEL2BxTKsSX2PE/NVSW81mZ5g6n/Ldxh3RXc/
	 qs6snvJQ/izvOYKzlTwMAx7WInaUtBjuKeCbVbEI+2NoiUxm06rhfE2M497sIS+KRXyKr
	 6zG9PQNlc0vA1XlkRk3f253GmYMSDjd/R8w2Yr/s4GyuaPLCNge+9/VqvM1VBx+FL2Cbx
	 IDsI+vbI/CKC+5kf8s60V88R2DIB9n0SI87xKXus3U1YNj00zP92eR9bsG+wyVPbrHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EP31EIou;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B742606A684;
	Wed, 30 Dec 2026 17:46:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EP31EIou
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B95411F000CE;
	Wed, 30 Dec 2026 17:46:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798652765;
	bh=UzD+0khp4cZ1dU2OSEPkrbBFspztwhsVRec9cOXOscs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EP31EIoubymUzbpH4sKytyPZJFYLFDC/3F4T+d5fdk6Gc1eBrGYQoHLmCFWuYq3h8
	 Yx4vrRJHcDrTs1Eawvy16HPQDcDEinEwTYSiekj/fE0iGfb++PJHTadmXXInJF3Qa5
	 0GA5KaORjiy3cbBeioV3kcU8E9HcGHb90MdrwMl8bMHGNn4A8L1KKLXwqri+QZsyXX
	 wn9EdZ4nS+BbJPDMxHa78MxVVQDXZ3ahx8noVcl3eQEeNxy4nFMukUEDuZK8yKkYtZ
	 Mfk7B+wZ6i+ga6idkgFRycP9wu7yLk6t5WqkvxXaT+hncF9jr4qaPJg66SopQqSv7F
	 niZsk3ovWnKuQ==
Message-ID: <sashiko-outbox-293148@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] vhost_net: do not busy poll a virtqueue without a
 backend
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?w5ZtZXIgTWV0ZSBLYXlh?= <omermetekaya0@gmail.com>
Cc: kvm@vger.kernel.org, virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261229174537.576145-1-omermetekaya0@gmail.com>
References: <20261229174537.576145-1-omermetekaya0@gmail.com>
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
Date: Wed, 30 Dec 2026 17:46:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] vhost_net: missing vq_meta_prefetch() for paired vq in
  vhost_net_busy_poll()
--

commit b03aeb3d57f64ecff07a7997aaa1e062d4118b5a
Author: =C3=96mer Mete Kaya <omermetekaya0@gmail.com>

vhost_net: do not busy poll a virtqueue without a backend

This commit skips notification updates and avail-ring polling on the paired
virtqueue in vhost_net_busy_poll() when it has no backend attached, while
continuing to poll the active virtqueue.

> diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
> index 2adfe3678f764..7c09dac23ddb7 100644
> --- a/drivers/vhost/net.c
> +++ b/drivers/vhost/net.c

[ ... ]

> @@ -566,7 +567,12 @@ static void vhost_net_busy_poll(struct vhost_net *ne=
t,
>  	if (!mutex_trylock(&vq->mutex))
>  		return;
> =20
> -	vhost_disable_notify(&net->dev, vq);
> +	/* The ring of the paired virtqueue is only validated when a backend
> +	 * is attached. Without one, poll the active virtqueue alone.
> +	 */
> +	has_backend =3D vhost_vq_get_backend(vq);
> +	if (has_backend)
> +		vhost_disable_notify(&net->dev, vq);
>  	sock =3D vhost_vq_get_backend(rvq);
> =20
>  	busyloop_timeout =3D poll_rx ? rvq->busyloop_timeout:
> @@ -583,7 +589,8 @@ static void vhost_net_busy_poll(struct vhost_net *net,
> =20
>  		if ((sock_has_rx_data(sock) &&
>  		     !vhost_vq_avail_empty(&net->dev, rvq)) ||
> -		    !vhost_vq_avail_empty(&net->dev, tvq))
> +		    ((!poll_rx || has_backend) &&
> +		     !vhost_vq_avail_empty(&net->dev, tvq)))
>  			break;
> =20
>  		cpu_relax();
> @@ -591,11 +598,14 @@ static void vhost_net_busy_poll(struct vhost_net *n=
et,
> =20
>  	migrate_enable();
> =20
> +	if (!has_backend)
> +		goto out;
> +
>  	if (poll_rx || sock_has_rx_data(sock))
>  		vhost_net_busy_poll_try_queue(net, vq);
>  	else if (!poll_rx) /* On tx here, sock has no rx data. */
>  		vhost_enable_notify(&net->dev, rvq);
> -
> +out:
>  	mutex_unlock(&vq->mutex);
>  }

[Severity: High]
Does checking only vhost_vq_get_backend(vq) without vq_meta_prefetch(vq)
still let vhost_net_busy_poll() access invalidated or unprefetched rings on
the paired virtqueue?

A backend does not guarantee a validated ring: toggling
VIRTIO_F_ACCESS_PLATFORM via VHOST_SET_FEATURES calls
vhost_vq_invalidate_access(vq), clearing vq->desc, vq->avail, and vq->used
to NULL while leaving vq->private_data intact.

In IOTLB mode, vq_access_ok() also defers GIOVA validation to
vq_meta_prefetch(), and normal IOTLB invalidations clear meta_iotlb on the
virtqueues.

Without vq_meta_prefetch(vq), vhost_disable_notify() and
vhost_enable_notify() can write through a NULL vq->used (corrupting valid
guest IOVA mappings in IOTLB mode) or fall back to __vhost_get_user_slow(),
which emits spurious vq_err() on -EAGAIN misses and skips VHOST_MAP_WO.

Checking vhost_vq_get_backend(vq) && vq_meta_prefetch(vq) before
migrate_disable(), as handle_rx() and handle_tx() do, and also guarding the
rvq avail-ring check when !poll_rx and vq_meta_prefetch(rvq) fails, would
close both gaps.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229174537.5761=
45-1-omermetekaya0@gmail.com?part=3D1
