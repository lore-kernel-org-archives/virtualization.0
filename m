Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525331;
	b=oRXHng2se4oy39nTYgRshCG2dtlcoaaTPh1BywaC6YYix5IzpY9oNDyLV0x9B6WPOG2L
	 WhjKpyRedounXgEqIEibsZWepEw7uX7396Hc8BhkptyZ3dhCzfUMqOPUxDOh7lZVhEP5F
	 Z5HWBDQEJ3UYGEjX47E0WdG4d72aHHUDZMancooHaNqzcchhtSzqgMQf/srbprsK2sjjC
	 AbPKPXUc7o+zxtqrfhTPTjFTwEg1+WAtu+8r2tamBoCalwtgg5RkhG6CP7rX3AAj4bWgN
	 7WGwpJxEOZtpFtmok9wI5OTxUqRtmJghEl7LXzoKuDZr3+LPrf/mQj98P29x+xBwkiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525331;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Disposition;
	bh=F+ajQ/JX52y3YPODUNcocnrKF3J6d+XjQkv6rjGd+cI=;
	b=1KpKKZtC39RoVdXDRBpugW/my9DAglIZAEFi9/xqfisiCZuO9vI73/RH/FFXITGqXHD7
	 Zin1ErBdmpHA9+nX8mBPcORqgcCf2eOUCAQMSMp2uNNyvudZ8nbg0hDubjx9M1KdaorZR
	 AkKq12NBnMqLkfWWC8cMyc6whwzhxY0WUYo+JL/SQOhuOGTBdTjmzpf5N9/vvFDIk2QdX
	 c2/tzqpiY58YVNe+tGb/nxQYTmz06B3VxfEAleJJmHEezfd/FteDBpEpvzUeTMdtvke40
	 Vcmwi7rgmOgujPouTQRz3pkh0kAfb1fAHbljUFJY86w3jNR8w7iGc7x4mT4Rx2hrCTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=M0paGTLb;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69BD8606A323
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 16:35:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69BD8606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=M0paGTLb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797525329;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=F+ajQ/JX52y3YPODUNcocnrKF3J6d+XjQkv6rjGd+cI=;
	b=M0paGTLbjqJOBOp30tOUN2GRzvNmYGGZdREfzovPyLxJ7b1evpqdDnVnYKAxWTgjAe+zEJ
	SQFzuKyj41In4QEYAAxjc0by2kCoE50ZGwGarODt+vsknWManeSdGUMDNAY4Me/jJZ53XT
	DEMMHH7viT7kKSi4zKNT2dN7efYlZuE=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-458-OAIsdVQsOb6iZPfpOzeEWg-1; Thu,
 17 Dec 2026 16:35:22 +0000
X-MC-Unique: OAIsdVQsOb6iZPfpOzeEWg-1
X-Mimecast-MFC-AGG-ID: OAIsdVQsOb6iZPfpOzeEWg_1797525320
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 0729719560BE;
	Thu, 17 Dec 2026 16:35:20 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id C41AC30000E7;
	Thu, 17 Dec 2026 16:35:18 +0000 (UTC)
Date: Thu, 17 Dec 2026 11:35:17 -0500
From: Stefan Hajnoczi <stefanha@redhat.com>
To: Yuho Choi <oss.patchbox@gmail.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Jens Axboe <axboe@kernel.dk>, virtualization@lists.linux.dev,
	linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] virtio_blk: set up the queue locks before finding the
 virtqueues
Message-ID: <20261217163517.GC18287@shajnocz.csb>
References: <20261215180458.3089298-1-oss.patchbox@gmail.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261215180458.3089298-1-oss.patchbox@gmail.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-MFC-PROC-ID: PAbN2_RwnjBwdqY1DYTYJMARs0Rijr9YgKi9kvMERBI_1797525320
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Tue, Dec 15, 2026 at 06:03:59PM +0000, Yuho Choi wrote:
> init_vq() initializes each queue's lock and records its virtqueue only
> after virtio_find_vqs() returns, but the virtqueues are live inside it,
> and vblk->vqs comes from kmalloc. A device that sends a used
> notification that early (the spec forbids it before DRIVER_OK) makes
> virtblk_done() take an uninitialized spinlock and pass a garbage
> pointer to virtqueue_get_buf().
> 
> Initialize the locks before finding the virtqueues, and let
> virtblk_done() use the virtqueue it is given.
> 
> Fixes: 6a27b656fc02 ("block: virtio-blk: support multi virt queues per virtio-blk device")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
> ---
> An LLM helped write and run this reproduction test.
> 
> Tested on 09a36f3815fa (v7.4-rc6, same virtio_blk.c as this base) with
> KASAN, in a QEMU/KVM q35 guest with virtio-blk-pci. A test-only QEMU
> change posts a used entry and raises the queue interrupt as soon as the
> driver enables the queue. Without this patch the guest crashes in probe
> (3/3 with one vCPU, and once more with two):
> 
>   Oops: general protection fault, probably for non-canonical address 0xdffffc0000000009: 0000 [#1] SMP KASAN PTI
>   RIP: 0010:virtqueue_get_buf_ctx+0x2d/0x2360
>   Call Trace:
>    <IRQ>
>    virtblk_done+0x199/0x2f0
>    vring_interrupt+0x204/0x560
>    ...
>    vp_modern_find_vqs+0x7f/0xd0
>    init_vq+0x425/0x8b0
>    virtblk_probe+0x464/0x1eb0
> 
> Here the stale vq pointer happened to be NULL. With the patch, the
> driver logs "req.0:id 0 is not a head!", the disk returns I/O errors and
> the guest keeps running (3/3, and with two vCPUs). Without the QEMU
> change, both kernels read the disk normally. A W=1 build of the file
> shows no warnings.
> 
>  drivers/block/virtio_blk.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)

This doesn't hurt as additional hardening or to avoid confusing LLMs
that are looking for bugs, but note that the real fix is
CONFIG_VIRTIO_HARDEN_NOTIFICATION. With that config option, used buffer
notifications do not invoke vq callbacks until virtio_device_ready() has
been called.

In an environment where this bug matters, build the kernel with
CONFIG_VIRTIO_HARDEN_NOTIFICATION.

Michael: Is it time to make CONFIG_VIRTIO_HARDEN_NOTIFICATION the
default again? Commit c346dae4f3fbc ("virtio: disable notification
hardening by default") indicated that not all drivers use
virtio_device_ready() correctly yet, but that was 4 years ago.

Reviewed-by: Stefan Hajnoczi <stefanha@redhat.com>

