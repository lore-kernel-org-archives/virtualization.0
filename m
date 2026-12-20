Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797809429;
	b=KVKN0lrVNRECWgqsQzWQ36wqiFPKfXW7HwoCYgUgu1arrbwWeJL+WnVhNs3JpJoLVr9A
	 XeZChe5T6dqzqjAj81d1FoaQJaRhl1lklYNBh9hF6eUsBR9FDhagWYZD/lrmZunTUyPgL
	 4VXLt78cobW2cRLdOxK6MJquj14oc4R1zI739WjUR4FamLvIBDxQFhxX2ZYCcYSeybBfe
	 EhevtHwsDywmQBQHbYHjkGKDeP5QFOuFShbEUShTM0qnWk83GvcDsflyergRbiRMAfvWI
	 Q9+TSgtEcsKuO6HFxjBX7B/AcBSDhnE5y1hEXsMSxtT/uw91xKY88OPuWGx4z5C/dnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797809429;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=TheawdI4Ur8G7Sy9Ds6dfoyxfNyk6uaKdGIobCFHxfc=;
	b=xFzlwuA5Jeq683cWZHGNXuJUN3qaJQ1S50Bslr0ncni/bqwyIcxLaHPVj3CNUHj9R7wk
	 XBtViyFZIUefG5Ss8dKFHYlgEArYbSEcC1XoCstC0i+byZmZmijef0sej+jNoMavhxkm6
	 GCAelqOGH2mhaWB1lfdtwW+7Gwrq3wNy2c9mz3ViGjxk0EUvvNS887eanG3Kf5YFqU07S
	 hk3y0+/3zJLHn05PN24h9E1wznsH3yaghuBeuYa/dOAKwYo8D+rLQMjLzTKVW5aE34l32
	 qiv5Q5x4EVLjnqMNusvD8L8kZC3GEYuP9Vs6HRwMzaxp7bzFkEEaQN78V7fMxo+VGfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=N2UtRlmD;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCDE8606A333
	for <virtualization@lists.linux.dev>; Sun, 20 Dec 2026 23:30:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCDE8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=N2UtRlmD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797809427;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TheawdI4Ur8G7Sy9Ds6dfoyxfNyk6uaKdGIobCFHxfc=;
	b=N2UtRlmDo/r/DJThtwvcazExFE2CodI/jHGuW6K796hZHZM8ZM6d4KtaD7iuX0HFNQ08Gc
	wFYQJqfDmuUSZYPb9rlcgzOhp5EFJGkraviSX8Ks6+Uil29Tuhm4KNRhwDViur806JxwXp
	AKD+G0Q3+ZvaQpSpQzk49kd78jxGNao=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-680-4-zcyVt2PkyL9oTEqo9pxA-1; Sun, 20 Dec 2026 23:30:26 +0000
X-MC-Unique: 4-zcyVt2PkyL9oTEqo9pxA-1
X-Mimecast-MFC-AGG-ID: 4-zcyVt2PkyL9oTEqo9pxA_1797809425
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bb69d84053so30551665e9.0
        for <virtualization@lists.linux.dev>; Sun, 20 Dec 2026 15:30:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797809425; x=1798414225;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TheawdI4Ur8G7Sy9Ds6dfoyxfNyk6uaKdGIobCFHxfc=;
        b=U9NlOr+2ydKlN6T7VmU0DuEBVDpg/4HR5gEULzsa9ZT+005PAbtNfQtnUPsJ9u2V5a
         g0SSSD4lktJ8pXhVMzDWz4DNwNuRZhspKvWXig73YnbGN+zod56G0Au1amZBmaHapND5
         1bHlPf9Z9QVERocA+n4xR3Ua6GzdKqWl9RMUhdDzjuiTpgOgNFf6Uz9T/Ru9Kovrljf3
         NfV0CXDHLusv9/4EESiEL3/IizHZpEW/sWmNjoIqCTipvEyi3kvRYQdcHKMhgT3C4wC7
         wq9OtMv8UMz44FXPBvHekmd4IogY8WANRW2IQn5Csxax8wK7naYBeF6Ihl7CzyHUbUkp
         A0HQ==
X-Forwarded-Encrypted: i=1; AL+hErH5SHSpDiQCAMG7V28uik27X9In9f1r1YuDbcTufsvNwj5DQ9Qup8xOf7zmpmXHNyTyCgoQ3cMhePerEbdApw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFvfNt1D8UOUy1zgVdOdrj0KjIRWucEkPTKAy/aeLBw6LEEv+5D
	VTqd3oHysTiS7Ij477IpJoIG9ITxCAsJHqyZS74QGGtILFYbcD+E+L08KQ50brjROnWcD+GwMvl
	SPOWKvrNMAhqlzUtDsK2CHgyU6e11y6EdtVt0jwZyOpcg4Sr7c/eBHV29aG6qifVKnyQi
