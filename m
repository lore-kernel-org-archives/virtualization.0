Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486775;
	b=EKJHE2zPyPt/FvGSjfQS4zr9ogbiawifehf+Ny+K8Cw44oaxn7ncH8ITtzCUTYNgYRcl
	 HKYe5O4XA8fmJ7qbrgkZff87ukfS1N8xZY4i8Bx/nYgxN3l28bAjotQTU1z5jPcyEHuce
	 Cj+TSKtFOo6FjYIp9KbeArHixVuSUHIeftHwSK/1Axvr7+CXqGJtg5LeMeawcs9S8oa3R
	 qKvgDX0zS9BrSupoHB0ThEqF09unLkofEHGhJWyqs+VPf8ih8T+awvLBPBXvdCTyg/ueb
	 WkcRrbL57tPzDA4/5jhTF4z/ZnrqiNuaj8FwqU0Tds1QUJBE/kh7/xyOyO0OwbLPpdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=mnMvsjMWlzrIjMmMF6UHSCHaH9OaFp9eG5iEK57p+8Y=;
	b=iwtHiHrqsQ0aSOMMOk+tgSqFkIfIGXZEUSb09+LL0m/BCtJUS9WEz0MqISPfZbay4DKI
	 WzXC+uTKDVL9aeDZbOVXVbGf3ZQtkVwmnbO/syzNVC8RkSDO2DPENG+5LxZ+asJ78ozKf
	 xLSr/PNs9fpVFrL7oi6g/UjXTm9swyBry6vNHPGXd5ZuYIO7UJ53W/dY+bfSf6OBOqekC
	 gJVNJL6R7Uu3V+8Wdheh7YQPxuFCebtVZhLRQ1aibwnHTICJ2w/6jpYqzfCJkfvCbpSf1
	 yL6yVTxcqt4hUUqOVOqG0H0RI9NW+Ie6j86Fli9lj6JpbzNXZU+zE7XxLDnWAL472RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KKDWjEQk;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5BA1606A321
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 05:52:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5BA1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KKDWjEQk
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b970c6b56eso101480a91.1
        for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 21:52:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797486774; x=1798091574; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mnMvsjMWlzrIjMmMF6UHSCHaH9OaFp9eG5iEK57p+8Y=;
        b=KKDWjEQkrhTjfRXjvx3kM04yGGOHCx5IpoP90ILXjCNCzT07Ys1QzVd4UpL+Idf5/r
         kMskvi8sEaGbEyqlEhmMyxfWmcm7p6XqE4fdn2GRSiMdYzNVDWfin6131i0lmFBnCx2t
         V9HEScfqL+ObrNdNt4tpJ2S0WNdvQC80XTttdhp7aie6CsNa0+tAAe6USjWK+j9Kjxie
         u23CaKf/EuWQjo1yoVN532A30sza4aLvJ2JXkqhpbygoJmo4XSSynwL3Cu9oQ8pXurcF
         rfFZXAID3E2S0cCzJhbAHXdBM/LRS1Nfp0O7J94O+LmDseG1Gi+qMxFij39HrVg5ojgF
         ZbpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486774; x=1798091574;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mnMvsjMWlzrIjMmMF6UHSCHaH9OaFp9eG5iEK57p+8Y=;
        b=C0hPCAPOpSgADKic8zTdaQw/oNmEbGaO1Nqa4aXhlJVhxzRiLhhTqIznzkfmpXlVwo
         yTf8uaP3h5eaHI6rx/DfWiIR0U/wVe0f3rSzgEfWqIUdq2z3LudMtwzyqtaitb1UrBbO
         ZQeX0g4IBwX7TuX7xRvtb7blyPnUKSi4GAfvQFqfyLdTGmeoTBvFUH+H+ZRkVWVW5aQG
         g8WcTSYreCTazRBReHQ0y9IWggBkHc/8sbdpVtRfPzqo2hvs82yeox7YNerB6nsTBYur
         +hdeInB2UxgXiOV30lH5KOxf6RbkxAYgJzUUiFZNBQKXMo/NdsgQfUC3Z6qF1hZY8A/O
         ur8Q==
X-Forwarded-Encrypted: i=1; AL+hErElhkfJctRLkIzb1aqfYWbwXYZGlEXSOfOUtjw0i5EhzcxO/HJ8ULc6E1Rlue5tCOHaB4cLvNftBMr+FTRHBg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFb4qMta+sgdLTnebIbTfUo1uCRICPH3PL7YvJ/Lf1gMz6LJRnF
	tju3q6ayBX3OXRnLk/jwiHkabDWcDOWrKCWjCS2k/iuIgo3l03+EOvIMgNJ+PX9un1I=
