Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267870;
	b=GPvWQXfCEq1a8r6HRn3o7yRYNjDwXbgJxiP2f3quZxT/rLriUNq8X1AFarsM+bo+e55Q
	 SrIB7lj4EiFusX6lonhdm3EgAIBd3C1jNrhPhCaa3BUHtmkbUD48Bsw7tRqQMUFIIDDCt
	 XtjWPw2zxNjYvJRF2XP9FscXqwmscetyJaxZHyMgnDS/hqb3tsB4iA63nDVU7d38ZS17t
	 dsUnCfsIDmZsileJUAX1WnIaoEpVxqBbkwggvtyTGjQnMr0mlSN4P8lTnKhHlM/9YnDRB
	 kcONPk0NeWTATiFvmLJYz3bMAbXFiVA3Ui4DEgaxPQAL8x595nOywMN2uaGknXQB9aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267870;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=lXR1JVWMkEjHqr+tgilmo+MR7GXG3razlSCCFRqe7CA=;
	b=yruaxteNaS10H9DvTX4HxnysB0lXnTdfytFuzVC2KDGG/9VIX/KQPflc6g6wJSVcuLjx
	 LUDMVYlzorS73sNFSpB3+UpTofu6J6lzJ5MVVfNbopKdJUs0giYkCh+yKFGZD9pnsyru7
	 XJJtXvPsWiPBZIvmibpWqWeLSj8NU1s3Hyh2KbgXwtRgZYkKvotTx/r0pcUzoSXdJZ/vj
	 YPL3MwnKYU+5D8Esp1X6SKU3sWbjhXWd8WARThLfxhftmnoNZtH1n/e/JGcf5bCSIvEL3
	 fELCIx/h5b+uaUKS1mL2oDW/0+v5+QL9O42HflmRM7lIYzJF4D6ITXEYSU/pOjW4ujw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=heb1Dg3K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31140606A322;
	Thu,  3 Dec 2026 03:17:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=heb1Dg3K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B612D1F000C1;
	Thu,  3 Dec 2026 03:17:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796267869;
	bh=lXR1JVWMkEjHqr+tgilmo+MR7GXG3razlSCCFRqe7CA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=heb1Dg3KVK1/jF4blde5EqHxX47XgzR1UB0HYNBrbGTLfkOAWq7EbOTzWYDcWm1Tu
	 FGAPFOMoCISDuWA4Jllmxtd4C3WDkkfiWovl3arQtyW1rjmyVEVCR21+3qFoB6sFPx
	 C+zCh+AV9wP6unzZfDsy/2HWDvIsj1bvx+Mav8x8cCGhfmfsWa5DOmpsbxgD3WBBnv
	 l93lo3i39GTf4nraOH+QfHDT6wHNYIG9CugqwnRyjgV0lPXu27UE+LY2Ophm5UMqqV
	 rXfXJuKeS4Di1bML+hhTYWcoBISFpNjWoQX/9v/vA+jPEV0ZWxZwCmOaBuaxm0baSh
	 nZpRq7kUATMQg==
Message-ID: <sashiko-outbox-247086@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 00/13] block/storage: Prepare for boot-time page
 size selection on arm64
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Curtin" <ericcurtin17@gmail.com>
Cc: v9fs@lists.linux.dev, virtualization@lists.linux.dev, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261202031647.1690622-1-ericcurtin17@gmail.com>
References: <20261202031647.1690622-1-ericcurtin17@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 03:17:49 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Sashiko has finished reviewing this 13-patch series:

- Patch 3: no issues found.
- Patch 1 ("scsi: core: Add dma_boundary_page for page-size DMA..."): 2
  potential issues (1 High, 1 Medium)
- Patch 2 ("mtd: mtdswap: Initialise mtdswap_ops with a page siz..."): 1
  potential issue (1 High)
- Patch 4 ("md: Remove compile-time PAGE_SIZE use in md, dm and..."): 1
  potential issue (1 High)
- Patch 5 ("zram: Remove PAGE_SIZE use in preprocessor conditionals"): 1
  potential issue (1 High)
- Patch 6 ("xen/blkback: Size indirect_pages for the largest pag..."): 1
  potential issue (1 High)
- Patch 7 ("null_blk: Size the nullb_page bitmap for PAGE_SIZE_MAX"): 1
  potential issue (1 High)
- Patch 8 ("drbd: Use PAGE_SHIFT_MIN in preprocessor checks"): 1
  potential issue (1 High)
- Patch 9 ("nvme: Check the DSM range buffer against PAGE_SIZE_MIN"): 1
  potential issue (1 High)
- Patch 10 ("dm: Initialise swap_bios from the runtime PAGE_SIZE"): 1
  potential issue (1 High)
- Patch 11 ("virtio: Handle boot-time PAGE_SIZE in balloon, blk a..."):
  1 potential issue (1 High)
- Patch 12 ("ata: sata_sil24: Use flexible arrays for the command..."):
  1 potential issue (1 High)
- Patch 13 ("mm: Use PAGE_SIZE_MIN/MAX where a compile-time const..."):
  4 potential issues (1 High, 3 Medium)

Detailed reviews have been sent as separate replies to patches 1, 2, and
4-13.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202031647.1690=
622-1-ericcurtin17@gmail.com
