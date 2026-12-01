Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118759;
	b=jH9N3xeGTChBgbYzN7Yb8M9oP/EJhuoNTCjf3+KmVA8DoYksET4zecDNRaCle+CwcHuA
	 WZK7wfxn2bL3Nm27yWD2okEX/fvEBnSuipqGoRFX+wB1zQiNxZZgt+FXHei029Y1iRIkp
	 OeS7mLAfMBM8E8qNuNgUz49+flqxb3lAi348uSPL4O9/VJwaPV5ZOL/8gbLpiedKoHUvH
	 gR/bT6pxfGLk2bnFFerRANI1HaZ7GB8NgvbP6/T+7QJE9gJPJF5ogknxicYVH7tlfbEpC
	 1rn9mI/Cpd2t66UoQ6CpxfysEM2eWFuS98YzCPW+vNfoG24ixX2ZuQooHKuH7gFUSBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118759;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WdhU5C7+CY9Hq6CzdEhFKGKzeRpL/apGRd13uKaG2pE=;
	b=kwX8+ne+KdOUNGQ/cntRSs8I1hWb13fm9ZE7B7xb2cnJGK0ZKsGdau3PfpkcMm3gUS5n
	 b2ov87x7NiX5N8xVX5FPf1rS/WUuouEZrYprfDuKlMRw9iM99qmVpDSak9XpR/kENn7rj
	 fP8AsODv6tN6QUy/GlUj+0XzAVNGAv987wOZo0HbAmY8wtYV639VYT+bEvRE9TZ8lTctX
	 EJZZoH54ZMkzpi8URaD1kV08ffRRs93wE64Yq0wiD8f0vQkvJkG2d1MMScwx7IrHSZ+HD
	 tD/iUat9evbQh3UNmNcuBCoqeKwykwptARlsXe/qYFYZiB3NZnB56ArDovzsqBwAQlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=obRfxl0O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 92E38606A329;
	Tue,  1 Dec 2026 09:52:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=obRfxl0O
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 761FD1F00897;
	Tue,  1 Dec 2026 09:52:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796118759;
	bh=WdhU5C7+CY9Hq6CzdEhFKGKzeRpL/apGRd13uKaG2pE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=obRfxl0OX2d0bQPupSKuN9ylmGa9G9s7jbiWJ4DWg7JwGYliD36ec6EhQQDO7NA9c
	 Wvx5zSmgrsI6DfzCy+iM4VFn7V5GC5/I1A6xgHKIk8bmjg/PWVLihgteszbxa4dZxM
	 L6jDey+drWuv/uwXiAlpB7i4WMVKDCyYemK6FAqBKp9Iy8cK5P8P0JFDLfJ0VkxCp5
	 qlZGbIIjeB7DEUBiy+eeyKC8vecyo1fHLDSI/7VFtOiB5xsykw4bfRMKaBQdMKdo1U
	 U+7akcKdTiKwmzy46OX6o9gHBD4p2H8om4zZcIs0J1TAYqt63bbrypYialBu21PD5s
	 bosBFXuymop6g==
Date: Tue, 1 Dec 2026 10:52:35 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Peng Fan <peng.fan@linux.dev>
Cc: Viresh Kumar <vireshk@kernel.org>, Linus Walleij <linusw@kernel.org>, 
	linux-gpio@vger.kernel.org, virtualization@lists.linux.dev, Peng Fan <peng.fan@nxp.com>
Subject: Re: [PATCH] gpio: virtio: simplify with cleanup API
Message-ID: <2u5zrmjkks3dgwwlz5vxmxbetaxkansyeczmlouzlbt7uz7yi4@dcixhowciea6>
References: <20261201-gpio-virtio-v1-1-3038754e9b26@nxp.com>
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
In-Reply-To: <20261201-gpio-virtio-v1-1-3038754e9b26@nxp.com>

On Tue, Dec 01, 2026 at 01:21:46PM +0800, Peng Fan wrote:
> From: Peng Fan <peng.fan@nxp.com>
> 
> Use the scope-based cleanup API to replace the manual lock/unlock pairs
> and the goto-based error paths:
> 
>  - _virtio_gpio_req(): guard(mutex) holds the per-line lock over the
>    whole function and scoped_guard(mutex) covers the virtqueue add/kick
>    section, so the error paths can return directly instead of jumping
>    to an unlock label.
>  - virtio_gpio_irq_enable()/virtio_gpio_irq_disable(): scoped_guard()
>    around the disabled/masked/queue_pending updates.
>  - virtio_gpio_irq_mask()/virtio_gpio_irq_unmask() and ignore_irq():
>    guard(raw_spinlock) with direct returns, dropping the 'ignore'
>    variable and the unlock label.
>  - virtio_gpio_irq_bus_sync_unlock(): scoped_guard() with the
>    raw_spinlock_irqsave class.
> 
> No functional changes.
> 
> Signed-off-by: Peng Fan <peng.fan@nxp.com>
> ---

Hi!

Doesn't apply on top of my gpio/for-current branch.

Thanks,
Bartosz
