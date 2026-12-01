Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111621;
	b=x4+ztotaMN6dEdBV6tPaGvj2IdM/JGy1K5fhjbK815zu1TynPLHFULlK/rHXDO3RRMuh
	 n9n+jKXBIC3GJUrxCvSqXXKKPM0b0y2chAN4VMr76Uu9lRnE8fvrdwZy0MOx7SNjlmwjS
	 RlCARWme8vwLfoN765JgHTTAPaMdPrvwvhSKPzB5U9kqua+BNyTns4NQ4izwVGvBwdPCd
	 OWhRdxF+7LZ+5RrSgv9HTHxtB3v0hGSeLoZcLi3uB9YBC+t3/BL9RlfEJz4jXmNWtjCbF
	 AhWGjX+K9qasJw0A3ZPp1KdK4Uk+xFliQHPYoyxk8puuRxm7f1OEOsfEuPLMrBRFa/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=uc8HImRkVLmdrB8KqmH5ZapE0y14/KgfjpyRrrFQaG4=;
	b=LUwoQyUcMXcWOvVqZMVgHWKGbu+Gg9gnVx2JzoXKyo4Khnd0juWdCesCWqB7r9oZqK3M
	 5qasRPpTOKOWF79cCIhL3FvOjnb0FjG79VlUG4fh/bf5Ogh2quZwK2DNe0cghmcNW39vm
	 69E7v2YHcnLTk+UDVALzNs/I/9HapNwwJT+EMYH2LZ3FRQPzYfNkIGywLlwNNy1YXHPWw
	 walbsF0qlz3OszTxSfxnUJLXdbLiAT71EoFnD099dnHc8XtxHO+xqRF2n9QO81HYu5rMo
	 EDc4B7bvrEzoQUXYicBpau2RcQq+t+3pMwxWHW0PE1R1i10VWXaugtKGSeKqjGILg7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fG0UXlw0;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B792606A32C
	for <virtualization@lists.linux.dev>; Tue,  1 Dec 2026 07:53:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B792606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fG0UXlw0
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-15dd124bbe7so19413356c88.1
        for <virtualization@lists.linux.dev>; Mon, 30 Nov 2026 23:53:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796111620; x=1796716420; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uc8HImRkVLmdrB8KqmH5ZapE0y14/KgfjpyRrrFQaG4=;
        b=fG0UXlw0645/0LZiWVPiiFeAn7hoBvV8dzU894pFkzD+lnAIoiCzhpWEpcqlu7SvvE
         btBrAJT8jZofUUT3Nmi+PsLc2gSnwoMdtCxgyIUsDfwPOiIdBOwY5HoqQZAkeQHFanWU
         Bcfe63I7Udc9D9zOOUocg/4vruNvEHeM1b380VF/RLUuuUCZhzbbCLISMHvLZOKvoDXA
         cUzZ5xRu69SJSgEm6dtxenwMNuxYOrqB+y5endwxEV4cu4vyF4GyQkdXVMl+ndd6rn0p
         r5B3KSpIYJbr5YfM0zSeDWJbAidBuQR17/6/DhmMJF91jmjF9XoaXOZ26B+HuuiVzqb8
         N+mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796111620; x=1796716420;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uc8HImRkVLmdrB8KqmH5ZapE0y14/KgfjpyRrrFQaG4=;
        b=uJb5HdEWk8e0+PNusJYma5aUBs2Ml9MN/lP98iGfKdoQrH+wqNgqYtZZhf3cMsDSNr
         umw1oKTNP4cuxY5yJg3pWe02x/Nw4VynCu05mYmRUlU+eCE+RxQdiB9K6xK051MAtf2X
         2Yh9U/H3P047QRHGt9Q85w7sk3tdOea30q/gQUIC2Mwv26Q1QR/4QEDE5qJihIgPyjSm
         6Qpm7v6ka5VFRI0qJ5V/BoLU8JaNmtyQ5aNCmxEJKaGVZiggp2vd5u+EpxzfJejoYjDv
         I9/iraTRt5vliOAbq8ySy5j7Ih2+K+R2QV0kx0gy8/kVlTDVNE8f/ezKIYSqd+lZtXp/
         8X1w==
