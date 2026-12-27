Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798383965;
	b=hZqsmTVD8Wk1jjoGfNWU5y6RkJOKCsfDPVUDPVefzYrlbmSpftdrB+eA3B1j98ZqZfdr
	 RYMHubh7+XM8pZTeqid61c2/K6Zy4whpjY74/sh1fVkSADIGLgqxeR1zQn27Y1ch5ohb3
	 0khugDMnY6WVYoxQXHWdFkBQpZtoEm2I8vI1+JW/3L1fwKaMktnmeGAxsYELK2DUjnHMf
	 UFahW1xpKytb8+ym/X2Qrde90h3In+6Sm530WDEfzSjSV/xFzGZkVt99ePGbPqX4SGda0
	 2ZZidVhqpY3ACeN52nInwlhllZRHhmGe1G/ICEhzvFHnYuDx4pDnI7L+GL99LPQBN8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383965;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=4+yYURzTNzmp2JRXvGKCY2uXzNrZklfO9WTRyv29o0M=;
	b=2N3TSf9azuPXHP3R2upOW4dKe52WuPY6QiNLGnEWIjnNsGzcs4yXWWmW1BDP5Gvxnp2e
	 tOCz1AySR0r49XmjE3CHbIv/UcM1BUFNf2LyoN5KaNMRmT74h+oNAFRcZJBKYNTEGmy2+
	 C0j5Fb714YbZFjr2lmUwz7UTIvM/irNDXy/ZyF+COpaTzNJIKjdzohkZSh/B1wa57iVqF
	 QWn+LvjaLeq2+IGEOyCIznJFy2i+mTudqX5padwdetP6FlhQJbE1IkPfukswahy3gJe1R
	 DPLTQGdz1/TCfn5bnZ2WUlzMFlZ4ryTq88eJurQod7cFz28R4qppSeDd6MiiGh8jI9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=uLAHdnly;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=rRvvLU6Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.2
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEDD8606A31F
	for <virtualization@lists.linux.dev>; Sun, 27 Dec 2026 15:06:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEDD8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=uLAHdnly;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=rRvvLU6Q
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com; s=arckey; t=1798383964;
	 b=YT5lpaPSo81To0h7GWzBeWoReQ+eG1fnxOy2XhbKZCB0mFzKqJKoI3JOEsyVkPjj02LrhxarWe
	  NGallQcCVXj0RaDywi3JoL7XWWNQhf/vpuSx24yPxIWxkgfdTfKIXLvnCkszC9UEPqeS45OiXd
	  i9pdk6TQgWHv2ch+HgB8On7vkHYzUlM0L14BsC+F0WDyXpgk0zJXA5l04ECAWQlPGtgwGBGy/G
	  bS3e5lhw9vk4fcZxk3AhNPljK0TvsmoOutpRs8apsOKDvZfEl92rZkPThxx/aEP5a85QSPWjvI
	  Z2sDA9xvkBs8l0weKuOWWJ+uz2sSz59xT24D68Ynw6dsEQ==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com; s=arckey; t=1798383964;
	bh=YvNQW+0MzBIW5h2rEYUF4iaA327lYMzxYNfLgExACbE=;
	h=Message-ID:Date:References:In-Reply-To:Cc:To:From:Subject:
	  Content-Transfer-Encoding:Content-Type:MIME-Version:DKIM-Signature:
	  DKIM-Signature;
	b=mVDXeCQwWDJIm04OPYvJz9RbcNhJ2iJPAgHqtUKRSoSlFFXWCfTgwS+0zY9GMdu0aCBswvqPeD
	  QfryDjpqV0P9uGBysJqH57xqX2SUOTmD7vpXIQITGADzJ0FTF85lZ+DJYv41HUGj8to2Q+IgiM
	  hy3so+3rZ30kjh15JVUl3VxR8c0VSddqC4fbX/SoWCofg1Lxg9PSE+Crc1QjsxdAgsCP4eibRq
	  3fipirmE/AagufeJ9UUJ0HpRPg8lMgXh42RKS66OJm2yOEyr7R5/GTwOY4aiu4apFdQKn3ngwz
	  ag/9YJCK5uCoqleSNqVx2DI+5oDvnT+mAHLDJYNEam1M/w==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Message-Id:Date:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:List-Unsubscribe;
	bh=4+yYURzTNzmp2JRXvGKCY2uXzNrZklfO9WTRyv29o0M=; b=uLAHdnly8w+V4xsyxiJzfYSbxB
	vgDXUyQcBMStk+kKvxjGj19vVxglf38spjHS8JW+4QBkR4/cRUbRVFt8jG6cT/kuWijc+u1s2vHqu
	cPOc27VIQJQ0KlWOTp99fqmTCWflhDSMfgala7D4scIcyTqs0WDZFXtMIW3ab7U87pbg=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-h034.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xhpoq-0000000HJ2S-1wi3
	for virtualization@lists.linux.dev;
	Sun, 27 Dec 2026 15:05:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Date:Cc:To:From:Subject:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=4+yYURzTNzmp2JRXvGKCY2uXzNrZklfO9WTRyv29o0M=; b=rRvvLU6QK+KPryQV261cWFfw7p
	/4jljUOMF6mr3254Ic6H9IKf9DmSwyi3ns9R70god5Bko1dp96ptY2ZaXD8TprAz6OzPZesfUM/lf
	zG8Z6BLwYqOjRBYfXR27jGdX45e8nV/1Z0nk9pjM/5X1pisAJcBnwWmZFbeUOBe7W5tQ=;
