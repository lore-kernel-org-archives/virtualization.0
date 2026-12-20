Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797759424;
	b=GJPrb52WtVGIkZ8xwhqf+73UhD4iUr7XVtj4Yk1JR+IYKtUFPV1EeiBpd8T2uwaO7aiJ
	 somY1hM2AvYOSV5Pnl6miVColKseuuF8J67L13bsAD91yAmN/E+SXN4Ube38wHUBWbAyg
	 io0+quDJ0w8WskWzJeAAVZLu2v9G2c4Xwfvz1sCtwobc0sTHofu9ynxf/POAyHJRplwDC
	 7VvB0Wl63y4LKyPq++o+ubAxOiqUtLlXJEyKOuNcPPio/pIilAIO2l2y/9ziSosGuAUCb
	 31GmTlw1tULeskBWXjpQfe4Dr3+Vt2esZDsUcN7/ZCNzpPAOL3vlIBtj1yb3C9Q3hKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797759424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=yK2FN81pUFYUw0uBrokj7BKvOO6M8Ormg1e9yV3Av4o=;
	b=ZuBu9CQbW9Nk6W844aRHG2NF5KX+6GejBXod7pkXxbR3G8YGofiK0Iz7ykfyuEA0Gb2x
	 ekmSANvfaZkB6M5wXZHljjFeHNavDtP5+aIJnGUfsDPOdd2C41WHkUyVKtUhLVnbOKg/N
	 cBPs8ZfdVjGeJKQan9r57z50TLm4ZgcI32SnG6/ImQWKS1xGlkzTm/bIJB1jZfreehDbz
	 SmkHXoam3afAUW2UtenQsXQvuQaQ89QRabrCtNRpVOoRvB4ipj3FGIuR1g45ABT/nbxzs
	 33ZLLZNjd+GGJsYJQTHmCk8Umua3gY4A+I56Qhio5Af2NBB4gWG9Ii5d27UIyJ7qk/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p+R3mwvE;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 383B7606A325
	for <virtualization@lists.linux.dev>; Sun, 20 Dec 2026 09:37:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 383B7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p+R3mwvE
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso5178095e9.0
        for <virtualization@lists.linux.dev>; Sun, 20 Dec 2026 01:37:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797759422; x=1798364222; darn=lists.linux.dev;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yK2FN81pUFYUw0uBrokj7BKvOO6M8Ormg1e9yV3Av4o=;
        b=p+R3mwvEksukztuZM/ylk4Pj3vvV4a21V2rsUerERnkE1FbTFJz6dWylKoxSSC7R3t
         xZR5zXXtSWN/XnF5yTXSLxvu7CvFSM4uDq8XIn9uNkkdvSrxmKN4NEDgr+/hEGlwPIAR
         l4A4aKx+ppo0me974pIwCYMLI4uC5xtC9/8/YgB36gmDy0yrC66p3Fa21ZG5R/SmJ+XJ
         /LyDGAzZkjIysnDgstIA+E2/pZgg/spPA6TLThF8yrE7YoG2K5VdHTUy2zApVTZhJH3f
         MG8kC4hJklBSv07S1IBsNofypuWbeT0NT9MUQxFbI1M71B0kRTOjSfUK01pcED6MAvuL
         MgCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797759422; x=1798364222;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yK2FN81pUFYUw0uBrokj7BKvOO6M8Ormg1e9yV3Av4o=;
        b=0U9+LqmH6ssh15NZfSY625qJlT/7unK9IPelkyNulK3A5KAgrY5gYnsIyr+qfsC173
         NXJTyH7iwOJ/nHZqRaf1qdDNPmXu3DjLSbteoPWGQYEYg/Jh9nT+2x1zT2LB94ziOAQw
         cdRjVCjX7FXcNNutPqr0INigWhPnaQWP9+nmMunT1FUY4OYO7NdalzuWr759DF7eT5gH
         /0NbRU0YPLjSMisNA9tRRywghM2yPPBag4TtygChUkymFbkCNcMxOwHSifXQ6u4T8PmC
         a3Eb7zrmvYSBUtmWxXFkBrRpxLvMEoMyK49aq4SaL73YBOhL+Nr1ju1eBBBrq2DAt3ha
         GaDA==
X-Forwarded-Encrypted: i=1; AL+hErFbS0EvfOrn8PPiIAYxbBXfjUbqwMkhDk+lzsWz/FOBBrO054HZaHaMbvE6NjDoF4HiO2v6Of7KAHSHNq/ScA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFyW9t69Sp6X5+HJNnIJORY1qgTOX8cpim7RE1Djtny4+T4fgzY
	ejbax6xgPrn1/q2t8kEdkOagJQkn1huIJVnXTTTimkfTMMAL+qZWAlnW