X-Forwarded-Encrypted: i=1; AL+hErE2ne43jG8op4LdiHwdNW/AyaBKfc4KbvZBP2V2WQy/mHgW4HTBkIxoeTm+ZLHC/xyRos7cnkfEIjdIJHN1oA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+2y7GRhSSx0li8UUEmt4UyQNM8CenFm/0LIXeVsXrz9CdUssfA
	I5YfIFFB8tq8MYHJq1iU3tFTwb641p+WV69qvWKJ47EP4ujSms9bONj8Zh0lgH/n/Nw=
X-Gm-Gg: AZFdTZc+0Vs5+bW+npGHaAAxV6IVOfjyhT2o77swJMQ7aTAaOn0uQ9TzYMjJqW1Tdk9
	i501I/vlQE64xLEr8ct7zQ+eSUxYXGweBX3pVotWe9OmvLYJmOrwLscRK6ic1PKBJg+d8byx+eF
	s1KUBMn5FgzCFwUFIjgw3wyD9BZ9AFG7VlnojB2AhaExrEm8RVfV7akxbsuwzZb3595WtIcZGpi
	ymr90ZhfTbJ/23OFmv8ozcJ21PKnlmp/5oWDr7gghXkEUlBrxlCPRLpVi2HI79ruN48HSvuH8sC
	QIcZgPXGPcCUhrqpxBzaQ1UWlxEXDRREVwEEc7hn5nwUHUg6i13Bb39KXrqU0CtJE+jspYKuj7d
	McZgfgL7eULhUhv2zYDZUne25Oo6iEI7kBeXPgg+18poaw4mm80QlfAjKmmQLkuOfCqQSL1jIDG
	T7+FgxMcwFG2kWsfVCWn1JjpmQVoLV2vKlq0mYb6PO3W0K8yXRriqEaXSUE+mRqSMQ/Bv2EETn1
	/vXMvIiZkD2u4uF8tLubuWPJ0EGHpS64smOLSBSmoSsfDhk+QLcCG4gXB+k9EefJtBWOxSlfxUY
	6LqxVmrNvFtpJ5Yt063Jv2NAKDWN
X-Received: by 2002:a05:7022:5f08:b0:144:c112:5f24 with SMTP id a92af1059eb24-1b5568f9e24mr36192756c88.25.1796111619700;
        Mon, 30 Nov 2026 23:53:39 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm83612907c88.8.2026.11.30.23.53.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:53:38 -0800 (PST)
Date: Tue, 1 Dec 2026 13:23:36 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Peng Fan <peng.fan@linux.dev>
Cc: Viresh Kumar <vireshk@kernel.org>, Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>, linux-gpio@vger.kernel.org,
	virtualization@lists.linux.dev, Peng Fan <peng.fan@nxp.com>
Subject: Re: [PATCH] gpio: virtio: simplify with cleanup API
Message-ID: <aw59ALssPmsvA4Wq@vireshk-B250M-D3H>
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

