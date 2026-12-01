Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796121635;
	b=l+811naOH+ayvyZM87QUhL1sAgIfDcW7XKP4E2mT2e6qyHCvfT39w6fjVahE6kY815Gl
	 JYsu4GKMQc8sZXo24tY2b5s4PW1MmhG9W7wp1JaOrxvngg0Hl00fgsG4fVfZrf8ZE76DH
	 Zl3z3AHlxbQ451g9uy2WTX3byNvuuapjH/u5pS6y8L742p/9R+gNCw53IHn0m4SxBVuYO
	 WwN0/msUrbwB7QgVHgxcJHpg/Sdwd0nJb5RK8DbVWHXuIrEGcagRP9IHuptsXpE9s02AB
	 mX085EBbwuro88hQ4+oXcxczqPBMZN+qz9N8TF4QjxIB5pjuapDzIpfxMa7w44RXlsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121635;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=VCL/zPVS3PApJ0D6lT1naNa6B7g+YhOMozFbgffpWOw=;
	b=ZRoJAY54247jL9o1GuQesiTR2jJYBZquDk3B3KrEydFeJuD7ePsVeWhc4WjdOeVAj6UB
	 L8EwN9kAxBLahqwRE7wzV0dcfnpRB0idIGbYh/s3uVKaPXKFeFk4/ivTNWmuKa3kUjLin
	 T0Rw0gpsL65Tjsr6D/iwToiqAsI8tGPKjxdzAzyxRVmMPVCf+et5E0ozArgtq28/CMkiz
	 bUgEOHVI30MGkYWj1yf/PgoY1ZOrDOdCmtNg6naewr0Ff4lDElo8vl124wd/UYyHiqS6l
	 x4I+1uy5UddtBqBelB5bv8XT9ogXvxJZa3aeugkOydtlxzPFWrPNKJekNLJgwEjqXdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=H70Tx19J;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E3F4606A320
	for <virtualization@lists.linux.dev>; Tue,  1 Dec 2026 10:40:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E3F4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=H70Tx19J
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796121633;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VCL/zPVS3PApJ0D6lT1naNa6B7g+YhOMozFbgffpWOw=;
	b=H70Tx19Jo6RM7jBnAcIasAkvHHadikll0xrmhN/g4LlYp5dxg5Xz/FyGnvQeRPCWFQAtTL
	k71RAOPsXUs1uWNWkNTcDq282rabsZQAnDrZtLcBTQQp8kCtYT9YOLLyVFg6CO2ZA6NK0Z
	a9KVJwJw4eanLH6kmJO+js28PWjtE4s=
