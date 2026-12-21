Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869047;
	b=o1aiX3dVQnQ4uCmqNWr6AvZjM3BHscrcNxQ6NCsnMDXCY7+wZmQOWQsWcW3dBnI1v/T9
	 Cy7/kCP/8J6QQoATLRyfxBdhM0IwiMtIKVxvZsyaNax3q8Z2FXPC/gJKci2TZ6lk7xTdT
	 po36BqQw6d3H7ENVIWVHY8xEjDUlrx2fRb18p7b1cIbXLYTrbCNk00wF2+U1yDErdMXay
	 NHGR0JDmml/k/el6/dG8qGiAWtQIoE2tc8krzD0Wrx6FZGNfofcqsCRMLkBlBhrL2XqlE
	 2RZJUwjPtQvOinsobCrvFnL99Hlt+wvNSVlcyp12sQ7+GX05PH9yPQIJPdU+lnn3bnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869047;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=JrdfwTXzKuG2tuZTtb+ih85Yw/b56WU3zC1uO0G4574=;
	b=PZINpeYH716euT+rg+JbUPmZvAU6IMqwNy4/+5K8krywo5AsCnQCwFYmtVbFwFdjrhqG
	 YxzoitcWW5+hTRO16swo9dV8ya2eK1e8Hj4Q7f2UwVdU4lLJv3kjqSfTD1vuwEj3S8tPe
	 EvzGguDjzSEnA0VnUSh7dhxe9SsgZ7Pyrc6cElf/oVJL9jNUUTAUIkwctfZ7J2g1iujlo
	 Ho74YPRhpqn7kfUIzLfjwacqZ1JmSIje4KVW6/cpAs8Ktff5Iio8rHvr/XcyAETr813lX
	 Ihugzm8pnZnl8PCK+T0Ee4yW8C7pAvxlLYlN7Uf2w8BDaknjqpCQo8uguEOyYX5WNFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Twcn1NZv;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0DE9606A33B
	for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 16:04:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0DE9606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Twcn1NZv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797869046;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=JrdfwTXzKuG2tuZTtb+ih85Yw/b56WU3zC1uO0G4574=;
	b=Twcn1NZvvXSEA3pcRmenNHvUs4QgGQX0Bng0r91AY5kGL+XQqcQQsBLJOk6P2FOwjCOPSd
	lSQ6BAapXljlkL8Hlvq7Hm//RodWJ005MHU0bAjmQ2XzYVgyGbD74V/hTKh6wXr/FvoeLc
	vHwR0tsKFYu4ZDt446mkAsPYfTr/66g=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-615-LU9w2nKkN1ivvWJrneJfKA-1; Mon, 21 Dec 2026 16:04:04 +0000
X-MC-Unique: LU9w2nKkN1ivvWJrneJfKA-1
X-Mimecast-MFC-AGG-ID: LU9w2nKkN1ivvWJrneJfKA_1797869043
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4ef907d580bso1381061f8f.1
        for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 08:04:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869043; x=1798473843;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JrdfwTXzKuG2tuZTtb+ih85Yw/b56WU3zC1uO0G4574=;
        b=KP18uNYfEKriV2PSd3DbL44ELX0jHowLmMImJVoBSnPOr4eANBppgDR2cjcK4AOayf
         cMhdDiuShXQtrdodQFhIQfkBZriVCHYfNVNWCftIFjr/dvla0+QdB/2tFBMFn3EP9gxn
         BhBljkRfXfZRTrzsrsGeOO09CFyMRyXEZj0ofkG46ozwqQQ0p/vtNi/8jPSWaKM+uyNT
         gJWexEgRyohbWX74xHGq+ZyE7LP7CwVmznKUu876Pq6yWcL/Y2Yi5OeqPxdIYqkMJjq+
         SsHlE90M7BGrSbp4wKEMhekNV6Ul9YhaYM3DKomloK1pJeKEaHDKDDL9cFx7xuSvcGfa
         Rupw==
X-Forwarded-Encrypted: i=1; AL+hErEqh3p3w/aCJc50lTQW0l5qMzzcvFkQbpbD1XY7a0JrSt/YI+2WQKtMSzmMjA8OJWpJhR0xdMQ0OSX4OjFHMA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFIADoGIZUdN0z0Zbb2VRdNJqp5x1SSKAdzXDTEaJ/msDiHltsJ
	ODfE8UCGnnAlbLXxScpFd493/Zf2UUBzpSC6ytBWlluhiPRL/xLofCgEoHUjoIghtwGAJWqUk7N
	jjh9i6L6OfhHtjiZIL8xSdSoOdgPFNA0BkyVVeYqEBcoF4HNNf2bYDOHcgRvPA593RrlL
