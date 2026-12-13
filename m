Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797188980;
	b=3Mri8ntdI/+1th7Y/cDC0m/75jmOtYxVzDTx5DoHykF20L9NI0wKDIsvMfdGXWqKSDgk
	 i+hS4gfFkm79CYEO5F73gbMeakny9/JRgzSKwXivgigSxLIAT8s5OYnum0wyZuDDPWWvS
	 0a1qnroNuvt0KHpIiuUfI9AOLb89VOWxsGlUGFPcwOMpumilYI6nogAwyGmCdZFPuLYBQ
	 HhxxpwCrfn4jntK/HkldCzeGIHYON6lfhHwimbDfHY1yZaa9vC5UPBOWFed4ZK9HvUwWz
	 dZW81cp9FG0qkrPNR0OhjFRF+3niIdcO5KqFmVHTbn/2OaLbugAcZWNLuEa0tBhbsgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188980;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=q6EiEpwPVvyS7gDrwlOoy+cgtNo69lTZ0B1YIkUKsII=;
	b=T+LR9rBNiNZ6YrU+4xmTeJHSWUeFlEXlzUkIRizNwQmhFRQT2E8mN/2BNoLLp3k9mDDX
	 WJeePaNUOHymsr37B0f3lbvtrHoFyNAh5R8w7jVxPhqka9MPD9damIYAdFz6olUpX/bBW
	 UGcUc+COS0/6/92rBtJZwTvs4G9WB7LSqxUfdHecPuwXKUuEqm/rmUBwnZBk8aPzpz0Qm
	 bnmpEDCnAx+5HYUo6iOASTLfjqMe8P5N1xH+LCfKmv6y0Dy8C1WJ549sh6zqrM34KFk7e
	 OyRub/RaQboH/X6gBV0pIKhMpgpBNOrQcvSNMuWybcyK8xYOxDV7JnVtd/OdTNBQ/lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bDKsh7HM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A1F4606A31D
	for <virtualization@lists.linux.dev>; Sun, 13 Dec 2026 19:09:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bDKsh7HM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2F901F01562;
	Sun, 13 Dec 2026 19:09:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797188979;
	bh=q6EiEpwPVvyS7gDrwlOoy+cgtNo69lTZ0B1YIkUKsII=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bDKsh7HMWRrRINnv/3R9hzKHVeWSTUCOJYjbAh/Wren74FUW3f+wQjgDlVjhjMP4K
	 m2R7OyZOpOwOfj5O4nQgtTpjh5LIFMGA90pFXlIHum0kpRUVKdkb+xuOxIe9fiwXMV
	 mRSJZLlPUUvq1kZuUtrcI1i0V+UZdhwFk2AScjpYTYnFp+4hF6fHpekIE5NMCCJ/5d
	 jDGG69s+UzKBXHb4iWrDIrrt1I/opyeHqHnJTdziq7QSnw8ENTO0PXYbiFW/D8Iixc
	 UsZ79tNWDWUZFDMn9mmOVU2IFK7TW1XEeeru1EdTj1AKcZxdu3PAGaZFUoBTPSKNTu
	 H6Ej5dK3zopww==
Message-ID: <sashiko-outbox-267172@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/9] vfio/pci: Per-BAR excluded ranges
Reply-To: sashiko-reviews@lists.linux.dev
To: mhonap@nvidia.com
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261213185557.4160807-1-mhonap@nvidia.com>
References: <20261213185557.4160807-1-mhonap@nvidia.com>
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
Date: Sun, 13 Dec 2026 19:09:37 +0000

Sashiko has finished reviewing this 9-patch series:

- Patches 1 and 3-9: no issues found.
- Patch 2 ("vfio/pci: Destroy the mutexes when vfio_pci_core_ini..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213185557.4160=
807-1-mhonap@nvidia.com