On 01-12-26, 13:21, Peng Fan wrote:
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
>  drivers/gpio/gpio-virtio.c | 84 +++++++++++++++++++---------------------------
>  1 file changed, 34 insertions(+), 50 deletions(-)
> 
> diff --git a/drivers/gpio/gpio-virtio.c b/drivers/gpio/gpio-virtio.c
> index 1bd532caffae..ff4b694db9da 100644
> --- a/drivers/gpio/gpio-virtio.c
> +++ b/drivers/gpio/gpio-virtio.c
> @@ -9,6 +9,7 @@
>   * Viresh Kumar <viresh.kumar@linaro.org>
>   */
>  
> +#include <linux/cleanup.h>
>  #include <linux/completion.h>
>  #include <linux/dma-mapping.h>
>  #include <linux/err.h>
> @@ -79,7 +80,7 @@ static int _virtio_gpio_req(struct virtio_gpio *vgpio, u16 type, u16 gpio,
>  	 * Linux always accesses a GPIO line sequentially, so this locking shall
>  	 * always go through without any delays.
>  	 */
> -	mutex_lock(&line->lock);
> +	guard(mutex)(&line->lock);
>  
>  	req->type = cpu_to_le16(type);
>  	req->gpio = cpu_to_le16(gpio);
> @@ -97,37 +98,31 @@ static int _virtio_gpio_req(struct virtio_gpio *vgpio, u16 type, u16 gpio,
>  	 * Virtqueue callers need to ensure they don't call its APIs with other
>  	 * virtqueue operations at the same time.
>  	 */
> -	mutex_lock(&vgpio->lock);
> -	ret = virtqueue_add_sgs(vgpio->request_vq, sgs, 1, 1, line, GFP_KERNEL);
> -	if (ret) {
> -		dev_err(dev, "failed to add request to vq\n");
> -		mutex_unlock(&vgpio->lock);
> -		goto out;
> +	scoped_guard(mutex, &vgpio->lock) {
> +		ret = virtqueue_add_sgs(vgpio->request_vq, sgs, 1, 1, line, GFP_KERNEL);
> +		if (ret) {
> +			dev_err(dev, "failed to add request to vq\n");
> +			return ret;
> +		}
> +		virtqueue_kick(vgpio->request_vq);
>  	}
>  
> -	virtqueue_kick(vgpio->request_vq);
> -	mutex_unlock(&vgpio->lock);
> -
>  	wait_for_completion(&line->completion);
>  
>  	if (unlikely(res->status != VIRTIO_GPIO_STATUS_OK)) {
>  		dev_err(dev, "GPIO request failed: %d\n", gpio);
> -		ret = -EINVAL;
> -		goto out;
> +		return -EINVAL;
>  	}
>  
>  	if (unlikely(line->rxlen != rxlen)) {
>  		dev_err(dev, "GPIO operation returned incorrect len (%u : %u)\n",
>  			rxlen, line->rxlen);
> -		ret = -EINVAL;
> -		goto out;
> +		return -EINVAL;
>  	}
>  
>  	if (rxvalue)
>  		*rxvalue = res->value;
>  
> -out:
> -	mutex_unlock(&line->lock);
>  	return ret;
>  }
>  
> @@ -246,11 +241,11 @@ static void virtio_gpio_irq_enable(struct irq_data *d)
>  
>  	gpiochip_enable_irq(gc, d->hwirq);
>  
> -	raw_spin_lock(&vgpio->eventq_lock);
> -	irq_line->disabled = false;
> -	irq_line->masked = false;
> -	irq_line->queue_pending = true;
> -	raw_spin_unlock(&vgpio->eventq_lock);
> +	scoped_guard(raw_spinlock, &vgpio->eventq_lock) {
> +		irq_line->disabled = false;
> +		irq_line->masked = false;
> +		irq_line->queue_pending = true;
> +	}
>  
>  	irq_line->update_pending = true;
>  }
> @@ -261,11 +256,11 @@ static void virtio_gpio_irq_disable(struct irq_data *d)
>  	struct virtio_gpio *vgpio = gpiochip_get_data(gc);
>  	struct vgpio_irq_line *irq_line = &vgpio->irq_lines[d->hwirq];
>  
> -	raw_spin_lock(&vgpio->eventq_lock);
> -	irq_line->disabled = true;
> -	irq_line->masked = true;
> -	irq_line->queue_pending = false;
> -	raw_spin_unlock(&vgpio->eventq_lock);
> +	scoped_guard(raw_spinlock, &vgpio->eventq_lock) {
> +		irq_line->disabled = true;
> +		irq_line->masked = true;
> +		irq_line->queue_pending = false;
> +	}
>  
>  	irq_line->update_pending = true;
>  
> @@ -278,9 +273,8 @@ static void virtio_gpio_irq_mask(struct irq_data *d)
>  	struct virtio_gpio *vgpio = gpiochip_get_data(gc);
>  	struct vgpio_irq_line *irq_line = &vgpio->irq_lines[d->hwirq];
>  
> -	raw_spin_lock(&vgpio->eventq_lock);
> +	guard(raw_spinlock)(&vgpio->eventq_lock);
>  	irq_line->masked = true;
> -	raw_spin_unlock(&vgpio->eventq_lock);
>  }
>  
>  static void virtio_gpio_irq_unmask(struct irq_data *d)
> @@ -289,12 +283,11 @@ static void virtio_gpio_irq_unmask(struct irq_data *d)
>  	struct virtio_gpio *vgpio = gpiochip_get_data(gc);
>  	struct vgpio_irq_line *irq_line = &vgpio->irq_lines[d->hwirq];
>  
> -	raw_spin_lock(&vgpio->eventq_lock);
> +	guard(raw_spinlock)(&vgpio->eventq_lock);
>  	irq_line->masked = false;
>  
>  	/* Queue the buffer unconditionally on unmask */
>  	virtio_gpio_irq_prepare(vgpio, d->hwirq);
> -	raw_spin_unlock(&vgpio->eventq_lock);
>  }
>  
>  static int virtio_gpio_irq_set_type(struct irq_data *d, unsigned int type)
> @@ -344,7 +337,6 @@ static void virtio_gpio_irq_bus_sync_unlock(struct irq_data *d)
>  	struct virtio_gpio *vgpio = gpiochip_get_data(gc);
>  	struct vgpio_irq_line *irq_line = &vgpio->irq_lines[d->hwirq];
>  	u8 type = irq_line->disabled ? VIRTIO_GPIO_IRQ_TYPE_NONE : irq_line->type;
> -	unsigned long flags;
>  
>  	if (irq_line->update_pending) {
>  		irq_line->update_pending = false;
> @@ -352,12 +344,12 @@ static void virtio_gpio_irq_bus_sync_unlock(struct irq_data *d)
>  				NULL);
>  
>  		/* Queue the buffer only after interrupt is enabled */
> -		raw_spin_lock_irqsave(&vgpio->eventq_lock, flags);
> -		if (irq_line->queue_pending) {
> -			irq_line->queue_pending = false;
> -			virtio_gpio_irq_prepare(vgpio, d->hwirq);
> +		scoped_guard(raw_spinlock_irqsave, &vgpio->eventq_lock) {
> +			if (irq_line->queue_pending) {
> +				irq_line->queue_pending = false;
> +				virtio_gpio_irq_prepare(vgpio, d->hwirq);
> +			}
>  		}
> -		raw_spin_unlock_irqrestore(&vgpio->eventq_lock, flags);
>  	}
>  
>  	mutex_unlock(&vgpio->irq_lock);
> @@ -366,16 +358,12 @@ static void virtio_gpio_irq_bus_sync_unlock(struct irq_data *d)
>  static bool ignore_irq(struct virtio_gpio *vgpio, int gpio,
>  		       struct vgpio_irq_line *irq_line)
>  {
> -	bool ignore = false;
> -
> -	raw_spin_lock(&vgpio->eventq_lock);
> +	guard(raw_spinlock)(&vgpio->eventq_lock);
>  	irq_line->queued = false;
>  
>  	/* Interrupt is disabled currently */
> -	if (irq_line->masked || irq_line->disabled) {
> -		ignore = true;
> -		goto unlock;
> -	}
> +	if (irq_line->masked || irq_line->disabled)
> +		return true;
>  
>  	/*
>  	 * Buffer is returned as the interrupt was disabled earlier, but is
> @@ -383,17 +371,13 @@ static bool ignore_irq(struct virtio_gpio *vgpio, int gpio,
>  	 */
>  	if (irq_line->ires.status == VIRTIO_GPIO_IRQ_STATUS_INVALID) {
>  		virtio_gpio_irq_prepare(vgpio, gpio);
> -		ignore = true;
> -		goto unlock;
> +		return true;
>  	}
>  
>  	if (WARN_ON(irq_line->ires.status != VIRTIO_GPIO_IRQ_STATUS_VALID))
> -		ignore = true;
> -
> -unlock:
> -	raw_spin_unlock(&vgpio->eventq_lock);
> +		return true;
>  
> -	return ignore;
> +	return false;
>  }
>  
>  static void virtio_gpio_event_vq(struct virtqueue *vq)

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh
