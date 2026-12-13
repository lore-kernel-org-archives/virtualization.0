Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193043;
	b=kHIK/CfEMt3GgdPnZWX6BcyqNKg7y/pQRxuPwHzoQlA0CzxBkmnsAaxMnhWLRY0+QBu3
	 yUtztiy+1XwMIzAwoOy9jVRBVuMGnutLhWc3SEcOxp7lo/GdWFVD2huZG+1M+JNHm23mt
	 h/Q8zVAH7fSwbgnb6yGzuAudMh3gRpStBBYn4g+5gC84EvF2m9MppfKrkFlR0FBhHMnX6
	 NWP2WimGyCAhLYiMG3URz95Q+45t8L1Nnxlb7at2+ICE+/SbVvTZ081zGtTf0s8PB/DJ1
	 ksLJZvLNXf1CUHuABQRaNeJcUHqWcgQsQcHgek0S50JNL0H4/D6TZLxiOE8ryzBPSaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193043;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=oYHLewbXuVnxnmixhYfkzyB18oKFUbGS8D6s8m89ZSA=;
	b=SlQhCIqePX2psMamI8LOMTe8dZYCM2JlgHZCr6xEQXHLhftTP7Fciti4YlesjfVRMz5/
	 wDug5Z5somoFTCZ+oCEkliR+Ho3vR3ubljY6zUbTonX7ItQ9W09YEVq3HJEiuex52wAdY
	 rHu2BPKPR663nW79Zei47GXEaDC5IzNGsz49DY715xWjTrob74mRYPmtO/5Ep5MuHEZ31
	 Mn/tuK7Xk2qGlJEepy+ZkJonJ9SFeDa0HK7avr+xaCCQVhLYZ96+gDFPJVrPBwvwzc+QV
	 yS5zdsdpaadWyH6xvtN3bwXfBA2KTkidEZoPgbywvS15rFeJELgb4WvCrpxXHlvZzSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GeCM9u3L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19FDB606A32C;
	Sun, 13 Dec 2026 20:17:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GeCM9u3L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CCFA1F0157C;
	Sun, 13 Dec 2026 20:17:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193042;
	bh=oYHLewbXuVnxnmixhYfkzyB18oKFUbGS8D6s8m89ZSA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GeCM9u3Leg66V3PKGLscdNpR1iiUWg8BdHEDbR1mocWBV3SbmSTbOUI1MqexBanCQ
	 kwNwJ4onZytbfot7gjz7A+yOIm2Of75f0+u/fcsDxmxID4RHPLmbz6Oej86zuFqTx1
	 Y7OopW0qaJG+ZN8bDCmezgL84a+q2FnQZrP70B3YATd/5xIe73D58+XdRez118WWHI
	 Ml9+y3LSJsvrgNZQ1XOs8uUJIsDOCI5SVO70HhBt7Pu6/caOH9Uj54rWgptx3S7Cun
	 I3vSDmqZxCoGqd9CkY65qKv9OwCnpVVFe2K6+1Q0JL/0vKOhA0n586Vc5unYgkWcLM
	 vKGs90GgdnkDg==
Date: Sun, 13 Dec 2026 20:17:16 +0000
From: Will Deacon <will@kernel.org>
To: Arnd Bergmann <arnd@arndb.de>
Cc: Jerrin Shaji George <jerrin.shaji-george@broadcom.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Cyprien Laplace <cyprien.laplace@broadcom.com>,
	Keerthana K <keerthana.kalyanasundaram@broadcom.com>,
	Ajay Kaher <ajay.kaher@broadcom.com>,
	Alexey Makhalov <alexey.makhalov@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Mark Rutland <mark.rutland@arm.com>, linux-kernel@vger.kernel.org,
	virtualization@lists.linux.dev, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 0/2] vmw_balloon: Add arm64 support
Message-ID: <ax79TPglCJCb-l2_@willie-the-truck>
References: <20261208070013.24933-1-jerrin.shaji-george@broadcom.com>
 <43522704-a79e-42f4-a77f-f018bdbd8152@app.fastmail.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <43522704-a79e-42f4-a77f-f018bdbd8152@app.fastmail.com>

On Tue, Dec 08, 2026 at 09:08:35AM +0100, Arnd Bergmann wrote:
> On Tue, Dec 8, 2026, at 08:00, Jerrin Shaji George wrote:
> > Notes on the design:
> >
> >  - Detection: VMware's arm64 firmware does not describe a balloon
> >    device in ACPI, but it identifies the hypervisor in the ACPI 6.0
> >    FADT Hypervisor Vendor Identity field as "VMware", the same way
> >    arm64 Hyper-V does. vmware_hypervisor_detected() checks that field,
> >    and the driver returns -ENODEV unless it reports a VMware guest.
> >    The hypervisor does not implement the SMCCC vendor hypervisor UID
> >    call, so arm_smccc_hypervisor_has_uuid() cannot be used. If a future
> >    version adds it, vmware_hypervisor_detected() can check it as well,
> >    as Hyper-V does.
> 
> I think this is currently a show-stopper. As far as I can tell,
> the vmware on arm64 is only a technology preview, so I would hope
> that they eventually come up with a proper interface for this.

Completely agreed. There's no need for us to bend over to a broken
interface for new functionality, so please fix your hypervisor if you
want this to work.

Will
