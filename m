Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502812;
	b=YcrdqIKwKcuUvNz6frT8hjLTGtht+FnVmrVpDp7SUTKGkPNPk3hx5XFkaq5fj4DfwAxv
	 FtsqNHKD0GsLfJzmfbVPq+6QzrS9I78R9fCqv1So7OkhtuIl2h1IJMaKiFVrl1/1ev1kh
	 HoKgf4AvKrCzl2k8BDZUqyNcvjRXzUnuVWL+t0ykkAfDTFJEmQmUS7ATnOye0F5hs5vPZ
	 FSvnFb1AVCP/vL2Mtq+nwiBbdzirU3D9WMXIGkf5cxCps2TaSMp+ZK9r6oEwroGprXLPK
	 Cu8Wc7ruDxsBa/RLHWHvIUaBhF7WWjWn4V0OwGXwMYbp4e6OYu7QqZXGk4cRZFMcmog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502812;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3jJ3tVo9CSvC3wCTcv2XFKbU5mpXd3P4/WCnzSsjDt8=;
	b=3+EIT8gfx9R3O7Jl1a6fvs+1dyOSqUqOqFAMmJII9gC0hu+bm9tnu8s8vAun7XwWdBZe
	 tduRRf46+YbKunwsJsUoBrYhQvfYp9Wp8qpwczYGt2E2QRXBAXmx8eOg82cCGMl30dXCt
	 G96OeGy4amOI6txgM0cTg6BunsV2aQkgc6FxlMi1CB2KTizbybe9Ahy0npNA3+n1q3Zhq
	 KQrS7uNlV2rzDTwFkM3SEa0HQHZOPSUYaGFmcOLzeWxhrKilVZg5qhc4eZSQygmoNNA8i
	 WDssPQSjKH6S8Z783j5bVVdNemYrlo2WykL6oIWo4+7bdoxLeQatIAqd7LNKgKXn4PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=auoyp1HH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9089606A684;
	Thu, 17 Dec 2026 10:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=auoyp1HH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FF531F01564;
	Thu, 17 Dec 2026 10:20:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502812;
	bh=3jJ3tVo9CSvC3wCTcv2XFKbU5mpXd3P4/WCnzSsjDt8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=auoyp1HHVBf0fcx30uW2nud4SukDbpWzuYnAbZ8Ck+5AxZjio161IMzQuZ4LXDw0V
	 p33wkvFVv8YmhXTybwO2H5od2pvtCRC8aVM1mlhQwSbzVjXskp8tDRpEEm5OcLDYmD
	 UR44Kjqv1UM4SkYveTuABbKrnyPjT69Dcq7QWn1faH8NXSJWiwTbLDdfXJwmjB0yVK
	 NWwULlfzrBOzMEUscZRL+V/d1xSqu0dLGYZe8ImHoiHYrxTqFyPMw7mh1eMEhlZ4GX
	 NxzkHs+u9jedHkodD74lnHW09oU0qaJW173/JQT6PFWkSfSN2P2SuPVxQJm9MoKquF
	 58mYJN4u0fw3w==
Message-ID: <sashiko-outbox-275003@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 31/40] nitro_enclaves: Map the doorbell window at
 probe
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
In-Reply-To: <de2452d99f4ec8f95eaa1b2f810b9550e97ab8b0.1797067768.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
 <de2452d99f4ec8f95eaa1b2f810b9550e97ab8b0.1797067768.git.graf@amazon.com>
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
Date: Thu, 17 Dec 2026 10:20:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] nitro_enclaves: silently ignores pci_iomap() failure on
  doorbell BAR
--

commit a4fd9fda737ffb540a1572169b16efab0e22067b
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Map the doorbell window at probe

This commit optionally maps the virtqueue doorbell BAR of the Nitro
Enclaves PCI device during probe, records its length, and unmaps it on
probe failure, removal, and shutdown.

> diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.c b/drivers/virt/nitr=
o_enclaves/ne_pci_dev.c
> index 096be948cba08..8c70f7cdf35e3 100644
> --- a/drivers/virt/nitro_enclaves/ne_pci_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_pci_dev.c
> @@ -2010,6 +2010,15 @@ static int ne_pci_probe(struct pci_dev *pdev, cons=
t struct pci_device_id *id)
>  		goto release_pci_regions;
>  	}
> =20
> +	/*
> +	 * A device without a doorbell window serves every enclave operation
> +	 * that does not involve a virtqueue, so carry on without one.
> +	 */
> +	ne_pci_dev->doorbell_base =3D pci_iomap(pdev, PCI_BAR_NE_DOORBELL, 0);
> +	if (ne_pci_dev->doorbell_base)
> +		ne_pci_dev->doorbell_len =3D
> +			pci_resource_len(pdev, PCI_BAR_NE_DOORBELL);
> +
>  	pci_set_drvdata(pdev, ne_pci_dev);

[Severity: Medium]
Does this silently ignore a pci_iomap() failure when the device actually
advertises PCI_BAR_NE_DOORBELL?

pci_iomap() returns NULL both when the BAR is absent and when a present
BAR fails to map (for instance, if ioremap() fails).  In the latter case
ne_pci_probe() succeeds without logging anything, leaving virtqueue
doorbell support silently disabled for the lifetime of the binding.

Checking pci_resource_len(pdev, PCI_BAR_NE_DOORBELL) first would
distinguish an absent BAR from a mapping failure so probe can either
fail with -ENOMEM or at least log a warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062402.gi=
t.graf@amazon.com?part=3D31
