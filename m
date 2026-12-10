Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927774;
	b=Kh1ef0IX3ynDYFbO/NPjQrQ1xXHn1EGKH/g8a/f1g+1ixQH6rJjwRm8jnITgAFb+K9qx
	 NLcuvgBRfUknjPc+BBOFXoqRdhZosTpcYxZoYPNulQF6900/agAN9wRjhXkQnmfH+W0wO
	 pDi7xE5z2ssWnSdWHfIwiq92eNq4eRUZD12PDlE4f1wvsMjoZSD7b5BKlNUi9ViFpCNfj
	 V2E9jTn6F31BKCvGSAT8qS5Re4em8bPFyBnejMXrcdU3uzEGkvzVdWWVusG3y39501eFW
	 6HI2lVmIQXmWUum0deE62hG2ux40bqxuWXfNbn3mWLHwCkbeB9J93EySPiBe1VLvJuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927774;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QyoF2FE3L5k7Z9zO5jLvBEUY7CXQiaPMnfVXLuGe9YQ=;
	b=TkIIWaEkyOYJ2+qPVOA9qidlUxdTh1cEwkNsYI7z+QOKmVPKQjzMf3TsXPoliO4wJSPm
	 9luO0XG24h+A3FOYEuuxYcvd9mc3PNRvUnAc2ob6g8GIG3ZxlYnnZ49WqCBVUL6Xa9sBK
	 yk6NRIHWvRxKHevsBKxu+6U8V/DuA1Yini21j4mySDQHtfMvL+UPjG3PkCSsOfdZBueB0
	 tCUA1WCjxS00OcfTy+84M/o6SbxB0sYXfTcpPKF4WxyvPPvA0iJ59nS0ZUS0NxfyQqzg9
	 COiDYzB0/Yd3wmFA8CHam+uUC1z21DE3Ye0S8ViQ8fHPkphlLD7gTMcVAxnumi4X48A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UUC/rCl7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3010A606A335;
	Thu, 10 Dec 2026 18:36:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UUC/rCl7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A36721F00936;
	Thu, 10 Dec 2026 18:36:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796927773;
	bh=QyoF2FE3L5k7Z9zO5jLvBEUY7CXQiaPMnfVXLuGe9YQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UUC/rCl7XMpMIWNMDCTJGlj7YpKgX42C1eA62EoPnTg+GoVCJgQH8UfPp1F45KHRM
	 t5GvzwJA034UPBCko1BQrE9V2eJitpXCvgKvolFUXgrjylG1pOUWaY6W8aylBmPQ2Z
	 vU2pvqdnh+JqNb+uqov6y9veigDrqvNmtPQ0+cMNhv/UcwI/OuaCf6LZswGV3XyT8Z
	 UyywZFKTGswCqoO+gX/WNAsR66kpE23s8oONzdbAkFPhvdXolArvqBSKnXGfLJgMQN
	 md0I6wN4NjVv6g18br/Ylk6QoRKCmN11QFOT5DeUTKcUu54QXBg8it3h29X+DvnNcX
	 j0fHqg2nNEZIg==
Message-ID: <sashiko-outbox-261858@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/5] vhost: let an IOTLB message write be done
 without waiting
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Axboe" <axboe@kernel.dk>
Cc: kvm@vger.kernel.org, virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261209-nowait-vhost-v2-2-4fdb58124b3c@kernel.dk>
References: <20261209-nowait-vhost-v2-0-4fdb58124b3c@kernel.dk>
 <20261209-nowait-vhost-v2-2-4fdb58124b3c@kernel.dk>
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
- [Medium] vhost: nowait -EAGAIN conflicts with unconditional EPOLLOUT
  in vhost_chr_poll()
--

commit eb687bd9d5bb5352de54fcac3c593744652165e4
Author: Jens Axboe <axboe@kernel.dk>

vhost: let an IOTLB message write be done without waiting

This commit adds a nowait argument to vhost_chr_write_iter() and
vhost_process_iotlb_msg() so IOTLB message writes can use mutex_trylock()
on dev->mutex and every vq->mutex and return -EAGAIN on contention.

> diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
> index 9f145a9dc7c44..0dc1d42820a16 100644
> --- a/drivers/vhost/vhost.c
> +++ b/drivers/vhost/vhost.c
[ ... ]
> @@ -1774,9 +1799,11 @@ ssize_t vhost_chr_write_iter(struct vhost_dev *dev,
>  	if (dev->msg_handler)
>  		ret =3D dev->msg_handler(dev, asid, &msg);
>  	else
> -		ret =3D vhost_process_iotlb_msg(dev, asid, &msg);
> +		ret =3D vhost_process_iotlb_msg(dev, asid, &msg, nowait);
>  	if (ret) {
> -		ret =3D -EFAULT;
> +		/* nothing was done if the locks couldn't be had */
> +		if (!nowait || ret !=3D -EAGAIN)
> +			ret =3D -EFAULT;
>  		goto done;
>  	}

[Severity: Medium]
Does returning -EAGAIN here conflict with vhost_chr_poll() always reporting
EPOLLOUT?

Commit "vhost: report the IOTLB file as writable in poll" makes
vhost_chr_poll() always return EPOLLOUT | EPOLLWRNORM, and nothing wakes
dev->wait when a mutex is released.  Because vhost workers hold vq->mutex
across packet batches and busyloop_timeout, nowait writes hit -EAGAIN.

When io_uring issues IORING_OP_WRITE with IOCB_NOWAIT and gets -EAGAIN,
io_queue_async() calls io_arm_poll_handler().  Because vhost_chr_poll()
unconditionally returns EPOLLOUT, poll arming returns IO_APOLL_READY
immediately instead of punting to io-wq.

While vq->mutex stays held, the write spins through APOLL_MAX_RETRY (128)
task_work retries before falling back to io-wq, repeatedly copying the
message from userspace and contending on dev->mutex, vq->mutex, and
dev->wait.lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-nowait-vho=
st-v2-0-4fdb58124b3c@kernel.dk?part=3D2
