Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525325;
	b=uyjBiO9FNzOp4ET9x8lPaYHTOLi2DYHpvrfzOlbyc8/HZ8IT99Sy0jlWu5M+2fu1VZb6
	 Y/idLEwcoameJrPuri7U2JsV/r/oiq+6Uh3vLeg5NFV3DNG4dktWqztaHrOG8mjbzQqcT
	 LcdBKCwLUe9zvtwq8Yqy9skekEP1d0kXAs/Pk0zIRNqVUKrupbmK7j/8AbwoZvFHtG/ra
	 YAp2UMGGmwuO59cqlGrFNkgt6Wzv0YT57t2eekBsXV4P+TzUL8P7pCkJAXYmRuMI8M5aw
	 tBmZc3UkJPMTzCkyAfgdK5rSS3FFFPZaRLpR65MINuFQok/AqS8rzaGoKGI7Jxx5vvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525325;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bUjaJgRmkOfgG5ABsGlce2vCmOYHxuMgluVh8CO3k5k=;
	b=hyIR5MgfOVQhjk49sMmdhJJstU46Da7ykFe+6/JosIlHzQf7xZVsb1xMOTxFAUn+N2cu
	 6k3iIoU9FC8UncV0lJc+bVtRwzymO0IEztZY0TlpA4eZPvMlY5/qksQwCVhOVzA1XO3v7
	 KqKf5QQj+/oHUuYLsr3Mr/HxV/qp37ov4NdNiaNHqaQP46p4pz6DGt0awX18gq9ZOH9pK
	 Z7ZPBrkTU8fE9RyNj/Rg2aeuf/jdzNMW3kzyopoH/KqpUn/e01/tPx6HUntQ+SfTlxxQw
	 UOE/PR+9QeRu1EgUSZEjxgZVdPpx6y9/YYCXRGd7K1MXQ8KSMPUhNKYumZ79iTi05NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kObXr8Ot;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D931606A31D
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 16:35:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kObXr8Ot
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5C3F1F000D9;
	Thu, 17 Dec 2026 16:35:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797525324;
	bh=bUjaJgRmkOfgG5ABsGlce2vCmOYHxuMgluVh8CO3k5k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kObXr8OtkHOFnxQ7aLa2ETHTlLiRDOb4yknzBTLBLFHeTAe7l4j+XakC+wrAhGpHw
	 qqtrQ/y28bkPx2UE+E2P7hvkoU6w9vpXk4jNnCxXsjnLMg2LwSy3lBL6WAIzY04ZCq
	 B8po8DMWqPA2w+do7+Lt8ajztJY2UkI15BsHzIgGwc6uVMvqZ3xYU5wDgj4gb8Ru6G
	 YOjsoASMj6CNXIRnhIz9AmYwjlL+W3j0TrMLgmOOYikoil8pB9Z2EsxdEAoEZNxLlg
	 VnL9maj4394D4kpA7bxQ8cBTsQIqkS+PE+7ImxmTXs1iDF90R/d0rOxsTm8frLUtMe
	 wdgMcLRDuPqQg==
Message-ID: <sashiko-outbox-275664@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] tools/virtio: test link down with a held link
 announcement
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RXVnZW5pbyBQw6lyZXo=?= <eperezma@redhat.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>
In-Reply-To: <20261217162201.2446502-3-eperezma@redhat.com>
References: <20261217162201.2446502-1-eperezma@redhat.com>
 <20261217162201.2446502-3-eperezma@redhat.com>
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
Date: Thu, 17 Dec 2026 16:35:24 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] tools/virtio: ack_announce() signals completion before CVQ
  reply
- [Low] tools/virtio: TOCTOU race in detach() skips wait for held
  announce
- [Low] tools/virtio: bail() in run_timed() leaks wedged VDUSE device
--

commit 4f5180ea2a5459615808e81e58160bd1d2319ef2
Author: Eugenio P=C3=A9rez <eperezma@redhat.com>

tools/virtio: test link down with a held link announcement

This commit adds support for holding link announcement acknowledgments in
vduse_net_test and adds a test verifying that bringing the interface down
does not wait for a held announcement.

> diff --git a/tools/virtio/vduse_net_test.c b/tools/virtio/vduse_net_test.c
> index a04222d80cba9..0e55fa35a3f44 100644
> --- a/tools/virtio/vduse_net_test.c
> +++ b/tools/virtio/vduse_net_test.c

[ ... ]

