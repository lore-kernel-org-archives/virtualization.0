Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502804;
	b=yfPhqXuGaRgLEr1ChIUXrnsTm2NtuqsAV1Fu2whPYp7ssaZ3ds5NJziiaHoyRueRqpXL
	 GiynfthWk313sbXqKqzm181NlVGPmZDd4s7b2RlchsXVxRzyy4Oelp8UIXnoFaOU8O+3G
	 tYt4ZUwh50BVMmX1l7hRXbsS9MAQ+uNPqiTP9alZ/CSRp+VL6JbRYR8vuzZs5P2HgTQp3
	 rKAh/UwAE49DadUR3XLxoATJ4+fYGoGvbS880yHwZuGMSK2J8kEbFcEhBGQ9lrmIkmpRw
	 0Tx5KuVlzfVRpR+McaGNb2MG+5FfbosBzY+R2reouJ47oHpz4cXLZee0FqiXBSr2kPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502804;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VAdIJwFzQAmAyZgVRyTMGoPMFYMAIAtzWBtS93+wOHA=;
	b=JpXdAyUDcP3DJAtKMcxiFLf/jiITX+ZXv4F97t5L594E3tHcihAsXBaBWJ5290L5Pr0Y
	 8Ya0ObvW5WOGcmfu3Fpf8P4HFr9imJM9R5CisCfO59yJLF8JlhD50K4RsuieoEnVoq4OX
	 yrbjXR07jezcbtAtlryd/k4EEjHqrGyW1OE5p4BSSx/RdfnHLRe79CpNtYEgRm3zRDOrA
	 O2312DFfQ9dD7XGzIPlO40AJlCPo60xqYQs6zKM957RVtll6QOPz3aTxjgJDhUEldU5+P
	 ZF3l8TOLn9Ok/a1NAHbYpHM9m+ZP8SG7i462raG5eWE0unsKbfs3f7SjxLbn06Kh/Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oK4XT9gs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2713A606A32D;
	Thu, 17 Dec 2026 10:20:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oK4XT9gs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E43461F00936;
	Thu, 17 Dec 2026 10:20:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502804;
	bh=VAdIJwFzQAmAyZgVRyTMGoPMFYMAIAtzWBtS93+wOHA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oK4XT9gstbBGZtLB0OR74lG0t/orga6yXRqo7IGF9+C8Z6aX7aJjTq82PlZGNp79v
	 AQyj1E/JdrZKYwvOPOTKSJc2mLnFIinYuJXlcayNYjWt1ay8hIRLZ4+I1LAZ5gGTto
	 nD26msHIEqW3i7fu5BrP7r0Er9NHvUYUWyKW/hDnRfqqOEcExs38mcVjIIzZTK3cMC
	 DZ6n+D54yTxdlNTMbGxNygg+MsY+TN0oyH+KQF7kz91ms2k//lKLzogi3bY8rBb16U
	 /V7RuJWK2w8cKukA1/N379dddB7yvqB+ucEYzLIg44nMhWfcziibeqjGGuAgyJZZLq
	 WVldUj6i1MXFg==
Message-ID: <sashiko-outbox-274998@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 26/40] nitro_enclaves: Donate a bitmap page per
 multiplexed vector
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
In-Reply-To: <250a9f32dd8df1d90f779d01dc544d8d0c9f1041.1797067768.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
 <250a9f32dd8df1d90f779d01dc544d8d0c9f1041.1797067768.git.graf@amazon.com>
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
Date: Thu, 17 Dec 2026 10:20:01 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] nitro_enclaves: DMA UAF freeing mux bitmaps in
  ne_mux_teardown()
- [Low] nitro_enclaves: missing PCI_BAR_NE length check in
  ne_mux_setup()
- [Low] nitro_enclaves: raw writeq() on pci_iomap() cookie in
  ne_mux_setup()
--

commit 8711aa1dc37e9620d0f316b4447ff4fd347d9cd0
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Donate a bitmap page per multiplexed vector

This commit allocates and donates one zeroed bitmap page per pooled MSI-X
vector to the Nitro Enclaves PCI device during probe, and writes
NE_MUX_SHUTDOWN before freeing those pages on teardown.

> diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.c b/drivers/virt/nitr=
o_enclaves/ne_pci_dev.c
> index eb4abc995a465..fbee1bca520cc 100644
> --- a/drivers/virt/nitro_enclaves/ne_pci_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_pci_dev.c

[ ... ]

> @@ -559,6 +560,32 @@ static void ne_teardown_msix(struct pci_dev *pdev)
>  	pci_free_irq_vectors(pdev);
>  }
> =20
> +/**
> + * ne_mux_teardown() - Take the interrupt multiplexer bitmaps back from =
the
> + *		       device.
> + * @pdev:	PCI device to take the multiplexer bitmaps back from.
> + *
> + * Context: Process context.
> + */
> +static void ne_mux_teardown(struct pci_dev *pdev)
> +{
> +	struct ne_pci_dev *ne_pci_dev =3D pci_get_drvdata(pdev);
> +	u32 i =3D 0;
> +
> +	if (!ne_pci_dev->mux)
> +		return;
> +
> +	iowrite32(NE_MUX_SHUTDOWN_ON, ne_pci_dev->iomem_base + NE_MUX_SHUTDOWN);
> +
> +	for (i =3D 0; i < ne_pci_dev->mux_nr_vecs; i++)
> +		free_page((unsigned long)ne_pci_dev->mux[i].bitmap);

[Severity: High]
Can ne_mux_teardown() free the donated bitmap pages while the device can st=
ill
write to them?

When a command times out or ENCLAVE_STOP / SLOT_FREE fails in ne_do_request=
(),
ne_pci_dev->failed is set while enclaves may still run.  Unlike
ne_slot_pool_release(), ne_mux_teardown() ignores ne_pci_dev->failed and ca=
lls
free_page() during remove or shutdown, risking DMA use-after-free.

Even on normal teardown, iowrite32(NE_MUX_SHUTDOWN_ON, ...) is an unflushed
posted write to a write-only register, and ne_mux_teardown() runs before
ne_pci_dev_disable().  Freeing the pages before shutdown is confirmed and t=
he
device is disabled exposes reallocated pages to in-flight device writes.

Skipping free_page() when ne_pci_dev->failed is set and running teardown af=
ter
ne_pci_dev_disable() (with an MMIO readback flush) would avoid returning
active pages to the allocator.

[ ... ]

> @@ -602,10 +632,54 @@ static int ne_mux_setup(struct pci_dev *pdev)

[ ... ]

> +	for (i =3D 0; i < nr_vecs; i++) {
> +		u16 donate_err =3D 0;
> +
> +		ne_pci_dev->mux[i].bitmap =3D (u64 *)get_zeroed_page(GFP_KERNEL);
> +		if (!ne_pci_dev->mux[i].bitmap) {
> +			rc =3D -ENOMEM;
> +
> +			goto teardown_mux;
> +		}
> +
> +		/*
> +		 * On a kernel without a 64-bit MMIO accessor this write is two
> +		 * 32-bit writes, low half first, so the device sees a complete
> +		 * address only once the high half has arrived. The device is
> +		 * expected to take the donation from the high half and not from
> +		 * the low one, which is also what lets the outcome be read back
> +		 * right after.
> +		 */
> +		writeq(virt_to_phys(ne_pci_dev->mux[i].bitmap),
> +		       ne_pci_dev->iomem_base + NE_MUX_DONATE_BASE +
> +		       i * sizeof(u64));

[Severity: Low]
Can this write past the end of the PCI_BAR_NE mapping if a device reports a
smaller BAR?

ne_pci_probe() maps PCI_BAR_NE via pci_iomap(pdev, PCI_BAR_NE, 0) without a
minimum size check, and ne_mux_setup() does not verify that
pci_resource_len(pdev, PCI_BAR_NE) covers NE_MUX_DONATE_BASE + nr_vecs *
sizeof(u64).

Checking the BAR length before the donation loop would prevent out-of-bounds
MMIO writes on a misconfigured or non-conforming device.

[Severity: Low]
Should this use iowrite64() instead of writeq() on ne_pci_dev->iomem_base?

ne_pci_dev->iomem_base comes from pci_iomap() without an IORESOURCE_MEM
check, and every other register access in ne_pci_dev.c uses ioread*() and
iowrite*().  Raw writeq() violates the pci_iomap() contract, faulting if
BAR 3 were ever IORESOURCE_IO and bypassing kmsan_check_memory() on x86_64.

Since <linux/io-64-nonatomic-lo-hi.h> is already included, iowrite64()
preserves the same 64-bit and 32-bit lo-hi write behavior.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062402.gi=
t.graf@amazon.com?part=3D26