X-Gm-Gg: AZFdTZfF2vsJFc1gsy7eaIt+By2evv/+1VBgR038tZbFpJt3qI4n8wdCRe58uqEvyrT
	E0nUdKmx0DvHggjyLBzuBjOXWtthxDue3kZhozrwLoWgP8jnjB6YT4/CHJs5JDL1t12/BDXSO4x
	xHc2VDGnrtgpn04kcJKFM3FDIFBuxuOK+BwcW6I/S32RpEnk7X6m67ls4Im//hqPKRbXZgKzczX
	rAaHQqTbegatIRd0GuqA9GTV+5062CeYwjnrT95rA1HbqPVWl3sK2SLV8/HZU8NmovTB/tLnJTP
	Cp/vh4GLLYRa9Oll5/5SIxTGnGWPUHywaylR44gm8+iFvreQmC4d5sU3sU5HuMfEfCFLOj0Wopc
	A2G+OTxvuI5rWi0IMd70xdtfI1pGDca9TCVlTlsqs5rwMhbxxllI1Rw==
X-Received: by 2002:a05:6000:144c:b0:4ef:f2c9:d644 with SMTP id ffacd0b85a97d-4eff2c9d6a7mr2706814f8f.50.1797869042644;
        Mon, 21 Dec 2026 08:04:02 -0800 (PST)
X-Received: by 2002:a05:6000:144c:b0:4ef:f2c9:d644 with SMTP id ffacd0b85a97d-4eff2c9d6a7mr2706765f8f.50.1797869042052;
        Mon, 21 Dec 2026 08:04:02 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm18326948f8f.17.2026.12.21.08.04.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:04:01 -0800 (PST)
Date: Mon, 21 Dec 2026 11:03:58 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Yuho Choi <oss.patchbox@gmail.com>, g@redhat.com
Cc: Gonglei <arei.gonglei@huawei.com>, Jason Wang <jasowangio@gmail.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	"David S. Miller" <davem@davemloft.net>,
	wangyangxin <wangyangxin1@huawei.com>,
	virtualization@lists.linux.dev, linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] crypto: virtio - Disable the data queue done work on
 remove
Message-ID: <20261221110339-mutt-send-email-mst@kernel.org>
References: <20261221155142.705582-4-oss.patchbox@gmail.com>
 <20261221155142.705582-5-oss.patchbox@gmail.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261221155142.705582-5-oss.patchbox@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: xYX42ze2Xk1IVwL12Ba1tSkg8RU7dctKEWtwA_drW0w_1797869043
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 21, 2026 at 03:48:42PM +0000, Yuho Choi wrote:
> virtcrypto_remove() cancels each data queue's done_work before it resets
> the device. A data queue interrupt that comes in between queues the work
> again, and the work then runs on the queues that virtcrypto_del_vqs() has
> freed.
> 
> Use disable_work_sync() so that the callback cannot queue it again.
> 
> Fixes: 67cc511e8d43 ("crypto: virtio - Wait for tasklet to complete on device remove")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>


this one makes sense.

Acked-by: Michael S. Tsirkin <mst@redhat.com>

> ---
> Tested as described in the cover letter. Before this patch, unbinding
> the driver gives, 3 of 3 times:
> 
>   BUG: KASAN: slab-use-after-free in virtcrypto_done_work+0x1ba/0x1c0
>   Read of size 8 at addr ffff888004b44000 by task swapper/1/0
>   Freed by task 168:
>    kfree+0x129/0x3c0
>    virtcrypto_remove+0x2e2/0x470
>    virtio_dev_remove+0xb1/0x1e0
>    device_release_driver_internal+0x32d/0x520
>    unbind_store+0xdb/0xf0
> 
> With it, the callback no longer queues the work, 6 of 6 runs are clean,
> and binding the device again works.
> 
>  drivers/crypto/virtio/virtio_crypto_core.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/crypto/virtio/virtio_crypto_core.c b/drivers/crypto/virtio/virtio_crypto_core.c
> index ee83bf6568f0..65a941eef956 100644
> --- a/drivers/crypto/virtio/virtio_crypto_core.c
> +++ b/drivers/crypto/virtio/virtio_crypto_core.c
> @@ -500,7 +500,7 @@ static void virtcrypto_remove(struct virtio_device *vdev)
>  	if (virtcrypto_dev_started(vcrypto))
>  		virtcrypto_dev_stop(vcrypto);
>  	for (i = 0; i < vcrypto->max_data_queues; i++)
> -		cancel_work_sync(&vcrypto->data_vq[i].done_work);
> +		disable_work_sync(&vcrypto->data_vq[i].done_work);
>  	virtio_reset_device(vdev);
>  	virtcrypto_free_unused_reqs(vcrypto);
>  	virtcrypto_clear_crypto_engines(vcrypto);
> -- 
> 2.56.1
> 
