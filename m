Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131350;
	b=Z+oM2TRafR9l6KRQCyJUKegee55/kJRsXajQ3A5MEvmR3vq4eZDRQ8DBFXGS7G2Cw6W3
	 uVdCsNnuk8LqBefLhPIR7XYXMc9rOaNP6aI+W1JWGLeVU3Btm7mrh4S0gV0tmxSUY6zeQ
	 dfIahXKPrIRiE6BKGDAN0O9aS77u433kBST/KRcnOvH1vBQ7AiXUrIqjxMSF00T30Zkq2
	 AYx4YrCGAIJuIMG5kbBKWKNIGKNSFSNGqsHRNVO/V/C79pTwT41fz/TBg6CQeu6qXNZwb
	 8tuxRoMSZcqktEJK5FXu1QIfkTB+LAJnfoEj3HcWSOWWAgqM6IyQ3EDInaEMpJgy5nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131350;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=pqwR7i9Yfyv1WRzlhqdyg+X4QYyY4NZxWVWndH/OYxU=;
	b=XhuMzWu/NW58R1xxHExHdWprIZKYCGBteycQ4lNHjJE+124NB1bz9n6QFj2ZF8ZsUIo6
	 ISvlNctnjNOUGx9F5yQjGrne5+JzN7u1EsgDQeB54wQE1UYIZuigt1mkhYH5oefAoPKsH
	 vxrjo0OM4R+qLJWV9v1QIhOpO9u/yHTKYOAFQDGYJXXqzXpfyzWSysqFG2UVP5G/YcVqE
	 2A3uNuETMUwNZv2kKVrmSfqcyXcuLGqSNOsbFXfTPFfuRimkMIpRqN8Hak8Pjs+q4ALBy
	 lNy/GfWh/qkdsvcPbWhxd3SFW/iD/IC1pBfDVzb4twAX3uacQXIT0yZtAB13RpYkVTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V3GTuqHh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 40CAF606A31A;
	Tue,  1 Dec 2026 13:22:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V3GTuqHh
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 3F6241F00898;
	Tue,  1 Dec 2026 13:22:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796131349;
	bh=pqwR7i9Yfyv1WRzlhqdyg+X4QYyY4NZxWVWndH/OYxU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=V3GTuqHh0QjtrXeGIK7oKkJU12DVa9TxzTHcLoj7EyKYBAXPpMhXjf1dpwZyqefnO
	 aSInG5prWxn8Qp3oeoUk1jgHSPOFdCRz3LYFQCf4LWfl33QKHuBpYSZuzRK4kt3h8C
	 fkfjx4+yJ4nvWuRQFoGmHf154vzqbZf4co4m8R93gttuFLKSuIsdVBwPERbuUV240o
	 41gADrQRQWAbeQXVMcwodU3cTkaabw6SA3AKTGb8D1968gsx/Mp9ONReWSKsG8pwbY
	 czPbe2QReO99g0jDg+IirHMUvcIXFoUG+3E9oZYV6MZf+mJq54aYSX6LGi4ySb7uHH
	 SPOqtIvAOlRjg==
Date: Tue, 1 Dec 2026 14:22:27 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Peng Fan <peng.fan@oss.nxp.com>
Cc: Peng Fan <peng.fan@linux.dev>, Viresh Kumar <vireshk@kernel.org>, 
	Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org, virtualization@lists.linux.dev, 
	Peng Fan <peng.fan@nxp.com>
Subject: Re: [PATCH] gpio: virtio: simplify with cleanup API
Message-ID: <abc7fzi2auz3sa6axxzicbwfg2bozv6gthrcide5q2uyksgsko@dlato3bnbcer>
References: <20261201-gpio-virtio-v1-1-3038754e9b26@nxp.com>
 <2u5zrmjkks3dgwwlz5vxmxbetaxkansyeczmlouzlbt7uz7yi4@dcixhowciea6>
 <aw6snPBIHXC-wmGU@nxa18884-linux-1.ap.freescale.net>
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
In-Reply-To: <aw6snPBIHXC-wmGU@nxa18884-linux-1.ap.freescale.net>

On Tue, Dec 01, 2026 at 07:16:44PM +0800, Peng Fan wrote:
> Hi Bartosz,
> On Tue, Dec 01, 2026 at 10:52:35AM +0100, Bartosz Golaszewski wrote:
> >On Tue, Dec 01, 2026 at 01:21:46PM +0800, Peng Fan wrote:
> >> From: Peng Fan <peng.fan@nxp.com>
> >> 
> >> Use the scope-based cleanup API to replace the manual lock/unlock pairs
> >> and the goto-based error paths:
> >> 
> >Hi!
> >
> >Doesn't apply on top of my gpio/for-current branch.
> 
> This patch is based on linux-next/master, seems some patches
> are in linux-next/master, but not in your for-current branch:
> 
> 0fa38ba784896f2fc gpio: Unify style of various *_device_id arrays
> 7c01eb6861833cfb9 gpio: virtio: Use a named initializer for virtio_device_id array
> d5d4132419a41d711 gpio: virtio: convert to immutable irq_chip
> 
> This patch is not bug fix. I see your gpio/for-current branch only
> has bug fixes, or I may miss-understand.
> 
> Should I repost this patch based on gpio/for-current branch?
>

Ah, no sorry, I don't know why I though this was a bug-fix.

Nevermind my comment.

Bart
