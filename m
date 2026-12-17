Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502805;
	b=5WcdbLmsderhc6s3OUuOLn/uAdV3vhtnXUU3sNAodY7GIslAh4QO19QNhJl55w5gzYd6
	 oycg65uxBgOA5iCGDL+meiPpZ+xqJ2s0+EDmctP1r1S1y55YlVPMV+vzfq78E+a2UCF4w
	 AbDOKu2kPXggq9hRJtwBlCEBYN77Tb1cNYhtSgJD9yBgucfHyt+IGhK1pdADgKnEdxkdR
	 T5/8fXG4QeuYHbLkyIiPXCKEARH9yvVBbtyvoaZvnNA4gFT2hU5a9CITku0UcfizVkp5w
	 +qA+h+3X52+8kAqmf8R71pZcFc3hazRzzxmNRHUpNLAxHRZWU/rVThaWvWLls4VSg8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502805;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lcHKlQvPPyncYw48qG8280YH6rQiU6pOl2rr5S18EPU=;
	b=fJfzxOfadHgHUTzRmHXlhD+QDVIv5fXk5Q8xz3fb9vqeR59w03uWzy2F8ZZg18VGFLqu
	 m/GQHY/HtcH3Fob7xs/ETLNSN4LjleJJlCKqB3voo6mLc+qZByWIg9hOQEKIKBiBFhXU+
	 d1XoFMJzBGM++MAk10N0UzGf22uN2n7c+/6hAUzMvF1Ucc5SwHkAXTTZ7DGZt4mJxQnOU
	 JrYqUTvRV+DdWIsGl6osKDDS+AcVCBDZO9aUyA8tA+Je3L505+9lN+kPKYTmreDZUPulZ
	 I8jVMC/EKkT2+jJK5JFOndkKOjZDRT7XtG7k5VvrAZQkZwr9tcnyfOvRmpcOXHS4L7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n0pBM+4z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B637606A697;
	Thu, 17 Dec 2026 10:20:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n0pBM+4z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75DA01F01566;
	Thu, 17 Dec 2026 10:20:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502805;
	bh=lcHKlQvPPyncYw48qG8280YH6rQiU6pOl2rr5S18EPU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n0pBM+4z1CWUC0Y2oqq8MjykdHrar+yRIYLBnXbu9DxPnencatiNf2VdQJ5aOxe1e
	 3RpH2ZS+mXwXOV/m8zb+PA+nOjEtddzzQkOT3d0//kDJY5dsSYHsj7xkH9QleGBdet
	 IbBFxvNKGNaRphtmUfpNwXmw3Wd9U/nwoyyoJOU6k68CYx4vg+qI09eOg9EJ5do1mR
	 YXfocFKDqPMJpdtZBs62V7K0ae5LeJihEuQ+LJ3fS2aWZyOaJ2vUNdMz5EJuQO9AbB
	 +4J7zBHuK9MKu7bBdxcEI9n0k8Ufre9n4oa2Lq9e44Jx7ZDG2Uhk6gctQKJ1t42cEp
	 BJodlVG4HglwQ==
Message-ID: <sashiko-outbox-274999@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 27/40] nitro_enclaves: Dispatch multiplexed
 interrupts to per-queue bindings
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
In-Reply-To: <8c83227f3d195f9126924fd91a1f808eba5c5982.1797067768.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
 <8c83227f3d195f9126924fd91a1f808eba5c5982.1797067768.git.graf@amazon.com>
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
Date: Thu, 17 Dec 2026 10:20:04 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] nitro_enclaves: repeated xa_load() in ne_mux_scan() for
  unbound set bits
- [Medium] nitro_enclaves: unflushed NE_MUX_SHUTDOWN write in
  ne_mux_teardown()
- [Medium] nitro_enclaves: global strided notify_xa hurts ne_mux_scan()
  hardirq locality
- [Low] nitro_enclaves: host-endian bitmap access in ne_mux_scan() on
  big-endian ARM64
--

commit 685cab7bf898ef406e0afeb616d87869e6cbd050
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Dispatch multiplexed interrupts to per-queue bindings

This commit adds the interrupt handler, binding xarray, and teardown
logic to dispatch multiplexed MSI-X interrupts from pooled vector
bitmaps to per-queue eventfds.

> diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.c b/drivers/virt/nitr=
o_enclaves/ne_pci_dev.c
> index fbee1bca520cc..1b0b866f9f6d7 100644
> --- a/drivers/virt/nitro_enclaves/ne_pci_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_pci_dev.c

[ ... ]

