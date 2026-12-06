Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556847;
	b=1RMiJJPC9zXcb+MAI1sk3lMIMcy13VYaprFBCac3dN57qNXhb65Z/dMJjbxky7S6vDve
	 Pm5TeGJt0qlBnQEcXvZYOMU270cwXbDI6cf9uzaAyASzPd4VsIDaXw8rmdYqSTFTevhHN
	 7MVLsMFXrHr/esIyisuFOrvq7GiZExWHQu6BbLnnGFAfwZOKAy8cbXXf0LyR6pO2Rcsbd
	 GoTbq+TCnR4wPvPODPVkQyglfdHU+B5x2h6sLHZPeSfZIbF7cfUPeGO/kx4yuXx704gQT
	 rm18x1ou05NaaS3qHaDalY1bz6w08euZZKLOLmPzojRhcCe2sZBDmTvVTclfP+1cpQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556847;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=5fDjS/Ytgre/ddisWLC+ayUAXiq43x3yH6s5DzeDrgk=;
	b=yVOxKjrOptCeTIT62naBU/KLhnibvjfMf1zgvkxy3BR//Tc6/p32yF6zAUnfZ5i05q7e
	 D40RiskMVhZuY8gwF7DwEk04mXklkRZjIemE/htOsfy74QgM4aPPshIrJEespEN8W8Mkd
	 VLjBT1XcodGQTWP6lX1tWeS9b/enNf+cD+momQsw20YxYDCMA2AON79ywoc3+Ss733PtA
	 G2/08BtFWWFbPT5vj5w5SkWC63oArdrGPwE9f5JSjiSlNkvbGDqETdQ2BGD9yZKxMfP86
	 jYWwuIhNF3hlh9JX6O9yvYXKgSmnd7Cgjya0HJxuedZFKPFj4mI0OyE7B+ombf/mEpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=F6qJkVEO;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1560B606A31F
	for <virtualization@lists.linux.dev>; Sun,  6 Dec 2026 11:34:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1560B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=F6qJkVEO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796556847;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5fDjS/Ytgre/ddisWLC+ayUAXiq43x3yH6s5DzeDrgk=;
	b=F6qJkVEOLk9OW9npD6S6J6wpeEKbWQEk2CK51uyZORWSs2NC9EFv/cHBqvPJwN89Gl3Apo
	Dq8yG/mTZT5yRrqqihHLeOqYThF1zZHMj8OttOemOJ8vqsosSo/nnBiwu7UsP7qVxxtk7V
	CRyFYlphg5AIosz3cgUIzCfduDp48+Q=
X-MC-Rep: binary re single
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-686-LPVMeEMPNxOJ1uGi7H7hag-1; Sun, 6 Dec 2026 11:34:04 +0000
X-MC-Unique: LPVMeEMPNxOJ1uGi7H7hag-1
X-Mimecast-MFC-AGG-ID: LPVMeEMPNxOJ1uGi7H7hag_1796556843
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4ba01393800so13416415e9.1
        for <virtualization@lists.linux.dev>; Sun, 06 Dec 2026 03:34:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796556843; x=1797161643;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5fDjS/Ytgre/ddisWLC+ayUAXiq43x3yH6s5DzeDrgk=;
        b=fxHDxHk8kI8jThR7Yg36i1LNuAje5RiRx4Q7lKjADjHd/8x3x4ygBWli/FzmWafDPo
         GnuqHKwVbiQX2EtA6LiP+GaHmvODqA9INNjVifMWTWR0U4jMgqq0W7eLMazWxPd9/eq5
         zCCqupNPhWRt0c0+0w3YHn41kH5VfNk7swztyoLChf4WeS/qAAI+sHc3vzFmJxy3Pocc
         8P7Ba8AG0BtOzZKZu0Y1ylwvn4FJV9PSCnt94bho5tBn7esIY/IhhkDOen65Dj5onV4W
         esnMiaJIwrK01UN1KoGJtJJlp9DjY8OKvjAl325SRn0+wtPFVQ81XLjzOtoxFdBkvKNL
         O9xw==
X-Forwarded-Encrypted: i=1; AL+hErFXaF+AhB3VG3XTR2HUc5iU7C+b8+/SSmB+gwG5hQk942fj7Irt9CvdRLxIZHXEigpCz5Lh3/F4DqhblPrYNw==@lists.linux.dev
X-Gm-Message-State: APuU4Z960Nrm0EdhkWzX0DabLcbYppk8dW2671bKHXGg1wwHLIb1ZQmo
	YJrtu5v+hXIOP4fSliQahomK287+qNORkpFQJM8AcS4b9nMq4udKN2Yh5wQ/2Wr3nHqeXAm7/A8
	6AHalhvK6+JG/5+L8mPexX+wHkkEUJ8dyVSJsSLDfI2p6AHFaOO3PCCY23iqCRz/HZd4J
