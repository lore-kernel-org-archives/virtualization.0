Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648213;
	b=vFpziv2JwQZLdrmJqyOym1S+PoA0oBpiYxiez+4YyXAyZs5B6cG1gbmCEC8cFQphd60x
	 nw8rKHs5SzYOw/K4/8hWTUPAbXsyMLgZ5sepwHjlT0cA2aqntZtxNmcWJagqFgz0f0TfF
	 /b+UQa/5DG2TO/CMfNDd2aYiCzBA2i/VEvABqldyuUxrPeAAuDlBNrM3+XszQKO/31k4S
	 hy2/4Ola8Iv5/X5Fhpu9FJZfs6Fu+MchxjyS/50+M68sGvQ1s+0eSCMUvMtu/ZiYcrPt5
	 L0X3gbbOfOH6Z/l9ShyZkC2SrY8yX4dLUeGxk/TE3iiExRK0suKPKMh+R0q7GX6HFQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648213;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=RtSMguZ2FscDTNbN/BxZ53SOctyaz0eKeMu9d0+MEak=;
	b=Xjv70ftpMzp5/8L68/66esvWVGHWLJk2Nd9LDeg9326LG4watmjMWgBhyfk9o4u+6v3R
	 1yuojiGWViony2ldzOKVBlpX0WtoxUZyxLAm9yW2Y9vybQr/M3i894JP4U7POjf272hJM
	 +6IbQa0p73lekLNCGAQLYQEk3WcQQaw4NcZlOEgCB65VQ2/d/2dx0VG8kXCP9P6EdODEM
	 jpd2/SJqmY5FoTJ4sCUpRKYpJqk8EzdNRlzUtdggal51kbm0Ou6/zIOfEk2gVB004eldM
	 mxtxcQ1UDCNFnA1TlN75Tj1wxQrku6FNawPxB/+nl45QVQiZGsSxgoE82GxWklafTbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="JXdSY/E6";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24F88606A31F
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 16:30:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24F88606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JXdSY/E6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798648212;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RtSMguZ2FscDTNbN/BxZ53SOctyaz0eKeMu9d0+MEak=;
	b=JXdSY/E6glGd/7bfEmOUMU4LDgVgCD3/xyCzPIiOIkLeiYei68nGTR/XcqagvJVdXrKbU+
	nagjnnbpWVUuK8DBFUWlC1FjRrcM9g4puMNHgYYUmu6Lsi4OOAxZ2K4z2r7WWqgnIbPEr5
	D9FUfPHT7j3HUybEUII5+2FTGFBbThM=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-77-M6Nb0LUpNOebHZHYfU_k1g-1; Wed, 30 Dec 2026 16:30:10 +0000
X-MC-Unique: M6Nb0LUpNOebHZHYfU_k1g-1
X-Mimecast-MFC-AGG-ID: M6Nb0LUpNOebHZHYfU_k1g_1798648209
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bdca524a5fso62711145e9.0
        for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 08:30:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798648208; x=1799253008;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RtSMguZ2FscDTNbN/BxZ53SOctyaz0eKeMu9d0+MEak=;
        b=Udf2zR1Fa0VwDtTDvVhHx1kaPwljRPyMrT6sTn6zRnFnZ6i1BO8jeDtCV4+8Ix2LFP
         Dd/OZgFOh/XPbNOGuzqL8RikiH/nvRLOO/5VMruL6eKLPqHcLaEQ+rR5BM8fi2Oj9sT5
         e0aNKmN/9pf+xwvZyvFuE6m+nWkAVlwI6MoDEDi6BpszAXwauNuM+GEFInfUJvhxPlKI
         awzEAcWzzSVJM8FYZbHbJqhJw2mxThR32IQgYNXAZjPMRpkibdyjiavOS7KjAz0n1OEQ
         edHKs+r+P3PMRiPk7xrGzYH8jtBYK64YWz27ksu0LWQiQbp0XDp5H0mpg99j5zGXFKEL
         Q65g==
X-Forwarded-Encrypted: i=1; AL+hErHR/ZT/1eoTCdQe7IG9rSEVLPRN3gneJwXuSahIMV4xQiadwSYmbANe9pVEScWxqDtPbfHvIxcCFpGCwuIfcA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFUEU1/CiYS1BUb5yOlgiJCqiHXtNd3+Bvq+Mh7CVljBOOCngKw
	+fP9VG7+MD9Lq2SLLzyquKaekuwnxIBrRTTg+vOdawt90fVnPQMrHtU+IumNgbxkg7IjCVvl87t
	IjhvuIp6VgVOMORreMfcLccQUfR2cSmrXHkzMhtKbPNt4okdItvUm8465GrbU14EGIAt2
