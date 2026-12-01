Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132274;
	b=uTjIQ3rE+KZP5hpF/BtM+BKrlGO7jiOVDaPV2gR0xCkeycxxmp6tEwf5q48Sb0rAHLwv
	 +8+oPOJuevPEjRODGUBXykW3cSb0pISyItMaDtNuuyjCaogt3mvtsSwd2LB9/qsI8jUHF
	 RAx+itFH1JkpPx6EbVmDQpyp71epXi+shzWkbdAbmLtcdlOeHrsBjT7P2iL2mYauxG6XK
	 eKlwVAl/obVrfx7AZqHJtbiQWV45Fo7lDgQio4qk7AYNdkqB+rlB3hMroLsexDCH5GZoY
	 Ylyj7a+28tFSLPf/M9Z5UgvXiWd3A24PJJWT/WSxuKj614j+73sqU3tf2G1ztutAelw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132274;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=gqEF3nKu3tBqg8Zt4liwn3WSY4yrAHt+PJkG2ctZ+w4=;
	b=UnQAYNGnEzW4LYTCtW66sltPP3enp4XmzxhYa9hxYj3PnHLADbgEXminNDkoqcHj5xkL
	 HL+FxEW3ssp2emU9ox48+/I9cQNRVF/IeUJGabwq62UisrXhSYY/AKccyp5CSNTc5Ro3Y
	 41ermXRtxRBFuvgWk6tpx8bs2nKPCyQTBWK1W8ELyfKm8k6QRHSHhxTjBL6QVS6D60DuH
	 IXvXEEC7Egs/b+DrmeSMaEAtyhYxMROJ6zzYHM26T/uy/lw+9QZyivtXFR5JjyAtzgejw
	 75DrzGGVewMZkFifQH53t3vjtduMqWqc1b2FIDRV40nNMfNa5whrTNpyzXBDyDCNuOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IwQfObrY;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06C89606A334
	for <virtualization@lists.linux.dev>; Tue,  1 Dec 2026 13:37:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06C89606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IwQfObrY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796132273;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=gqEF3nKu3tBqg8Zt4liwn3WSY4yrAHt+PJkG2ctZ+w4=;
	b=IwQfObrYCnhoRHJjNUM0QU6bC34Eq4EXsuRMOtJWlMt0xqxMk99h4NND5xpl0o2XGvaBQS
	DGxqSSznZpVzvCy+DtNxD87cvr0hsgl2Sb7MD/rzrYfSD+R6GDCgemDxeY3AbF43mcF95z
	0H1DTtbMWmysn0G7t/V4m5XZp+6Yl24=
X-MC-Rep: binary re single
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-203-23TEdjxJPe-7cqjjQ-cj9A-1; Tue, 1 Dec 2026 13:37:49 +0000
X-MC-Unique: 23TEdjxJPe-7cqjjQ-cj9A-1
X-Mimecast-MFC-AGG-ID: 23TEdjxJPe-7cqjjQ-cj9A_1796132268
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bba856092dso44610275e9.1
        for <virtualization@lists.linux.dev>; Tue, 01 Dec 2026 05:37:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796132268; x=1796737068;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gqEF3nKu3tBqg8Zt4liwn3WSY4yrAHt+PJkG2ctZ+w4=;
        b=wncKxNB4yMbBj2TKT4J8bikaAW14fifNY5lrsba+Nukgl6X0/pfuec8asdwuEnP7LL
         JOPOJyRyCkmQ30CuEngygEVRNSj/cofaN10omHlfuVu6A2gV0wRTsp9UQ8urn52OCuli
         OUTVYfhVrg0LHpZVKJnzCUtCGsVADKjvfU1F6UW/59WK/vEj3uIcCvTTSJf+TWxntCGh
         DVtYUeWsQGMpx76AlXOQSyvrNqXIDbuozeQRkdPtr/rc7riXUdPXo7L7TJWP4MqZXi+C
         m7SSgZCkek6vpzWqi7zA4pY8tMnKwnw1UErNFV2/pyYruxbMpwAlYcGZKsvGFdeUNyRx
         6Fug==
