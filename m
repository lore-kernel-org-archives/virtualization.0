Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582275;
	b=tArdE3kXoAznjuLzEwT1NvC9QaB9iC3J7UHPfU9EYJXt8mDAxnuIukT8HKDLmNW190f2
	 EjfkxEQdX8V0pJovZ35RFn4A6ej1UYYSK5YJZPuCgOtS6Luu2XDUQ/dqdzz3c17TGCqZV
	 G3v1k2YsoG8ib+h+lAAYp+F+oSwL9zB/Io8s9aRC2W2v+6XhKUXbq1kxI9cJiavRa+Od0
	 Fe8OX/6vdJ+AFszMEdxsZAaRfd+2ljFyhDB934xo1fADJP81thesPI8XFx1ACWGlEd2mS
	 2/xAT6/ZeIGqnQiXDKQEJzE92NDjOmKgaGrKD7u2FBaSrA77kXPt9LwEXCIDiMS0FFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582275;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=QWsQdV10djPK0HCRn3fBJ3gQnmthWQrP0+p5jaGqa44=;
	b=s49l7BDE4SbElQp+YUPf1PKRZIgf3ler8IwNWldmdVJ4f/lRcVSYWBihbMTPvWuS/t7v
	 GTY4bk7NPSkHgMxvBLIKI7gezxR+e7ff7JCOCskkLHpgbxSZQqsI38YNckv8dOki3/8vj
	 2x8jYWH6Co+mtu6io1+X9/CGzCoAFsOO86k8EGPo6XVh1kWhNVQuduAu1UbNElQMFOCqa
	 jxTS739oIf3CyYPFaRCcsYtERIz0O0+Y/pvt3xbRclJb2Zk9qYSAYWsD9rKQJBG6vozn9
	 MHVyH7aZ9Qq9scDEf0GVsnGDu9774mIHCrHUjEaAoLiS9bU8BVjuFEIrZdKg9FFlCYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="IvKUODT/";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1AE7606A32D
	for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 08:24:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1AE7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IvKUODT/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797582273;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QWsQdV10djPK0HCRn3fBJ3gQnmthWQrP0+p5jaGqa44=;
	b=IvKUODT/P5URsuafzD/4i5D60KHErv0D/yhlLQflrmOxlbcxNGwr9KZf3zKtZaVv3zvLFD
	rw6/jJ7K4M7dxMjpZAOEXcMFBwTnx+YkiLaltgab+jEYJrxoiGOP+nBZ5U5j58YK84IzZK
	P51GZvtI6CfnaPUito8r9LNstbl3+68=
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com
 [74.125.224.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-447-DdhC2oN2M06HPfzEHYVZWg-1; Fri, 18 Dec 2026 08:24:32 +0000
X-MC-Unique: DdhC2oN2M06HPfzEHYVZWg-1
X-Mimecast-MFC-AGG-ID: DdhC2oN2M06HPfzEHYVZWg_1797582271
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-68039e1fcceso640067d50.0
        for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 00:24:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582271; x=1798187071;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QWsQdV10djPK0HCRn3fBJ3gQnmthWQrP0+p5jaGqa44=;
        b=vZx60tSti2NXXl23VfRwvK9gNTy1pvoWLup/GEiwIxK2gfvtcWDLV36Ai+sQtbCiki
         3XPq5wOQXhmdXrS/p8LkWkJKdOssQG0x4JxER8ApvUsGyKylHYHtuweDD+qvSgQd1adJ
         BexxLzW0wXeqE7ll1kQwPvEtqom+aRuC0Y9QHb3H6/N7UlqkesWV1MlAj3S8xW5Wr5bi
         BjJHovTvruUh5osxtUTIpgOjTQ5v6upDNeOhXH7JyYUINmkyeS8+28bsBeJZoyiI2Rz8
         rEmbeS3Fgt0H0y5ZWiW+tsIODuzSXrni2Hv1pOVCJTWMI5IUUgHoT+0+K1IghKFhQCGN
         UMEQ==
X-Forwarded-Encrypted: i=1; AL+hErH6thibtGWi0Dj6pCtqWUp0v6jkbjiKR+0NYEgrrNoWaWFXU+S7yBOxwcWzJnkvV00dnPhlSGpWd3fpJpinSA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEk1zdJODtMYwaSk7B5lPzT4TGftqijhY1lhxYHO4GqYnJmj852
	0EQvOLqe3swknSbMU7FJpbuw6jLOIB9ZwKSCVk3UXPMvMvMsqSK3n0agLFHY2mk/gkNmwwpay0p
	4Q9iOhdU1TmgZpRMfjAwDa89QBawdIvq3o7IE7o1Bo8YQg+oXeV+WoxbNC3lLHuZ/VF2D+z2UaB
	i7lhj85mOjsz/Tz0LqtlwomXL8u1ayENjLFPQ0DG8diYk=
X-Gm-Gg: AZFdTZflJsLX/+MA5l0K+EAMBQZLPmhg9l+YkCi7gDE4NvnnGjj9VEYAkR7OIAYdg2q
	/e2TvaQy6hsPNw/IrPtVhAcya/FcTAoY6PObJ8eJLd+gaKcArDJkw2JYI6t48l4Ld0ei7QvoviO
	suPD1sk841KggKIS7YLQpCrbSDzpNX8OjkCvmP48mD63Ob/Ukht+4zonGM8teDR+xwXNvBK2uo9
	DENIE/cofQwscMmDQ0bSQ+bpmFEsRfDCNWNhHN9wLZnSoiMBo+ZPSwun8g7ntgg1BDKUw==
X-Received: by 2002:a05:690e:204c:b0:67d:a27e:bc3b with SMTP id 956f58d0204a3-680b4f12a2fmr1817975d50.21.1797582271261;
        Fri, 18 Dec 2026 00:24:31 -0800 (PST)
X-Received: by 2002:a05:690e:204c:b0:67d:a27e:bc3b with SMTP id
 956f58d0204a3-680b4f12a2fmr1817966d50.21.1797582270647; Fri, 18 Dec 2026
 00:24:30 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207-vduse-bounce-rollback-v1-1-df63be90b05a@bytedance.com>
In-Reply-To: <20261207-vduse-bounce-rollback-v1-1-df63be90b05a@bytedance.com>
From: Eugenio Perez Martin <eperezma@redhat.com>
Date: Fri, 18 Dec 2026 09:23:54 +0100
X-Gm-Features: Aa3M54qOab6nqpdzDqhooy6EY_Kp9lYgb8wO4096jmq7Ys3Otlxlm2nqUpdjFQE
Message-ID: <CAJaqyWcw84hsT0OxdqPzHJdQcVdooqLDyN0HdhbJ612kVqEhYw@mail.gmail.com>
Subject: Re: [PATCH] vduse: Roll back partial bounce mappings on allocation failure
To: lixianming.19951001@bytedance.com
Cc: mst@redhat.com, jasowangio@gmail.com, xuanzhuo@linux.alibaba.com, 
	xieyongji@bytedance.com, virtualization@lists.linux.dev, 
	linux-kernel@vger.kernel.org, zhangtianci.1997@bytedance.com
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: kIv3iovgKNsMK264dQH8AM00w3_svNBwPjQKl1EFnm0_1797582271
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 12:52=E2=80=AFPM lixianming via B4 Relay
<devnull+lixianming.19951001.bytedance.com@kernel.org> wrote:
>
> From: lixianming <lixianming.19951001@bytedance.com>
>
> vduse_domain_map_bounce_page() registers each bounce slot as it goes.
> If a later bounce page allocation fails, the caller frees the IOVA
> while the previously registered slots retain their orig_phys values.
> If these entries are still present at domain release, cleanup warns
> and skips their reclamation.
>
> Unmap the registered prefix before returning -ENOMEM. Compute its
> length from the starting IOVA and the slot where allocation failed.
> Leave the bounce pages cached and let the caller free the IOVA.
>
> Codex assisted with comparing the upstream error path and drafting the
> rollback and commit message.
>
> Fixes: 8c773d53fb7b ("vduse: Implement an MMU-based software IOTLB")
> Signed-off-by: lixianming <lixianming.19951001@bytedance.com>
> ---
> Validation covered clean application to d849109353ab and a W=3D1 build
> of drivers/vdpa/vdpa_user/iova_domain.o.
> ---
>  drivers/vdpa/vdpa_user/iova_domain.c | 11 ++++++++++-
>  1 file changed, 10 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/vdpa/vdpa_user/iova_domain.c b/drivers/vdpa/vdpa_use=
r/iova_domain.c
> index 8acd0672f..cb5d56d48 100644
> --- a/drivers/vdpa/vdpa_user/iova_domain.c
> +++ b/drivers/vdpa/vdpa_user/iova_domain.c
> @@ -110,11 +110,15 @@ void vduse_domain_clear_map(struct vduse_iova_domai=
n *domain,
>         spin_unlock(&domain->iotlb_lock);
>  }
>
> +static void vduse_domain_unmap_bounce_page(struct vduse_iova_domain *dom=
ain,
> +                                          u64 iova, u64 size);
> +

Why not reorder the functions to avoid forward declarations?

Other than that,

Acked-by: Eugenio P=C3=A9rez <eperezma@redhat.com>

Thanks!

>  static int vduse_domain_map_bounce_page(struct vduse_iova_domain *domain=
,
>                                          u64 iova, u64 size, u64 paddr)
>  {
>         struct vduse_bounce_map *map, *head_map;
>         struct page *tmp_page;
> +       u64 start =3D iova;
>         u64 last =3D iova + size - 1;
>
>         while (iova <=3D last) {
> @@ -136,7 +140,7 @@ static int vduse_domain_map_bounce_page(struct vduse_=
iova_domain *domain,
>                         if (!head_map->bounce_page) {
>                                 tmp_page =3D alloc_page(GFP_ATOMIC | __GF=
P_ZERO);
>                                 if (!tmp_page)
> -                                       return -ENOMEM;
> +                                       goto err_unmap;
>                                 if (cmpxchg(&head_map->bounce_page, NULL,=
 tmp_page))
>                                         __free_page(tmp_page);
>                         }
> @@ -147,6 +151,11 @@ static int vduse_domain_map_bounce_page(struct vduse=
_iova_domain *domain,
>                 iova +=3D BOUNCE_MAP_SIZE;
>         }
>         return 0;
> +
> +err_unmap:
> +       if (iova !=3D start)
> +               vduse_domain_unmap_bounce_page(domain, start, iova - star=
t);
> +       return -ENOMEM;
>  }
>
>  static void vduse_domain_unmap_bounce_page(struct vduse_iova_domain *dom=
ain,
>
> ---
> base-commit: d849109353abbc32a3a10bbe65678b8f878fc099
> change-id: 20261207-vduse-bounce-rollback-5aedaf3b7f19
>
> Best regards,
> --
> lixianming <lixianming.19951001@bytedance.com>
>
>
>
