Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797188536;
	b=WybUaJYVlG/AFm+NOoB2Jj6bMkbCevaXaWYTa70oRJjzTh5EBClLxwXIaSTZV3zSlDTE
	 vz0hye2yfjp6TrcRGvPPZANatBscLIZLEJiFrYlZZB9yetHHsGVF8KtCPSmakb/PCaq+V
	 Bjh4njN433kQgHroZOjxDlmoAyh9gXvUwYQ7UqefgpTTIYPDDuiDNEbJLvjkv8AcFRXI+
	 QNWYLucroTygO9SZbbzZ+X5yTJnq+Lhkfe5+MdF6s1IgCHflodjTH6kraLa1iNFo7+uKu
	 VQDjaXI6DKdFwz/EicAn8kzc/Ddw6fzvlhtK4Q6+pe3ZbEBRPzZNSZn4SkLp5v9HIjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188536;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j3xch6mFN5v9o/O4Xf4Uk3tzzYv9zckL5GCaFxSNYx8=;
	b=iGjr//g3Cb0MPihAgIjbdgDbxvAz8cTufm+WweOzjGrCBoDqeVHa4XuRF+hk4q5xfoS8
	 HfyVInyMKCld7BRcIxky6ZCtERccY10lH1RI9NT7S6Qh+jmbF487y5qFjKOQdCOakTuLc
	 iOaMAsQBIQG8SqO752CsTEhD0iDCxHETSlMGSYS3FTnBvhVqOTQNM4xz7JhVfp4ahpkHs
	 mUsNX+vJv7ZwLB/OiTsAiiFNX6RRjZNdDroARsoH6YrDzsWeS7lCKyZ4+Zpj6OXrJHdOC
	 os9fXyc9XvsQghKzhNg5FSAKTdB9VcNKuAh+SI5+EmX0XqN7QnARl3DVSsBQcALENCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ECBPN4rx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F5AE606A31D;
	Sun, 13 Dec 2026 19:02:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ECBPN4rx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A76751F00936;
	Sun, 13 Dec 2026 19:02:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797188536;
	bh=j3xch6mFN5v9o/O4Xf4Uk3tzzYv9zckL5GCaFxSNYx8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ECBPN4rx7erVGQsaxxdXeh9QhVNqvJRvDrtrsmeuAeUPRsqDUFugnhBMbKSebvQU2
	 0u5+wTVbOq3rt/ujPofJQhqarDHTtl0h7hHctYKJ5DRlyUq9SQ1uqrOqIVmg2nso+D
	 ymdIeuwAPWBmiGIJQ2tj0IeBWnKRDMkrPJomgtBucMe5oCmQtnbaPMGXHigG6NTvED
	 pWocYPRYZlAMb3nkmAGHnHv/IRTkR/Eq3AOZwK5dMITc+DZQ86LpyBa41IadyAW5MT
	 O1lOtfNcN/nKY6Pxbfka8JcblO7/ZSaoSf3EpE+wAGqx3OhyP9MWXvgdVF1hDbUzl2
	 PURGvXSaXD42A==
Message-ID: <sashiko-outbox-267154@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/9] vfio/pci: Destroy the mutexes when
 vfio_pci_core_init_dev() fails
Reply-To: sashiko-reviews@lists.linux.dev
To: mhonap@nvidia.com
Cc: kvm@vger.kernel.org, virtualization@lists.linux.dev, dri-devel@lists.freedesktop.org, linux-cxl@vger.kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261213185557.4160807-3-mhonap@nvidia.com>
References: <20261213185557.4160807-1-mhonap@nvidia.com>
 <20261213185557.4160807-3-mhonap@nvidia.com>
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
Date: Sun, 13 Dec 2026 19:02:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] vfio/pci: missing Fixes trailer for vfio_pci_core_init_dev() fix
--

commit c42a24b1e1423cd7232e50f763bf6ebe74d8b56d
Author: Manish Honap <mhonap@nvidia.com>

> vfio/pci: Destroy the mutexes when vfio_pci_core_init_dev() fails
>
> vfio_pci_core_init_dev() returns the error of pcim_p2pdma_init() after
> it has initialized igate and ioeventfds_lock. vfio_init_device() does
> not call .release when .init fails, so the two mutexes are never
> destroyed.
>
> Destroy them before returning the error. vfio_pci_core_init_dev() will
> also decode the MSI-X table and leave through the same label when that
> fails.
>
> Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> Signed-off-by: Manish Honap <mhonap@nvidia.com>

[Severity: Low]
This fixes an error path introduced when pcim_p2pdma_init() was added to
vfio_pci_core_init_dev().  Should this include:

  Fixes: 35c3503908d3 ("vfio/pci: Enable peer-to-peer DMA transactions by d=
efault")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213185557.4160=
807-1-mhonap@nvidia.com?part=3D2
