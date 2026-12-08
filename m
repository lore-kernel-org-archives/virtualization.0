Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765629;
	b=Ack0djUnOJ3SZwBu7RkORA/9YKsVUx4najl/daUThnqDBIQxsHzG9RJVMFD0K8rPgd7C
	 YeycRygqcsmKFrM3fjdQEUxnAeKyc5O+BVySqF6fhM1n2w6m6BrJFEDf2RoSJykpw1iju
	 /qzGciA0OqFlkS239CyMaHzeSj+66NNLJoWcC3bxAazN2jkDjboBm3Mcyh2t7Vj2SpsNn
	 JegIBaZdMjq1xuYoeJOvuWtzYh2paDqBN046qR/T0sKPL4TxrZmGswVgmz7Tsxb1xyd2Q
	 QIYkYjgnYVfMkCbbOcbP4RX1B5YSCSxcj58/R7PFhnBiyv2/8Tnt2Dvdx96KnFUmDWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765629;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WwzabdaKz3Xyj3Ruv0ul6PCAkoDfwyn8/vxlGTLZ/CI=;
	b=C2QYHl7tn3B50XB4G5YjZF+rQL1DIRFjNiwnQ8ozx5PyB0iYJKZ71Y/lbDSMf5cpLR29
	 aVwBDdD/ugJL1SZ6m6GhmKi99oMYdq1OqPM8/AFtchWBkHWgPnAoOvi++6F4s5CgiEWVj
	 ue+uhWmDN9+4tbBNtKT0+TKdMie/FQ1xcVbKYe/hxNdcQ0VAlNRLbyOmh4OMjncQJpEG+
	 baaCmcrxst6VGut6kM0uISdDJzbKb/jGONQWuwfgo+ChrZpPIwT/wUkqteH1zJsyDTul8
	 wU6bj4kjAOh0SlWQgpS7pNz/nkTbPte8XPbTBF2LC16WyrnnN3OwlyHzY0ZAyZw6XkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WHrnnu7a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1E9F606A31D;
	Tue,  8 Dec 2026 21:33:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WHrnnu7a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C66F1F0092B;
	Tue,  8 Dec 2026 21:33:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765629;
	bh=WwzabdaKz3Xyj3Ruv0ul6PCAkoDfwyn8/vxlGTLZ/CI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WHrnnu7a6JActjRVRO5SJjNHbvMGKdgmDLKps8RK2WgkCX1x8mxociW5uouXnndn6
	 XdmEDc3gRE6P3GydXpusbGg8gpPm3r41Vg4U6arOk/4TCLr2F3JiA0t1vdqOfSH5GV
	 bkaj5QX5N8H2xDCnOmcWkmxvG65VpY7EusRV2P/x1nrLff2+MP0IhmoS7lvavFrlmE
	 qDd2LurjQzHWOyBYRya671jK8l8SUrGZFodLM3YDZ+qRWoG50bfv0GkN5LNHnpIPFI
	 R5rojihDvWQkFj0O1mQC/Z9zjm5nY4B6VEJt/4jiU1cIIFfvPpWLklOEYSbZEmDhZ0
	 Ldnza4HJ5tEhg==
Message-ID: <sashiko-outbox-257514@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] vhost-net: honor IOCB_NOWAIT for IOTLB message
 reads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Axboe" <axboe@kernel.dk>
Cc: kvm@vger.kernel.org, virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261207-nowait-vhost-v1-1-229d49a6e670@kernel.dk>
References: <20261207-nowait-vhost-v1-0-229d49a6e670@kernel.dk>
 <20261207-nowait-vhost-v1-1-229d49a6e670@kernel.dk>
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
Date: Tue, 08 Dec 2026 21:33:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] vhost-net: vhost_net_chr_write_iter() ignores IOCB_NOWAIT
  under FMODE_NOWAIT
--

commit 75625e5da97f217c6624564b891d9a9dc8c56f04
Author: Jens Axboe <axboe@kernel.dk>

vhost-net: honor IOCB_NOWAIT for IOTLB message reads

This commit sets FMODE_NOWAIT when opening /dev/vhost-net and treats
IOCB_NOWAIT like O_NONBLOCK in vhost_net_chr_read_iter().

> diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
> index 4b325e771645e..4662cf89d1195 100644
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

[Severity: Medium]
Does setting FMODE_NOWAIT unconditionally break non-blocking writes in
vhost_net_chr_write_iter()?

vhost_net_chr_write_iter() ignores iocb->ki_flags & IOCB_NOWAIT and calls
vhost_chr_write_iter() -> vhost_process_iotlb_msg(), which blocks on
dev->mutex and every vq->mutex.  Both locks are held across long
operations such as vhost_net_flush() and handle_tx()/handle_rx().

With FMODE_NOWAIT set, io_write() sees REQ_F_SUPPORT_NOWAIT and invokes
vhost_net_chr_write_iter() inline under ctx->uring_lock, stalling the
io_uring ring on contended vhost locks.  pwritev2() with RWF_NOWAIT also
silently sleeps instead of returning -EOPNOTSUPP.

Returning -EAGAIN or -EOPNOTSUPP on IOCB_NOWAIT is not enough on its own,
since vhost_chr_poll() never reports EPOLLOUT and io_uring's poll fallback
would wait indefinitely.  Restricting FMODE_NOWAIT to non-writable opens
or handling write poll readiness would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-nowait-vho=
st-v1-0-229d49a6e670@kernel.dk?part=3D1