> +static bool ne_mux_scan(struct ne_mux_vec *mux_vec)
> +{
> +	struct ne_pci_dev *ne_pci_dev =3D mux_vec->ne_pci_dev;
> +	u32 bits_per_word =3D BITS_PER_TYPE(*mux_vec->bitmap);
> +	u32 nr_words =3D READ_ONCE(mux_vec->max_bit) / bits_per_word + 1;
> +	bool empty =3D true;
> +	u32 i =3D 0;
> +
> +	for (i =3D 0; i < nr_words; i++) {
> +		u64 word =3D READ_ONCE(mux_vec->bitmap[i]);
> +
> +		while (word) {
> +			u32 bit =3D i * bits_per_word + __ffs64(word);
> +			unsigned long notify_index =3D bit * ne_pci_dev->mux_nr_vecs +
> +						     mux_vec->vec_rel;
> +			struct ne_mux_binding *binding =3D NULL;
> +
> +			word &=3D word - 1;
> +
> +			binding =3D xa_load(&ne_pci_dev->notify_xa, notify_index);
> +			if (!binding)
> +				continue;

[Severity: Medium]
Can unbound set bits in mux_vec->bitmap cause repeated xa_load() lookups on
every later interrupt for this vector?

When a sandbox kicks a queue that user space never bound, or kicks after an
unbind, that bit stays set in mux_vec->bitmap.  Every subsequent hardirq on
the shared pooled vector then walks ne_pci_dev->notify_xa for each stale bit
on every scan pass (up to NE_MUX_MAX_PASSES), adding hardirq latency to
unrelated sandboxes sharing the vector.

Maintaining a per-vector mask of bound bits and masking word with it before
scanning would avoid walking notify_xa for unbound bits in hardirq context.

> +
> +			empty =3D false;
> +
> +			if (test_and_clear_bit(bit, (unsigned long *)mux_vec->bitmap))
> +				eventfd_signal(binding->ctx);
> +		}
> +	}
> +
> +	return empty;
> +}

[Severity: Low]
Does ne_mux_scan() decode and clear mux_vec->bitmap with host-endian
operations instead of little-endian ones?

drivers/virt/nitro_enclaves/Kconfig allows building on ARM64 without
excluding CPU_BIG_ENDIAN.  On big-endian ARM64, reading the little-endian
device bitmap without le64_to_cpu() and clearing with test_and_clear_bit()
instead of test_and_clear_bit_le() swizzles the bit index by 56 (bit ^ 56),
producing the wrong notify_index and either dropping virtqueue interrupts or
signalling the wrong eventfd.

[ ... ]

> @@ -577,13 +704,40 @@ static void ne_mux_teardown(struct pci_dev *pdev)
> =20
>  	iowrite32(NE_MUX_SHUTDOWN_ON, ne_pci_dev->iomem_base + NE_MUX_SHUTDOWN);
> =20
> -	for (i =3D 0; i < ne_pci_dev->mux_nr_vecs; i++)
> +	for (i =3D 0; i < ne_pci_dev->mux_nr_vecs; i++) {
> +		if (!ne_pci_dev->mux[i].bitmap)
> +			continue;
> +
> +		if (ne_pci_dev->mux[i].irq_requested)
> +			free_irq(pci_irq_vector(pdev,
> +						ne_pci_dev->mux_vec_base + i),
> +				 &ne_pci_dev->mux[i]);
> +
>  		free_page((unsigned long)ne_pci_dev->mux[i].bitmap);
> +	}

[Severity: Medium]
Is the posted MMIO write to NE_MUX_SHUTDOWN flushed before free_irq() and
free_page() release the donated bitmap pages?

ne_mux_teardown() runs while the PCI device is still enabled, before
ne_pci_dev_disable() waits for device disablement.  Without a non-posted
MMIO readback to flush the posted write and confirm shutdown completion, the
device can still DMA into a bitmap page after it is returned to the page
allocator or raise spurious MSI-X interrupts after free_irq().

[ ... ]

> diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.h b/drivers/virt/nitr=
o_enclaves/ne_pci_dev.h
> index 35388fa1aed6d..eeea9573926b0 100644
> --- a/drivers/virt/nitro_enclaves/ne_pci_dev.h
> +++ b/drivers/virt/nitro_enclaves/ne_pci_dev.h

[ ... ]

> @@ -708,6 +745,7 @@ struct ne_pci_dev {
>  	struct workqueue_struct	*event_wq;
>  	bool			has_vendor_cap;
>  	void __iomem		*iomem_base;
> +	struct xarray		notify_xa;
>  	struct ne_mux_vec	*mux;
>  	u32			mux_nr_vecs;
>  	u32			mux_vec_base;

[Severity: Medium]
Does storing all bindings in a single device-wide notify_xa keyed by
bit * mux_nr_vecs + vec_rel hurt hardirq lookup locality and cacheline
sharing in ne_mux_scan()?

When mux_nr_vecs is 64 or more (up to NE_MUX_MAX_VECTORS =3D 256), consecut=
ive
bits in one vector's bitmap stride across distinct 64-slot xa_nodes and
inflate radix-tree height to 3 levels by bit 16, whereas a per-vector xarray
in struct ne_mux_vec keyed by bit fits all 64 bits of bitmap[0] in a single
leaf node.

In addition, notify_xa.xa_lock shares a cacheline with xa_head and the
adjacent read-mostly iomem_base, mux, and mux_nr_vecs fields, so concurrent
bind/unbind churn dirties cachelines read by every pooled MSI-X hardirq
handler.

Separately, ne_mux_scan() calls xa_load(), which redundantly enters and
exits rcu_read_lock() on every set bit even though ne_mux_handler() already
holds the RCU read lock across all scan passes; using XA_STATE with
xas_load() avoids that per-bit overhead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062402.gi=
t.graf@amazon.com?part=3D27
