Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542947;
	b=ZJQH014C6fL7U2AxAy4Ccqb9q84kKMPQ9SsZMmCMTWwA5Af9QB5UGSML23Pyr4MEO7bq
	 H793j5s9mz8Az6Cb7WQHhbH7TyQ09wWLY+fnDrgTI0L9iWKQaTXm7fXNisc8BnNleriSl
	 PBEC+BGUCZCjiU3d3+GKWlsaknCTVrO59saPwrSPzj7krnzD5HIqPjmpQUrCR+b5YDNA2
	 OI66lAuNxXJwuyL9picHihysRauIGyljlAiC5A43TIw5AY/cwBSdRk0dGUOrfE2YG68/f
	 sh9+TVXJ1uLrUgmCcMZvSk5wX33//Y99SslS+cwiVGN47EjvjROhe1lKDgEf2EbStVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=Z9AznE3/u2QNICenVPGpCvi1GUFt1c06TqmSyfO69OM=;
	b=qTr4jMktkymCwFNmDcwRWNS954FOTapbD6E0P1h1ZtKffBgUgwOoUcv2aGMClZcFjnI/
	 lfBs312hWbTpdzbqnOFtZ2j06PkHJxW7UirVaKJQPIUxMQUaiOvfiDnUlm174DWl4sX3f
	 ERb/rXX2xvuA5HlDlH3ogHW/0Jzu9mC+PmyIHTErZ4f6bxhBzBzRqt++w2ydO7c8Ka9nb
	 u6u0I6bH3b0UDF/+rkZlDf6nxdFygqN1/zRyS8F5/3IsyhnNHsfhHtK3jY0ekEn9qqLEs
	 mG48MNrDCDFXvjcAcCk7mqZZA6i86Dpy8SrhT4asXiID6829zk+PXh+E1QmJNWAEDgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=fj6BcpoM;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEDCF606A31D
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 21:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEDCF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=fj6BcpoM
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38699cf08dfso1812792eec.1
        for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 13:29:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797542946; x=1798147746; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z9AznE3/u2QNICenVPGpCvi1GUFt1c06TqmSyfO69OM=;
        b=fj6BcpoMSKXN9oJCVxQNZmbf9bYPnq0cQBj/FFZdCa084+hOaaB89+UOTCUmRNB2XO
         MyjnO7Ww6UOkFVh0Blu627HBEo7RYLmP98qelPJTzQUaVxRvXdEbLNRW4ZIMYaVmcY/P
         sn3dpFShDna+XR+PMmYzs/bUy/DgTr/Xn2t/LsAf5j76sHRumZ1KMYGFZTfLJ5CLZd3/
         T6w/e3e+F5eNrbk23RXfRjlFtZAxO0Dchuy9/WhCeArIPdOXHJz8D3oEpluo0lm/18+Y
         L+0sHjyX9+tTMvQNOTX+90bQTOmx1P4/vlJphBragHULRBstT3garm5o8Ko/WtpT1kXz
         wJ9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797542946; x=1798147746;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z9AznE3/u2QNICenVPGpCvi1GUFt1c06TqmSyfO69OM=;
        b=aWQmIG+Mycn7lELxLlNCh44d9Q/SCM37/PLtLgSZTY+DKjMTxw6sV/F4na8K6Dpf0v
         /w9IGwCUiJoQyJd5WJPAQ+uU1dGdU2ZJ4LsEcfdSlJP6kJPIvkZqzcCcvrU92Q9MR3QZ
         mdrYNnXLPQTGceWBXyCgUetq6Q9GDO5AZZdlZAeZbNH2P6MCjaIgbX/9UAL2h2sbPwAw
         fRVTc7rX0ZXF8LA4y2/W2hq8OZlg75M7o4BxPECLL13f5DkZAB85uZkH0teJCU+Q+qem
         mQRCBdcLFqdGb3xi0v7ZTXsZJWh4DZA4eoKsp9uqoZe8zWJ7Q2qcvUAA/MljGVQUJpLi
         HajA==