X-Gm-Gg: AZFdTZcdAdw5ODbcf8QJSrI5qZPvTFwWCUjSqBEPq9A9Wl7tUfNnCE2/ppvQJENPU3K
	suSFesrWF0AmtorQ2jMWP1HZFD+bMWXiVBlR+rZt3RkW2L05zW28Paeo5Qestj+1fYisi7W1wIu
	Imey2/SZ/0IOgKi+Idyrac6yvlJOH45DjdXHua5aqMz3OEmG+4UgJnsbfNTV7H341S2B5yB30v8
	+EXOAPJBGRGqji4b2s1Cuvit45uLQVvu68nm1w/WMfNexIdeuJxdvLsuDXXYGyTndMxBttARvAu
	UQG/1Nm2j8zjFpUSL/e49hZCoj6f6s15yDu3HRT3JoUhKT5UgWdLeIwN2iSjRvmXaNxqqucoVkK
	wMWLPpTNxaxcw2AtChLcMAa4KV7qQcBf8hnTwufSz
X-Received: by 2002:a05:600c:a086:b0:4a2:526b:d410 with SMTP id 5b1f17b1804b1-4bbeb8c8e84mr137852555e9.13.1796556842885;
        Sun, 06 Dec 2026 03:34:02 -0800 (PST)
X-Received: by 2002:a05:600c:a086:b0:4a2:526b:d410 with SMTP id 5b1f17b1804b1-4bbeb8c8e84mr137852055e9.13.1796556842335;
        Sun, 06 Dec 2026 03:34:02 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150c:9500:cd8:4b56:5c18:ebdc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e113sm17072607f8f.52.2026.12.06.03.34.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 03:34:01 -0800 (PST)
Date: Sun, 6 Dec 2026 06:33:58 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Peng Fan <peng.fan@linux.dev>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
	Peng Fan <peng.fan@nxp.com>
Subject: Re: [PATCH] virtio: reset the device when probe fails
Message-ID: <20261206062620-mutt-send-email-mst@kernel.org>
References: <20261205-virtio-reset-v1-1-c2203390b005@nxp.com>
 <20261205073228-mutt-send-email-mst@kernel.org>
 <axVA3PHCzLGm7jux@fedora>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <axVA3PHCzLGm7jux@fedora>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: ywIs0EhQ2ZRJmlWvSz-bpPKJPwiE9iutyFMSWxr24ng_1796556843
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Sun, Dec 06, 2026 at 07:02:52PM +0800, Peng Fan wrote:
> On Sat, Dec 05, 2026 at 07:35:04AM -0500, Michael S. Tsirkin wrote:
> >On Sat, Dec 05, 2026 at 06:27:26PM +0800, Peng Fan wrote:
> >> From: Peng Fan <peng.fan@nxp.com>
> >> 
> >> A driver probe can fail after the transport has already enabled the
> >> virtqueues. virtio-pci only clears queue_enable on a device reset, and the
> >> modern delete path does not clear it, so a failed probe leaves the queues
> >> enabled. Because register_virtio_device()'s reset is not repeated on a
> >> later sysfs bind,
> >
> >what is a sysfs bind?
> 
> It is something below:
> ret = writef("/sys/bus/virtio/drivers/virtio_probe_test/bind", "%s\n", dev);

why are you trying to do this?

> >
> >> setup_vq() then rejects the still-enabled queue and the
> >> device can never be bound again.
> >> 
> >> Reset the device in virtio_dev_probe()'s error path before marking it
> >> FAILED, so a failed probe leaves the device in a clean state for rebind.
> >> 
> >> Signed-off-by: Peng Fan <peng.fan@nxp.com>
> >> ---
> >> A driver probe can fail after the transport has already enabled the
> >> virtqueues. virtio-pci only clears queue_enable on a device reset, and the
> >> modern delete path does not clear it, so a failed probe leaves the queues
> >> enabled. Because register_virtio_device()'s reset is not repeated on a
> >> later sysfs bind,
> >> setup_vq() then rejects the still-enabled queue and the
> >> device can never be bound again.
> >> Reset the device in virtio_dev_probe()'s error path before marking it
> >> FAILED, so a failed probe leaves the device in a clean state for rebind.
> >
> >why is this repeated?
> 
> Hope I not missunderstand. If you are asking a repeated reset,

I am asking why did you repeat the same message twice in the commit log.