X-Gm-Gg: AZFdTZeoAXPTIcItyThOX99k4Jw99WyuF4J4manBUilydZCprZtfceJ2taP5u+slNyT
	TJvOvu8eLEeZj4B83zl8HxIlbjLq1iJE4GwG+uy//Ru9rIiOBcSD4HH3wFzDpYodPRtfKEU11Rv
	IG5XCyZrayWPdBUl9OGiNmxfbfNqzS+fiPOjRlmdn1fFihWCeISKSboDMlSbS4D7B1Uj+PqpS9C
	usFuywq3J9Egz5kguIEQvOpmpSKrCSjUoQh86EhRqIS3U7xBUdN1GkutUT5H+u92hmBZSmVDfeS
	DcvE9h4IjTgdCN5dKZP4ItG9EHbsw1xDnur73rdzqOfOabJVWaAwjixHeAN+8UYTD4IvNx39SYN
	e6lbsqerCUH7YQYfrikd079TBd2HeYyYjDx7DvKHkQ1p/Lp5p04XT01/2Rjoh11KHwyWDfke5SG
	wWjOSkNH+Ltu8SYSiTzp0JeoxTdCxfCRynGfTMpsy/oE3iZSxpZZAPA7Uq2q8tGyta8D01jMivU
	QbCntqGJ74AgajFxFkSdLdciFlauVKLl2KuLzyTOciX5LTkcmT8Mzny9rtCmK0Wtj6etfrdtPD2
	hKN2Yna0RTA8AsnGcRfjGTuloKi5iIs9ZpdvGqaYPgTjaN1Y6Aw=
X-Received: by 2002:a17:90b:5284:b0:3b8:b73b:7338 with SMTP id 98e67ed59e1d1-3b9702562acmr587517a91.32.1797486774093;
        Wed, 16 Dec 2026 21:52:54 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96ac2119fsm1924865a91.7.2026.12.16.21.52.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:52:53 -0800 (PST)
Date: Thu, 17 Dec 2026 11:22:50 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Rosen Penev <rosenp@gmail.com>
Cc: linux-gpio@vger.kernel.org,
	"Enrico Weigelt, metux IT consult" <info@metux.net>,
	Viresh Kumar <vireshk@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>, Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	"open list:VIRTIO GPIO DRIVER" <virtualization@lists.linux.dev>,
	"open list:KERNEL HARDENING (not covered by other areas):Keyword:b__counted_by(_le|_be|_ptr)?b" <linux-hardening@vger.kernel.org>
Subject: Re: [PATCH v4] gpio: virtio: remove one devm_kzalloc_objs() call
Message-ID: <ayN4srhPr6bl7o_3@vireshk-B250M-D3H>
References: <20261217051017.841424-1-rosenp@gmail.com>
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
In-Reply-To: <20261217051017.841424-1-rosenp@gmail.com>

On 16-12-26, 21:10, Rosen Penev wrote:
> A flexible array member can be used to combine allocations.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
> ---
>  v4: use devm_kzalloc_flex()
>  v3: add counting field for __counted_by.
>  v2: add space in struct
>  drivers/gpio/gpio-virtio.c | 11 ++++-------
>  1 file changed, 4 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/gpio/gpio-virtio.c b/drivers/gpio/gpio-virtio.c
> index ff4b694db9da..436a2049a727 100644
> --- a/drivers/gpio/gpio-virtio.c
> +++ b/drivers/gpio/gpio-virtio.c
> @@ -54,7 +54,6 @@ struct virtio_gpio {
>  	struct virtio_device *vdev;
>  	struct mutex lock; /* Protects virtqueue operation */
>  	struct gpio_chip gc;
> -	struct virtio_gpio_line *lines;
>  	struct virtqueue *request_vq;
>  
>  	/* irq support */
> @@ -62,6 +61,8 @@ struct virtio_gpio {
>  	struct mutex irq_lock; /* Protects irq operation */
>  	raw_spinlock_t eventq_lock; /* Protects queuing of the buffer */
>  	struct vgpio_irq_line *irq_lines;
> +

Maybe a comment here mentioning this should be the last entry ?

> +	struct virtio_gpio_line lines[];
>  };
>  
>  static int _virtio_gpio_req(struct virtio_gpio *vgpio, u16 type, u16 gpio,
> @@ -550,10 +551,6 @@ static int virtio_gpio_probe(struct virtio_device *vdev)
>  	u16 ngpio;
>  	int ret, i;
>  
> -	vgpio = devm_kzalloc_obj(dev, *vgpio);
> -	if (!vgpio)
> -		return -ENOMEM;
> -
>  	/* Read configuration */
>  	gpio_names_size =
>  		virtio_cread32(vdev, offsetof(struct virtio_gpio_config,
> @@ -565,8 +562,8 @@ static int virtio_gpio_probe(struct virtio_device *vdev)
>  		return -EINVAL;
>  	}
>  
> -	vgpio->lines = devm_kzalloc_objs(dev, *vgpio->lines, ngpio);
> -	if (!vgpio->lines)
> +	vgpio = devm_kzalloc_flex(dev, *vgpio, lines, ngpio);
> +	if (!vgpio)
>  		return -ENOMEM;
>  
>  	for (i = 0; i < ngpio; i++) {

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh
