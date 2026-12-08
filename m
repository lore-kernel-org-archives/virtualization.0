Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765630;
	b=ZDhjrwcxPZfGnNYTZXj7V5a71CyzOWi6VVFPo0ZS1ybVrElKAzA09PutBcB3APux8YA/
	 HwOEA8+M9jyEK4bdfBLNLWbhuIgVqL4B8CDANnQGo9CnLJZD13ZBjt0gEliaz7UGS2VgM
	 pw4wc+YHTT4l4C0i69Zk9Jrm7DXB4Ks9hEoe+mVLH3xuI1kyM+jdGKOVR3gc5El1JI8LA
	 1InTDPERrN8sYG1zzmSW9HT8gLLrPhilWLUYLGy2T2Ku1v9lynYVIrvYd85jxCHKG3Iwg
	 dbtwrMTuKD6gkdSrPyS53IeNM1rBc0rCTETtAN88jje1q9gLvBNEy3ZtZGyCWI2/yMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765630;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qgMn3I5UklVFofhhTIUBtEKuqaWKY5+3wzMZ/+QzfHA=;
	b=sr4qMkKamotB8C1/bMidkyCWh30AWzF0uk6zZ0p01F5O38RQKNynWDnEqYJX/d9fzMsN
	 7wMQv//5nej2s1ZOHlNa05KJc51EENEc1XJ1hWr5BjNP2p3tbmJa1rgwLtexLwf42YN/Y
	 wQxX3WAMM8hsaA8YKnIsEZj2v+uRK8rhIHzMLB2gX4x4P3fogFMQ5h430ShCGrOk994aB
	 jUU+GW/bLComvXe311tSLmFkDywZV5prLmwDZFynrl3wRM0ci3whAjUJRlk069upBeokF
	 RR7Q1irx2LrTIZZEC4Xbd60FAiaYQegWm8DPlPLsxFjcic4S4GexVWMpZYAZMSGrANA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R9UhxgX9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD3DB606A33E;
	Tue,  8 Dec 2026 21:33:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R9UhxgX9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1005B1F0092B;
	Tue,  8 Dec 2026 21:33:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765630;
	bh=qgMn3I5UklVFofhhTIUBtEKuqaWKY5+3wzMZ/+QzfHA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R9UhxgX9/s8FhDSkdHZWPgCZnzmZcd38YbJyBHlJXcjdKdtYKOACJfA5/bzkMrq/y
	 EyvJ84qP98oovHNbtTs054VMaMhao6IVGl7k/azn0rMQQ38amC2LFXkyNlWsGdyrcD
	 D40OgD/H4TGzXBPYTcHjrZMqKJphjRvJgv/gn4RvJHGxumOJAzpwtsea7uoej/W7GQ
	 qTH2VdrewULwqbbIvYOx9ZBV8Az3X3x2agO0mDmcpxyvcqv0NChO4QAyHjCMQqRpnN
	 sE9rqz3comTrQa/By3/wDb3tVbO7iwskio5adnDAeYliyUwHT0y54B26Yr1q9OPBqI
	 b7Q+LV28Pd9hg==
Message-ID: <sashiko-outbox-257515@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] vhost/vsock: honor IOCB_NOWAIT for IOTLB message
 reads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Axboe" <axboe@kernel.dk>
Cc: kvm@vger.kernel.org, virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261207-nowait-vhost-v1-2-229d49a6e670@kernel.dk>
References: <20261207-nowait-vhost-v1-0-229d49a6e670@kernel.dk>
 <20261207-nowait-vhost-v1-2-229d49a6e670@kernel.dk>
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
Date: Tue, 08 Dec 2026 21:33:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] vhost/vsock: FMODE_NOWAIT exposes blocking
  vhost_vsock_chr_write_iter()
--

commit 9e0fc064a608e201092e6394d7079e1764e57e93
Author: Jens Axboe <axboe@kernel.dk>

vhost/vsock: honor IOCB_NOWAIT for IOTLB message reads

This commit sets FMODE_NOWAIT when opening /dev/vhost-vsock and treats
IOCB_NOWAIT like O_NONBLOCK in vhost_vsock_chr_read_iter() so io_uring
can issue IOTLB message reads inline.

> diff --git a/drivers/vhost/vsock.c b/drivers/vhost/vsock.c
> index 88a310390eb0a..9dde015322b66 100644
> --- a/drivers/vhost/vsock.c
> +++ b/drivers/vhost/vsock.c
> @@ -748,6 +748,7 @@ static int vhost_vsock_dev_open(struct inode *inode, =
struct file *file)
>  		       VHOST_VSOCK_WEIGHT, true, NULL);
>
>  	file->private_data =3D vsock;
> +	file->f_mode |=3D FMODE_NOWAIT;
>  	skb_queue_head_init(&vsock->send_pkt_queue);
>  	vhost_work_init(&vsock->send_pkt_work, vhost_transport_send_pkt_work);
>  	return 0;

[Severity: Medium]
Does setting FMODE_NOWAIT unconditionally here expose the blocking
vhost_vsock_chr_write_iter() path to IOCB_NOWAIT callers?

FMODE_NOWAIT applies to both reads and writes, so io_write() now runs
vhost_vsock_chr_write_iter() inline under ctx->uring_lock with
IOCB_NOWAIT.  That function ignores IOCB_NOWAIT and calls
vhost_process_iotlb_msg(), which sleeps on dev->mutex and each vq->mutex.

If an io_uring IOTLB write overlaps with virtqueue work or an ioctl like
vhost_vsock_reset_owner(), it stalls the io_uring submitter or SQPOLL
thread under ctx->uring_lock.  It can also deadlock a single-threaded VMM
loop whose ring services guest faults needed by a worker holding vq->mutex.

Because vhost_chr_poll() never reports EPOLLOUT or wakes dev->wait for
writes, returning -EAGAIN or -EOPNOTSUPP under IOCB_NOWAIT would make
io_uring arm an EPOLLOUT poll that never fires.  Either poll/fallback
handling is needed, or FMODE_NOWAIT should be limited to read-only opens.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-nowait-vho=
st-v1-0-229d49a6e670@kernel.dk?part=3D2