X-Gm-Gg: AZFdTZcGJteQ2Dccya4uzmN/dDH3ut76fuQd8IK1R0XfhBkWGUnjvhdP39z57fmRbfj
	ksglPvHJO2BYyCeIS5UNTk2Fpi2hm4FpgOXBlL8u+K4WBYbPauhO59K6PPylmeZbRjGnhHz1EkQ
	jFbeHXdFf6YeMYmOlBkSVcN6l6sbGq6d6LXqXjXRF1YvyJB7uAI99uFvi9Gwp1Heqt5lv7SFUHz
	Zw/eZ/B5H7X6v129TQb03L3U3T8bbGowCvDH9ydJDYWgkBrB9Fcv7R1QjrP2QHIdR4TpEwP6aVL
	w+f7GiwR/43PMhFLj+AQiOnNt9z38oeDafxua8CLzoL1kgqD94/cewj+GiEyId5mmT3RKIaPHbq
	gLGPOfLOjyOK4WXmGSRf9Rw/Uw6pWUtRjaFDBlhnpU5x3gjuKryp6kVbQwIkG2r7iPHroYnONEQ
	WCWdsycbUOUkubnvE00dJ9CT4Yb9RoGTQKphSBy5z6zLH6uDc1Yx0z5vICpl6rP14joI6QDrtrM
	KqswNcbJ3/m95uPmRkauhJb1K4wdD6u+s+jXR3/ERu19fXXBVT5TX0JHN3UFunR6HS1ltLb9kLU
	Ubjjh25brirT+WAecsXks4wGEAuzRfiMvN+Fvglx3KeZawwzuYGYMwQT
X-Received: by 2002:a05:600c:a016:b0:4bc:32b9:c413 with SMTP id 5b1f17b1804b1-4bdb2734050mr66829605e9.1.1797759422294;
        Sun, 20 Dec 2026 01:37:02 -0800 (PST)
Received: from gmail.com ([2a00:1bb8:11c:be97:c634:c207:4393:47c9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm3830993f8f.58.2026.12.20.01.37.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 01:37:01 -0800 (PST)
From: Stjepan Poljak <stjepan.poljak@gmail.com>
To: Hyokyung Kim <pulpannie@gmail.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Jiri Pirko <jiri@resnulli.us>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] virtio-pci: validate admin virtqueue range
Date: Sun, 20 Dec 2026 10:36:46 +0100
Message-ID: <20261220093650.152083-1-stjepan.poljak@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215065235.2180912-1-pulpannie@gmail.com>
References: <20261208165511.16525-1-pulpannie@gmail.com>
 <20261215065235.2180912-1-pulpannie@gmail.com>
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
Content-Transfer-Encoding: quoted-printable

Hi Hyokyung,=0D
=0D
Good v2 - the pre-creation check fixes the v1 crash cleanly.=0D
=0D
Two things:=0D
=0D
1. vp_check_avq_index() assumes contiguous VQ indices - this is my main=0D
concern.=0D
=0D
On Tue, Dec 15, 2026 at 03:52:03PM +0900, Hyokyung Kim wrote:=0D
> +/* The admin virtqueue must not share an index with a regular virtqueue.=
 */=0D
> +static int vp_check_avq_index(struct virtio_device *vdev, unsigned int n=
vqs,=0D
> +			      struct virtqueue_info vqs_info[], u16 avq_index)=0D
> +{=0D
> +	unsigned int i, nr_vqs =3D 0;=0D
> +=0D
> +	for (i =3D 0; i < nvqs; i++) {=0D
> +		if (vqs_info[i].name)=0D
> +			nr_vqs++;=0D
> +	}=0D
> +=0D
> +	if (avq_index < nr_vqs) {=0D
=0D
This is correct only because the creation loop assigns indices sequentially=
=0D
via queue_idx (0..nr_vqs-1, no gaps):=0D
=0D
	queue_idx =3D 0;=0D
	for (i =3D 0; i < nvqs; ++i) {=0D
		vqi =3D &vqs_info[i];=0D
		if (!vqi->name) {=0D
			vqs[i] =3D NULL;=0D
			continue;=0D
		}=0D
		vqs[i] =3D vp_find_one_vq_msix(vdev, queue_idx, ...);=0D
		queue_idx++;=0D
	}=0D
=0D
Just for example, consider if someone violates this logic, we could=0D
have 0, 1, .. 11 vqs, but if, e.g., 7 becomes NULL, your check will say=0D
there are 11 vqs, and if admin vq index is 11 it might alias with a vq.=0D
=0D
Not sure how likely someone or something is to change this logic, but=0D
at a minimum I would write a comment that we are counting on vqs being=0D
contiguous (i.e. no gaps). Or even a small check for gaps in your loop=0D
would work to make it more robust and resistant to theoretical changes.=0D
=0D
2. NULL deref in vp_modern_avq_cleanup()=0D
=0D
This is from Sashiko, I think the PM path is what's problematic here:=0D
freeze clears admin_vq.info via your vp_del_vq() change, restore fails=0D
at find_vqs(), then device removal calls del_vqs() again and=0D
admin_vq.info->vq derefs NULL. virtio_reset_device() doesn't clear=0D
features_array, so virtio_has_feature(VIRTIO_F_ADMIN_VQ) still returns=0D
true.=0D
=0D
A simple fix would be:=0D
=0D
	static void vp_modern_avq_cleanup(struct virtio_device *vdev)=0D
	{=0D
		...=0D
		if (!virtio_has_feature(vdev, VIRTIO_F_ADMIN_VQ))=0D
			return;=0D
=0D
+		if (!vp_dev->admin_vq.info)=0D
+			return;=0D
+=0D
		vq =3D vp_dev->admin_vq.info->vq;=0D
		if (!vq)=0D
			return;=0D
		...=0D
	}=0D
=0D
Same NULL check needed in virtqueue_exec_admin_cmd() before=0D
dereferencing admin_vq->info->vq.=0D
=0D
Regards,=0D
Stjepan=0D