> the reset in
> register_virtio_device() happens only when the virtio device is first registered:
> /* in register_virtio_device() */
> virtio_reset_device(dev);
> ...
> device_add(&dev->dev);   /* triggers the initial probe */
> 
> A later sysfs bind does not re-run register_virtio_device(); it goes through
> driver_probe_device() -> virtio_dev_probe() only. So if the first probe failed
> after virtio_find_vqs() left queue_enable set, the next bind has no reset to
> clear it.
> 
> The added reset is only in virtio_dev_probe()’s error path, so it is not on
> the normal bind path and not repeated per bind - it runs once when a probe
> fails. Successful probes are unchanged.
> 
> Maybe the commit message wording is confusing.
> 
> BTW: Sashiko reported an issue in current patch, I think I may need to update
> patch as below(not tested):
> 
> --- a/drivers/virtio/virtio.c
> +++ b/drivers/virtio/virtio.c
> @@ -274,6 +274,21 @@ static int virtio_dev_probe(struct device *_d)
>  	u64 device_features;
>  	u64 driver_features;
>  	u64 driver_features_legacy;
> +	unsigned int status;
> +
> +	/*
> +	 * Driver initialisation must start from a freshly reset, acknowledged
> +	 * device. A previous probe may have failed and
> +	 * left VIRTIO_CONFIG_S_FAILED set: FAILED is sticky, only a reset
> +	 * clears it. The device may also have been unbound without being
> +	 * reset. Start over in both cases -- the reset additionally clears
> +	 * any queue_enable left behind by the failed probe.
> +	 */
> +	status = dev->config->get_status(dev);
> +	if (status != VIRTIO_CONFIG_S_ACKNOWLEDGE) {
> +		virtio_reset_device(dev);
> +		virtio_add_status(dev, VIRTIO_CONFIG_S_ACKNOWLEDGE);
> +	}
>  
>  	/* We have a driver! */
>  	virtio_add_status(dev, VIRTIO_CONFIG_S_DRIVER);

This adds an extra status read on data path.

> @@ -362,6 +377,18 @@ static int virtio_dev_probe(struct device *_d)
>  	return 0;
>  
>  err:
> +	/*
> +	 * Reset the device so a failed probe does not leave enabled queues
> +	 * behind (virtio-pci queue_enable can only be cleared by reset),
> +	 * which would otherwise make a later rebind fail in setup_vq().
> +	 */
> +	virtio_reset_device(dev);
> +	/*
> +	 * Status is 0 after the reset: re-acknowledge before flagging the
> +	 * failure, otherwise the status field jumps straight from 0 to
> +	 * FAILED and the next probe has to build on an unacknowledged,
> +	 * failed device.  Same order as virtio_device_restore_priv().
> +	 */
> +	virtio_add_status(dev, VIRTIO_CONFIG_S_ACKNOWLEDGE);
>  	virtio_add_status(dev, VIRTIO_CONFIG_S_FAILED);
>  	return err;
>  }
> 
> >
> >> 
> >> My test code as below, two parts: a test ko, and a userspace program.
> >> 
> >> ---------------Driver-------------------------
> >> // SPDX-License-Identifier: GPL-2.0
> >> 
> >> static bool fail_first = true;
> >> 
> >> static int vpt_probe(struct virtio_device *vdev)
> >> {
> >> 	struct virtqueue_info info = {
> >> 		.name = "vptest",
> >> 		.callback = NULL,
> >> 	};
> >> 	struct virtqueue *vq;
> >> 	int ret;
> >> 
> >> 	ret = virtio_find_vqs(vdev, 1, &vq, &info, NULL);
> >> 	if (ret) {
> >> 		pr_err("VTTEST find_vqs failed: %d\n", ret);
> >> 		return ret;
> >> 	}
> >> 
> >> 	virtio_device_ready(vdev);
> >
> >This is the bug, is it not?  If you call virtio_device_ready you must
> >reset?
> 
> ah, right. That test hook was only a minimal trigger for the core error path,
> not a model of correct driver behavior, so I've dropped it.
> 
> A real path in virtio_input:
> 
> err = virtinput_init_vqs(vi);        /* find_vqs(): queue_enable = 1 */
> ...
> vi->idev = input_allocate_device();  /* can fail */
> if (!vi->idev) {
>     err = -ENOMEM;
>     goto err_input_alloc;
> }
> ...
> err_input_alloc:
>     vdev->config->del_vqs(vdev);     /* no reset */
> 
> On modern virtio-pci, del_vqs() does not clear queue_enable, so a later bind
> fails in setup_vq().
> 
> I replaced my test with a failslab reproducer that fails
> input_allocate_device() in the real virtio_input driver.
> 
> Hope it is clear now.
> 
> Thanks
> Peng
