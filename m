Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267865;
	b=xQgT13DLh2pXDMUnOd9yzUFslck+24/Fc8Uh8T6ugHV69PlmF9ao+CXjiEY4XMlriZF5
	 0hB1qKrCjUqxl5EiYzTIn0aKX6Kwvc+YFlnxtF7U2ZIVhxmc35jVQIAiQtk+xSY7vN/9R
	 T0MdKPYuB00r+GOnJHTEdnTOla+1RKDBwJ9Ae7jvDeW2KYnuV43VdZICaI1Ug3JA1jDJk
	 eBqGjCbyJo7Vnu525IYxPQmGPXFGa4NUzZJ+KFoo38QxHF/0U35e1wZWdHcepOR1wtkso
	 zYqLluiTdIY5gIl9X3+peT9JjsqkSEhLCrKHnDp4H3+cp273jeGzMp8sup8Z4RxfWVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267865;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=K+7fGH0WH7+49sV8AyUFTb5R/wmPICwRRaA9rxgbkyo=;
	b=zo/REMgrGlLjamA865t9P/juqHelwAd307B44PSFFD8hVW0kmkzgP/QXfYFcktf+V022
	 EvC4GRDHaxDKiflCBoB24cOE95W9zlurtUp3f+PZdneERi+oZvx7kURWDaXCWfsdj1mk2
	 fonVwNu7p7X5Zz+n/PFmFZYsMaBfv1FZWU3+D6rBY8HpzNdjSc5D0dsMiQgMVnkNYOj8r
	 g+ioNYZT1XUJ2uxZ4IFvV5hL/Tmjh9Dm9No1BaCczz4wZog5EOFYqQWlfgcA0gk3ER5xh
	 PZw2WImZ8Xk3o7YqehqVEND0yuCFDp/q7f6jx1yKvbKhC8nShApf7MbshihRk4S/uMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mfndd7IF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDAC2606A335;
	Thu,  3 Dec 2026 03:17:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mfndd7IF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B7621F000C1;
	Thu,  3 Dec 2026 03:17:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796267865;
	bh=K+7fGH0WH7+49sV8AyUFTb5R/wmPICwRRaA9rxgbkyo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mfndd7IFmyyOPBiQaWEPcak0iPRWXWYNyuvze6HkaOOrQhVzkxWkh7ygKgohX9+i3
	 rbIRlCQHZGUF7sLJlkcQzTJkdK65gPHIUoax3FzlOFN1r3sH8tqsVNVrRdeG9BQ+be
	 sXbk/5nefp24qhrxtm75GPXX8rJeys7Y/JVfgfQdbsn0AvDFD7BnAGW+djyUdTqgQ1
	 N6RSYgeo0YWliC8hjXMq4kuNvk0QHCV01/GYNuuMg3NNHUUc9yqP0LY6lJYWLf1aeM
	 dyRPhjHN53LfHWSusmOt2pyrgfTJYiQLniQ8iwMeBW/iBZ5XBJppGI/5gYiMWeRTnW
	 cotZP2vuDrtyA==
Message-ID: <sashiko-outbox-247083@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 11/13] virtio: Handle boot-time PAGE_SIZE in
 balloon, blk and 9p transport
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Curtin" <ericcurtin17@gmail.com>
Cc: virtualization@lists.linux.dev, v9fs@lists.linux.dev, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261202031647.1690622-12-ericcurtin17@gmail.com>
References: <20261202031647.1690622-1-ericcurtin17@gmail.com>
 <20261202031647.1690622-12-ericcurtin17@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 03:17:45 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] virtio: build failure due to undeclared PAGE_SIZE_MIN/MAX and
  helpers
--

commit 372e817e66d93ec892d37cb53402e748098f17ae
Author: Ryan Roberts <ryan.roberts@arm.com>

virtio: Handle boot-time PAGE_SIZE in balloon, blk and 9p transport

This commit updates virtio_blk, virtio_balloon, and the 9p virtio
transport to avoid assuming PAGE_SIZE and PAGE_SHIFT are compile-time
constants.

