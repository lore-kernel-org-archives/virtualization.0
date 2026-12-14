Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237800;
	b=N1eAFtaLU8fshe0gqUWXhfY2y8SEIwT9rQZu7zGoP3dKH1dIlIv/ynGNr242K7TB9Jmv
	 U9sHNx0TVZfqqfJjDIXCH3xlZMDBmAccsTu61AH5ZqHVGYjZznP4zr6jaV+1g+rCKQCqI
	 TSBjn9/pfEUUZOvL2Bkte0oMX12sV+nxmJzIId/ly/8Pv/jF3ZidSYpXlov8HJCphCLN2
	 Fb1HIlcc/sJnjR/+iahuWLD10NwICI7PaL0E2FaSLbaM4a4RUJQgEKA+3KHS9CIeWT2YN
	 LBZQL4P2CYhAHX6Hp+7g8cntGzPSDdIc6Ft5vC5FYHb2u9Idk03uhxj/+0Cu6ACR3mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237800;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=76tkJbe7JnIREJTn9OvLz5VRkDKYjrTVp/vYw7XwrdI=;
	b=jkOdBbs3hbuB3ZcZP4Sa1FeSDroHZRWg2TaepvmnEr4kJjF8Ei8eo4p1OuLbZRf3G6im
	 Oy8u034f6fJJQLxGEvTfXxNwsBe9DWuk/htSlpbhzwtWh/esbT4mrNScKkQ576w3jyl3S
	 QFjjh2e7VwaC5g/OIPcnIPJ2YE/vmoFcykF64m4oqLm7mWg0Rrd5c+r1OyKEel7dcldBx
	 Oj9Gk9wsEcMZsuK/GHOuw+I8+rUmruWYz9VTAiDXSyWm4vwCaNSOrPSTfpmvG40+wPfOT
	 6FzyvQJEMax7dIoAyzvpseBeLzSEY/ji0OJffqpr6xdpb4UddtZngJBx6YB+walYnpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HeOMYfGd;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08471606A327
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 08:43:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08471606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HeOMYfGd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797237798;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=76tkJbe7JnIREJTn9OvLz5VRkDKYjrTVp/vYw7XwrdI=;
	b=HeOMYfGd4RzsQSbIBgtRdiRyB62yk3jwqmwYhKuIJZxCOAdANTyGp0wXKtQ89L4cNxs3QC
	42e/yjIDHORKQAiVuPLufz08N9IeR2p3UBg6Nc7FFeud36U4JV9Pf3dJ+PZkyWTQGFHE+b
	7OHFOcuHEx7cVwiV9TaOspZCR7UAyNI=
