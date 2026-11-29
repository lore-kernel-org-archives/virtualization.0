Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795992448;
	b=n2d61c54ncoU/okT73Ooynd/FxKB1NbDod1jS3NvzqwMVm9uaq6LGWIwX9peVc5R89fv
	 87bQtwQqtNecwKhzZKC7lR5y8dPF3uVQWqhH5KT55K1+swSiwHfVlYLZjsCs+/iv6KP8A
	 0+m/wcecsbw6dRmDOhpsSWgIHseKql8AD/GziuxNUznaQ9Ngrcnvj3DVIAlSFs6VCRMdU
	 BimKVuVfUQr9lNxs7Pzd46CmoqdM4tALyJvqt6y0w66VRwG1LKFvBWRTQw8AtFTTd+aDC
	 QoH167xs4dLX8pxU0KtRSUwRYY8dBgiVZrHruM/xUHzHTnc1lb03jWppRSdEpb9JgIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795992448;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=Ma6Biicj9IJZIvCgcx/0gRnfBIOlxIl/C2156QtwFUQ=;
	b=WrTFh9xV4vjZ3G0nqi7bHkIS4pS6kjWn/X6D6RQNlkUfpbca10tSmY4LO1OGViFLOR47
	 fczvq9i/ErAptiEDBFqmfJ4OVI1A/kesiVoH2gKAgJAXSHPJvbqMfUzcTzi/zvk9R7QHI
	 FBTp/+6Zn8pZKpwACtIHzlsoEfQw+yvssH/2e5bAJb9P//9xoHG9AQ1rsRSf+joHxIGnl
	 FNj0I66gQCcwNuaonBTE0+x+4W+zKNMsFCIbM6BosEnSEt0/N4u9YnPtO5vvoIV7x9riq
	 C5q1zHLtglja72HwoUcRc5mHkVTTHhAPJwhXci1r3mcDaH/gFcxWnlfKiojMYp+u36Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=K9EL43MK;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=Le4caakx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.5
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00525606A325
	for <virtualization@lists.linux.dev>; Sun, 29 Nov 2026 22:47:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00525606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=K9EL43MK;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=Le4caakx
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; s=arckey; t=1795992447;
	 b=meWOnfL6M5O/HWEKUEnqqkpuixT3fqkepoziuAga2xH0Q7SlUhP1Uu+fYgw9WTxljLvj4LZnBs
	  Zwu6/KZ/+c7e4MbA1c3b3FS3RKtgZV3vm0PsotdtbSboVJNZ/HOJx1ACbPfaYI0Sczdw5zPCHA
	  J8DO9Bj0t09jXGUVGr2pJFk2neys/CSSES8xHuvnOWqJWHQzkoZuiVKrgMoIhEi4diS3K6wPyn
	  BN9NjOTJ76YVEOlffL7aJYZTAeu60MLL4wJN9BmJLRYHVTF6NxJT8ONe7MDIJVorAXR0DLjpXt
	  7dPyeTQ+u+uDbZlL43/HvrGHKqL8wjvT02twqY5Jhwm/pQ==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; s=arckey; t=1795992447;
	bh=cAJ+wolpGGldLTi7IncUqV25BlEdMeaPjJAzJWoao8k=;
	h=Message-ID:Date:References:In-Reply-To:Cc:To:From:Subject:
	  Content-Transfer-Encoding:Content-Type:MIME-Version:DKIM-Signature:
	  DKIM-Signature;
	b=yT2X2CJLT10XEnH6XcEN4ZOdg7FaCMU/iYT8FVtNaH4wu1b8sTlVkiK2hoEa3e/+0tgCaBQ27C
	  mmZm+1h9KLJmFD2OwV/lYHRGeifFiYRDLeQxbYRO1Vw08uaKDJZJmw7yFqaOFyxWlrIlDIDnlR
	  Wp+Kr+gWF9WEWJqJOo4VsRp+krIyWqOvXkW7bulhpb3CAeamp4CSWpWRafHvIaDhw+hdfFJ+3d
	  NwfCHSwI7Gi3n+csG/q3DvMTw1PDoGV05nVZg9ElNZO2YsxeG7rH+MXkZi14k0mYwenLEDdaTW
	  0RQ6r2KK9udc5QIP9AqCoBkURC9BSvKiK9usjyRN7bYrJQ==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Message-Id:Date:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:List-Unsubscribe;
	bh=Ma6Biicj9IJZIvCgcx/0gRnfBIOlxIl/C2156QtwFUQ=; b=K9EL43MKfS+PkxlhMyVRQhapw1
	eaH8TPK06J82+PKM8NS4e/tbvATv1pBQ1YakLxLEN9AkH55MXsCJ7hrkFBGJvpeVzQ6Hjw3y+msCh
	pulPWNBMJmmsqyS5fafVYSlpcUdsozzD51NSE8E+ZnjQW9Em/TfGEc69PK+tJrn9Yt2Y=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-dx93.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <francesco@valla.it>)
	id 1xXnfz-0000000Fexe-0FmV
	for virtualization@lists.linux.dev;
	Sun, 29 Nov 2026 22:47:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Date:Cc:To:From:Subject:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=Ma6Biicj9IJZIvCgcx/0gRnfBIOlxIl/C2156QtwFUQ=; b=Le4caakx8kBAemNLvUW0BY64HD
	Cw86zkZVR9TDs1VRP/KgDuQtfBmYYwx1/1Fvj0K04GJ/q8XQQEdlFPCH4vLPC+GdHSHz1M0YaTiGS
	IFz+ae3BSuf8VZ7Kzd6dH5ZjyUs4MbgeXIzDBSc+VMcsrO7roLp1z1RDbTag5mpgGZ+E=;
