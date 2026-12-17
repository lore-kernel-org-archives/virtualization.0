Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502795;
	b=GqxRvoKFPNecJ4f2AL06SjVIerSCnuRnDe88t6qkR2oLqV/GfmeJgW/l2rYn2yZ6sg4i
	 Bozsg+lKdUoUNfLVJpP7yzKu+diQUMoPD+SzN4V88NbD2vtVX7545dwit6geccnEZlY6i
	 Q6UfbGm7y4wnhy41xzWKbqxu5Q+bOTnKONBsO1xZ6m/nGTNQGsjDK11UL6Z5Z9dd/hHf9
	 uQAsUlzHW20Mpls/Lby7MFfFrzEMIPxk6+pFLjzWkDOimzyow8Yb+wg6YZhxzDxcXq8MT
	 OlKbovq5Ng1nsrS92ALwHyYVuyNFFJ8pdAHc4n63Eg/jLdtOFTmw3u04vcGvfqcS4dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502795;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Shqr4yKaV6BuYEAvo7ftmlNxcyjZg/b6YBs2+9gxcCY=;
	b=XXSIWRZ5kLnyMUPl821R5FPnKm5y6pOrH5v79d7ZLZKuPy91Sbg8vP/Fp/Wyb4dTXPSa
	 WjBZ7k4wOnjVaeQzwIIHLIUgLEUcmsysAfHb32icqQ/JM6OqI/5p49gdJxfPmNQPC16nD
	 dWlxNpjznLtNikHSAcq8f3cN0M5n0EBgbpz+d5j5Um+U2LoV9Z6P0qRreOQVvQ9HH+muS
	 r0GYVdodiyqHjm8uRFlVmZShA8Wd9va5WJ90DQ8CvTB5jFj7rRv1ZGlLz0X1RjujOohTj
	 ECnJ6CnKKIBHzjqUa4+iJof9Zh+WigPUywzM0xKAk3xTswOIl+WSJC9NXv+vF+bRRnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CS1bQmIm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E6F4606A33A;
	Thu, 17 Dec 2026 10:19:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CS1bQmIm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40C301F01564;
	Thu, 17 Dec 2026 10:19:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502795;
	bh=Shqr4yKaV6BuYEAvo7ftmlNxcyjZg/b6YBs2+9gxcCY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CS1bQmImC4IbPOh61OYZRQwIWjDHPunfDGBjIBBCxWpE2ZLj3N3WtjCcM9M2wq1I2
	 edu/YCN0Vv5C9237J+bbOtbL/iQq/lhZZnlXfq6YxCzQegQRVD5CuuN4jd8M0hFGN4
	 E5St0KcVPuIuCXg8xXyH3NB+hmwnmrgDXXbgXdw+XHn2PY2CVmJO6GXBhZlk7Y3/8m
	 MfYVprUBJqyPRqnT3+AZy/IEa4xs19KbbbDfTESC9AB6ooSsZketWDpwnA4mjHcG6q
	 1/u6tk0V7iEPgTBG6LIT1I8ZaM2A5qN7gikF51fAGMfwwXppl8S1npPU/teC9je0ED
	 0rzXIHTtQY8Pw==
Message-ID: <sashiko-outbox-274990@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 18/40] nitro_enclaves: Donate memory for the slot
 pool
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Graf" <graf@amazon.com>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Arnd
 Bergmann" <arnd@arndb.de>
Cc: "The AWS Nitro Enclaves Team" <aws-nitro-enclaves-devel@amazon.com>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Marek Szyprowski" <m.szyprowski@samsung.com>, "Robin
 Murphy" <robin.murphy@arm.com>, "Paolo Bonzini" <pbonzini@redhat.com>, "Stefano
 Garzarella" <sgarzare@redhat.com>, "Stefan Hajnoczi" <stefanha@redhat.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, diapop@amazon.com, mancio@amazon.com, mknaust@amazon.com, nh-open-source@amazon.com, kvm@vger.kernel.org, virtualization@lists.linux.dev, linux-mm@kvack.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <386e072b0d4acf728abe8984fd18a3631deb52fd.1797067767.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
 <386e072b0d4acf728abe8984fd18a3631deb52fd.1797067767.git.graf@amazon.com>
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
Date: Thu, 17 Dec 2026 10:19:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] nitro_enclaves: ne_pci_probe() ignores ne_pci_dev->failed on
  pool donation
