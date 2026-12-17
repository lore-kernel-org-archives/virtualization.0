Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543722;
	b=E74/Bb9So1tlU+xzQ/VEsxVk83rNHyYBy9VQJEpVUYQzjvCrI97Ff6tn54bYlYDeR0XK
	 Yu/KUPiIZwqMN7P226NNZXYz8QtCwEmIPJA6A9iYgATloqrL9pPQWFW4HNBE+TWigURFL
	 eYAt2E3EHGERVzz/Z9FOMRurwtnDET3p9Ix+DV5UgP49qIuIRVx4TfZH57CPCzptSsvtd
	 zSEZSfcUl/7Ml3eZZt5QVInjsrG/rkpHS5cfv8auQ8pRUKVUv19IPRWOByFVGUfLhdjSa
	 1fuZn2uEuexNy7QNkpk36KVaO35gPt2QgHM9Kjf4OFkjl/VrPIdvDmQECxv2FOxGifg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543722;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=74Ir7YBf0HWeg3VGzR8TFlHGf64hX8BPCHtHiigcmd0=;
	b=PZZXUkup2x46KSgT7qUNDxN1KdGeTw1SsGlnB3ckBQJsrjRekt6MBSx8mg1olTRu9WxR
	 UntGAZ294CZwl9aX+Vs/qc3Tzr7NwtcgDP5sPoI5sRIUjKMmTflb+3JfDzLZH6AObdDMU
	 7uubYlRLmFtlzPlp2bAQJkh1tW0a2VOtGiQqC+fwUz5dADWebFTtjDXzKLS2ifrETyFNA
	 ByazrIMde7NJ7JKc6J2lIZrejgcJUc051TayfPyZYNXZSJodrUuSV17gsAYSg+ygTBEsa
	 7pbsz8DgPBFXNsVPQRo6NjlxoGSeBhQ4pDOkmU8cIw3bvBhFVl6pBMjbhpG1cra/npA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UQ8y4fco;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF463606A32F
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 21:42:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF463606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UQ8y4fco
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797543720;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=74Ir7YBf0HWeg3VGzR8TFlHGf64hX8BPCHtHiigcmd0=;
	b=UQ8y4fcoUYT2OlwPDXCaRvF/TazjQJK4yQEeTHdvcU6feKqv2KhA1Wf8X6mQoN3ddLIqpA
	2MHx+yWMmpLC3N85FEzhilQRnDaeQm+jOqaTCXZ5JQn/kO5zCRWP3cRxftTR30nJFDZ4Hm
	zac7LqKQM1SzCVG6LwysNeb+RBTJhBM=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-256-Tw0Inr2uPaeMB82HOd6c1g-1; Thu, 17 Dec 2026 21:41:58 +0000
X-MC-Unique: Tw0Inr2uPaeMB82HOd6c1g-1
X-Mimecast-MFC-AGG-ID: Tw0Inr2uPaeMB82HOd6c1g_1797543718
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bd8f9a9742so7841485e9.0
        for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 13:41:58 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797543717; x=1798148517;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=74Ir7YBf0HWeg3VGzR8TFlHGf64hX8BPCHtHiigcmd0=;
        b=IH9+vmTwsx4wnWKH/ijwFPpmLaEz8OkfZgRWSTK2oFWoGpCg7RzuM4we3XhjGDqPj/
         4H3SQqYb8GWHU9GIXwqSs53rbFLZSapECrx5JbBinU/5QJrmLxfdXdUlmgUabNM6OEbK
         gaF4gFHke+LU2jjagEq2Ko+iWb5ZbtMv+JCP9XLDke7stAUpmvSKdB0vk4LPdPvlRjao
         3pdskr6S/lAG7EoOz8yt1H0XgebAtIytXuFGXQOwghWMzVhxCmeyxfBXdLJjIB/h2OC7
         hUNAffKS7FUWdy/iY51u935IcZusnqITshC6aU3vntJqf9o21IVnpObahHpvxS49DzRL
         sQ0A==
X-Forwarded-Encrypted: i=1; AL+hErFwDAb+kakNmXnDPh+byatMZ6Par3BX+N65zgQub63qd+zmgM64SDdLD1aaTu4f6PFBoEg6ohGLPZD/EBlmsw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHrpXkCKhijw6KqYnn3qHU12Oopa6zqbEXK/bap+T8Ric/oGjkQ
	q2kFr2po1xQ+2aKPpHqEO/NVRzIlWn6Go8Yr6+VcvzDC2hcftqAUq1huTcHMU2Z3uDvrna/UtoM
	YdF4BzfRfPqh3dCXPjLPKzcFURrH5N1+wVWPPGr+PvGtJnYnetlmuXpwI++3kkuLyqjjc
