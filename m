Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797225807;
	b=c0cfV7HvQnKZqCI6jlpcuzA7yElyGd5fCIGS3xR4CMDf8zKFCfTnulR+I6uRHwksGAjw
	 J2ID99sOD0XEUfIfBYhnKLKncBN+fWl0ffddW1dlghFOaQK+8viWZ/wRNGOMs9W1Jjeyf
	 9f9LnplxXBpXIn3gfb6ZEKZs/KjhSRzDypmvkSzFLrvkCvO83Cry9cLy3AOhMpBC4qDIt
	 551VEcE44Ar+ZtXJewWR76tqQ/t+9qubix/Mfgnb9ynbtRnDqMWu4QfOfdRZ0ZEHT/apP
	 iAy9A1hEwikprHMOE/encHnuELu8JkAIgxSLZamm2KKNa1jwaWHxxRHshHKk9SJr+SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797225807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=kbMlNoN7wf9uCjfqBIwqdpmLd/WQ3GCuYnKk+H/sgEc=;
	b=J1FzYsg3UorZsrRR3f1WwTVFM1CooLTTeKPprugv4r7YXC6AR+awXp1uxhfvqx7Il4a/
	 31Nhp5fMPx77SNnUF2aOqDOt9bZvQmFrqH+n5J1GFiQeOiwtts5MIrp76/+PnShOlqPPG
	 THVzGqbG+YolqTtv4thOjp2ktHYHR1no+WmGvIedTs5YDoAIcUScvJHBoYoeUX8dvdNRB
	 Oq7VTkw3OapkyvgrrZjjRZhGHr11ANOK5DqrgHzvNZWPlSJt5KHQgQJdlEivonwciXfpC
	 nwDxmUM0J2vJzH0X7DpxcChL7sOQzPvITW5JupTJ9ShoXUCuXVEQ6aAYpxb7g+7fDNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="QVP/8gmp";
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D17E606A327
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 05:23:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D17E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QVP/8gmp
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so1837345a91.3
        for <virtualization@lists.linux.dev>; Sun, 13 Dec 2026 21:23:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797225806; x=1797830606; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kbMlNoN7wf9uCjfqBIwqdpmLd/WQ3GCuYnKk+H/sgEc=;
        b=QVP/8gmp9vg7q5We52X2wFShTLx+HzFapvBASCCIf2H0NQeaGkrYYCMKnlr5oh57Wo
         mm0GoJux++OR+d/ADi4lsgsfBnxtUybN2BlqBMFdcXF6/6JweK4G02PbtYVHnraBAftX
         l0UoxrVpl01I4GXmRo5dU5FcEGIATjhmC6iKyz+GBko/aegnMwkfxPUxUp3ztRad8rEQ
         dEpCiVI7jewt9c3xepv6s6JKA80OFpO3hFulHhSkZ7zwm1Cfq1dugUWS0cqY5K1WZbGU
         CYdYFRgVEMlGTQhtQYVDkYl3wRN0zEZTgbBrsMHx+dEzAZSU3vQA8ISi+SG1UmPvNhlt
         3jCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797225806; x=1797830606;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kbMlNoN7wf9uCjfqBIwqdpmLd/WQ3GCuYnKk+H/sgEc=;
        b=aDX1e5qYICpIT8Vb4RojbVjhuF8CXbHQsK8s04RxPmQguaNR+/BUr5tQ+xy560ZlSj
         WyKGa5YQ5lU7ChCI1+Bs7bIcZYWU9Z17c/JTgDmMkFhAZ3agcaJlq75USuRW2s9FZHLO
         eH4lOY9TzViHf5Y8OCsQYoDmwSf/TGYFLRwoezxSZhTX7nV2PHSpxWvORfoQbp63FNyy
         rtuhGD2qzDUC5GyaTOdujt0T2hzbRmKI9zPGOPMfquIwufFY5hseFdYVxYv4ZMhtgenY
         DNN22QcoQ1fligEuCPL/zFP6Ng7dEmtSUPUWWH83+rBpTKa2G27ZE2Fv3CIh+hEko4zd
         x1EA==
X-Forwarded-Encrypted: i=1; AL+hErEmM0Dd0naE7Gujur3ZyTxLnVZbczWGeSo7H6/uMZRKlVKoDNhv7nGIrZB3+kb07XLSOqC18xgk9GdBSurkzw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFFlYwNNblnFpgKQZzfXtvXG3e6NotefXtKHlcmJ4ubuWBNuDzS
	cxRpkB9slPG+oq7HItinr0rU/XchICmyrf77gaPI0cTgrqUw+b1PY2RKs+n1cupiGME=
X-Gm-Gg: AZFdTZeAjZl96a0LuqbL1tHAvWh7da250x9uYgYjFup5zpKcif4jp/nz4oHw+V9ZbTm
	swWYhMznz9PjO55EX0qhoJNFf3DMjfziIl8gEtd2qWL/jWBSMWonkJb+cWvfsq00+lcl/DYaRdP
	4dWxwO0FircNry4Lq3mXplHl6s2CfbzBEwok4IBUpbWBhTLHzIm7Cx3+mtB+tiCBI4/o7ukIufB
	eMaWTSXVPLgLRDBO1PLDG7v+LX+TyyB0OZmCaktpGKM4Hym2P3KMRCv/EPuELk0TTdOFKz8DHg0
	911qQzLAKvf1CC0M6w6pp5HHjST9RcbLFCFPt7KnLPHy7SGuO+BzthvAJfH+XtZruf7uboMGVbY
	MLW0nOuIWOm2UIwmq9pEQ1z65iJiveE7K/uWBy3CVxj7+8T6BQO1LKMKeoqvRgKu2ZJb1saHFWv
	6GmRWhBPJPD5+KNOCacI0l6u4aUQhGTNiuzFB/g7cY3Zvfv9x+siP0NwD+13z++FM/Jev5dy9op
	SPZltwkFumnGrevmNMx7Elkubkce2t8Jds+svYW1E1Vhn0XfgosL3Qrf3MmpwC+GzhfUBEbfaiW
	CG6wbmueh556noCantg1ykFXZ/qGhA==
X-Received: by 2002:a17:90b:1cc7:b0:3b8:b73b:732e with SMTP id 98e67ed59e1d1-3b8ea0260a9mr4513753a91.51.1797225805198;
        Sun, 13 Dec 2026 21:23:25 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf508c5dsm15033803a91.15.2026.12.13.21.23.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 21:23:24 -0800 (PST)
Date: Mon, 14 Dec 2026 10:53:21 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Yuho Choi <oss.patchbox@gmail.com>
Cc: "Enrico Weigelt, metux IT consult" <info@metux.net>,
	Viresh Kumar <vireshk@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>, linux-gpio@vger.kernel.org,
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] gpio: virtio: use the virtqueue passed to the event
 callback
Message-ID: <ax99SVob0x2cpCBE@vireshk-B250M-D3H>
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

On 13-12-26, 06:36, Yuho Choi wrote:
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

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh
