Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264142;
	b=Nz540Tkb8GktNmh3Ef1y3C+13Xntzy/14deZPJ+Z2/2LAFLKxvFODCIkSOQudzuMw/5c
	 RrftHuokSK4em7KTZfDb9fM+82YXG7Sgw+PQOtpoNP9ZIiOafMkuME21lrrMn9TRCHBbp
	 QW8TaeVRzv4NUv7ZLzrv/zUBSQiMmgnRFwyVmhwxhvhwuST/zqowNz2XbVusEhkKOqVEg
	 lNRma1joeavIR/vkfQdTKFUiWidgnwJ49SXF+AcOftN0c2hj0VUx86DZMF69EHrGOLN9D
	 BH+u9O2vGJj3YrJI8EOvLtzAm3qvvLt/BexZteGoDJM6c3drUKgzsVRu74UhjB10Jcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264142;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=AwewB8cIBeAi+UWhqq+VeVlgmPo9HjnphjBpziDXWzk=;
	b=Ral1isfqj7yBg2Is79ypEVR1oDvwcepBmzoxc98ETR7cSajNzsAAMF3MrWATCUbhU+2E
	 FN7RlFd5K7sFO1b/tv8v+3Q8nbP47Ylmdp7tnBs52/8OzQLaRfpeVoPh1gIKtEOFCM1YC
	 qIWaq4ZMoGxEd9pUlZiCiavAf2JSRWlJYBWQneOd9/Kz1FPtGEb9qL5ER9Vh4wn9RPv9r
	 z60Pg7usVCKOIkhheq+pa2wyrb3mDcw8lqPJ9EQEUnH6QeRpH7LhC50lBhiR8K8eepakv
	 wehizfeqGPuovO+dOcCkfTp/zbxBAlXevekVhwsRhc5pPvzV07YDC4cTUZ3ZofkVyJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="aHjVnZ/o";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 37F85606A31D;
	Mon, 14 Dec 2026 16:02:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aHjVnZ/o
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 30AAD1F00936;
	Mon, 14 Dec 2026 16:02:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797264141;
	bh=AwewB8cIBeAi+UWhqq+VeVlgmPo9HjnphjBpziDXWzk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aHjVnZ/oxLDnlvtE8IYjRk2cX7iTojUYRBL9BWNQEN4sxTG4MsWtnXIyhf+x6oXFE
	 /axbpZoQf80oIbwp/2a3NHYsd5Ltyfp0KXNlF2fUQyyAqw1pu58OdE8Zsmxkzd9H7B
	 Koe2Izk/Wjy095iLsrTIcy9U3F7e9s5CT8cqgeEvB9GFk40BzNprBjYJ2tZpHyqWYG
	 4l9RHG7ILpD5K82vXyyT/HdrJmBm/JWlZUbTxlqBV3JZGs+HthSgeahAn0FuTALjEX
	 bXBreh1+3ssIU1D+zMRL9qJ1fY7/XHkHr4JfWzAv7M9RAt3irBStusGafg/P/ApurL
	 ygLo3BYP6cDHA==
Date: Mon, 14 Dec 2026 17:02:18 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Yuho Choi <oss.patchbox@gmail.com>
Cc: "Enrico Weigelt, metux IT consult" <info@metux.net>, 
	Viresh Kumar <vireshk@kernel.org>, Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] gpio: virtio: use the virtqueue passed to the event
 callback
Message-ID: <lnou2ich6fr5lko7i4kd66mk4njcthq3rshhu3m5tg5rzan2gj@thc74b3jglco>
References: <20261213063656.1523948-2-oss.patchbox@gmail.com>
 <h3bb5squuu3r5ohcxuphyngzw2mh3e3c6xogs4msjacibilrrp@qqfjef4qceer>
 <CAGG=RgAF0Fhwf=7383fO7YUSmAKHuBcax8r5Ju8nUAVjTyg2xA@mail.gmail.com>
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
In-Reply-To: <CAGG=RgAF0Fhwf=7383fO7YUSmAKHuBcax8r5Ju8nUAVjTyg2xA@mail.gmail.com>

On Mon, Dec 14, 2026 at 10:46:08AM -0500, Yuho Choi wrote:
> On Mon, 14 Dec 2026 at 04:21, Bartosz Golaszewski <brgl@kernel.org> wrote:
> > What are these dependencies? You don't mention them at all in this
> > email. They are in other subsystems. You need to make sure there's
> > an immutable branch containing them I can pull or resend your patch once
> > they're upstream.
> >
> > In general: please always describe dependencies of your patches.
> 
> Sorry, that was my bad. There are no dependencies. I made the patch
> from a local branch that had unrelated fixes and git format-patch --base
> listed them. This patch does not need any of them.

b4 still thinks it does so you need to resend it.

Bart
