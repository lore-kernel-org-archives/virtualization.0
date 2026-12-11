Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797026369;
	b=EL+CRbmopEvCv0P1GIabSmhB7eHQKY5i3Dq7GiHuJiTLT7pH9dI7Rh+LrC3hUXRS7IG+
	 T+jRQQmVqtvIL8Z9EGtFZMDG3MubJrCmsgo/Pv2G/PzMWTMiXojwh9mJ7VoKEc8/Jydex
	 +KGqaaBu8z6IRltzCU2hKrTU41Jk+TJuuoe7GPIw5G4K5btyuWBaulPxoiXM/zibxrI/f
	 gsqi79VmTDXO3/0Qxyc1pk6BlU4KS0THiVzyB6bu6x6InOCW8Ila7HfTSbeidQTj4oM6Z
	 h+4uNPvDEoQ03U6ER2DVpxgwFt2P4aFb5wPF1OGKJN4YKHrk8w92hC4rpHM10tBPdqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026369;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ux+B6u/J/RWKFZN1/UcFmO1b4U9z6yA7gn6ekf7vptQ=;
	b=PnZjmLfX5evEfM2UMdCoU8L2pydRK2+B820YELI1PxFMeAPsJuneDc/z0HLjk6OHOnjU
	 MgbXb+rJ4hczqk1LKkBal0Fz7ukYWi9CicDvs3FE+4aNGMx0gL7FQgdm6wi/pUll5b/o9
	 ae7NlX8bt6vTxx747Znq7C/0QtDXXzB3fPbJG7l9G8+M2Qr46hfuZ3zcnXG/0X13dmcbt
	 uP39q2H4gq+17LmC1HXJXM+4KnFB5ZiTlqn4hdFOHkqRLASCJtR444OKktWJfXvTz+l6U
	 Rz5pxcNYFkOfNdSO4Xswfcw4A2W1Raqsf/LvzuWBX+Z9rs/b/YMuxWyRGDa5YWByqZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nyprLuym;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0BD8606A31A;
	Fri, 11 Dec 2026 21:59:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nyprLuym
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FE7C1F01562;
	Fri, 11 Dec 2026 21:59:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797026369;
	bh=Ux+B6u/J/RWKFZN1/UcFmO1b4U9z6yA7gn6ekf7vptQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=nyprLuymJG5ETwbjABkkaC6AJ7gvIDh0ezOLcMnaNQ/JcopVwhRPy0j6Rx9HYBdF2
	 +t2blWq95x1vMfHK0GaEUNyxoEFEZ4+HiMHI9y0uvffMKjqI6Y9QsHgCwezP4ITeuV
	 HZ8oB7NA1t4CLTf0RZB8SEI9VpMr9KAM6mvHkIgjpSHjgnIKn9fZ3pV+kWbwsS4Cbs
	 6UgX5/ohKRXMx94b/XkdXj2cQPvP5dB7BpkwYcWOscbmAi0ay57yHUJKMly8ASjr0Z
	 OCtuP+Uv6jhhrTEfOAK9/yUhKTvduu5s0F3Q8IF4nzs2sHCZAPx7tG6JHFeQcF+xFo
	 747NDQM77CMVw==
Date: Fri, 11 Dec 2026 21:59:21 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Manish Honap <mhonap@nvidia.com>
Cc: "jgg@ziepe.ca" <jgg@ziepe.ca>, Yishai Hadas <yishaih@nvidia.com>,
 "sumit.semwal@linaro.org" <sumit.semwal@linaro.org>, "kvm@vger.kernel.org"
 <kvm@vger.kernel.org>, "virtualization@lists.linux.dev"
 <virtualization@lists.linux.dev>, "linux-media@vger.kernel.org"
 <linux-media@vger.kernel.org>, "dri-devel@lists.freedesktop.org"
 <dri-devel@lists.freedesktop.org>, "linaro-mm-sig@lists.linaro.org"
 <linaro-mm-sig@lists.linaro.org>, "linux-cxl@vger.kernel.org"
 <linux-cxl@vger.kernel.org>
Subject: Re: [PATCH v2 2/9] vfio/pci: Destroy the mutexes when
 vfio_pci_core_init_dev() fails
Message-ID: <20261211215921.6187b0d6@jic23-hlaptop>
In-Reply-To: <IA1PR12MB90307B8187FF0C9372400F9ABD532@IA1PR12MB9030.namprd12.prod.outlook.com>
References: <20261206123843.1727988-1-mhonap@nvidia.com>
	<20261206123843.1727988-3-mhonap@nvidia.com>
	<20261208192825.443ecdb4@jic23-hlaptop>
	<IA1PR12MB90307B8187FF0C9372400F9ABD532@IA1PR12MB9030.namprd12.prod.outlook.com>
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

On Fri, 11 Dec 2026 09:30:34 +0000
Manish Honap <mhonap@nvidia.com> wrote:

> > -----Original Message-----
> > From: Jonathan Cameron <jic23@kernel.org>
> > Sent: Wednesday, December 9, 2026 12:58 AM
> > To: Manish Honap <mhonap@nvidia.com>
> > Cc: jgg@ziepe.ca; Yishai Hadas <yishaih@nvidia.com>;
> > sumit.semwal@linaro.org; kvm@vger.kernel.org; virtualization@lists.linux.dev;
> > linux-media@vger.kernel.org; dri-devel@lists.freedesktop.org; linaro-mm-
> > sig@lists.linaro.org; linux-cxl@vger.kernel.org
> > Subject: Re: [PATCH v2 2/9] vfio/pci: Destroy the mutexes when
> > vfio_pci_core_init_dev() fails
> > 
> > External email: Use caution opening links or attachments
> > 
> > 
> > On Sun, 6 Dec 2026 18:08:36 +0530
> > <mhonap@nvidia.com> wrote:
> >   
> > > From: Manish Honap <mhonap@nvidia.com>
> > >
> > > vfio_pci_core_init_dev() returns the error of pcim_p2pdma_init() after
> > > it has initialized igate and ioeventfds_lock. vfio_init_device() does
> > > not call .release when .init fails, so the two mutexes are never
> > > destroyed.
> > >
> > > Destroy them before returning the error.
> > >
> > > Fixes: 35c3503908d3 ("vfio/pci: Enable peer-to-peer DMA transactions
> > > by default")  
> > 
> > As with previous, to me not a fix given only helps with very specific type of
> > debugging.
> > 
> > With the tag dropped,
> > 
> > Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>  
> 
> Thanks,
> I will drop the tag in v3.
> 
Hi Manish, small process thing.

Generally don't reply to say you'll adopt a suggested change.
It's nice and polite, but it adds noise to already busy inboxes.
Keep that info for the change log of v3.

(I send this message about once a week on average!)

Jonathan