X-MC-Rep: binary re single
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com
 [209.85.128.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-102-7GmqSc2sM5qIBIsO0ZQvoQ-1; Mon, 14 Dec 2026 08:43:15 +0000
X-MC-Unique: 7GmqSc2sM5qIBIsO0ZQvoQ-1
X-Mimecast-MFC-AGG-ID: 7GmqSc2sM5qIBIsO0ZQvoQ_1797237795
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b3ad09ad82so49462387b3.3
        for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 00:43:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237795; x=1797842595;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=76tkJbe7JnIREJTn9OvLz5VRkDKYjrTVp/vYw7XwrdI=;
        b=PkqjIrfjaLAJS7tGUwVwj0/u+utzUes6s/h7v5U6tLBkd56LW6+jn4UgSgUAsgo52J
         1vL6n9pHH6PoVBNS6poLRhO8Q7ovmCQZ25uQeHBJyQFuxMmSAMq9cr+iVxOO4V4QBQbu
         M68Vd+23o/Xgom3oX+EU6WFFz+K2FRwyqkpigQj+V7+6/U/XGqmY/FXn7FmLNWxXHG1Q
         hd0RD48P0HrnLEzyLWru262XVlBnuUbKC0roUtDdgdp+eUfSLa9mCMFqgjQjJFz/T+/g
         R8seU5ww+NoKnwrrL1eoKWawzLvYijnX61d/S/GlTbIPp7KxnPj64wQK4VeBqgVk3BGh
         OOdw==
X-Forwarded-Encrypted: i=1; AL+hErFR1OiPlKowl0M7ATackgS6ED78umipmTga/TShjg3IXJHSzSEOfa/YM65iXgNV72bS4Btr/QGS8jrLKmrnyw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEVzn01P4ew6IEzvSsaIweMoVv1HqZnXc+Zn13c6NDkWSUwA0eX
	ESaORrNGepUOpIqrUZRD1WCxUdG4Rvq59hOPeLmp+3pRxJHNhJVoGOjNfUYOEWP4nVfFfmMliyw
	944luWxnwVGuJOYfa7zIrLFrREE4H5AeEFfb+q7NHmw49peoe9qy25IMFGFJe1DBBlgHjhHUTT0
	981Gutd/K/YB7xjdiHl6Qq4zN04sXUQVhV1/Zz1mpDjV8=
X-Gm-Gg: AZFdTZchFqYN93tMOlgwQ4BGcVW2CoO7cjXvEOFT7hI4g9rKta99HqT7zl0eH+w8LVm
	OyydUDEN5xi0TBdz49d7nf4Bsi5H92kqnybJt0hEB6iv1/+USHZHITPxaFAeWwo6y8LKVy9kwV1
	P3NhD2aHSN8jQBdEvvwtVR0/F1KHnumoIP5FKJBfBZrzPYyhpg567/1+lgvXPLhcODWp2L4iRnX
	thuBvzIHG6asDvpP5jQR1M6ENjla9vbT360aama/BXfwC5Mog2jYjF5HNs=
X-Received: by 2002:a05:690c:f09:b0:8b5:2fa8:a678 with SMTP id 00721157ae682-8b77779bcebmr29614657b3.14.1797237794759;
        Mon, 14 Dec 2026 00:43:14 -0800 (PST)
X-Received: by 2002:a05:690c:f09:b0:8b5:2fa8:a678 with SMTP id
 00721157ae682-8b77779bcebmr29614507b3.14.1797237794338; Mon, 14 Dec 2026
 00:43:14 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214074604.1564987-1-dmantipov@yandex.ru>
In-Reply-To: <20261214074604.1564987-1-dmantipov@yandex.ru>
From: Eugenio Perez Martin <eperezma@redhat.com>
Date: Mon, 14 Dec 2026 09:42:34 +0100
X-Gm-Features: Aa3M54rjdC7hUHKTiAwSUREhlM01vEvVM4rclQpUDm2VJOGmRmBRhM7HSxeodxE
Message-ID: <CAJaqyWc_6jdG1yT-6UbMLPPpwbvt-0vnRZrF_Qd=vP-aV1Z8xA@mail.gmail.com>
Subject: Re: [PATCH v2] vduse: prefer mem_is_zero() over custom helper
To: Dmitry Antipov <dmantipov@yandex.ru>
Cc: "Michael S . Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, virtualization@lists.linux.dev
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 1px4EekXxPWEsbxtsa0yFTFDW1TfzpRSgtN-8alvFI4_1797237795
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 8:52=E2=80=AFAM Dmitry Antipov <dmantipov@yandex.ru=
> wrote:
>
> Prefer the convenient mem_is_zero() over custom is_mem_zero() helper.
>
> Signed-off-by: Dmitry Antipov <dmantipov@yandex.ru>

Reviewed-by: Eugenio P=C3=A9rez <eperezma@redhat.com>

Thanks!

> ---
> v2: drop redundant 'const char *' casts (Sashiko)
> ---
>  drivers/vdpa/vdpa_user/vduse_dev.c | 32 ++++++++----------------------
>  1 file changed, 8 insertions(+), 24 deletions(-)
>
> diff --git a/drivers/vdpa/vdpa_user/vduse_dev.c b/drivers/vdpa/vdpa_user/=
vduse_dev.c
> index f953353b50b4..3346c7ff6ca0 100644
> --- a/drivers/vdpa/vdpa_user/vduse_dev.c
> +++ b/drivers/vdpa/vdpa_user/vduse_dev.c
> @@ -26,6 +26,7 @@
>  #include <linux/vdpa.h>
>  #include <linux/nospec.h>
>  #include <linux/virtio.h>
> +#include <linux/string.h>
>  #include <linux/vmalloc.h>
>  #include <linux/sched/mm.h>
>  #include <uapi/linux/vduse.h>
> @@ -431,17 +432,6 @@ static ssize_t vduse_dev_read_iter(struct kiocb *ioc=
b, struct iov_iter *to)
>         return ret;
>  }
>
> -static bool is_mem_zero(const char *ptr, int size)
> -{
> -       int i;
> -
> -       for (i =3D 0; i < size; i++) {
> -               if (ptr[i])
> -                       return false;
> -       }
> -       return true;
> -}
> -
>  static ssize_t vduse_dev_write_iter(struct kiocb *iocb, struct iov_iter =
*from)
>  {
>         struct file *file =3D iocb->ki_filp;
> @@ -454,7 +444,7 @@ static ssize_t vduse_dev_write_iter(struct kiocb *ioc=
b, struct iov_iter *from)
>         if (ret !=3D sizeof(resp))
>                 return -EINVAL;
>
> -       if (!is_mem_zero((const char *)resp.reserved, sizeof(resp.reserve=
d)))
> +       if (!mem_is_zero(resp.reserved, sizeof(resp.reserved)))
>                 return -EINVAL;
>
>         spin_lock(&dev->msg_lock);
> @@ -1513,8 +1503,7 @@ static long vduse_dev_ioctl(struct file *file, unsi=
gned int cmd,
>                         break;
>
>                 ret =3D -EINVAL;
> -               if (!is_mem_zero((const char *)entry.reserved,
> -                                sizeof(entry.reserved)))
> +               if (!mem_is_zero(entry.reserved, sizeof(entry.reserved)))
>                         break;
>
>                 ret =3D vduse_dev_iotlb_entry(dev, &entry, &f, NULL);
> @@ -1591,8 +1580,7 @@ static long vduse_dev_ioctl(struct file *file, unsi=
gned int cmd,
>                 }
>
>                 if (config.reserved1 ||
> -                   !is_mem_zero((const char *)config.reserved2,
> -                                sizeof(config.reserved2)))
> +                   !mem_is_zero(config.reserved2, sizeof(config.reserved=
2)))
>                         break;
>
>                 index =3D array_index_nospec(config.index, dev->vq_num);
> @@ -1687,8 +1675,7 @@ static long vduse_dev_ioctl(struct file *file, unsi=
gned int cmd,
>                         break;
>
>                 ret =3D -EINVAL;
> -               if (!is_mem_zero((const char *)umem.reserved,
> -                                sizeof(umem.reserved)) ||
> +               if (!mem_is_zero(umem.reserved, sizeof(umem.reserved)) ||
>                     (dev->api_version < VDUSE_API_VERSION_1 &&
>                      umem.asid !=3D 0) || umem.asid >=3D dev->nas)
>                         break;
> @@ -1709,8 +1696,7 @@ static long vduse_dev_ioctl(struct file *file, unsi=
gned int cmd,
>                         break;
>
>                 ret =3D -EINVAL;
> -               if (!is_mem_zero((const char *)umem.reserved,
> -                                sizeof(umem.reserved)) ||
> +               if (!mem_is_zero(umem.reserved, sizeof(umem.reserved)) ||
>                     (dev->api_version < VDUSE_API_VERSION_1 &&
>                      umem.asid !=3D 0) ||
>                      umem.asid >=3D dev->nas)
> @@ -1731,8 +1717,7 @@ static long vduse_dev_ioctl(struct file *file, unsi=
gned int cmd,
>                 if (copy_from_user(&info, argp, sizeof(info)))
>                         break;
>
> -               if (!is_mem_zero((const char *)info.reserved,
> -                                sizeof(info.reserved)))
> +               if (!mem_is_zero(info.reserved, sizeof(info.reserved)))
>                         break;
>
>                 if (dev->api_version < VDUSE_API_VERSION_1) {
> @@ -2210,8 +2195,7 @@ static bool features_is_valid(struct vduse_dev_conf=
ig *config)
>  static bool vduse_validate_config(struct vduse_dev_config *config,
>                                   u64 api_version)
>  {
> -       if (!is_mem_zero((const char *)config->reserved,
> -                        sizeof(config->reserved)))
> +       if (!mem_is_zero(config->reserved, sizeof(config->reserved)))
>                 return false;
>
>         if (api_version < VDUSE_API_VERSION_1 &&
> --
> 2.56.1
>
