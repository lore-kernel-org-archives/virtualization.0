Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929809;
	b=EgaOYHrR1IO3SNsMwGcwinYefnmmSSZsZjmc+bSTG6BSSWDmsEW5NQaud596yQvWYjBO
	 ckd2NjNxmkFW43dPt7pIB+/zbTkbIQ5W1yvk/X/510FA58mC2La9sPaPtuBRbKf44x+tC
	 1+kLFvq4Ft7Dbwo2cnC6LGd/gs72/p6GKxS3NeZNgoaR4g5JG+ajWRzUxH8GC6yFfDzT7
	 OKNywo3nEE2o6ElGKameOctzGtwiSdhFpvathwAyj0kTd9/U2Rxz90oqcVmW4xixUJPp1
	 F/T8xsvLsvc4oeUk7mwC1n0CbU+KrMma1O0rW7ASKN0D0/EejYiMsarhvdMU8Lo4m1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929809;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kEnBwj8LpsWvoRm/DgXt8naVS6DEePNn2zwHHfbB+xw=;
	b=sgureCa2WgXIFx3GXBVfKMAI9Y5YSkDAjUG0KSfKCxTWAofatkGnihU7pLCArHkwr9yy
	 9qhf2OtH3HUd5aVMspvOq88kZl3jMR7fKYGq940Rn3ibYVbExZ9DPHjqGZcuXfDciIGl0
	 +EugJG8y0uNS9BhXfCbW1pDwBM+uf6l7Jn5VoX83NQPRaxeJuRU978GsoZxD7CVpT88V3
	 KFLUaOYn3sKP5jvxvMW9dLvlktbpgVsjegbDLzWZQ7lEggP4WDUDL4M6bs4HNWIsaIDFv
	 aL2N+J3gjbtaKZjrIKPGzZ2OpapRxgFriy7UVeDe3QVQWNqN6PGHi9GVaHalK5UoMpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QQz6nN4Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48892606A31A;
	Thu, 10 Dec 2026 19:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QQz6nN4Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E35EA1F0092B;
	Thu, 10 Dec 2026 19:10:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796929809;
	bh=kEnBwj8LpsWvoRm/DgXt8naVS6DEePNn2zwHHfbB+xw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QQz6nN4ZLf8LZ+HUttUFrlr7uzidD12IOpIn/RsBos5Kf/PXEfw3fzyPfs0F2A32V
	 BnHuuDoAj5tm49XiN3vC4HpqX2hz466t7XbRz+6yce3MHuFlUnfGvO1BDV3KL003kD
	 FLOAXQJ9Pjh77QWzwfyK9z1oFGEXuKX5VlkD2++ISiRrLhuVgSHLFZEANMb6EMACzg
	 +3wbv1wNBKrcdVtOkKG7/ZJrqRA3cqJWnYfR3WAFJiyaA3lo4OjZd6yk1XNhcXko4H
	 p3T792nomOMsjTe9M8kyCZqLnNwRQaLfOyr1pKuLjVXJsN/goowqa68XdfzQ1qLUKM
	 J2AiFE9TzSlkQ==
Message-ID: <sashiko-outbox-261892@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 1/2] bpf: Add a map_get_pages map operation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stjepan Poljak" <stjepan.poljak@gmail.com>
Cc: bpf@vger.kernel.org, virtualization@lists.linux.dev, kvm@vger.kernel.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261210185254.555018-2-stjepan.poljak@gmail.com>
References: <20261210185254.555018-1-stjepan.poljak@gmail.com>
 <20261210185254.555018-2-stjepan.poljak@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 19:10:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] bpf: inaccurate comment above ringbuf_map_get_pages()
--

commit 81f01811b6f989bc3402352fbd40fba93c242a2e
Author: Stjepan Poljak <stjepan.poljak@gmail.com>

bpf: Add a map_get_pages map operation

This commit adds a map_get_pages operation to struct bpf_map_ops, exposed
via bpf_map_get_pages(), and implements it for BPF ring buffer maps so
callers can obtain their backing struct page pointers.

> diff --git a/kernel/bpf/ringbuf.c b/kernel/bpf/ringbuf.c
> index 447863ece26a3..1283c8b79e52f 100644
> --- a/kernel/bpf/ringbuf.c
> +++ b/kernel/bpf/ringbuf.c
> @@ -241,6 +241,20 @@ static void bpf_ringbuf_free(struct bpf_ringbuf *rb)
>  	bpf_map_area_free(pages);
>  }
> =20
> +/*
> + * The consumer and producer position pages, then the data pages, each
> + * once: rb->pages has them so from RINGBUF_PGOFF, and only the kernel's
> + * mapping of them has the data pages twice.
> + */
> +static int ringbuf_map_get_pages(struct bpf_map *map, struct page **page=
s, u32 max)
> +{
> +	struct bpf_ringbuf *rb =3D container_of(map, struct bpf_ringbuf_map, ma=
p)->rb;
> +	u32 n =3D rb->nr_pages - RINGBUF_PGOFF;
> +
> +	memcpy(pages, rb->pages + RINGBUF_PGOFF, min(n, max) * sizeof(*pages));
> +	return n;
> +}

[Severity: Low]
Is this comment accurate about rb->pages and the mappings?

bpf_ringbuf_area_alloc() allocates rb->pages with
nr_meta_pages + 2 * nr_data_pages entries and stores each data page twice;
ringbuf_map_get_pages() copies each page once because rb->nr_pages records
nr_meta_pages + nr_data_pages.

ringbuf_map_mmap_kern() and ringbuf_map_mmap_user() also pass the
double-mapped rb_map->rb area to remap_vmalloc_range(), so userspace mmap()
maps the data pages twice as well, not only the kernel mapping.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210185254.5550=
18-1-stjepan.poljak@gmail.com?part=3D1
