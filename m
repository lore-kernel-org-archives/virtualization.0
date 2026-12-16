Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438571;
	b=AbEnSna87qaEAaPt4z6ElCirNjQ8XLaxOz3rfqtxflbVjuSB+UgBLiF0p+nj6BuXl0el
	 P58aU+SaIBaZ0CD03bqwMLdhT/Tg+5/ahEW3V74bmHqPa4FYLi8g1zY/WSohsCfERcWwa
	 0nCg/CKLtamEhwmi42c2z/dksSbkxRZ3iJ2msVXVAF1Q2FvyRC0i4g/vTOzdymdnuSYgE
	 54mRYRwP7RmbNkBx4uMpQY6TsNeQPYFtNnsT124CJcku8uFIN8L71bPUKnX4lGa2AsfIA
	 3JUtiTH1FF2IiZp01J/wL4Wx4LGcQIlPPG+xH1PlhM7AffLkIXWDebmS/3O3T/mEdpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438571;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=yS0vqt/xy+gTYbPQV7Bk/z7SfGsZKN3g7bFpBWVPjrA=;
	b=qEkWC02ao8itpLUMeu9SIttyJLvn6JbjSYkjgqTLFFZCqvp6ZaXtjampRY1qHdmk6NCx
	 e07W/RzX7eKQ8e15tQfkq6VU2Pq2B6r7t3G+6h3r8V8I3Gd1FdcCA7yXlLGuITxy4se8e
	 W/sy3QAhHAMW36IT3wMjQUcaGxRauOmIZiIjDSstOnEtmnKxrdA8RVdVQ+uH+zTr7ziEM
	 tYbLJXNreLtbMS0EsKpvy0coLlwCyTbS/5b/PZOGm4t7QVgTBIeOVAYxo5luxbOHXqhNV
	 F8r82igOrvbSzdXnEjQOWjkIv02Kv3eM4srFU9iwgJ05iXSgGOV+omvrkMo6tXmgrUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shazbot.org;
	spf=pass smtp.mailfrom=shazbot.org;
	dkim=pass header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=CJnYGTYp;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=VY+T3x2z;
	arc=none smtp.remote-ip=103.168.172.157
