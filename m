Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240101;
	b=5qfPHjbNEnnyzxsrf12TdOIFAW5D/518ysP0oj7Pw/E1gCDj+j84l2KNrGsW0QiXE8qx
	 33hjwHsDEEJutSp+8r9/mzvqDDVlM5e66ayJVh8j0rFS7KR6hochJrDmlEz/sEtFVktF9
	 VcfDyQy/96iJVvo7NzFqCzQHLTbf+TqTMgWQs06tzgC57D4x+mECuGcW1F5rMHVkkEK9o
	 BMMqSMWrEc7rdkmSbuW3gTkU5z1neaxRC9D/LC6ybfTnJi/abZTWvjMfLMoBRuC9s+NA6
	 KxDkmKdqX21Viw+WJcm6y7PDl/3GLAW/3sxdOy8oHJc6Xz3g8AiFRK8ILNM2/+Cz4cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240101;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Mx6JsfV7TbE70mDtSih5xH+LPwcMplPqmqpJdzWYeSw=;
	b=wCchydZ4hNXXhhY+CGbADET89IvDxyJV7J2+0TPAo/VEQSGdMsf9nex+NWzfNneb2uSP
	 cEKUTIqywf08YQa1WkxsGkrxpph3sSjirKboYzvAZKD868xcxxnl1OoUanFo/PkABR1jW
	 ukRD3XtLOebs1cPEFSy69OFDBpwl7yA4UbOJIAyGWAm/BArchawMasSF1JNCT5UYYNo2Z
	 iNG0hXXmhf8CJ6MAfiO8vl6KUlWOZBOwc3UsKoK0dDWKwEhfvMx6oGVSWN22nCwoz4soC
	 nabKYFGgiP8poK6EGBRcoW6vT/HfSaRkclVuLf5bQG2ZglBlryAtfRIfTjgeG79fgHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fwjq6BPv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id C8801606A31D;
	Mon, 14 Dec 2026 09:21:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fwjq6BPv
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 8AE611F00936;
	Mon, 14 Dec 2026 09:21:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797240101;
	bh=Mx6JsfV7TbE70mDtSih5xH+LPwcMplPqmqpJdzWYeSw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fwjq6BPv6jPKuu9ZqCgagyhcLwxkagTJ6dWaDvq2UoCKgba/xJO6rDhnp7DBFZhDP
	 EYbvUJ+O50cIVs/kqG7olJ8N/7tnFjXqbDFrk0nNviUdQ1yhkbwqhKM+/WptvDkCZI
	 hCvPeAlgUIxWAjUfdQtRFId5k5QMtPswIafooz+52s3b3Swg/epMbMlUrOxgFIXXG9
	 +3+7vUnezGZ/WdRyb64cw6a7rm/WyrYzB6flHRrF/1Qkd/jAPAPa+lQ8wN/sEtoGwl
	 wOd5FYrTopd9AvJ38/c0Y02RWb6mCF3GHinYaikeIt/5ezaKRfOheUB5GNrOzTE/rN
	 n0Vu6gyl7s/1w==
Date: Mon, 14 Dec 2026 10:21:37 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Yuho Choi <oss.patchbox@gmail.com>
Cc: "Enrico Weigelt, metux IT consult" <info@metux.net>, 
	Viresh Kumar <vireshk@kernel.org>, Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] gpio: virtio: use the virtqueue passed to the event
 callback
Message-ID: <h3bb5squuu3r5ohcxuphyngzw2mh3e3c6xogs4msjacibilrrp@qqfjef4qceer>
References: <20261213063656.1523948-2-oss.patchbox@gmail.com>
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
In-Reply-To: <20261213063656.1523948-2-oss.patchbox@gmail.com>

On Sun, Dec 13, 2026 at 06:36:56AM +0000, Yuho Choi wrote:
> virtio_gpio_event_vq() takes the virtqueue from vgpio->event_vq, which
> virtio_gpio_alloc_vqs() sets only after virtio_find_vqs() returns, while
> vdev->priv is already set.  A device that sends a used notification that
> early (the spec forbids it before DRIVER_OK) makes the callback pass NULL
> to virtqueue_get_buf() and crash the guest.
> 
> Use the virtqueue the callback is given, as virtio_gpio_request_vq() does.
> 
> Fixes: eff5cdd745a6 ("gpio: virtio: Add IRQ support")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
> ---
> An LLM helped me write and run this reproduction test.
> 
> Compile-tested only (W=1). QEMU has no virtio-gpio device of its own, and
> with vhost-user-gpio the backend gets the rings only at DRIVER_OK, after
> this window. The same problem in virtio-rng and 9p crashed the guest when
> a test-only QEMU change sent a used notification before DRIVER_OK.
> 
>  drivers/gpio/gpio-virtio.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/gpio/gpio-virtio.c b/drivers/gpio/gpio-virtio.c
> index 759d5cd0f62a..7a6b8f89d78f 100644
> --- a/drivers/gpio/gpio-virtio.c
> +++ b/drivers/gpio/gpio-virtio.c
> @@ -400,7 +400,7 @@ static void virtio_gpio_event_vq(struct virtqueue *vq)
>  	unsigned int len;
>  
>  	while (true) {
> -		irq_line = virtqueue_get_buf(vgpio->event_vq, &len);
> +		irq_line = virtqueue_get_buf(vq, &len);
>  		if (!irq_line)
>  			break;
>  
> 
> base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
> prerequisite-patch-id: 640a8ecb80e9f0b97e932e872245fe9c16bbfc40
> prerequisite-patch-id: 016f14204e4b6b3f4aaa0d3f4085e271ad7c133d
> prerequisite-patch-id: 139db41572727219f1a4125ee6e454da0865b04a

What are these dependencies? You don't mention them at all in this
email. They are in other subsystems. You need to make sure there's
an immutable branch containing them I can pull or resend your patch once
they're upstream.

In general: please always describe dependencies of your patches.

Bart
