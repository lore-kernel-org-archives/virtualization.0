Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526099;
	b=hWpCw3BjvUTFF4XfxNlDyhi5jNJ9CHyRDoC4fFiyYEyW/7RCEDbfcntliz97K2XgvPoh
	 AQjZsiK5aumK80++vELJsN3FJJdx81faV0PfuXFUp2KZWC1UH8BLH0EUd/KUZO4W5gaBQ
	 a/9lUer1+dqMANDxwQHJcn75/AFcGHFGHduXx0JvPTiJr3jCb5x0vqanHhxxijC67jWU+
	 0s36O1LjRVCNq9lV+RSrT1hSG6oRrLMu7+dlnan8RJNDHdfEnOe5Wg+1xb6kuBO6JK0JL
	 lbJBsHTNxF/B+HiWXrk3wmcJ7e0EiNUYYYHWOoGUJ85+RIidk527ciFmadi5laoC+XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526099;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=U5dh6vjFlhQVqHDs8h+R1e6rm/tcDv+HNMuNM6oGXek=;
	b=B8uz4Te+dMZ6fiy32D+MQT0SnKNf2Tu+Ojxs0Zp+3Q2PgQlwGsuuz8W7+nXJ3JPXKtBD
	 NXm2PN1gXaYwHGpfN1JW29fGASnhz1xwUb0FwLHON8dj0vpYOsNwl/MyLWn5lfkXFm2DG
	 irA18MqMoSwiKgC7SyXwOuWH0vVyp55Vy1ya8YV22M5Pn5VJl+nzIai5R+gXEZ+kztCjb
	 CmGMhfihodDO8du/HTpiq1hJI7MM/D+ZddmcworeN6v/pyTu0jQSoOkSie9nNaLHYlc0p
	 4DBragauIydytNbQLHbBMqofvZzjK3ZXt5soX70s8MvuY3TXuCAV3yMJfZnhlsYuxCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="i/4HVrig";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CA1D606A32C
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 16:48:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CA1D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=i/4HVrig
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797526098;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=U5dh6vjFlhQVqHDs8h+R1e6rm/tcDv+HNMuNM6oGXek=;
	b=i/4HVrigoADRDlgyLEcvA2R5kzOHvlfsdViE8OxGMdxeQPmrJYiSwMcsz82Vd5MBuZ3ggB
	y76j5ZYl6L9uVVTGSIAvA0iOkIgilB2nw0p9r6rjTzqn/7t6WOHZu++AvV/aKsX+xoyubI
	zavJcKWMUsw0nOoKi5AAYTTC1I+5dWU=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-355-DfrP7kQwMIWEyLXPc0GdGg-1; Thu, 17 Dec 2026 16:48:15 +0000
X-MC-Unique: DfrP7kQwMIWEyLXPc0GdGg-1
X-Mimecast-MFC-AGG-ID: DfrP7kQwMIWEyLXPc0GdGg_1797526095
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4dddb4066baso968305f8f.0
        for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 08:48:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526094; x=1798130894;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U5dh6vjFlhQVqHDs8h+R1e6rm/tcDv+HNMuNM6oGXek=;
        b=sxXeF6IVfFjXsEM3QwT4foqL+ev4WhX0VuTVFC630j+vp/ehxrh9Pr3jaWO/pGGDh8
         73sOv1N/fA+WPjqVswIr/CZ3c394mE5vFj8PIVBShxYjvWB5/gNqRnzALqPkx3Zmgh6N
         v6+P2GpFtFMgFj9w/Qs0fLVcKH4e9QJAhdmGggjNeTpM1NanIXyRS6Dx2rb0Tz3/G9UA
         RIp9Zvh5CEqyNKrR6d3jVmgN4XNdpZg+iA+EcPUUtXtgfo5cnA9AGBNtAR0yeb9IygXD
         1H3Ixk0fDA4YhA5pZFknVfIQmyMJkFXYyNivkfEDl0RAlfPjNv92K2HwoA2Exvn58TB4
         oFgw==
X-Forwarded-Encrypted: i=1; AL+hErGUGXYYE2CzeuCdTOOXaOa0/exc/Yt+WmJ0HB3/4ikHCFdzzgY9rnCHthR8G/WDrDRWRq4WROuqkTPnxR5n7w==@lists.linux.dev
X-Gm-Message-State: AB4q+uEYHLyp55GJ31zLL0Yya0DJnWHgDus6fGPOOX5i/LGR3MXr9sWL
	mNHLHCurKQzjo8+StjKC6UtX+WcJfuCjDlAanUaKUXBcimo0sRmS2q62Gj1Z9Pplf1kNEPBhJUo
	vPcgANsH98fXOSg7zWNYXTPwA2UR6bZLDZz6bT4kez/yywEZZHVKtCzwaST7Ij+KJSnRD