X-Gm-Gg: AZFdTZeIefqJib9+M7OuFYuKQmVwvAGon7CCyf363rcoGoy/tZy0JcKIks5w5/hQknv
	yS0eiBfDZP8ReQx15hrv4q30BKszzMKXF+ODiNYf2uSqHGPgUvkj5G7kBzrG8bJE2XhmFuoycaR
	7JbPQzHK+UkvfJW2PQacf66cfs9DbxU5zQO1/UPVqJXdZYF76YwSm4fJ0+HIWQahiQH6DYBBv8r
	70h9QwIgzsFZhBoripsVuhoSvAq89x08zzcEdRr3yIg4ICwBAG4Ih5wtrnjKxuDhv9SsfLhVfk/
	VFZLfyM+R6glcOlGvUuninjx0C7CWdVRBF6UZZSV5BBbBJA4vH2aqmEYQS5O7IPNOZoT5V8ddnh
	5nBgWPdoOYLrNbSoOHStGK20qW5PK2znptL3VBX7idh9JRb4e+PZugg==
X-Received: by 2002:a05:600c:4e09:b0:4bd:c227:dea0 with SMTP id 5b1f17b1804b1-4bdc227e212mr23281755e9.10.1797809424799;
        Sun, 20 Dec 2026 15:30:24 -0800 (PST)
X-Received: by 2002:a05:600c:4e09:b0:4bd:c227:dea0 with SMTP id 5b1f17b1804b1-4bdc227e212mr23281405e9.10.1797809424301;
        Sun, 20 Dec 2026 15:30:24 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm85777955e9.1.2026.12.20.15.30.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:30:23 -0800 (PST)
Date: Sun, 20 Dec 2026 18:30:17 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: gregkh@linuxfoundation.org, rafael@kernel.org, johan@kernel.org,
	corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
	broonie@kernel.org, geert+renesas@glider.be, linusw@kernel.org,
	brgl@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com,
	alison.schofield@intel.com, iweiny@kernel.org, jasowangio@gmail.com,
	eperezma@redhat.com, xuanzhuo@linux.alibaba.com, jgross@suse.com,
	sstabellini@kernel.org, oleksandr_tyshchenko@epam.com,
	baohua@kernel.org, xiaqinxin@huawei.com, m.szyprowski@samsung.com,
	robin.murphy@arm.com, u.kleine-koenig@baylibre.com,
	driver-core@lists.linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-spi@vger.kernel.org,
	linux-gpio@vger.kernel.org, nvdimm@lists.linux.dev,
	kvm@vger.kernel.org, virtualization@lists.linux.dev,
	netdev@vger.kernel.org, xen-devel@lists.xenproject.org,
	iommu@lists.linux.dev
Subject: Re: [PATCH 06/10] vdpa: Allow untainted use of driver_override
Message-ID: <20261220182928-mutt-send-email-mst@kernel.org>
References: <20261220231616.2142382-1-dakr@kernel.org>
 <20261220231616.2142382-7-dakr@kernel.org>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261220231616.2142382-7-dakr@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: RGlSJ153VZ7GcOc102t7L35habeDdyyPcMxWXSOrvjU_1797809425
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 21, 2026 at 12:15:50AM +0100, Danilo Krummrich wrote:
> Commit 539fec78edb4 ("vdpa: add driver_override support") added
> driver_override so userspace can choose which vDPA driver binds to a
> device. Without an override, vdpa_dev_match() matches all vDPA drivers
> and the first one to probe successfully binds.
> 
> Neither vhost_vdpa nor virtio_vdpa opted in, so the driver core now
> rejects matches via driver_override for both drivers by default.
> 
> Set .support_driver_override for both drivers to restore explicit driver
> selection.
> 
> Fixes: 9472d33e3998 ("driver core: Disable driver overriding by default")
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>


But can actually limit what is the override?

Because the reason we have these is just so people
can bind virtio-vdpa as an option.

It is not an arbitrary driver.

> ---
>  drivers/vhost/vdpa.c         | 1 +
>  drivers/virtio/virtio_vdpa.c | 1 +
>  2 files changed, 2 insertions(+)
> 
> diff --git a/drivers/vhost/vdpa.c b/drivers/vhost/vdpa.c
> index c912ac40ca37..44efe17b297e 100644
> --- a/drivers/vhost/vdpa.c
> +++ b/drivers/vhost/vdpa.c
> @@ -1761,6 +1761,7 @@ static void vhost_vdpa_remove(struct vdpa_device *vdpa)
>  static struct vdpa_driver vhost_vdpa_driver = {
>  	.driver = {
>  		.name	= "vhost_vdpa",
> +		.support_driver_override = true,
>  	},
>  	.probe	= vhost_vdpa_probe,
>  	.remove	= vhost_vdpa_remove,
> diff --git a/drivers/virtio/virtio_vdpa.c b/drivers/virtio/virtio_vdpa.c
> index f9559b6b2e0b..47b745ff2a49 100644
> --- a/drivers/virtio/virtio_vdpa.c
> +++ b/drivers/virtio/virtio_vdpa.c
> @@ -534,6 +534,7 @@ static void virtio_vdpa_remove(struct vdpa_device *vdpa)
>  static struct vdpa_driver virtio_vdpa_driver = {
>  	.driver = {
>  		.name	= "virtio_vdpa",
> +		.support_driver_override = true,
>  	},
>  	.probe	= virtio_vdpa_probe,
>  	.remove = virtio_vdpa_remove,
> -- 
> 2.56.1
