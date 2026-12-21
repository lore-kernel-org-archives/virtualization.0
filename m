Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811675;
	b=tejB7W1Nwt5cyha8vMC5j1mIsK57G9jCxUIRhQZpQ+Cklx1iFGjjlZYZi0JaMZeunmiZ
	 3hSuZYfyTy0hvgGCPx3nPDOMTFkl9s8JEQsbPVafyBA6ptPsB03RMBM9lH2bIza0Fg0u3
	 IitlKVff2c7TUi10+lOFbVShPPFE0WQ1CFPBMu/Y77BS10yMht5WOQBCPhtwTiyqlUei/
	 FwfPelZmkmmNg7xBr/aKqvJycULp7YSAn4Qu101E9Eq5ifojxHPSUuOhMuTBkrBKr5ml6
	 NeJTqJVU5PGIthSVlyq3kmObRwaeOwRmQOvd7fC+H/CSfQSzHrwoghJRjHhIejA+dLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811675;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=irxmBmUwxcuNM464gWvB3+PuSIYjuYIyjFBhXTBNpkQ=;
	b=QNmhyOPSDpf96su3JoVWROU/nGZW3YsIC0SCbcWQhhUgsbtc4GBUXSUH5vDFObgKE6+I
	 mLxxKV1JwheW5qiVZ/4/Hzr8GvXJN1LossOXagnDbnVWGeVKTSwPJvsTCtAOgBJ2Cf79L
	 N6iEaTeTTrtCbDNu2y6HwGou3WZBVOXJeFmT5CKw1AizAjpKz8DAy0wZOycp0ceG4+z9L
	 JoBmatO9LA4fWUWCSzO5m7k8M/8OvmwNC3q+EMjwcmSP9hm+HF7chTVkCSej8hJv9OQlN
	 yF8+zenjmycbS3LFeYshC8qOet4ptssADN3iU2Y/mwFj/MJ11L/GX6dmXk3Wx7hXYew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=izlofZeu;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25CEB606A68E
	for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 00:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25CEB606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=izlofZeu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797811673;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=irxmBmUwxcuNM464gWvB3+PuSIYjuYIyjFBhXTBNpkQ=;
	b=izlofZeu+zj/QQtAFlIK3KSxdaDynUbc9n1QrAyamUrHqlMl+jDu6fR2hyLqvGUO6fa7Cc
	3Tg9qim2EOP1EkTgAU0ePavbUux5lPiwml+N5fQ06INsW+3MUUDQarvQmDkIq5H7qUgdx8
	pKHyUphf6TE4x72LXMVAgtlKJmglngA=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-668-4ZVOj_-rMKm2NMFPQUZZ-w-1; Mon, 21 Dec 2026 00:07:51 +0000
X-MC-Unique: 4ZVOj_-rMKm2NMFPQUZZ-w-1
X-Mimecast-MFC-AGG-ID: 4ZVOj_-rMKm2NMFPQUZZ-w_1797811670
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bdc05dbf05so3770885e9.2
        for <virtualization@lists.linux.dev>; Sun, 20 Dec 2026 16:07:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797811670; x=1798416470;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=irxmBmUwxcuNM464gWvB3+PuSIYjuYIyjFBhXTBNpkQ=;
        b=UEoXF3j/SWAghWt6DfYxvXCEwirMGfnixCJvLGp0uD76TGC0WnRaclJ4+7XOB2XkCi
         ZBx/wCbzMINfop76vOGDVBAiEIcAfwalBX9NEVgt7Jf7iKMKaaLYgS3XDAa88NMWkUqh
         mGpPPWws/Dx6wTXkZRF9Dnva5WEzjUKKjEMFW61GYFYBVPBwxICTVmFfe0cmuP8XCdOZ
         2ddywnfMV0d49EpvK39/4ErmT0ZKh6VGY14h+DeSg+51g4pwHAjxOLpRw7QBbb+uwgS6
         R2tfP3wjiKXV41d44QLy/vGmOb+qe75JlfWnns3h0bIu1u/5NstFz3XwYRFleUMWwAmK
         ANlw==
X-Forwarded-Encrypted: i=1; AL+hErEsyU59My/8rHyztwEfBr0Je6hutLs3d+oAW+XxqXxSzCEwtVoZ5MXcbIos9KVUNlXtVFeAkoAqvAtHx2DILA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGW2ixVhNWoruAQ1HC6uGiwwtnpP2XIrYTaOlAPeRZDOGjLNh4d
	59oelPdEJDBzzMWWljvHZ5h+IUD42vlPHPP9wVHSxfbEihYgNv3fcp+K/oWNw5ZqEo4dK1rrs0s
	7RfgPYG9XOA05HlMMnBE6ROt+DFM5i0n02pkBIUStaYhYXSjwT397gZ6PnZq5qsHoL8Kj