Received: from [79.28.115.6] (port=60864 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <francesco@valla.it>)
	id 1xXnfv-0000000045x-04hk;
	Sun, 29 Nov 2026 22:47:15 +0000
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
Subject: Re: [PATCH] virtio: Release the OF node when unregistering the
 device
From: Francesco Valla <francesco@valla.it>
To: Yige Jiang <yigejiang86@gmail.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, virtualization@lists.linux.dev, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Francesco Valla <francesco@valla.it>, sashiko-bot <sashiko-bot@kernel.org>
In-Reply-To: <20261119085343.virtio-of-node-a02bd3cf522b@gmail.com>
References: <20261119085343.virtio-of-node-a02bd3cf522b@gmail.com>
Date: Sun, 29 Nov 2026 23:46:54 +0100
Message-Id: <179599241419.3832046.16888999919458773994.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2041; i=francesco@valla.it;
 h=from:subject:message-id; bh=cAJ+wolpGGldLTi7IncUqV25BlEdMeaPjJAzJWoao8k=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNk8q3M72qwV3/5Jk6pIllr4X8v4msfCH48YfK4wxfLIq
 tXFp2R2lLIwiHExyIopsoSsu3Fvz1zzb2kbGB/BzGFlAhnCwMUpABPZvInhv4/Bl8VuBw8I891T
 Zp+XVHGeT2oqT+6uDxl8t80WONR7aDAyzGGZrH3xYO55D7sTM163SZe1+baecT729vWFggWO/rt
 U+AA=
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
X-SGantispam-id: 0dd0ae57186c85a629986b8ecd49677e
X-AntiAbuse: ID - 0dd0ae57186c85a629986b8ecd49677e
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xXnfz-0000000Fexe-0FmV-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

> virtio_device_of_init() acquires the OF node reference once during device
> registration. virtio_dev_remove() currently puts it on each driver unbind,
> although rebinding the driver does not acquire a new reference. Repeated
> unbinds can therefore consume references not owned by the virtio device.
> Conversely, unregistering a device that never bound to a driver leaves
> the reference held.
> 
> Move the put to unregister_virtio_device() so it is paired with device
> registration. Save the node pointer before device_unregister(), which
> can free the virtio device, and put it after unregister has completed the
> driver removal.
> 
> Fixes: 694a1116b405 ("virtio: Bind virtio device to device-tree node")
> Reported-by: sashiko-bot <sashiko-bot@kernel.org>
> Link: https://lore.kernel.org/all/sashiko-outbox-203883@kernel.org/
> Cc: stable@vger.kernel.org
> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
>
> diff --git a/drivers/virtio/virtio.c b/drivers/virtio/virtio.c
> index a8588d7ad109..c8be1a3f479d 100644
> --- a/drivers/virtio/virtio.c
> +++ b/drivers/virtio/virtio.c
> @@ -381,8 +381,6 @@ static void virtio_dev_remove(struct device *_d)
>  
>  	/* Acknowledge the device's existence again. */
>  	virtio_add_status(dev, VIRTIO_CONFIG_S_ACKNOWLEDGE);
> -
> -	of_node_put(dev->dev.of_node);
>  }
>  
>  /*
> @@ -604,10 +602,12 @@ EXPORT_SYMBOL_GPL(is_virtio_device);
>  
>  void unregister_virtio_device(struct virtio_device *dev)
>  {
> +	struct device_node *np = dev->dev.of_node;
>  	int index = dev->index; /* save for after device release */
>  
>  	virtio_debug_device_exit(dev);
>  	device_unregister(&dev->dev);
> +	of_node_put(np);
>  	ida_free(&virtio_index_ida, index);
>  }
>  EXPORT_SYMBOL_GPL(unregister_virtio_device);

Bug reproduced and fix tested on QEMU (aarch64) with virtio-mmio.

Reviewed-by: Francesco Valla <francesco@valla.it>
Tested-by: Francesco Valla <francesco@valla.it>

Regards,
Francesco

-- 
Francesco Valla <francesco@valla.it>