X-MC-Rep: binary re single
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com
 [74.125.224.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-593-cqa8pkynOmasygN6JK2FLw-1; Tue, 1 Dec 2026 10:40:32 +0000
X-MC-Unique: cqa8pkynOmasygN6JK2FLw-1
X-Mimecast-MFC-AGG-ID: cqa8pkynOmasygN6JK2FLw_1796121632
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-67dc4e966b5so10882307d50.0
        for <virtualization@lists.linux.dev>; Tue, 01 Dec 2026 02:40:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796121632; x=1796726432;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VCL/zPVS3PApJ0D6lT1naNa6B7g+YhOMozFbgffpWOw=;
        b=LcG/PoWh+3D5wRVOr2yTn3/C0m1lrBUlbT3eWWZsnm2nvGw3L63QwAGEdKDhL8WPKM
         7wCz63bEgkZ/kOa93onObaOu9hP8YWaEU1EBzgdru7wl7W8yFguKwoGjk06mdJ6Ufe9O
         f4Xytl+8NkoMYrgSmIYt5CQRMyYh/LsFs2G3CTtuDtkxIYLcakhfE8Z1/ryOj00cM96H
         R8H1IX6a1XSLTjrF3XZ6tPjdhy2z1cWSdq/WJ1p57S5c0PyKXtyn3jyf45Y9jAEDD52w
         H2+qA7yGwyeRrvJAQi91FYM+qO5QVNSOF0N1zHb6FWWx4SObKlwzDOYDP0gvJW2jaqhU
         VuMg==
X-Forwarded-Encrypted: i=1; AL+hErFfSTf4T7R5uwwoVttjlLSVnp9CWy5bwj4oCDukUEhheyomAe0jwC+7fXRJjstPisDaXbZznX6Ku7UpGUMf5g==@lists.linux.dev
X-Gm-Message-State: APuU4Z+jI2SyyY1Ve9kVVaG1ixo039gzlFB7avwExXB1ZnzzzkDceAs2
	CTJSHwKRgBblzoLLr7NBVc4YegAkpLn3/Kydboz/+0ZFS//SoVjBkXepsgJgDYchDj8MeJkxoSw
	Ebze5U55Fo5kxZaqwhmGfsyQj9E57ViwT2GpalLTK3nnvHgNM+oa70SM6cLokjC95iqKFHJxjqD
	91uI1GnVidk2AXSqU8SheJWoJAaAl79F83rACoXp67qDY=
X-Gm-Gg: AZFdTZceOPpjmpBydclS1xJfl1mMtHm8Sxvw9XpgvzU5PEfxy/36puhcpJopJQ2ktt/
	u9YFtiiQEQkAjA0WwteZzhzIXntvgGM3m4U451a82o6v+bcoGyoa+7/OLSIfhwocHJOFWUIREKV
	96QXzqkc9BmNJZD4+FnuNCZuKlTgl35uj+/jFnvfHv7TUA2RW4IN1fBsxLjFf0NjTZY0K+ZCOF/
	31vEnciPl9UAE3ed6IQYMn2PgxPYwMj5rQBxHp6v2aF7rQrmMtZwH2Jg9U=
X-Received: by 2002:a05:690e:484d:b0:67d:ea8d:e437 with SMTP id 956f58d0204a3-67df4442fe0mr9996703d50.73.1796121631629;
        Tue, 01 Dec 2026 02:40:31 -0800 (PST)
X-Received: by 2002:a05:690e:484d:b0:67d:ea8d:e437 with SMTP id
 956f58d0204a3-67df4442fe0mr9996688d50.73.1796121631134; Tue, 01 Dec 2026
 02:40:31 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201062510.75707-1-leixiang@kylinos.cn>
In-Reply-To: <20261201062510.75707-1-leixiang@kylinos.cn>
From: Eugenio Perez Martin <eperezma@redhat.com>
Date: Tue, 1 Dec 2026 11:39:52 +0100
X-Gm-Features: Aa3M54om4DwDHvsDMo-Kj_pXvXfOS-H4qwrFvNyOqSrQDRFSZqfTvhlahSjTMAk
Message-ID: <CAJaqyWdEWpv1oDwP9mumG2OPOkzMgOKLQQX7pWa+DycGvg_fzA@mail.gmail.com>
Subject: Re: [PATCH] vduse: allocate anon inode file after domain initialization
To: Xiang Lei <leixiang@kylinos.cn>
Cc: stable@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
	Xie Yongji <xieyongji@bytedance.com>, "chenglong.ma" <longpareto@gmail.com>, 
	Linfeng Sun <linfeng.sun.dev@gmail.com>, John Garry <john.garry@linux.dev>, 
	Robin Murphy <robin.murphy@arm.com>, Joerg Roedel <jroedel@suse.de>, virtualization@lists.linux.dev
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: ljd-Oy87OI6dh4tOGwUX1SqbnFqf92SfcU6dBfVdoDA_1796121632
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 7:31=E2=80=AFAM Xiang Lei <leixiang@kylinos.cn> wrot=
e:
>
> vduse_domain_create() creates the anon-inode file before initializing
> stream_iovad and consistent_iovad. If rcache initialization fails, the
> error path calls fput(file) and frees domain synchronously, while the
> deferred __fput() later runs vduse_domain_release() on the freed domain,
> causing a use-after-free and double-free.
>
> Move anon_inode_getfile() after both IOVA domains are initialized so
> failures clean up synchronously without calling fput().
>
> Fixes: 32e92d9f6f87 ("iommu/iova: Separate out rcache init")

Acked-by: Eugenio P=C3=A9rez <eperezma@redhat.com>

> Cc: stable@vger.kernel.org
> Signed-off-by: Xiang Lei <leixiang@kylinos.cn>
> ---
>  drivers/vdpa/vdpa_user/iova_domain.c | 17 +++++++++--------
>  1 file changed, 9 insertions(+), 8 deletions(-)
>
> diff --git a/drivers/vdpa/vdpa_user/iova_domain.c b/drivers/vdpa/vdpa_use=
r/iova_domain.c
> index 28a977248a0d..f3f12a0b875f 100644
> --- a/drivers/vdpa/vdpa_user/iova_domain.c
> +++ b/drivers/vdpa/vdpa_user/iova_domain.c
> @@ -659,12 +659,6 @@ vduse_domain_create(unsigned long iova_limit, size_t=
 bounce_size)
>                 map =3D &domain->bounce_maps[pfn];
>                 map->orig_phys =3D INVALID_PHYS_ADDR;
>         }
> -       file =3D anon_inode_getfile("[vduse-domain]", &vduse_domain_fops,
> -                               domain, O_RDWR);
> -       if (IS_ERR(file))
> -               goto err_file;
> -
> -       domain->file =3D file;
>         rwlock_init(&domain->bounce_lock);
>         spin_lock_init(&domain->iotlb_lock);
>         init_iova_domain(&domain->stream_iovad,
> @@ -678,12 +672,19 @@ vduse_domain_create(unsigned long iova_limit, size_=
t bounce_size)
>         if (ret)
>                 goto err_iovad_consistent;
>
> +       file =3D anon_inode_getfile("[vduse-domain]", &vduse_domain_fops,
> +                                 domain, O_RDWR);
> +       if (IS_ERR(file))
> +               goto err_file;
> +
> +       domain->file =3D file;
> +
>         return domain;
> +err_file:
> +       put_iova_domain(&domain->consistent_iovad);
>  err_iovad_consistent:
>         put_iova_domain(&domain->stream_iovad);
>  err_iovad_stream:
> -       fput(file);
> -err_file:
>         vfree(domain->bounce_maps);
>  err_map:
>         vhost_iotlb_free(domain->iotlb);
> --
> 2.53.0
>
