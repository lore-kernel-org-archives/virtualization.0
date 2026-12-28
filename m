Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474789;
	b=eaJ5aYymRgYysLipVfhR3akYt0mb83+cns8MaVEWCGOr9o5rjVCPdqQ+OgbaMKrO1usb
	 XSPjU8IJFKTMtFkX/V/v7e70xMd/4WgG6LvL4mCOOV+hBhIxlXL604ieKUvb+O6Tqu2kp
	 8i+jgHUUQrbK7n/deTxncNkpmdAESkmXzlBfjY1ec8hO31BXmre1gBITzZoCyecOjfjCK
	 qYA+ZGkSm46Q7hGCzNHOnNPIsBG8d8NgVn6TztIkDzy0Z9OZzFAQk07kWP6iBgOnp8PHU
	 bKwfAez353J1qZWyAx3dQc8UHdQCekEU/3biwmc2HyfahqvIY/voBmqYxya6CBAj1UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474789;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=JVhipFqHBvqPKUupFrTQpNY+kbdf1V29ufJ+UpwwSvU=;
	b=XFNosTyzkkjnT8b0bqty/laO6zgeeYgdAtkmQlcomPGpTmTUAPsf3tXKFBW5R1ckUaXM
	 Z+D6CTyxWgL6eDX+1nF/lqHBMAp9VflSXXU0ykWeiyp2ED/CotzOUuz2psu3R6MxROBex
	 YkPgL2X9mBSqeU8nrzNJ8QzojN2+ojvpaOVLp9esbG236NSoB1ByDbB+5sLohvz0qSSll
	 hS2lo3k1j0hoyLO6YQHtruOlHP4Lcp31icqFyzSOPnIsIyPib2NBzP7CfGulxgOS6NGaG
	 QcB/HE/ZJaldRO26jZ0oi+D31/R78slvpgPbGLBx1FDdPgPuXWi0vZFd/pCO/EYGDiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="RdHGy/oh";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ECA6606A68B
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 16:19:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ECA6606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RdHGy/oh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798474787;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=JVhipFqHBvqPKUupFrTQpNY+kbdf1V29ufJ+UpwwSvU=;
	b=RdHGy/ohzl2HIItUvraSFr3+uCPg1j3a6kfvrU16owgoG6JDqBmFIvXSNfmCBiYYReZj6b
	vNVLy/MPlAE7YJVc4uTUWzfFHQETc95JBCcECqkpNHMLIUE59H4VgMT8h/LdCrUdyIS2+l
	Wm4QYXPDgbI7VTNigEvpgqVbeYzF6/g=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-318-cMY4dtDbM4G-HTa_Hh1voQ-1; Mon, 28 Dec 2026 16:19:44 +0000
X-MC-Unique: cMY4dtDbM4G-HTa_Hh1voQ-1
X-Mimecast-MFC-AGG-ID: cMY4dtDbM4G-HTa_Hh1voQ_1798474783
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bc1a133e70so33307395e9.1
        for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 08:19:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798474783; x=1799079583;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JVhipFqHBvqPKUupFrTQpNY+kbdf1V29ufJ+UpwwSvU=;
        b=Wc0L3EB3Zfta7XcIbq6QcrYwSJWr7J+oTkezSK1VXb61dxpWKaA20RWra/JXgNvw05
         vCTOgiMMXH9/jLNQPHGf8JZwQI+uZXLAlHqBzaQrtKwwu/lEus5Ea5jHJEmRhHKXF+mk
         vWt/7KFWCTjRr2240coq1+opGvXq1g0QtYAsr2HK20FVmk8+b5ZAj0yj3KT33Cy9QrY1
         8ylu3OVYy3y1oCfYC3SkgEo5GC/cKNEek9PbrK3BubtXzHr3AM5a8MUjKLACdfVdQXMd
         I25YzXVrbJOu0GezU+Sugd1l/TN1zkGMDHzjfi0Dy3NMYuJ4j5p+80RFxPAulDsuvx9D
         86kQ==
X-Forwarded-Encrypted: i=1; AL+hErGhyioyj4kiOjoTQRr8L6CB9994YP6lY5or3imzSkk47gONP6dCSXVzNF7lj+d6CPmPcUpl2dbIlwgrSvz/tw==@lists.linux.dev
X-Gm-Message-State: AB4q+uG/RrNSoJwKkq3wZ/51SLSUDHPvSXI4H1XtlfaKdu0ZROclFKH1
	+ePUFjdHQnG5/WsJRTB5Jy6975TkBYZ3LIRazQkdI5D4BKCW+7TmEHTt+LlKVQcIbdfEbVi3srL
	FmrNHqhx8eJ1ydsS6+pZ3iERxgYrHJVFNPX40HH3tdeCR22kZC1BTi5ajsRfQMcGcdYH0o/yukI
	Nu