X-Gm-Gg: AZFdTZdCwje7HQGA57S27pGGmAAmTFv00KfeoL9JpM82ocaZ17yZj37sqyVVU9neM48
	8Oeh6/AS9NyDD41CgNQpn4iwrUTP1taABIS1i/rK39cYIkdhV7w2JTWqb7xbMrchFDaLQWYbdez
	Sb2HZPwTH8S+7T3mHQdWymH1DQxRQJj443n5V550wj9zmaaPCDwsn74z2L/CUqJaLrkQb78wqjn
	WqKBClvNCB772dnNYUIL3sh95dD/vQzooHPRe1Qrl1w0aKL5/WDyjzfig7fGha9+VesBcAcOT5X
	rHrqMwsnphWKUnSFfJ7X8Wr6fqZ1ULyygsUuaJsunNJVo2VQITva4TOetXZxMkYN48uvh7Oj/HA
	pzellzZuNhd8bBnsZZM6SXAwBOEmD8wRM7eHy+qn3g+W8gE2WlzFT
X-Received: by 2002:a05:600d:84ca:20b0:4bd:97b4:bf3c with SMTP id 5b1f17b1804b1-4bd98faf29emr60358145e9.1.1797526094375;
        Thu, 17 Dec 2026 08:48:14 -0800 (PST)
X-Received: by 2002:a05:600d:84ca:20b0:4bd:97b4:bf3c with SMTP id 5b1f17b1804b1-4bd98faf29emr60357775e9.1.1797526093849;
        Thu, 17 Dec 2026 08:48:13 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb84ef5ae2sm8418732f8f.34.2026.12.17.08.48.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:48:12 -0800 (PST)
Date: Thu, 17 Dec 2026 11:48:10 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Stefan Hajnoczi <stefanha@redhat.com>
Cc: Yuho Choi <oss.patchbox@gmail.com>, Jason Wang <jasowangio@gmail.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Jens Axboe <axboe@kernel.dk>, virtualization@lists.linux.dev,
	linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] virtio_blk: set up the queue locks before finding the
 virtqueues
Message-ID: <20261217114742-mutt-send-email-mst@kernel.org>
References: <20261215180458.3089298-1-oss.patchbox@gmail.com>
 <20261217163517.GC18287@shajnocz.csb>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261217163517.GC18287@shajnocz.csb>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: ePWUPO2F86d9syBe8Gfjf_Fs9_Mxeol1g5yXCwGZjhY_1797526095
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Thu, Dec 17, 2026 at 11:35:17AM -0500, Stefan Hajnoczi wrote:
> On Tue, Dec 15, 2026 at 06:03:59PM +0000, Yuho Choi wrote:
> > init_vq() initializes each queue's lock and records its virtqueue only
> > after virtio_find_vqs() returns, but the virtqueues are live inside it,
> > and vblk->vqs comes from kmalloc. A device that sends a used
> > notification that early (the spec forbids it before DRIVER_OK) makes
> > virtblk_done() take an uninitialized spinlock and pass a garbage
> > pointer to virtqueue_get_buf().
> > 
> > Initialize the locks before finding the virtqueues, and let
> > virtblk_done() use the virtqueue it is given.
> > 
> > Fixes: 6a27b656fc02 ("block: virtio-blk: support multi virt queues per virtio-blk device")
> > Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
> > ---
> > An LLM helped write and run this reproduction test.
> > 
> > Tested on 09a36f3815fa (v7.4-rc6, same virtio_blk.c as this base) with
> > KASAN, in a QEMU/KVM q35 guest with virtio-blk-pci. A test-only QEMU
> > change posts a used entry and raises the queue interrupt as soon as the
> > driver enables the queue. Without this patch the guest crashes in probe
> > (3/3 with one vCPU, and once more with two):
> > 
> >   Oops: general protection fault, probably for non-canonical address 0xdffffc0000000009: 0000 [#1] SMP KASAN PTI
> >   RIP: 0010:virtqueue_get_buf_ctx+0x2d/0x2360
> >   Call Trace:
> >    <IRQ>
> >    virtblk_done+0x199/0x2f0
> >    vring_interrupt+0x204/0x560
> >    ...
> >    vp_modern_find_vqs+0x7f/0xd0
> >    init_vq+0x425/0x8b0
> >    virtblk_probe+0x464/0x1eb0
> > 
> > Here the stale vq pointer happened to be NULL. With the patch, the
> > driver logs "req.0:id 0 is not a head!", the disk returns I/O errors and
> > the guest keeps running (3/3, and with two vCPUs). Without the QEMU
> > change, both kernels read the disk normally. A W=1 build of the file
> > shows no warnings.
> > 
> >  drivers/block/virtio_blk.c | 5 +++--
> >  1 file changed, 3 insertions(+), 2 deletions(-)
> 
> This doesn't hurt as additional hardening or to avoid confusing LLMs
> that are looking for bugs, but note that the real fix is
> CONFIG_VIRTIO_HARDEN_NOTIFICATION. With that config option, used buffer
> notifications do not invoke vq callbacks until virtio_device_ready() has
> been called.
> 
> In an environment where this bug matters, build the kernel with
> CONFIG_VIRTIO_HARDEN_NOTIFICATION.

It is sadly broken.

> Michael: Is it time to make CONFIG_VIRTIO_HARDEN_NOTIFICATION the
> default again? Commit c346dae4f3fbc ("virtio: disable notification
> hardening by default") indicated that not all drivers use
> virtio_device_ready() correctly yet, but that was 4 years ago.

Wasn't the only issue.

> Reviewed-by: Stefan Hajnoczi <stefanha@redhat.com>
