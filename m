Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455126;
	b=kpEKJLRdDP89hITPo5Ms0oWnELstP4sFq7EuvVm04V6EajGFkv6Zk7gnmqQAFgHjNLI1
	 NLk29q/axMbCSn24Tegp4aR6HEHLd6YG4yt/5NZ10iDyUp0W6TLnShG8l4bvGXJUwHs5z
	 JTIiB8Fuj94y8pYW/JY2M7s0P5WWQtiw63jNn537FrK7JT/zXJq0YkytBpnsxe+J9qxuN
	 sIlGbGKG6WMDeSSOtA6pIyvEI1/isDQ7Vr77uETeyc3uMxUr2e29RfDh3kw46oaawz2M2
	 /nV/yXuXwe1zc6ipyW108gWm/iiYbF4S+I4kKrN/InnR80fUSFdPLTX+BhpwLitn7ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455126;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FWM8G+qoV2bgHMt7MnIrYECdSttMk+zsTzzgp1t4Sh4=;
	b=lyytZgE/q1Jgay6b6uFXvdY0I38SiyKf5NAF3PMvwqTgeW4bI9445YP0YjBGhoBvqxM8
	 CiYwtBRILl9lBRpY9TcHI5dIoa2Sb1SB3gNmL5e+6kx99XpWe/Ma8oT82NT8Oy7quF8Ci
	 NweLGisomh4Fr2FiXps2wIhGH6OuGyY1Xax7cZPCjZSlHLbhnZ9NBon/pa1HULmimvWBl
	 VHWEKpCtxWowzIhgzP+jn2aUm6zsu3HEGWf1DRp32rh20xuA4p5bh6QKqYCq1EPX4n+9W
	 KAJesf/Vhxjvjhm+ZqpYV8K/+HWucbmXzYVT/AkmniADsR4+seust3XsYYYcMtREewg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shazbot.org;
	spf=pass smtp.mailfrom=shazbot.org;
	dkim=pass header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=iSJMsgWS;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=D8kdis1g;
	arc=none smtp.remote-ip=202.12.124.150