X-Gm-Gg: AZFdTZcI+450AEOq9zU07J9qzUGRsbfZBt5AIMFH5zY3230ig/Pa+GHPoPVqQrUCO6I
	+cl6wjVGPExnpu33RnLbMLLR7YrYzD4lh7unKfz8R9wt53JtVnGTipxvRirbAGh2uU++lXxGeG0
	9gw17XgM2a6+CRQtZNkjsJRr51obcZvKYMPjrE04KQU96Xa04xeUQJCfjI7jyjd7TU0V26FIU2R
	wPaJkern/aHDkq5/4ADQUR4Kk63km4xKQMYR3cFcW/wSJV9ch+ryabT8Aat/HFlHVzvEPNeKcv3
	ELAn1q/qFiiOuoqBZ0c1c8PP3CS213tXiaLHi+H8yut6VfWbnNLXpwvihZw9ioSQOz6qGaiZoWH
	DqlC/m20bdfjHChwvBrVEu7G1Xdt8KV/pjyxAoFWiCfPfWbyXmsup6up+
X-Received: by 2002:a05:600c:6995:b0:4bd:a1a5:4503 with SMTP id 5b1f17b1804b1-4bdcf80943bmr319551465e9.0.1798474783424;
        Mon, 28 Dec 2026 08:19:43 -0800 (PST)
X-Received: by 2002:a05:600c:6995:b0:4bd:a1a5:4503 with SMTP id 5b1f17b1804b1-4bdcf80943bmr319551135e9.0.1798474783039;
        Mon, 28 Dec 2026 08:19:43 -0800 (PST)
Received: from redhat.com ([37.168.8.201])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm565918685e9.1.2026.12.28.08.19.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 08:19:42 -0800 (PST)
Date: Mon, 28 Dec 2026 17:19:34 +0100
From: Matias Ezequiel Vara Larsen <mvaralar@redhat.com>
To: forfortuna@naver.com
Cc: Harald Mommer <harald.mommer@oss.qualcomm.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Mikhail Golubev-Ciuchea <mikhail.golubev-ciuchea@oss.qualcomm.com>,
	Francesco Valla <francesco@valla.it>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	virtualization@lists.linux.dev, linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org, Jason Wang <jasowangio@gmail.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] can: virtio: fix RX/TX stall on interrupt before
 NAPI is enabled
Message-ID: <azKMFvd95rdGxv_u@redhat.com>
References: <20261120-virtio-can-ready-v2-0-0defda2af8cb@naver.com>
 <20261120-virtio-can-ready-v2-1-0defda2af8cb@naver.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261120-virtio-can-ready-v2-1-0defda2af8cb@naver.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: GW8W6-wEaigjF8XxqCWAnGrF4NEDlx_jHBvmNUC4SyY_1798474783
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Fri, Nov 20, 2026 at 03:56:03PM +0900, Seonghyeon Lim via B4 Relay wrote:
> From: Seonghyeon Lim <forfortuna@naver.com>
> 
> virtio_can_open() sends the START command before it enables NAPI. Once
> the device has started, an RX or TX interrupt can arrive in between.
> The interrupt handler then disables the virtqueue callback and calls
> napi_schedule(), which does nothing because NAPI is still disabled.
> napi_enable() does not schedule a poll either, and only the poll
> function re-enables the callback, so the queue can stall until the
> device happens to send another interrupt.
> 
> Schedule NAPI once after napi_enable(), as virtio-net does in
> virtnet_napi_do_enable(). This processes buffers that are already used
> and re-enables the callback.
> 
> Fixes: 083082a4e6d8 ("can: virtio: Add virtio CAN driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Seonghyeon Lim <forfortuna@naver.com>
> ---

Reviewed-by: Matias Ezequiel Vara Larsen <mvaralar@redhat.com> 

>  drivers/net/can/virtio_can.c | 13 +++++++++++++
>  1 file changed, 13 insertions(+)
> 
> diff --git a/drivers/net/can/virtio_can.c b/drivers/net/can/virtio_can.c
> index f67d0bf09681..9055d7e43235 100644
> --- a/drivers/net/can/virtio_can.c
> +++ b/drivers/net/can/virtio_can.c
> @@ -116,6 +116,19 @@ static void virtio_can_napi_enable(struct virtio_can_priv *priv)
>  	if (!priv->napi_active) {
>  		napi_enable(&priv->napi);
>  		napi_enable(&priv->napi_tx);
> +
> +		/* An interrupt that arrived while NAPI was disabled has
> +		 * disabled the virtqueue callback but could not schedule
> +		 * NAPI, so no further interrupt may come. Schedule NAPI once
> +		 * to process pending buffers and re-enable the callback.
> +		 */
> +		local_bh_disable();
> +		virtqueue_napi_schedule(&priv->napi,
> +					priv->vqs[VIRTIO_CAN_QUEUE_RX]);
> +		virtqueue_napi_schedule(&priv->napi_tx,
> +					priv->vqs[VIRTIO_CAN_QUEUE_TX]);
> +		local_bh_enable();
> +
>  		priv->napi_active = true;
>  	}
>  }
> 
> -- 
> 2.43.0
> 
> 