X-Gm-Gg: AZFdTZf+ZHWl4plgjrUrrXVuVxRUHKWBHJ/JCNoUA5BfzaBk/KCGMtd19QGO9hLl4Du
	o+Ib6EWPNUyJyec5ckmILrNZFQLe737iG72hCwVeg/KRu+wWB6vC5WmyYQZX9UrP3fPFHkL+ET/
	5TweszFApBYzOde/pxsmCGbckZPQmhkZtbrYruARvTQaevFUrI1niakF8dtiY5nmlqNCUSZxiks
	16CEpoHzNgMs0qDr3mdSMXAcN1l/QX7MHyAZRwNYNnnJnArjbDKP1VzABf2cJqtsPsJ0GpHqSbz
	BjrZgsIDukg6TJKnpillGFqFuK1FRrHBDQsbF2j+fuFmKAb9gTTp0OhsqZ3XpALvtlWXbnykKqC
	srSIXMVZjkWz6WN0X59zD0+aSGr14A/w6es9taAaOc0H8twHwVCRf
X-Received: by 2002:a05:600c:5247:b0:4ba:493b:3401 with SMTP id 5b1f17b1804b1-4bd9e0ad8d4mr55766385e9.9.1797543717504;
        Thu, 17 Dec 2026 13:41:57 -0800 (PST)
X-Received: by 2002:a05:600c:5247:b0:4ba:493b:3401 with SMTP id 5b1f17b1804b1-4bd9e0ad8d4mr55766075e9.9.1797543716960;
        Thu, 17 Dec 2026 13:41:56 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm15668025f8f.8.2026.12.17.13.41.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:41:55 -0800 (PST)
Date: Thu, 17 Dec 2026 16:41:52 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	kvm@vger.kernel.org, virtualization@lists.linux.dev,
	netdev@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] vhost-vdpa: fix 32-bit truncation in vhost_vdpa_va_map()
Message-ID: <20261217164132-mutt-send-email-mst@kernel.org>
References: <20261217191106.18-1-ndokutovich@gmail.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261217191106.18-1-ndokutovich@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: K-0iy178dZbI2xc-gpbqur1mFqcDZZjdJCDYkwWP3Uw_1797543718
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Thu, Dec 17, 2026 at 10:11:06PM +0300, Nikolai Dokutovich wrote:
> vhost_vdpa_va_map() computes the file offset of a mapped virtual address
> as:
> 
>     offset = (vma->vm_pgoff << PAGE_SHIFT) + uaddr - vma->vm_start;
> 
> The shift is performed in unsigned long before being widened to u64
> when added to uaddr.  On 32-bit kernels, a VMA mapped at a file offset
> at or above 4 GiB therefore produces a truncated map_file->offset.
> VDUSE exposes this offset through VDUSE_IOTLB_GET_FD and
> VDUSE_IOTLB_GET_FD2, and the vDPA backend uses it to locate the file
> mapping backing an IOVA; the caller can therefore access the wrong part
> of the file.

And? What happens then?

> Cast vma->vm_pgoff to u64 before shifting.
> 
> Fixes: d8945ec41120 ("vdpa: Support transferring virtual addressing during DMA mapping")
> Cc: stable@vger.kernel.org
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> ---
>  drivers/vhost/vdpa.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/vhost/vdpa.c b/drivers/vhost/vdpa.c
> index ac67e7eef7b1..ab35a3330bbb 100644
> --- a/drivers/vhost/vdpa.c
> +++ b/drivers/vhost/vdpa.c
> @@ -1167,7 +1167,8 @@ static int vhost_vdpa_va_map(struct vhost_vdpa *v,
>  			ret = -ENOMEM;
>  			break;
>  		}
> -		offset = (vma->vm_pgoff << PAGE_SHIFT) + uaddr - vma->vm_start;
> +		offset = ((u64)vma->vm_pgoff << PAGE_SHIFT) +
> +			 (uaddr - vma->vm_start);
>  		map_file->offset = offset;
>  		map_file->file = get_file(vma->vm_file);
>  		ret = vhost_vdpa_map(v, iotlb, map_iova, map_size, uaddr,
> -- 
> 2.43.0
> 
