Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535096;
	b=AflCKRv8UzCbZmUwPxAOEuxa6im4VLDCERSgR1oWKczGPIkheVC0OHJoqSCUtqO3pHXi
	 ZrF0+9Dj7S6Xqc5MsgDk2gqMMmJhy7/HFwJWE6EDuYpC9ikCJw14K/tvbN7ci0iw/hWBT
	 N6dUrKjMzoAxLP8x0nE1x+eoQN/b40faSWWytgSj6sTzj/I2Du+wXf+s35BrBbzrOdBiD
	 +TskpRN2EIZQ1hdHVgGOd+/0xj2CsXVF8S/RwExJjCvWSoi03K1T9FgK70Tz+CODne+vV
	 D4ttxC/yl3GD20EBcJvYPHu37nZwQEYMpcdFxsESZLtLmv98FQihAyBOu47YP5wVBQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535096;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Vs5nP5sE9UgD/7IQ4wHwG4mX35BSRUtyyW2T8qEBJ1w=;
	b=FCDC+nF8+VA0X+RLXXMc9O13uUY+UHTEp2k16+IHXCdTod0jm8LoPFUGpXXpbzsSNTNG
	 g8sJ4TYhfECzXosUfIt1+fUMGAzov3Q3pM5Q6an4KmseqeCLXUiIw7LBj4dPGCMIRzant
	 Zz459cPhSB7PenQ9+lxi5aS0ZLlXQ0bVvkEhQskoQpI8eNnsM5ZJQ4DQAadE4aY3u8f9k
	 hW23PauREj/del191tC/+azwA2KoaNG0Us16+VYCPUeQHz1/38OgKOWg+D3UK3SZElYj9
	 J7FqK7P7GpwzSWoC6l4LXHgkEeeWQ7CJpqTb3UCi9K0wz5guozCsXgXsPw0DXA4PWug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E25B+yPZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7E35606A683
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 19:18:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E25B+yPZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AE211F000D9;
	Thu, 17 Dec 2026 19:18:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797535096;
	bh=Vs5nP5sE9UgD/7IQ4wHwG4mX35BSRUtyyW2T8qEBJ1w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E25B+yPZ6FJNVBZwiyQbjbDq2nmyfqTpNoUz4Er0Fy76zXJ3XRdOdSQHP2uaiKl/Q
	 6se0j4dx5KaU0k9YCFPMNG2kMJOd/WTHykmNwrI8p255AmcSH/ticexwLi3fWfqkLr
	 9EfBJ6Xo11rK7wR+og0GGXXxrk1MZW95dQq3BurKrTjKgdbWHmVi1FmUg9cGqGq8DG
	 1wJ/ohKoBSHED59jl1slqyvXJNiexZlsaYzZLm7BKvHZG9z2Tu04I+//o1zJIpgBql
	 HLGBHCGyNFJYYaiBze9YWfpbHma4YkW/myZM5xHPRj/d9S9qGH60tBS3+lkasqXi6t
	 Eq9HmcVluPXsw==
Message-ID: <sashiko-outbox-276031@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] vhost-vdpa: fix 32-bit truncation in
 vhost_vdpa_va_map()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nikolai Dokutovich" <ndokutovich@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261217191106.18-1-ndokutovich@gmail.com>
References: <20261217191106.18-1-ndokutovich@gmail.com>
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
Date: Thu, 17 Dec 2026 19:18:16 +0000

> vhost_vdpa_va_map() computes the file offset of a mapped virtual address
> as:
>=20
>     offset =3D (vma->vm_pgoff << PAGE_SHIFT) + uaddr - vma->vm_start;
>=20
> The shift is performed in unsigned long before being widened to u64
> when added to uaddr.  On 32-bit kernels, a VMA mapped at a file offset
> at or above 4 GiB therefore produces a truncated map_file->offset.
> VDUSE exposes this offset through VDUSE_IOTLB_GET_FD and
> VDUSE_IOTLB_GET_FD2, and the vDPA backend uses it to locate the file
> mapping backing an IOVA; the caller can therefore access the wrong part
> of the file.
>=20
> Cast vma->vm_pgoff to u64 before shifting.
>=20
> Fixes: d8945ec41120 ("vdpa: Support transferring virtual addressing durin=
g DMA mapping")
> Cc: stable@vger.kernel.org
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217191106.18-1=
-ndokutovich@gmail.com?part=3D1
