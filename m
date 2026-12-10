Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927775;
	b=xoyCBoTqAQF+M8d9MqZG3sVufKP/4XlqT71h9XXDIeSb9zjDyXU4OY/POI14M/2xOH1F
	 U7DakqKm8D1wJKWtPJMu/ooBtNr96SoyX6lPvg1WEgGoB0fRqV9v3wgw5kKCViAprdjEg
	 SABzNjxjUZZabK9u5yZTa1/TlBtxFJMhnCsv/RmVe+OTTwMAo+Mqr2dqR5J1joOGCJ2+o
	 SvGYbHVeUUm7fJ93v2LDEY+TFP5Oqn4y3dgmuQMeU73RiTRAp4uV10mRwspQboGyilRkR
	 JX/kHaTBo4EhBFWc+atkEAhDNk9U480bKK/ueN7wP97f6zHH//yg9Ibv8b5KwtVTY8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927775;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=es+WfTe28jYDc9rWaEIzaGhsrOmxIDDgN41ivRGsDNw=;
	b=octnxeIVn6QhMlaW6bzqOFTkpY17l8ESHdotNFmw1MNgc8ZiB5uu7Z11dnE/fzkb1+aQ
	 AInEuR800P4Yl78JC4p1QwLFxd1o7vKX8SytD4BFB/NtErhp9YMHwDEqj3p/3/sar4Lpr
	 sgR3Vy40hsHx1rj7YtmI0777hzL90O/p+EGkNX3pI5AKEQeSmyo5TNob0JRBWK3Erz0n2
	 3k03J+TcZj9NAUnqfYaMDk8clRZNaSjo3O93677287tZaDz70Y6s6bLNORkscw3vUd9Zj
	 NzQfL6GOpKqBudt/BqelA0xOdTYmDEs9ISwSM6FMQOv3JICfDdo4pn+RZV+nIB1k4/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RnujSBs+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57F5A606A32D;
	Thu, 10 Dec 2026 18:36:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RnujSBs+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0753E1F00A10;
	Thu, 10 Dec 2026 18:36:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796927775;
	bh=es+WfTe28jYDc9rWaEIzaGhsrOmxIDDgN41ivRGsDNw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RnujSBs+74rSd9qUg0CRy+sh9GApVeEdjIzgogSDEd7oZJdJbgpjEXyGzIc+z5FK7
	 Sd/IsKv211ToffocTcZ4fpfEIe5DTRaySDNHhEq/tlBvVHnabdwk7qIyvLLNBuE9vr
	 pHaCiOvt+gMgRHdkkHheRnE8peCApHsBC8Nk5eVnREuPKGYCYYTJQ9wZsLIfZZ4eEO
	 GnnAIs9/RhluoNTTzJt53tCgXKhBtHc/ThhJsWqOvihe8D6cet/J3hu32ZINdQvXmU
	 1GCPxZd1ajDywXkWy30Pp5aauIj3to7EzPdTsStVXETKLqFGsh7IyE4PoFMBWmycV7
	 7aUZPj2++PANg==
Message-ID: <sashiko-outbox-261860@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/5] vhost/vsock: honor IOCB_NOWAIT for IOTLB
 messages
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Axboe" <axboe@kernel.dk>
Cc: kvm@vger.kernel.org, virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261209-nowait-vhost-v2-4-4fdb58124b3c@kernel.dk>
References: <20261209-nowait-vhost-v2-0-4fdb58124b3c@kernel.dk>
 <20261209-nowait-vhost-v2-4-4fdb58124b3c@kernel.dk>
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
Date: Thu, 10 Dec 2026 18:36:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] vhost/vsock: nowait write -EAGAIN spins io_uring against
  always-EPOLLOUT poll
--

commit 7dc6892e11669d07de328a0f94a9a242388f31ee
Author: Jens Axboe <axboe@kernel.dk>

vhost/vsock: honor IOCB_NOWAIT for IOTLB messages

This commit sets FMODE_NOWAIT on /dev/vhost-vsock and passes IOCB_NOWAIT
through to vhost_chr_read_iter() and vhost_chr_write_iter() so io_uring
can attempt IOTLB reads and writes inline.

> diff --git a/drivers/vhost/vsock.c b/drivers/vhost/vsock.c
> index 0a8dc5c6ca2c5..641fedcfbc547 100644
> --- a/drivers/vhost/vsock.c
> +++ b/drivers/vhost/vsock.c
> @@ -748,6 +748,7 @@ static int vhost_vsock_dev_open(struct inode *inode, =
struct file *file)
>  		       VHOST_VSOCK_WEIGHT, true, NULL);
> =20
>  	file->private_data =3D vsock;
> +	file->f_mode |=3D FMODE_NOWAIT;
>  	skb_queue_head_init(&vsock->send_pkt_queue);
>  	vhost_work_init(&vsock->send_pkt_work, vhost_transport_send_pkt_work);
>  	return 0;

[ ... ]

> @@ -1007,7 +1009,7 @@ static ssize_t vhost_vsock_chr_write_iter(struct ki=
ocb *iocb,
>  	struct vhost_vsock *vsock =3D file->private_data;
>  	struct vhost_dev *dev =3D &vsock->dev;
> =20
> -	return vhost_chr_write_iter(dev, from, false);
> +	return vhost_chr_write_iter(dev, from, iocb->ki_flags & IOCB_NOWAIT);
>  }

[Severity: Medium]
Will contended io_uring IOTLB writes spin through APOLL_MAX_RETRY poll
retries before falling back to io-wq?

When a vhost worker holds a virtqueue mutex (for example in
vhost_transport_do_send_pkt() or vhost_vsock_handle_tx_kick()),
vhost_chr_write_iter() -> vhost_dev_lock_iotlb() fails mutex_trylock()
and returns -EAGAIN for IOCB_NOWAIT writes.

Because vhost_chr_poll() unconditionally reports EPOLLOUT | EPOLLWRNORM
(from commit "vhost: report the IOTLB file as writable in poll") and is
never woken on mutex unlock, io_queue_async() -> io_arm_poll_handler()
sees IO_APOLL_READY and requeues the write as nonblocking task_work.

While the mutex remains held, io_uring repeats copy_from_iter(),
mutex_trylock() (bouncing dev->mutex and earlier vq->mutex locks), and
dev->wait poll registration 128 times until io_req_alloc_apoll()
exhausts APOLL_MAX_RETRY and finally offloads to io_queue_iowq().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-nowait-vho=
st-v2-0-4fdb58124b3c@kernel.dk?part=3D4