Received: from fout-b7-smtp.messagingengine.com (fout-b7-smtp.messagingengine.com [202.12.124.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95156606D9D2
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 21:05:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95156606D9D2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=shazbot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shazbot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=iSJMsgWS;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=D8kdis1g
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 1DDDB1D00139
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 16:05:24 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Wed, 16 Dec 2026 16:05:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797455122;
	 x=1797541522; bh=FWM8G+qoV2bgHMt7MnIrYECdSttMk+zsTzzgp1t4Sh4=; b=
	iSJMsgWSRgBxVoAjytQfT0zizjFN1sjLmmsH/1QsMjDAKhVUjpweOt70ukbtZzCc
	gXSnU0rXKfk/uw4TrLH4Rj1YydTSepag3JnBOdNKzQw2LYjkh2MgqM06BXATWVGl
	099ocWAcqK6UZRSCTOJABhF3ooPCKNEjoUG6nwwG81uAU5sFOUtIxn0qrerA/91a
	v7ZKUq5H09w8Abjr7TUach3kjLWV8irpeTsKiBvSzOSyFrSp1iI7DutrvB61Z4Sy
	Rstu+9PvnyiDQF/mJ4vZ/NJpv2xHFkhGsyHLEuYTCSryfgJhedkXDTy1UeLMzsed
	XPACQHjlQyanP6PrBa7Lqg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797455122; x=
	1797541522; bh=FWM8G+qoV2bgHMt7MnIrYECdSttMk+zsTzzgp1t4Sh4=; b=D
	8kdis1gwUuzvnUUviXbg/JfuEud7rnw0+RiotDI6uR5w0CoWGxOhA2hQycd/6L7e
	idFFkDL26EnV+nvowuthEhLs3y3VolbXb6/umAFr2DIxk636264+Ew5EbHeAmWr0
	K3rkhhkBl8PGBT0nDerFD3tTU9l+jxNlifbMi1H5ASp0bvGMSW+xCyP5IFQ21D/H
	XmjLWQVaAPafD4LyU9hkHmyUrNZ8uff++JNCuuuf6vI/3r3YV6icAwXn+N5BEs1G
	YsRPwv/Cmxfoneoofn+8QRtzvXgtglGuKMZsOxQeftrVMLlD4t76GGQltIy0Mu8u
	OoZXUGrCKw7N4a0TTOhmg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797455122; d=shazbot.org;
	mf=PGFsZXhAc2hhemJvdC5vcmc+;
	rt=PHZpcnR1YWxpemF0aW9uQGxpc3RzLmxpbnV4LmRldj4=;
	s=fm3:rsa-sha256:eK31ezVJMYHo3dca4zItOd7RlZIneySkmaBhXkdOIlopsly
	c1PTqA4blOBtycMae/ZsSf8+HU3B50r2RiLjMsdhHxonwmrODOasli0Z/Lvf0yOk
	kDmxN4Q8+oKQftAvCCiocARPMCf2o42GV67KbYPp8KRW/exLFPiTspyInUm26vnY
	biXjXJWF2sB5uXZOT2EE/FIGqUATsR+cOppoMqk/o0U4XqMk1UjZ6fBzML8JgD6X
	jfuKGR0Bj1prYLq93TQ2okxtw3Zvm/ugEuo6kZHA0vUto6bJIy2oHp0Lck8OIFwt
	tJm05HAxsm4Ej5eaV/RS25gmd6lapLEeyN4jTFQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:vETn8eDc6u3trYbV6iSQOAOAEEzjnSWLFWUAEbNlqoQ=:058ENYTRtJHO3SzNslC/cyelLaokFrGm4HKiItm2F2c=;
X-ME-Sender: <xms:Ev0ia3tHMGHJYcvdi4kUxnX-ShJp-ghQnd2FSCMq9o-RK_af-Fkv7w>
    <xme:Ev0ia1I91V7STmQtsQDbFUyDY1VWJv4Pvw19N-8-qOsbwJ3QzI_JKn5egis-StxZs
    Xx91YOWL-mIZu8gIWLU_wrELUnAHdi1kcOUyi1t-r_gA8MfiX37ZSc>
X-ME-Received: <xmr:Ev0ia-qqaBMSegGdvZsAhOzsKzSPLEHZwmadPydEXCmVpD78EaX2HQ1oPBaSkA>
X-ME-Proxy-Cause: dmFkZTFykI1uaxAerTrBhFFVtOmNctFjFi9Yx67A6G0bh1raexOJ9TsE7IeCni2WXclg2a
    H1s5fjUE42OYV253wgorxQAnT8mdmGavSvD7EnlUg+7qnJGfCPIAKaQXGDD5xZ36Lbs7bu
    4WIIf3UnxSSFssM+4k+E8pBR/9ygSySToFjYjhxVKI3K3Vv9WW0+iFGXGZndbtf+zOMYOq
    UcvmUkCuvY1mXkNSTWJN1bWorxCcyE8z1Kq+Dt6Y6P786sKD5Ie7/ZHa/ZbeBKgljTq9Dz
    FNJZjachPoVHbl14ADu1eQTrb0IQGkrPYeB+pGxTXQkpMxe32bLPRSMPe6MgKgqpR4xaVO
    y+Pyvr9WkFh+/9Lhg1L0n0OJZlt0lI352wBkae13/zqvzKZ7GiG2smdLBe3d1b/k4BA+PV
    670m1qBRRJc/4b4rkmqHXTJOUIH7WaiRYUJiTnrZXyZpLSDfyEfiShUN71ShsOGYz2jHis
    4dvqh3OF7C74a2+HOcHN06/LrQ9qDUVt4QD1MnYBehnj7z5c7MTqKK9VMZ6moTZSE7YOK7
    Q6ApMdl8gkVAoN7SD6tQLJGd24ZlmqYKYLKykPwMmPUX0BUfoU56cs2oHbnr+DTcncF1ZG
    4P2IWJPKvri03FusnIKN4yL+iZUPorRPKYrF5l6WCgDh+lQj45cn3bYb0COQ
X-ME-Proxy: <xmx:Ev0iawX1nGYERe8Ld6AQMMrQL1ORMEcclA6n5gBzMzmmGNkm2lIiPw>
    <xmx:Ev0ia70eCrPeiubQYKBCitvEZNBbGj00NtXjumraHVbPru6LDo0o5Q>
    <xmx:Ev0ia_Qrqb_mMr9aFN667Cqswx4ri50XfDIDAFiIdmolfz5QRn-iAg>
    <xmx:Ev0ia_R239QgprDZGKro6HbLGZQtCQSKHzmrlRjN1hDqhsz6f5df_g>
    <xmx:Ev0ia9kwHFsdDtcWGJAdgfxoUvS_UOIzJzTHXmxFrUjOZ44KCGTA4X0z>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 16:05:21 -0500 (EST)
Date: Wed, 16 Dec 2026 14:04:38 -0700
From: Alex Williamson <alex@shazbot.org>
To: <mhonap@nvidia.com>
Cc: <jgg@ziepe.ca>, <yishaih@nvidia.com>, <piotr.piorkowski@intel.com>,
 <sumit.semwal@linaro.org>, <kvm@vger.kernel.org>,
 <virtualization@lists.linux.dev>, <linux-media@vger.kernel.org>,
 <dri-devel@lists.freedesktop.org>, <linaro-mm-sig@lists.linaro.org>,
 <linux-cxl@vger.kernel.org>, alex@shazbot.org
Subject: Re: [PATCH v3 0/9] vfio/pci: Per-BAR excluded ranges
Message-ID: <20261216140438.6ea20fc8@shazbot.org>
In-Reply-To: <20261213185557.4160807-1-mhonap@nvidia.com>
References: <20261213185557.4160807-1-mhonap@nvidia.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 14 Dec 2026 00:25:48 +0530
<mhonap@nvidia.com> wrote:

> From: Manish Honap <mhonap@nvidia.com>
> 
> vfio-pci does not let the user access one range of a BAR, the MSI-X
> table. vfio-cxl needs the same for the HDM decoder registers of a CXL
> device, and Piotr's xe RFC [1] for ranges of an xe BAR. Alex asked for
> one generic interface [2]. This series adds it, with the MSI-X table as
> its first user.
> 
> Patches 1 and 2 release what vfio_pci_core_init_dev() set up on two
> error paths, which patch 8 needs. Patches 3 and 4 fix the two bugs
> Sashiko found in v1.
> 
> Patches 5 to 7 turn the excluded window of vfio_pci_core_do_io_rw()
> into a sorted list of ranges, each excluded from read, write or both.
> No functional change.
> 
> Patch 8 adds a list for each standard BAR, fixed while the device is
> registered, and puts the MSI-X table on it. The table location is read
> once, at init, instead of at each open.
> 
> Patch 9 refuses ioeventfds over write-excluded ranges, in place of the
> MSI-X test.
> 
> The vfio-cxl series adds the HDM decoder registers, and the mmap and
> dma-buf exclusion with them.
> 
> Changes since v2 [3]:
> - 1/9, 2/9:
>   - Fixes tags dropped
>   - Reviewed-by added; the messages name the later users of the error
>     paths (Yishai, Jonathan).
> - 3/9:
>   - simpler fix (Alex).
> - 4/9:
>   - The message gives the alignment rule of vfio_pci_core_do_io_rw()
>     and the one-dword limit of an I/O Request (Richard).
> - 7/9:
>   - size_t loop variable
>   - the loop runs under a NULL check of the list instead of after an
>     early return (Jonathan)
>   - the MSI-X block moves into the non-ROM branch, so patch 8 only
>     replaces it (Alex).
> - 8/9:
>   - the message says why the ROM BAR keeps its list on the stack
>   - kernel-doc wording
>   - the registration helpers instead of refcount_read()
>   - u8 bar
>   - a comment on the clip of the table (Alex, Sashiko)
>   - the insertion point in its own variable
>   - the message says that a config read returning all ones also fails
>     the init (Richard).
>   - Blank line before the trailers (Jonathan).
>   - Patch order unchanged: Alex asked to keep the steps from v1 [4].
> 
> Changes since v1 [5]:
> - Patches 1 to 7 reworked after review, with Fixes tags added.
> - Patch 8 reads the MSI-X table location once, at init, and a config
>   read error fails the init with -EIO; patch 9 removes msix_offset and
>   msix_size. A range added after registration gets -EBUSY.
> 
> Testing:
>  - Tested with a passthrough ubuntu guest on VR-NVL72 system with
>    running CUDA/UVM workloads in guest.
> 
> [1] https://lore.kernel.org/all/20261105153738.1938345-1-piotr.piorkowski@intel.com/
> [2] https://lore.kernel.org/all/20261105085032.679881ff@shazbot.org/
> [3] https://lore.kernel.org/all/20261206123843.1727988-1-mhonap@nvidia.com/
> [4] https://lore.kernel.org/all/20261211165312.4db7b52b@shazbot.org/
> [5] https://lore.kernel.org/all/20261202093250.1683744-1-mhonap@nvidia.com/
> 
> Manish Honap (9):
>   vfio/virtio: Release vfio-pci-core state when legacy I/O setup fails
>   vfio/pci: Destroy the mutexes when vfio_pci_core_init_dev() fails
>   vfio/nvgrace-gpu: Return 0 for a successful resmem access
>   vfio/pci: Refuse ioeventfds at an unaligned BAR offset
>   vfio/pci: Pass the excluded range of vfio_pci_core_do_io_rw() as a
>     range
>   vfio/pci: Split the contiguous access out of vfio_pci_core_do_io_rw()
>   vfio/pci: Take a list of excluded ranges in vfio_pci_core_do_io_rw()
>   vfio/pci: Add per-BAR excluded ranges and put the MSI-X table on them
>   vfio/pci: Refuse ioeventfds over write-excluded ranges
> 
>  drivers/vfio/pci/nvgrace-gpu/main.c |   8 +-
>  drivers/vfio/pci/vfio_pci_core.c    | 151 +++++++++++++++++++++++---
>  drivers/vfio/pci/vfio_pci_rdwr.c    | 163 +++++++++++++++++++---------
>  drivers/vfio/pci/virtio/main.c      |   6 +-
>  include/linux/vfio_pci_core.h       |  18 ++-
>  5 files changed, 269 insertions(+), 77 deletions(-)
> 
> 
> base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f

Applied to vfio next branch for v7.5.  Thanks,

Alex