X-Forwarded-Encrypted: i=1; AL+hErF/XcZJNsUt8RuTK/MIUMdN1cM8RSOoOiSAP+SGmxH+Uh1zxkV3cKev83e5U4VScBIT4UC/V6Irl7wyGrOSUQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGEVBeAMsu/XwTH2/PI1to0+HhRDenLefJafYzgH4UhDv+fBK7E
	Jsl6CsjssAbmcntDUxcHsgNaqffZO1PAsVitIUZNTNouPxD0UFPQpT3cpFkETiAY/sQ=
X-Gm-Gg: AZFdTZeg109jMlKVaCS18zgMC+lA/Ffb/I4ZoD1w6FqYU4l65mZ7AAcXu77AuPU2S85
	MLM3qsM/5yWtmTn36zV2PQmqUvgyrmddHESmz0rsbT4EuwJhAGAm18qTQ4FN9PvLuKG75rHM7ky
	45ajQcOVGroDiQ/+Y5UeCH/dR1qXcxNEGA3Q63HNSBc0kJYfvHoBetW94uMN817h4fw2L7CvRYM
	q+Te6Zc2Yh4O+5pgc4Ka3AYx9CcKAhumaLg/pIGQea7xBQsvdq2LXHzQf7JMaobqnGHaQ9f7tLa
	AAZDVdRFLomfyLmy8Gyx3wPJV0ItMtajnZSWn30GUNmEP4ZaJRE0ztsDEqotjzBiV/jBX7xCjzA
	OS3vgD/27cv7q9KdhNoyHot+5SBgs5IItYuAFZhLukd4pazWEEnpOalgbJIQ0Bm/4xjG/2+AcML
	PQixNbcodKV0pX4396hhVLP8m5TGVrl6eNvx5Cz/fDbj7TdWBwnfTS1FurXUnFWXsVXZkhSp8r4
	01IbGkGdFLKtHC5+ngK2qd/rGpOJNvQbc7VSDJqsef2Xsfe5fQiBP980GVD4LvqBIAgLtxXl3od
	NKVu0KVaFss25u+1fQ/jCXnLBzziJMnHNHu4hIg5FL6dvauMw0Ujq+jDh4WHj8+7FPzm4NGa6rE
	f+aEI9+YzNMDSbQmXxC7vJPFH4ytEmxGdY4C992rVp+u09AqMJ90VEYFFEEbG4wvvk6A7kdY=
X-Received: by 2002:a05:7300:c87:b0:387:435c:c225 with SMTP id 5a478bee46e88-38a72602cfcmr3746762eec.24.1797542945830;
        Thu, 17 Dec 2026 13:29:05 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm24974372eec.13.2026.12.17.13.29.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:29:05 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: "Michael S. Tsirkin" <mst@redhat.com>, 
 Jason Wang <jasowangio@gmail.com>, Yuho Choi <oss.patchbox@gmail.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, virtualization@lists.linux.dev, 
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261215180458.3089298-1-oss.patchbox@gmail.com>
References: <20261215180458.3089298-1-oss.patchbox@gmail.com>
Subject: Re: [PATCH] virtio_blk: set up the queue locks before finding the
 virtqueues
Message-Id: <179754294485.558498.1466614827983601481.b4-ty@b4>
Date: Thu, 17 Dec 2026 14:29:04 -0700
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Tue, 15 Dec 2026 18:03:59 +0000, Yuho Choi wrote:
> init_vq() initializes each queue's lock and records its virtqueue only
> after virtio_find_vqs() returns, but the virtqueues are live inside it,
> and vblk->vqs comes from kmalloc. A device that sends a used
> notification that early (the spec forbids it before DRIVER_OK) makes
> virtblk_done() take an uninitialized spinlock and pass a garbage
> pointer to virtqueue_get_buf().
> 
> [...]

Applied to for-7.5/block, thanks!

[1/1] virtio_blk: set up the queue locks before finding the virtqueues
      commit: e4e0c57b3ba9268862cf8feab23247bc02ef1f75

Best regards,
-- 
Jens Axboe