X-Forwarded-Encrypted: i=1; AL+hErEBXT4DlJJWw+rDr5+KGNei/EJkCVMZ8yGgMYY6AGXKkDkSzbmQ2vXCA8bUyY4DFfp628B1nbk4goorgK86jQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8fWCpqB0vXal2lv6jWJzWj7Vcddf1pgk33QduPwYWyQVGqzzbu
	8gwXJmlO2Hwq5ipiCLbfInY68cmW7Bjf5ZUy0N0LeJJkoYdOkAoKSE+eTHHKXhJNaFtnKj+YNdY
	llsKset3IbVZjcmE/10+BKgpgdfEIho04C29Hx2HMjh7pRnYAhEhHyoXjs6PBzMDYlKsH
X-Gm-Gg: AZFdTZf/PGbEECNrVT0lJ9GpjF9+GQhDRopb/j+nFowi+H7IaUMlp1Pi0kACyqB1tOC
	BWwL5zazCb7tkNgzAMPbR1tq/qYR7874w9jYONaPeYM4/V3Uo6S96mW63uSzm2i6b2qmMr2KlLz
	aZKLx1FZQ6vWiYf4GUhH6HZzcaAOlxpKg6lJUtyDgP1wnlg6iFkubYKD77VglWHr35TPXBWxSvG
	V3Yr0bfGabamKsB2UikA7PS58dc9pa8zYeJ5w+NDO0U8Hd6LaG5lWV3jzijn5ciIlrJoPeN630w
	C3OIfBioKmMR6w4J0CyQczjpsWC9+UDD51mJFfdxGGpJAcLJwfiGnhNv5PT1WGaK+5xqHe7QGEO
	iti3IOtmGSJIYmBiClnUck+aBwQvzmKW9SkRIE/PUXQ==
X-Received: by 2002:a05:600c:4e0b:b0:4bb:6f45:2a79 with SMTP id 5b1f17b1804b1-4bb88817920mr808431055e9.22.1796132268163;
        Tue, 01 Dec 2026 05:37:48 -0800 (PST)
X-Received: by 2002:a05:600c:4e0b:b0:4bb:6f45:2a79 with SMTP id 5b1f17b1804b1-4bb88817920mr808430365e9.22.1796132267565;
        Tue, 01 Dec 2026 05:37:47 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1529:2e00:86ec:bef7:c309:ba1f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm70163896f8f.4.2026.12.01.05.37.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:37:46 -0800 (PST)
Date: Tue, 1 Dec 2026 08:37:44 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: chenglong ma <longpareto@gmail.com>, Jason Wang <jasowangio@gmail.com>,
	Eugenio Perez <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Xie Yongji <xieyongji@bytedance.com>,
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] vduse: don't set VM_IO on the domain file mapping
Message-ID: <20261201083731-mutt-send-email-mst@kernel.org>
References: <20261126062915.209-1-longpareto@gmail.com>
 <20261130095135.862-1-longpareto@gmail.com>
 <aw7MYSW65vDbUyhM@gremlin>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <aw7MYSW65vDbUyhM@gremlin>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: DHeGd9iSiT9Rr7CbS-3Mx2DCoa6e78Sk69JNXflE4LE_1796132268
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Tue, Dec 01, 2026 at 01:33:27PM +0000, Lorenzo Stoakes (ARM) wrote:
> On Mon, Nov 30, 2026 at 05:51:35PM +0800, chenglong ma wrote:
> > Commit bb2e6f166547 ("vduse: fix VA/PA confusion in the coherent page
> > fault path") set VM_IO on the domain mapping to keep vhost-vdpa from
> > importing it. Since 99fd6bf43d5d, the MM rejects VM_IO on mm-managed
> > mappings. As a result, mmap() of the domain file warns and returns
> > -EINVAL, breaking VDUSE userspace.
> >
> > Drop VM_IO so that userspace can mmap the domain file again. This also
> > makes shared mappings of VDUSE domain files eligible for import through
> > vhost-vdpa. The existing file pointer comparison rejects the target
> > domain's own file but allows a file belonging to another VDUSE domain.
> > Each imported entry holds a file reference, so accepting another
> > domain's file would allow the two domains to hold references to each
> > other.
> >
> > All VDUSE domain files use vduse_domain_fops. Check the file operations
> > at import time and reject any such file before taking a reference.
> 
> Now it seems like you're doing 2 fixes in 1? Why are you doing that? That's
> not how patches work, you don't just shove everything into one patch?
> 
> Can you please just send these separately and reinstate my R-b on the VM_IO
> fix?
> 
> Thanks.
> 
> >
> > Fixes: bb2e6f166547 ("vduse: fix VA/PA confusion in the coherent page fault path")
> > Cc: stable@vger.kernel.org
> > Reported-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> > Closes: https://lore.kernel.org/r/awWOpS3HR_2FTN3I@gremlin
> > Suggested-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> > Signed-off-by: chenglong ma <longpareto@gmail.com>
> > ---
> > Please consider this for the 7.4 cycle. The mmap() regression prevents
> > VDUSE userspace from accessing the domain mapping.
> >
> > Changes in v3:
> > - Reject imports backed by any VDUSE domain file, as pointed out by
> >   Sashiko during review of v2.
> > - Drop Lorenzo's Reviewed-by because the import check changed.
> > - v2: https://lore.kernel.org/r/20261126062915.209-1-longpareto@gmail.com
> >
> > Changes in v2:
> > - Move the hotfix request below the cut, add stable and Lorenzo's
> >   Reviewed-by, and update the sign-off name.
> > - v1: https://lore.kernel.org/r/20261125152800.485-1-longpareto@gmail.com
> >
> > Tested in QEMU on v7.4-rc2. The domain file could be mapped and a
> > coherent vring page faulted in. Imports of both the target domain's
> > file and a different domain's file were rejected, with no entry at the
> > requested IOVA. An ordinary memfd mapping imported and shared data.
> >
> >  drivers/vdpa/vdpa_user/iova_domain.c | 4 ++--
> >  1 file changed, 2 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/vdpa/vdpa_user/iova_domain.c b/drivers/vdpa/vdpa_user/iova_domain.c
> > index 28a977248a0d..8acd0672fd30 100644
> > --- a/drivers/vdpa/vdpa_user/iova_domain.c
> > +++ b/drivers/vdpa/vdpa_user/iova_domain.c
> > @@ -76,7 +76,7 @@ int vduse_domain_set_map(struct vduse_iova_domain *domain,
> >  	for (map = vhost_iotlb_itree_first(iotlb, start, last); map;
> >  	     map = vhost_iotlb_itree_next(map, start, last)) {
> >  		map_file = (struct vdpa_map_file *)map->opaque;
> > -		if (!map_file || map_file->file == domain->file) {
> > +		if (!map_file || map_file->file->f_op == domain->file->f_op) {
> >  			ret = -EINVAL;
> >  			goto err;
> >  		}
> > @@ -588,7 +588,7 @@ static int vduse_domain_mmap(struct file *file, struct vm_area_struct *vma)
> >  {
> >  	struct vduse_iova_domain *domain = file->private_data;
> >
> > -	vm_flags_set(vma, VM_IO | VM_DONTDUMP | VM_DONTEXPAND);
> > +	vm_flags_set(vma, VM_DONTDUMP | VM_DONTEXPAND);
> >  	vma->vm_private_data = domain;
> >  	vma->vm_ops = &vduse_domain_mmap_ops;
> >
> >
> > base-commit: 44293796526f4343639f87b2acc53811c78b5d54
> 
> --
> Cheers, Lorenzo


And as a new thread, not a reply to previous version.