- [Medium] nitro_enclaves: ne_slot_pool_donate_base() rejects
  sub-PAGE_SIZE base size
--

commit 8c21594c933c424b1f3212a8b96f4e50e522a5f5
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Donate memory for the slot pool

This commit donates base and granularity contiguous memory runs to the
Nitro Enclaves PCI device slot pool at probe time, and stops and frees
active enclaves before releasing the slot pool on remove or shutdown.

> diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.c b/drivers/virt/nitr=
o_enclaves/ne_pci_dev.c
> index a4cdc84bfd2cf..6f3f5390713a2 100644
> --- a/drivers/virt/nitro_enclaves/ne_pci_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_pci_dev.c

[ ... ]

> @@ -649,6 +665,281 @@ static void ne_pci_dev_detach_enclaves(struct ne_pc=
i_dev *ne_pci_dev)

[ ... ]

> +static int ne_slot_pool_donate_base(struct pci_dev *pdev)
> +{

[ ... ]

> +	size =3D ioread32(ne_pci_dev->iomem_base + NE_SLOT_POOL_BASE_SIZE);
> +	if (!size || !IS_ALIGNED(size, PAGE_SIZE)) {
> +		dev_warn(&pdev->dev, "Slot pool base size=3D%u unusable\n", size);
> +
> +		return -EOPNOTSUPP;
> +	}
> +
> +	nr_pages =3D size >> PAGE_SHIFT;

[Severity: Medium]
Should this round NE_SLOT_POOL_BASE_SIZE up to PAGE_SIZE instead of
rejecting unaligned values?

NITRO_ENCLAVES supports arm64, where PAGE_SIZE can be 16 KiB or 64 KiB.
If a device reports a 4 KiB-aligned base size smaller than or not aligned
to PAGE_SIZE, ne_slot_pool_donate_base() returns -EOPNOTSUPP and prevents
slot pool initialization on those kernels.

Since SLOT_POOL_BASE_DONATE only passes donate_req.paddr and
slot_pool_base_nr_pages tracks the allocated page count for
ne_slot_pool_release(), using DIV_ROUND_UP(size, PAGE_SIZE) would handle
any non-zero base size across page sizes.

[ ... ]

> @@ -734,6 +1034,29 @@ static int ne_pci_probe(struct pci_dev *pdev, const=
 struct pci_device_id *id)
> =20
>  	ne_devs.ne_pci_dev =3D ne_pci_dev;
> =20
> +	ne_slot_pool_read_geometry(pdev);
> +
> +	if (ne_pci_dev->slot_pool_max) {
> +		const char *stage;
> +
> +		mutex_lock(&ne_pci_dev->enclaves_list_mutex);
> +
> +		rc =3D ne_slot_pool_donate_base(pdev);
> +		if (rc < 0) {
> +			stage =3D "base";
> +		} else {
> +			rc =3D ne_slot_pool_donate(pdev);
> +			stage =3D "granularity";
> +		}
> +
> +		mutex_unlock(&ne_pci_dev->enclaves_list_mutex);
> +
> +		if (rc < 0)
> +			dev_warn(&pdev->dev,
> +				 "No slot donated to the slot pool [stage=3D%s rc=3D%d]\n",
> +				 stage, rc);
> +	}
> +
>  	rc =3D misc_register(ne_devs.ne_misc_dev);

[Severity: Medium]
Can ne_pci_probe() bind a permanently unusable device when a slot pool
donation times out?

If SLOT_POOL_BASE_DONATE or SLOT_POOL_DONATE times out in ne_do_request(),
ne_pci_dev->failed is set to true and all later commands return -ENODEV.
Ignoring ne_pci_dev->failed here still registers /dev/nitro_enclaves,
occupies ne_devs.ne_pci_dev, and returns 0.

Unwinding via goto disable_ne_pci_dev when ne_pci_dev->failed is set would
fail probe cleanly while ne_slot_pool_release() keeps any unanswered pages
with the device.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062402.gi=
t.graf@amazon.com?part=3D18
