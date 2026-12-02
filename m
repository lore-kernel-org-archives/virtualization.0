Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204844;
	b=5jiOSX3gnIDXR7jb27cgKicme8JrHEQnegkAQvpP94PGlHlZ2XptIY+o4TxUTwkC56ui
	 MG+thiNYFM8tab3dUgiGMjY2SwV7HIJu+kTexv6DIieEEdDnBlQW1AnKBge/vGcnq9IvN
	 C6K+erNHnhblLpGWSb/+DKUxCCjIxVibfmF+nztvR4cZ83mzE1452HXTP3b64449Zb+mJ
	 qQMC1xaWNdByWXGR8KQO2BDFq18cEOil2dpWMjoQG4DTbED0+ufpXw9Tw66y1bvAV9GJq
	 xD/JV4VegXYe6/gPE344MQmAf2NID4tpfcaUMWKHlXM8kIE2WF7nY/x2TR8wX3WnLFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204844;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ht1B139QB3cynrxwsUVS0RULC7N8TTZhfl584ap1frI=;
	b=YQ/7kBcRptkjn7dZIlcWHM2XmwlSKKxup9K6SVlA+3/7Fcn0OoJvmnLAglEr+uZg5e25
	 Mi8CRfUQsYnYxXZ+iz7E5frs6unBN6h1ngb/OAawZKVEHclIUw645YY3WpCYRRat+PNXm
	 WAkNvyVhZ8EbZ2T4quBeQQswzyYJMjPkBC5pM0vxAt6+SuvIu45YmM04tC3XeQFMC39Y3
	 havK9KGO+xuaQCiyGqm6Bx8O3hRehY3ZbwER26iw+eUg9r8OS5f0KlyNCiJFSKD+p53CO
	 leuInphZl5NnfuRuI6T0/0BYjyP7HHjLWlFtLLicWIRv6RwuDfuHv/5nHpccs1wwj3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ST66nkM5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08285606A322
	for <virtualization@lists.linux.dev>; Wed,  2 Dec 2026 09:47:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ST66nkM5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B27DB1F00896;
	Wed,  2 Dec 2026 09:47:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796204843;
	bh=ht1B139QB3cynrxwsUVS0RULC7N8TTZhfl584ap1frI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ST66nkM5/UkvEMWP0S48CtOCYqqFGzgnVHqaIZPQJmRZeo6QgN9T6vsGy1mPsuumC
	 rivvPAerARJybVxcZVaAnGZRVe71lKERN4RWwk9y63hZYTNyUATfvxugSUkDlvqJFG
	 kWyH8nCo+y3JYe7Lp84B4iEc06V5+TaJZ0Uk9C8FexrzYzJvRmri+JXVIADkagFWro
	 Vm2Lsm9iwAZNWD2UhP1wyrEQazX/8Ai75WHTRndnS6P+vC2aW0FjiXjWPE57YSk76e
	 6upXudgesUzKbhaLI6zLnIdYLo9Tvw5IASOWJGrwpUIPRdn1vel1oDU4Rw9AsW831K
	 saTxm/dVYunFQ==
Message-ID: <sashiko-outbox-245356@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/5] vfio/pci: Per-BAR excluded ranges
Reply-To: sashiko-reviews@lists.linux.dev
To: mhonap@nvidia.com
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261202093250.1683744-1-mhonap@nvidia.com>
References: <20261202093250.1683744-1-mhonap@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 09:47:23 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Sashiko has finished reviewing this 5-patch series:

- Patches 2-4: no issues found.
- Patch 1 ("vfio/pci: Move the excluded windows out of vfio_pci_..."): 1
  related pre-existing bug noted
- Patch 5 ("vfio/pci: Refuse ioeventfds and dma-buf exports over..."): 1
  related pre-existing bug noted

Detailed reviews have been sent as separate replies to patches 1 and 5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202093250.1683=
744-1-mhonap@nvidia.com