Received: from fhigh-a6-smtp.messagingengine.com (fhigh-a6-smtp.messagingengine.com [103.168.172.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 994D3606A320
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 16:29:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 994D3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=shazbot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shazbot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=CJnYGTYp;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=VY+T3x2z
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id E9FC8140022C
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 11:29:29 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Wed, 16 Dec 2026 11:29:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797438569;
	 x=1797524969; bh=yS0vqt/xy+gTYbPQV7Bk/z7SfGsZKN3g7bFpBWVPjrA=; b=
	CJnYGTYpUOm5BEO/eOQNvhmyhJqeuDdRJOJq38PC37+l7kQTULEIZZOyZy1dn4Ll
	fcN7xe/4H7ZThLp+uu4xmOl162Cxe9mQ01wO4hf7SnX//vHggr1fsY6jt/t35eUv
	QW7kkWFWwY/kT/5+bJWBHps41cOEj+Aq6S+R+A09FkHciXzEgBmgptnWPkHXIvBW
	vCAuVSy76qX2iL/23Gy02JO9VSIBE5sUzDkXu3iFbvxmvW0Qkne6MQAa8h9o5smi
	h4G+QsAOftftOE33CVOWYgutAljB0kbtwHmghTtt+dsRK8O47BGQ8Cs8+wky0zw3
	j0uPeXXAu4hYZL749b9zNw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797438569; x=
	1797524969; bh=yS0vqt/xy+gTYbPQV7Bk/z7SfGsZKN3g7bFpBWVPjrA=; b=V
	Y+T3x2zJTcSzHT2RCrn65mZIfCVjr9wiEceL7gsNO+FeWL67U7JnWlJqewaRMh/r
	K+h3DHQIK5bL1fU4hzqqt6zjW/BAqWwo5EI8H+gp0VnnxOx2JxC2A+OUyEDr2a3J
	hh6AoH0wKJWPLBHLdc4FmbivxLdTigspfJmJfe+M3sSIJYIomiD34bu+mz0wHQBt
	wW3K9GPvcL3yye3giXN2MEsOpaARZ9CKIvRow02PORyhMuo+FUeL9K7yU0wmtlvr
	ZX+B0yoSSjV9RM6nG9b6mmnyf3UfulvsM4ftbKeSpdwvCWr7FNecNUGIC95f5hMt
	EIbU6hxXQs1Osnd7UJWBA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797438569; d=shazbot.org;
	mf=PGFsZXhAc2hhemJvdC5vcmc+;
	rt=PHZpcnR1YWxpemF0aW9uQGxpc3RzLmxpbnV4LmRldj4=;
	s=fm3:rsa-sha256:ZaFXqq1dRFc6dY8g7kftmaCtBa8WNN3sANRaq2ut+wSyHUT
	EQWk2m5v3eUNQWfEAtskBN4eLDPWGGuTHSqtsAu1QHf23hPQvYUB2omXqqRKOkOl
	T3c3pF3daorHLEZ5v2qJO9wXfhHcOLuGabsvR6hBwZi2pUlZae+1xPeGtxr3/V2k
	XNOG6azk0sXPl/G7kXUULG/MREbwB9yPGff+BFyt+gy6mxYYNGXJKWThQXwRbbCO
	eF87Dlk25/raZEkGajDVjHo6JUGENPOftK8Pghpai1r9U3gGstfjf/EDY9QwufcB
	+xiCBh7gBmVdJV2B1EekVjjy6/+dAScDAkjlO9Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:SFgrTTamEPZ0p2CvCfODcdvYVbvW4BtHMaYnYMYHTsM=:M9bto0wLPt+fX+mXgcArojxCV+Q4T6/2quAX02l+T9Y=;
X-ME-Sender: <xms:abwia6L3viUbEceaNGqhwVExZQEisBwQUUWT6RCnBCD6m7IABTV2Mw>
    <xme:abwia-1HzXeXd5rNQMZEqq7UpiSKd_kPq1tWKgmc03XopVRCGRNINDwOdnj9Wi5PH
    MHcHwFTmosWYKJVbd-bEqFHnLAgcDvHRLZ4nGUDlqrLYZIq-3V8rqs>
X-ME-Received: <xmr:abwia-lwcL-W8Vfy3nCmPaaqeTUXgsk3ZWnXedPt28qUqUwkbqFn1yhGYppPvw>
X-ME-Proxy-Cause: dmFkZTGb7l/2HpSKClfPR3UMFvQR/jEQi2ZIZiaLenTT6aEGl+PVH34sMWSBiWVelfMtaN
    oE0m3WsFwEBSwOCCMmQ0+Dc69I0L/ngW3HUthbhRXXTYZO5rjQBMaPGwcJigYR+ijFRmsL
    ylplO/PaqjELN61TSs+XKVaRZ8D471vQtvYNijuEnfUP6Bpk9u4UGsMlxZ5RPCHNZlKebC
    +y5WvtomuYC/UuUPAHTBGXzJ84LaDtoRnlPXA5YsPQk6BxuzZDpyzNBQFDyvHIdFVWd1UT
    eNp3WEKcwlQN/jTwHaLCp00t6nRCrHxbIAE+2e+zgp152bIP6Cs3BI6DlQ8QpQndkXdCO7
    dtiQRWShD9HtTJc1m/1ncMcGkEvhCJIneJMjb3MB3hPajtdrp9oLeVlWt9AufwrsFwa7sv
    THC1GNGWEQHcxoBUhVpMb9qKsWuYTHvayFaY/Ipyt6zxSm3uBzUDEmmnAmrZHRhx+D5hiY
    epPnLk+awAjm0lHTngkOOOCwBt50s9v2rqljeaEFFodHK6A4psPvDvzKIXigpYhl2McqHx
    Z6Hmn3oUk9lIXx7CtlZ2uZih2H6WueFNniDtTtGvPfNwN3kTeEeCQ1YjV0FgG/fb2Dko1r
    A1ccWnpvVRWOoPxjTrBLH3b+/P3mvtkZvN8l5mFuI8KG7FBhUUjQb1YaGxqg
X-ME-Proxy: <xmx:abwia5hc40ruBFOm_cDPqEM4KBnzsKuptKqwG7omJ5m-vibAPzf4Lw>
    <xmx:abwia1RKlhtvbbQFfOd0-4D1Rwi39d3MVJVTxm50953TvuugBBzgNg>
    <xmx:abwiaz9ltVOEMl6vz27Otbirlx2-ApvfqH-L7KNo8Gg7UyIZfyCtBg>
    <xmx:abwia-M9sbSQuU_pwdDpWx79WyTGwDnrOsXMhXQWFbjykI8VKtX5yw>
    <xmx:abwia8C2md0gxvmMltUsFbBsjsy5yhLNG7AEbWQZc2WCrtDTEaATSgft>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 11:29:28 -0500 (EST)
Date: Wed, 16 Dec 2026 09:29:26 -0700
From: Alex Williamson <alex@shazbot.org>
To: Piotr =?UTF-8?B?UGnDs3Jrb3dza2k=?= <piotr.piorkowski@intel.com>
Cc: <mhonap@nvidia.com>, <jgg@ziepe.ca>, <yishaih@nvidia.com>,
 <sumit.semwal@linaro.org>, <kvm@vger.kernel.org>,
 <virtualization@lists.linux.dev>, <linux-media@vger.kernel.org>,
 <dri-devel@lists.freedesktop.org>, <linaro-mm-sig@lists.linaro.org>,
 <linux-cxl@vger.kernel.org>, alex@shazbot.org
Subject: Re: [PATCH v3 0/9] vfio/pci: Per-BAR excluded ranges
Message-ID: <20261216092926.2080a41c@shazbot.org>
In-Reply-To: <20261216125123.zavmympscvn6slm6@intel.com>
References: <20261213185557.4160807-1-mhonap@nvidia.com>
	<20261216125123.zavmympscvn6slm6@intel.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Wed, 16 Dec 2026 13:51:23 +0100
Piotr Pi=C3=B3rkowski <piotr.piorkowski@intel.com> wrote:

> mhonap@nvidia.com <mhonap@nvidia.com> wrote on pon [2026-gru-14 00:25:48 =
+0530]:
> > From: Manish Honap <mhonap@nvidia.com>
> >=20
> > vfio-pci does not let the user access one range of a BAR, the MSI-X
> > table. vfio-cxl needs the same for the HDM decoder registers of a CXL
> > device, and Piotr's xe RFC [1] for ranges of an xe BAR. Alex asked for
> > one generic interface [2]. This series adds it, with the MSI-X table as
> > its first user. =20
>=20
> Thanks for splitting this out. It works as a base for xe, and I'm
> moving my xe changes on top of it.
>=20
> >=20
> > Patches 1 and 2 release what vfio_pci_core_init_dev() set up on two
> > error paths, which patch 8 needs. Patches 3 and 4 fix the two bugs
> > Sashiko found in v1.
> >=20
> > Patches 5 to 7 turn the excluded window of vfio_pci_core_do_io_rw()
> > into a sorted list of ranges, each excluded from read, write or both.
> > No functional change.
> >=20
> > Patch 8 adds a list for each standard BAR, fixed while the device is
> > registered, and puts the MSI-X table on it. The table location is read
> > once, at init, instead of at each open.
> >=20
> > Patch 9 refuses ioeventfds over write-excluded ranges, in place of the
> > MSI-X test.
> >=20
> > The vfio-cxl series adds the HDM decoder registers, and the mmap and
> > dma-buf exclusion with them.
> >  =20
>=20
> For xe, the read/write trap alone isn't enough, since QEMU mmaps the
> BAR and the guest then never goes through vfio_pci_bar_rw().
>=20
> I have patches on top of this series that:
>  - add a VFIO_PCI_EXCLUDE_MMAP flag: the pages holding such a range are
>    left out of the sparse mmap capability, and an mmap or dma-buf
>    covering them is refused,
>  - export vfio_pci_core_add_excluded_range(),
>  - use it in xe-vfio-pci.
>=20
> A separate flag keeps the MSI-X table mmappable as it is today, while
> xe can use READ | WRITE | MMAP, and vfio-cxl e.g. WRITE | MMAP.
>=20
> I'll post them once this series is in, unless you'd rather carry the
> mmap/dma-buf part in vfio-cxl. In that case, let's agree on the flag,
> so both users can share it.

An mmap exclusion was always in-plan for the CXL HDM decoder range as
well, there simply wasn't an in-kernel use case to preemptively include
it in this series.  Agree on the naming and future export.  Thanks,

Alex