Received: from [87.15.232.140] (port=64218 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xhpom-000000004VY-1wrD;
	Sun, 27 Dec 2026 15:05:52 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] spi: virtio: reject short successful responses
From: Francesco Valla <francesco@valla.it>
To: Shawn Shao <shawnq1@163.com>
Cc: Francesco Valla <francesco@valla.it>, Mark Brown <broonie@kernel.org>, 
 virtualization@lists.linux.dev, linux-spi@vger.kernel.org
In-Reply-To: <20261224073555.1581786-1-shawnq1@163.com>
References: <20261224073555.1581786-1-shawnq1@163.com>
Date: Sun, 27 Dec 2026 16:05:45 +0100
Message-Id: <179838394500.207923.14408819359159599047.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2506; i=francesco@valla.it;
 h=from:subject:message-id; bh=YvNQW+0MzBIW5h2rEYUF4iaA327lYMzxYNfLgExACbE=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNmGmt4rn55aKzk/dKNVmVhikSdXxJ2tx4PlRfe3fE7OY
 dpvWhvQUcrCIMbFICumyBKy7sa9PXPNv6VtYHwEM4eVCWQIAxenAExE+C0jw9m0SWZTpgpe3TyN
 p2Z7ovjUK5xf9lh0+rluSnxuw/pjRybDf6dyli7p96J5u9dEsL//fHRpvlO5VMuGtGPH7Wyf9qR
 V8gEA
X-Developer-Key: i=francesco@valla.it; a=openpgp;
 fpr=CC70CBC9AA13257C6CCED8669601767CA07CA0EA
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - esm19.siteground.biz
X-AntiAbuse: Original Domain - lists.linux.dev
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - valla.it
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-SGantispam-id: 44cf86a0c3e0f714e6fd1cd08badd6e0
X-AntiAbuse: ID - 44cf86a0c3e0f714e6fd1cd08badd6e0
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xhpoq-0000000HJ2S-1wi3-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

Hello Shawn,

thank you for your patch!

> virtio_spi_msg_done() discards the used length returned by the virtqueue. A
> short response can leave the zero-initialized result status as TRANS_OK, so
> the SPI core accounts an RX transfer as complete although the device did not
> supply all requested data. A spidev read can then return stale bytes from its
> RX buffer to userspace.
> 
> Record the requested RX length and convert a short successful response to a
> transfer error. Keep an explicit device error status unchanged.
> 
> A QEMU fake-device test exercised short successful and error responses with
> the driver and SPI core. The driver and full x86_64 kernel build passed.
> 
> Fixes: f98cabe3f6cf ("SPI: Add virtio SPI driver")
> Signed-off-by: Shawn Shao <shawnq1@163.com>
>
> diff --git a/drivers/spi/spi-virtio.c b/drivers/spi/spi-virtio.c
> index 76d73d4a696e..cc4694208a2b 100644
> --- a/drivers/spi/spi-virtio.c
> +++ b/drivers/spi/spi-virtio.c
> @@ -29,6 +29,7 @@
>  struct virtio_spi_req {
>  	struct completion completion;
>  	struct spi_transfer_head transfer_head;
> +	unsigned int rx_len;
>  
>  	__dma_from_device_group_begin();
>  	struct spi_transfer_result result;
> @@ -45,8 +46,15 @@ static void virtio_spi_msg_done(struct virtqueue *vq)
>  	struct virtio_spi_req *req;
>  	unsigned int len;
>  
> -	while ((req = virtqueue_get_buf(vq, &len)))
> +	while ((req = virtqueue_get_buf(vq, &len))) {
> +		/* A short response must not be mistaken for TRANS_OK. */
> +		if (req->result.result == VIRTIO_SPI_TRANS_OK &&
> +		    (len < sizeof(req->result) ||
> +		     len - sizeof(req->result) < req->rx_len))
> +			req->result.result = VIRTIO_SPI_TRANS_ERR;
> +

The logic is fine, but I'd prefer not to modify the actual response
received by the device. A possible approach here would be to record the
received length in this callback and then do this comparison directly
inside virtio_spi_transfer_one(), using the RX length information
already available there. What do you think?

>  		complete(&req->completion);
> +	}
>  }
>  
>  /*
> @@ -214,6 +222,7 @@ static int virtio_spi_transfer_one(struct spi_controller *ctrl,
>  
>  	/* Prepare sending of virtio message */
>  	init_completion(&spi_req->completion);
> +	spi_req->rx_len = xfer->rx_buf ? xfer->len : 0;
>  
>  	sg_init_one(&sg_out_head, th, sizeof(*th));
>  	sgs[outcnt] = &sg_out_head;

Regards,
Francesco

-- 
Francesco Valla <francesco@valla.it>