> @@ -195,13 +196,24 @@ static void process_tx(void)
>  	}
>  }
> =20
> -static void ack_announce(void)
> +/* Returns false if the acknowledgment must be held. */
> +static bool ack_announce(void)
>  {
> +	bool hold;
> +
>  	pthread_mutex_lock(&lock);
> -	announce_acks++;
> +	hold =3D hold_announce;
> +	if (hold) {
> +		announce_pending =3D 1;
> +	} else {
> +		announce_pending =3D 0;
> +		announce_acks++;
> +	}
>  	pthread_cond_broadcast(&cond);
>  	pthread_mutex_unlock(&lock);
> -	set_net_status(VIRTIO_NET_S_LINK_UP);
> +	if (!hold)
> +		set_net_status(VIRTIO_NET_S_LINK_UP);
> +	return !hold;
>  }
> =20
>  static void process_cvq(void)
> @@ -235,8 +247,8 @@ static void process_cvq(void)
>  		if (!hdr || !ack)
>  			return;
> =20
> -		if (hdr->class =3D=3D VIRTIO_NET_CTRL_ANNOUNCE)
> -			ack_announce();
> +		if (hdr->class =3D=3D VIRTIO_NET_CTRL_ANNOUNCE && !ack_announce())
> +			return;
>  		*ack =3D VIRTIO_NET_OK;
>  		push_used(CVQ, head, sizeof(*ack));
>  		vq->last_avail++;

[Severity: Medium]
Can ack_announce() wake waiters before the control virtqueue reply is
actually sent?

When hold_announce is false, ack_announce() clears announce_pending,
increments announce_acks, and broadcasts cond before calling
set_net_status(VIRTIO_NET_S_LINK_UP) and before process_cvq() writes *ack,
calls push_used(), and increments vq->last_avail:

main thread                         dev_thread
detach()                            process_cvq()
  set_hold_announce(false)            ack_announce()
  wait_for(&announce_acks, ...)         announce_acks++
                                        pthread_cond_broadcast(&cond)
  vdpa_cmd(VDPA_CMD_DEV_DEL)  <-- CVQ reply not sent yet
                                      set_net_status(VIRTIO_NET_S_LINK_UP)
                                      *ack =3D VIRTIO_NET_OK
                                      push_used(...)

This lets detach() start VDPA_CMD_DEV_DEL while VIRTIO_NET_S_ANNOUNCE is
still set and virtio-net is waiting for the CVQ reply, which can break
device removal.  Updating the counters and signaling cond only after
push_used() and vq->last_avail++ would avoid this.

[ ... ]

> +static int run_timed(int (*fn)(void))
> +{
> +	struct timed_op op =3D { .fn =3D fn };
> +	struct timespec ts;
> +	pthread_t t;
> +
> +	errno =3D pthread_create(&t, NULL, timed_op_thread, &op);
> +	if (errno)
> +		bail("pthread_create");
> +	clock_gettime(CLOCK_REALTIME, &ts);
> +	ts.tv_sec +=3D TIMEOUT_SEC;
> +	if (pthread_timedjoin_np(t, NULL, &ts) =3D=3D ETIMEDOUT) {
> +		set_hold_announce(false);
> +		pthread_join(t, NULL);
> +		return -ETIMEDOUT;
> +	}
> +	return op.ret;
> +}

[Severity: Low]
Does calling bail() here leave the VDUSE device wedged in the kernel when
pthread_create() fails?

run_timed() runs after hold_announcement() while a VIRTIO_NET_CTRL_ANNOUNCE
command is held.  bail() exits without calling set_hold_announce(false) or
detach(), and closing dev_fd only sets dev->connected =3D false in
vduse_dev_release(), leaving virtnet_send_command_reply() spinning.

Since test_held_op() already handles a negative return from run_timed() and
calls detach() unconditionally, returning -errno instead of calling bail()
would answer the held command and tear down the device cleanly.

[ ... ]

> @@ -582,6 +656,13 @@ static void detach(void)
> =20
>  static void detach(void)
>  {
> +	unsigned int acks =3D counter_get(&announce_acks);
> +	bool pending =3D counter_get(&announce_pending);
> +
> +	set_hold_announce(false);
> +	/* Removing the device while the announcement runs breaks it. */
> +	if (pending)
> +		wait_for(&announce_acks, acks + 1);
>  	vdpa_cmd(VDPA_CMD_DEV_DEL);
>  	device_stop();
>  }

[Severity: Low]
Is there a TOCTOU race between sampling announce_pending and clearing
hold_announce in detach()?

If hold_announcement() times out in test_held_op(), detach() is entered
with hold_announce still true and announce_pending still 0.  Because
counter_get() and set_hold_announce() acquire lock separately, dev_thread
can observe hold_announce =3D=3D true after detach() samples announce_pendi=
ng:

main thread                         dev_thread
detach()
  acks =3D counter_get(...)
  pending =3D counter_get(...)  // 0
                                    process_cvq()
                                      ack_announce()
                                        lock()
                                        hold =3D=3D true -> announce_pendin=
g =3D 1
                                        unlock()
  set_hold_announce(false)
  if (pending)  // false, skipped
  vdpa_cmd(VDPA_CMD_DEV_DEL)  <-- held announcement still pending

detach() then removes the vDPA device without waiting for the held
announcement to complete, which can break device removal.  Reading
announce_acks and announce_pending and clearing hold_announce under a
single lock acquisition would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217162201.2446=
502-1-eperezma@redhat.com?part=3D2
