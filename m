Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927774;
	b=BGuywQ+yqlcIYgDWNmIDtj7dicbGJCmAZnS6f34YNyYXhgCL065Ve+HDdJ/Xvc7fDoX6
	 Wq870YLys4pdmqmnzPxhIXnokEEiE6HGjmmSxKt0BogoKSCxBzAOAtOKGTPuFefex9f/R
	 jA/BVPyUJpExt0siNm6Mb4tcn7Q97TR5pQJid7M2IDoA6xwIExEaIFxFqNGXvKzjrp6oo
	 pZ8Le3q0V8fVv5xHSW7c8ezikTNqDWSlEcyMy6HLRR1oB60SiA3yNbmm5O3psRZFXie9E
	 UDQX7JDiRbojVh1d/VW7fUynkcpwwG5aXdX4BsO8y5I8ndE0N1s+VxUJdkRVnH8ZdWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927774;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=B+sWTXhwM8q/iyCJUfAGOZgx9bDBwLdC7rR/bJzUmrE=;
	b=SNdfJWLVXDGmvlnH5aa2H8ANwV3hT+/G9znfgH5+MjAdYIrxGqnhPZNhQnLrkM90Elda
	 1x57osJRLNMm8ftdrTliSvjPUdXx/fhWefjv4dWaQZdMbxmhCLUaOWsYzGdge6nUVR1lD
	 rjHfJ1qfLt66cD8T9qjks1pGbsoTIbkufZy+rj8Zb2TpIqKOeJH1R5ZtivXLmhqhFv7Kr
	 pqAIePVzoio3PxPrvnMj3oK1BcMtfuaaKQv5cxUU021sPjkT04ypsuwgXQZXq2m9dnv5a
	 ctbAtDDzN6vvsFzYLH6XLWPGkbo3m0HRqox1PMH+lkjtmZqAAV5XBfOWzZnUvQi7PrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SvXjNZYH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD787606A681;
	Thu, 10 Dec 2026 18:36:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SvXjNZYH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58A8F1F00936;
	Thu, 10 Dec 2026 18:36:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796927774;
	bh=B+sWTXhwM8q/iyCJUfAGOZgx9bDBwLdC7rR/bJzUmrE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SvXjNZYHvmKsCogdsNqsnMfFPc4Ze/bZTStxapsb26Aln30gq8i6heZbCf/SpoLY8
	 nHS51DquMAKIHZIqM3OjY2V5eq/hqVjtVJIdCo9R80D8OS2tfw33k+inqbDeHpqwjD
	 4hTdhUiBADBalmvazBA83iJ1WkjLFyrqQN+438QuiHppt11zrAzKIFdKoD+ofOzHPd
	 wh6OuRdZ/cUKFzzhGgJOxSE+uZZvnU86Mfq44yN0roJeFzARJo0SiOccIMhxAUV81w
	 XQEmbFVqGms40C9mo56dv749abFLHGcsogZrLHrKpvxn+P5K/Tb8DOdiA8bJ/zyI+B
	 zfWu2at5IjRaQ==
Message-ID: <sashiko-outbox-261859@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/5] vhost-net: honor IOCB_NOWAIT for IOTLB messages
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Axboe" <axboe@kernel.dk>
Cc: kvm@vger.kernel.org, virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261209-nowait-vhost-v2-3-4fdb58124b3c@kernel.dk>
References: <20261209-nowait-vhost-v2-0-4fdb58124b3c@kernel.dk>
 <20261209-nowait-vhost-v2-3-4fdb58124b3c@kernel.dk>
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
Date: Thu, 10 Dec 2026 18:36:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] vhost-net: FMODE_NOWAIT write -EAGAIN mismatches
  vhost_chr_poll() EPOLLOUT
--

commit c3dcc44824938ad0d855afa681239924227a7595
Author: Jens Axboe <axboe@kernel.dk>

vhost-net: honor IOCB_NOWAIT for IOTLB messages

This commit sets FMODE_NOWAIT on /dev/vhost-net and passes IOCB_NOWAIT
through to vhost_chr_read_iter() and vhost_chr_write_iter() so io_uring
can attempt IOTLB reads and writes inline.

> diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
> index 8612f050185da..93b5fa34dd489 100644
> --- a/drivers/vhost/net.c
> +++ b/drivers/vhost/net.c
> @@ -1398,6 +1398,7 @@ static int vhost_net_open(struct inode *inode, stru=
ct file *f)
>  			vqs[VHOST_NET_VQ_RX]);
> =20
>  	f->private_data =3D n;
> +	f->f_mode |=3D FMODE_NOWAIT;
>  	page_frag_cache_init(&n->pf_cache);
> =20
>  	return 0;

[ ... ]

> @@ -1864,7 +1866,7 @@ static ssize_t vhost_net_chr_write_iter(struct kioc=
b *iocb,
>  	struct vhost_net *n =3D file->private_data;
>  	struct vhost_dev *dev =3D &n->dev;
> =20
> -	return vhost_chr_write_iter(dev, from, false);
> +	return vhost_chr_write_iter(dev, from, iocb->ki_flags & IOCB_NOWAIT);
>  }
> =20
>  static __poll_t vhost_net_chr_poll(struct file *file, poll_table *wait)

[Severity: Medium]
Can a contended io_uring IOTLB write spin through 127 poll-driven retries
before falling back to io-wq?

With FMODE_NOWAIT set, io_uring submits writes inline with IOCB_NOWAIT.
When dev->mutex or a vq->mutex is held (for example by handle_tx() during
active traffic), vhost_dev_lock_iotlb() returns -EAGAIN and io_uring arms
poll via io_arm_poll_handler().

However, vhost_chr_poll() (after commit "vhost: report the IOTLB file as
writable in poll") unconditionally reports the file as writable without
checking lock contention:

drivers/vhost/vhost.c:vhost_chr_poll() {
	/* a write never waits for anything, it's always possible */
	__poll_t mask =3D EPOLLOUT | EPOLLWRNORM;
    ...
}

Because vhost_chr_poll() always returns EPOLLOUT | EPOLLWRNORM,
__io_arm_poll_handler() returns IO_APOLL_READY and requeues the write via
task_work with IOCB_NOWAIT again.

This loops until APOLL_MAX_RETRY (128) is exhausted and io_queue_iowq()
finally runs, repeating copy_from_iter(), mutex_trylock(), and dev->wait
waitqueue add/remove cycles on every retry.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-nowait-vho=
st-v2-0-4fdb58124b3c@kernel.dk?part=3D3