X-Gm-Gg: AZFdTZft8liR24HP4QrGza+8dZojGQKz7LIVyPsUoiyGGlTg6cmT3+rPRcR+oQOLzwV
	Tca6V5ID7NDf7Wu1LW633Bpt9FBUeRNkaNOO9+AMtql4ZD5EtCKwUZ1iItFmb/kYHnadubVbk5K
	kmGB0AAzLSoFTY84nWm+kPGVChjafUw9ufSqZ5yMcQTVemKASRwjFRpLZtXpy/ijLeDp7Yb7AY4
	AMEFNjlfgqmYARJIBtELD5xModunSA8LRzyP0goSDFarz35g/7NIi5zk9giAqvuVhaloXCk3K4D
	5eMBDqmsafXGzkMnK4x0ycrg810ghmkfr47Ck4jGJSl6qJIusPDvMuBADf+RIWOjTrq4hv8avyu
	mQ9s5ZQRSz+TrHi7vLgmYUGmevJwNWzPHgWn6s9ljJ89JkcEdGjzaWQ==
X-Received: by 2002:a05:600d:c:b0:4bd:b28d:ec1b with SMTP id 5b1f17b1804b1-4bdb28dec53mr75662025e9.6.1797811670195;
        Sun, 20 Dec 2026 16:07:50 -0800 (PST)
X-Received: by 2002:a05:600d:c:b0:4bd:b28d:ec1b with SMTP id 5b1f17b1804b1-4bdb28dec53mr75661815e9.6.1797811669748;
        Sun, 20 Dec 2026 16:07:49 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e03e7sm13427788f8f.33.2026.12.20.16.07.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:07:47 -0800 (PST)
Date: Sun, 20 Dec 2026 19:07:42 -0500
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
Message-ID: <20261220190653-mutt-send-email-mst@kernel.org>
References: <20261220231616.2142382-1-dakr@kernel.org>
 <20261220231616.2142382-7-dakr@kernel.org>
 <20261220182928-mutt-send-email-mst@kernel.org>
 <DNPYXSZP6Z28.3CQOZB188BAJB@kernel.org>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <DNPYXSZP6Z28.3CQOZB188BAJB@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: W4iXx7onESRQbTAGzqJ-rnr5LZE7afnIbhDznf_P390_1797811670
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 21, 2026 at 01:02:39AM +0100, Danilo Krummrich wrote:
> On Mon Dec 21, 2026 at 12:30 AM CET, Michael S. Tsirkin wrote:
> > On Mon, Dec 21, 2026 at 12:15:50AM +0100, Danilo Krummrich wrote:
> >> Commit 539fec78edb4 ("vdpa: add driver_override support") added
> >> driver_override so userspace can choose which vDPA driver binds to a
> >> device. Without an override, vdpa_dev_match() matches all vDPA drivers
> >> and the first one to probe successfully binds.
> >> 
> >> Neither vhost_vdpa nor virtio_vdpa opted in, so the driver core now
> >> rejects matches via driver_override for both drivers by default.
> >> 
> >> Set .support_driver_override for both drivers to restore explicit driver
> >> selection.
> >> 
> >> Fixes: 9472d33e3998 ("driver core: Disable driver overriding by default")
> >> Signed-off-by: Danilo Krummrich <dakr@kernel.org>
> >
> > But can actually limit what is the override?
> 
> Only virtio_vdpa and vhost_vdpa opt in to driver_override, both of which already
> match all vDPA devices unconditionally in the absence of an override.
> 
> > Because the reason we have these is just so people
> > can bind virtio-vdpa as an option.
> 
> Commit 539fec78edb4 ("vdpa: add driver_override support") suggests that vDPA
> treats driver_override as a regular uAPI rather than a pure debug mechanism, is
> that correct?

Yes.

> If so, without this patch setting driver_override would either fail, or with
> allow_driver_override in the kernel command line taint the kernel.
> 
> If that is fine, that'd be even better, as I'd like to reduce the use of
> driver_override, and I'm happy to drop the patch. :)

It's not fine.

> > It is not an arbitrary driver.
> 
> The comment in vdpa_dev_match() says
> 
>         /* Currently devices must be supported by all vDPA bus drivers */
> 
> and vdpa_dev_match() indeed returns 1 unconditionally in the absence of an
> override.
> 
> Hence, driver_override only restricts which of the otherwise matching drivers
> can bind to a vDPA device.


OK.

Acked-by: Michael S. Tsirkin <mst@redhat.com>