X-Gm-Gg: AZFdTZf2pExuzaFXVobmgjDWytw4uV7X3tyuGFuPdhYCH5qhzPneF08VTfsdQBC5Hl/
	XBT+nJJBcp0G3Bwq84MktJ4jIAmONAuh6WHzIFCpR7usc7VhPgAkb3sXbHUNtWpM8YYDqEJPqaM
	gKmC0g2jChiPwKA6hX2znJ9MMuGXAjm/C8+yz7UA2TC3qjNMeaqFwbcx8wPMbW6RWA29G9xocgo
	rLgiTyE79pnYpNIH7XfsxzBPx4r7pKnCeFI2wPj8iT4XsFVpqaX13j7nd9kWsWxhytU5yQnS+nk
	+FNI0w96gHNP5HFXZLtXuivsgmK+6QWsUDBpXX+r7llEZSiVrEM2gSso15AkvH9pB50pbPbHkAY
	Tcu3wzd7Vn9ZVUtQtv9LRjQWfypGXP3TpzanXdJzGTf+GAzz+uGbd
X-Received: by 2002:a05:600c:4616:b0:4bd:8206:e828 with SMTP id 5b1f17b1804b1-4bdccf5d191mr326103215e9.12.1798648208399;
        Wed, 30 Dec 2026 08:30:08 -0800 (PST)
X-Received: by 2002:a05:600c:4616:b0:4bd:8206:e828 with SMTP id 5b1f17b1804b1-4bdccf5d191mr326102935e9.12.1798648207837;
        Wed, 30 Dec 2026 08:30:07 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1401:eb00:f6ac:f9d1:6f57:bfe])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f16fd8fdc8sm15165197f8f.12.2026.12.30.08.30.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:30:07 -0800 (PST)
Date: Wed, 30 Dec 2026 11:30:04 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: sashiko-reviews@lists.linux.dev
Cc: Shahar Shitrit <shshitrit@nvidia.com>, virtualization@lists.linux.dev,
	Eugenio Perez <eperezma@redhat.com>
Subject: Re: [PATCH v2 1/3] virtio_pci: Use GFP_ATOMIC under admin virtqueue
 spinlock
Message-ID: <20261230112908-mutt-send-email-mst@kernel.org>
References: <20261229161905.37776-1-shshitrit@nvidia.com>
 <20261229161905.37776-2-shshitrit@nvidia.com>
 <sashiko-outbox-293054@kernel.org>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <sashiko-outbox-293054@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: xZV0V0mS7CO0pG-7Mikup9t4QnEozFdEZfb87ENxNxI_1798648209
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Wed, Dec 30, 2026 at 04:18:45PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] virtio_pci: GFP_ATOMIC indirect fallback causes unbounded
>   ENOSPC spin loop
> --
> 
> commit 1ea87e9b41d9fdd04e4e806eda990d638f4c3992
> Author: Shahar Shitrit <shshitrit@nvidia.com>
> 
> virtio_pci: Use GFP_ATOMIC under admin virtqueue spinlock
> 
> This commit switches the virtqueue_add_sgs() allocation in
> virtqueue_exec_admin_cmd() from GFP_KERNEL to GFP_ATOMIC so it does not
> sleep while holding admin_vq->lock with interrupts disabled.
> 
> > diff --git a/drivers/virtio/virtio_pci_modern.c b/drivers/virtio/virtio_pci_modern.c
> > index 28ccb2130e277..78b9972fbb169 100644
> > --- a/drivers/virtio/virtio_pci_modern.c
> > +++ b/drivers/virtio/virtio_pci_modern.c
> > @@ -101,7 +101,7 @@ static int virtqueue_exec_admin_cmd(struct virtio_pci_admin_vq *admin_vq,
> >  		return -EIO;
> >  
> >  	spin_lock_irqsave(&admin_vq->lock, flags);
> > -	ret = virtqueue_add_sgs(vq, sgs, out_num, in_num, cmd, GFP_KERNEL);
> > +	ret = virtqueue_add_sgs(vq, sgs, out_num, in_num, cmd, GFP_ATOMIC);
> >  	if (ret < 0) {
> >  		if (ret == -ENOSPC) {
> >  			spin_unlock_irqrestore(&admin_vq->lock, flags);
> 
> [Severity: High]
> Can switching to GFP_ATOMIC inside the unbounded -ENOSPC retry loop turn an
> indirect descriptor allocation failure into an infinite busy-spin?
> 
> VFIO live migration (virtiovf_read_device_context_chunk() ->
> virtio_pci_admin_dev_parts_get()) passes scatterlists of 256+ order-0 pages.
> alloc_indirect_{split,packed}() kmalloc 32 bytes per SG entry, so GFP_ATOMIC
> cannot reclaim or compact for these multi-order allocations under pressure.
> 
> When indirect allocation fails, virtqueue_add_{split,packed}() fall back to
> direct descriptors and return -ENOSPC when vq->vq.num_free < total_sg.  If
> total_sg exceeds the ring size, the cpu_relax() loop spins forever without
> cond_resched(), causing a soft lockup and starving vp_modern_avq_done().


> Could the -ENOSPC path yield or bound retries when direct descriptors cannot
> fit, instead of spinning indefinitely?

preferably wait until some are consumed.

> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261229161905.37776-1-shshitrit@nvidia.com?part=1