> diff --git a/drivers/block/virtio_blk.c b/drivers/block/virtio_blk.c
> index 2b462005cdb68..c1b26c60ccfb2 100644
> --- a/drivers/block/virtio_blk.c
> +++ b/drivers/block/virtio_blk.c
> @@ -904,7 +904,7 @@ static ssize_t serial_show(struct device *dev,
>  	int err;
> =20
>  	/* sysfs gives us a PAGE_SIZE buffer */
> -	BUILD_BUG_ON(PAGE_SIZE < VIRTIO_BLK_ID_BYTES);
> +	BUILD_BUG_ON(PAGE_SIZE_MIN < VIRTIO_BLK_ID_BYTES);
> =20
>  	buf[VIRTIO_BLK_ID_BYTES] =3D '\0';
>  	err =3D virtblk_get_id(disk, buf);
> diff --git a/drivers/virtio/virtio_balloon.c b/drivers/virtio/virtio_ball=
oon.c
> index 8c1b47ec17a29..a2c9429586fb0 100644
> --- a/drivers/virtio/virtio_balloon.c
> +++ b/drivers/virtio/virtio_balloon.c
> @@ -26,6 +26,7 @@
>   * page units.
>   */
>  #define VIRTIO_BALLOON_PAGES_PER_PAGE (unsigned int)(PAGE_SIZE >> VIRTIO=
_BALLOON_PFN_SHIFT)
> +#define VIRTIO_BALLOON_PAGES_PER_PAGE_MAX (unsigned int)(PAGE_SIZE_MAX >=
> VIRTIO_BALLOON_PFN_SHIFT)
>  #define VIRTIO_BALLOON_ARRAY_PFNS_MAX 256
>  /* Maximum number of (4k) pages to deflate on OOM notifications. */
>  #define VIRTIO_BALLOON_OOM_NR_PAGES 256
> @@ -139,7 +140,7 @@ static u32 page_to_balloon_pfn(struct page *page)
>  {
>  	unsigned long pfn =3D page_to_pfn(page);
> =20
> -	BUILD_BUG_ON(PAGE_SHIFT < VIRTIO_BALLOON_PFN_SHIFT);
> +	BUILD_BUG_ON(PAGE_SHIFT_MIN < VIRTIO_BALLOON_PFN_SHIFT);
>  	/* Convert pfn from Linux page size to balloon page size. */
>  	return pfn * VIRTIO_BALLOON_PAGES_PER_PAGE;
>  }
> @@ -231,7 +232,7 @@ static void set_page_pfns(struct virtio_balloon *vb,
>  {
>  	unsigned int i;
> =20
> -	BUILD_BUG_ON(VIRTIO_BALLOON_PAGES_PER_PAGE > VIRTIO_BALLOON_ARRAY_PFNS_=
MAX);
> +	BUILD_BUG_ON(VIRTIO_BALLOON_PAGES_PER_PAGE_MAX > VIRTIO_BALLOON_ARRAY_P=
FNS_MAX);
> =20
>  	/*
>  	 * Set balloon pfns pointing at this page.

[ ... ]

> diff --git a/net/9p/trans_virtio.c b/net/9p/trans_virtio.c
> index 9fa63e3ebf673..181ed87f703fc 100644
> --- a/net/9p/trans_virtio.c
> +++ b/net/9p/trans_virtio.c
> @@ -795,7 +795,7 @@ static struct virtio_driver p9_virtio_drv =3D {
>  	.remove		=3D p9_virtio_remove,
>  };
> =20
> -static struct p9_trans_module p9_virtio_trans =3D {
> +static DEFINE_GLOBAL_PAGE_SIZE_VAR(struct p9_trans_module, p9_virtio_tra=
ns, {
>  	.name =3D "virtio",
>  	.create =3D p9_virtio_create,
>  	.close =3D p9_virtio_close,
> @@ -814,7 +814,7 @@ static struct p9_trans_module p9_virtio_trans =3D {
>  	.def =3D true,
>  	.supports_vmalloc =3D false,
>  	.owner =3D THIS_MODULE,
> -};
> +});

[Severity: High]
Are the prerequisite definitions for PAGE_SIZE_MIN, PAGE_SIZE_MAX,
PAGE_SHIFT_MIN, and DEFINE_GLOBAL_PAGE_SIZE_VAR() missing from the tree?

None of these macros are defined in the kernel headers, so building
virtio_blk, virtio_balloon, or 9p virtio transport fails with undeclared
identifier and syntax errors.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202031647.1690=
622-1-ericcurtin17@gmail.com?part=3D11
