Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797029161;
	b=mOI2rcFyjsg+ck7QcO6rS1IgVDr/vWTZ6uL8h5HSNDtBuLHgtpeydD6B5LUOhQh5QQ7x
	 yliI+CGrgq2dzyaD2xdbnmNqfkpWkB26//7Rczxv7N5f6rE2B8SmHCPXhu4mtUQeqYSJ2
	 K3mOjI86GL7f5vPM4k6fAhW2YY7zinM+93/6yVRv9nE2O1+MWLday7x6o27dKScycTSu6
	 aDwIZErstRR7kF3+jw8p5I3+Hwdv4xMFRE+66SlpkHGmw9rRZtPqOE0coyXbZbA4YkOHS
	 jiF3QzZxNQ3b0nv01ezQmzqpHYpHdA92VOTAUGQWw4fInTE0AIGsyg0/4mwMedXG5qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029161;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8w0ItNCut+EeJeKTjXCYnRKLfBI5oeaSHlmYg2o7q+s=;
	b=JO1WXvsp35Vams36BmdkW4hqTlYPr4aGwiOVjIATHeYt6dW6IrkaD/YtzNr+7cer5GFH
	 Q3CtkBbsdI2TIT00YznQ9oazViY3U4ouazPoQF1O16goBEIO01RRmT1sUiuuxm3iHkSo7
	 EMNGuvJb0GzW62C0Zh0hmuV97wsS7DRdUmyFXf8qY8HtlfkpduxAGTskfHUAyd4yCi5la
	 6YHx1Q1iBJS8eYunaaUfw5n6SAVWQAgRu3qOudd4Spldjdh7bzz5kUbeMxumimHRt5l8c
	 wr9T9kHjYXTVLwzle+wHRTFpDp6IHOzc+/61MUUw4F5gU+TY8IZw2NzmGlOGZhe83iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UyU4cQ0T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EA20606A31A;
	Fri, 11 Dec 2026 22:46:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UyU4cQ0T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40EE51F01563;
	Fri, 11 Dec 2026 22:45:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797029160;
	bh=8w0ItNCut+EeJeKTjXCYnRKLfBI5oeaSHlmYg2o7q+s=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=UyU4cQ0T1po6PMp+IA6XVfFDM5HgXBVvdt0svdW46daXFBUU03pOwQumJz1/QEXna
	 dAsnhwXlWjL2fDyiFhFvAjWpsy3y/M2SoxH48yZdJq3lCsV8ofta2oNtpY9oa+0lr1
	 F/ku+SugfHhOdWf1ft4ygC2uTC9p9CJEigWH0aTlik7KDUC1rPLoyOK/93UUEo5xJI
	 O/307WmEYLPRmW4qnnEbWOZHavUgc9r2sCPy42bwTSP3YQ2JhO8hTAsFfxAKQX1az6
	 bQmNzw3K9CHS7xEOlVDa3qVhVwe/lBooCPXemwd50a1MSg2cr0CoG1QG4Rv4Xp0CRV
	 YDqTK+rLaqusg==
Date: Fri, 11 Dec 2026 22:45:54 +0000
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
Message-ID: <20261211224554.6819bee6@jic23-hlaptop>
In-Reply-To: <20261211215921.6187b0d6@jic23-hlaptop>
References: <20261206123843.1727988-1-mhonap@nvidia.com>
	<20261206123843.1727988-3-mhonap@nvidia.com>
	<20261208192825.443ecdb4@jic23-hlaptop>
	<IA1PR12MB90307B8187FF0C9372400F9ABD532@IA1PR12MB9030.namprd12.prod.outlook.com>
	<20261211215921.6187b0d6@jic23-hlaptop>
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

On Fri, 11 Dec 2026 21:59:21 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

> On Fri, 11 Dec 2026 09:30:34 +0000
> Manish Honap <mhonap@nvidia.com> wrote:
> 
> > > -----Original Message-----
> > > From: Jonathan Cameron <jic23@kernel.org>
> > > Sent: Wednesday, December 9, 2026 12:58 AM
> > > To: Manish Honap <mhonap@nvidia.com>
> > > Cc: jgg@ziepe.ca; Yishai Hadas <yishaih@nvidia.com>;
> > > sumit.semwal@linaro.org; kvm@vger.kernel.org; virtualization@lists.linux.dev;
> > > linux-media@vger.kernel.org; dri-devel@lists.freedesktop.org; linaro-mm-
> > > sig@lists.linaro.org; linux-cxl@vger.kernel.org
> > > Subject: Re: [PATCH v2 2/9] vfio/pci: Destroy the mutexes when
> > > vfio_pci_core_init_dev() fails
> > > 
> > > External email: Use caution opening links or attachments
> > > 
> > > 
> > > On Sun, 6 Dec 2026 18:08:36 +0530
> > > <mhonap@nvidia.com> wrote:
> > >     
> > > > From: Manish Honap <mhonap@nvidia.com>
> > > >
> > > > vfio_pci_core_init_dev() returns the error of pcim_p2pdma_init() after
> > > > it has initialized igate and ioeventfds_lock. vfio_init_device() does
> > > > not call .release when .init fails, so the two mutexes are never
> > > > destroyed.
> > > >
> > > > Destroy them before returning the error.
> > > >
> > > > Fixes: 35c3503908d3 ("vfio/pci: Enable peer-to-peer DMA transactions
> > > > by default")    
> > > 
> > > As with previous, to me not a fix given only helps with very specific type of
> > > debugging.
> > > 
> > > With the tag dropped,
> > > 
> > > Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>    
> > 
> > Thanks,
> > I will drop the tag in v3.
> >   
> Hi Manish, small process thing.
> 
> Generally don't reply to say you'll adopt a suggested change.
> It's nice and polite, but it adds noise to already busy inboxes.
> Keep that info for the change log of v3.
> 
> (I send this message about once a week on average!)
> 
Ah. From another thread where Alison specifically asked the
opposite, seems we have differing views on linux-cxl at least.
So feel free to go on replying.

I'll just scroll through a few more emails.  At least this list
isn't particularly high volume!

> Jonathan
> 

