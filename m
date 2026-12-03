Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287697;
	b=38h9iUJIKJpjGW2t2aN2xxl9hUTW71UuevpztjVtt93JBTeOVsFgckliucT6TNMghan/
	 Rq5Mc9+agzDFHeFdeoIsS1HPy+489dI0bUFTGce+83iFv5n4psCs1sChquxoOt2XaWwjD
	 CTrrv7op8UVRcYGbWjYRY/uKU4PVTWodpk0MbUNZG9XRcnG2pqcKoSalx/K7Tbu9WzdCY
	 xhXi29jJRY3XTtKbozXR41PnuM1DY0Dlld4RyMGXopebqv4hk0gMLjKhCAbPHrwBtO5w0
	 0/iMrdBQusauThPyrqjCS3FA8mT/eS9JhIjHV6r/ksTaj8DL8BiM2KitHf4LlsGQ0Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287697;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=z/3I5BzNlMe6DfT3rFBIADki47Re3waPREVo+9CV0ek=;
	b=kUb5oguQ9tgVKDFBL0MCL9yKjJtG3vVNAxWNR0LTw6q0zvQycYIjtUbGSXPDjJsuXJ6A
	 V9WT1RbVa7t/JgUjD2LDl7ThYSBHapGpqNmeAYUxL9wJHSltilQAgL02XE1fMj0CG8COD
	 VZ40LyWwBkwdHmT8EzDE02xm6Iv6LlfRJFrsTV2Z6EZ03F21feYn2pd5EFUxLEmKZoWXF
	 b2EYTPjsIJLMnhFhB9xQANLincAjjxkOHZb4rfN1eI2rKaML2pURR/smXvuikxq/0IS+n
	 iMR/GCyM9sVmMA1M2ClQwnE9bDgQDur2R4TGsNC7t4UuVkCJtgkR2P8L+32UZ18UomA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MrEnMtvD;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B48E606A32C
	for <virtualization@lists.linux.dev>; Thu,  3 Dec 2026 08:48:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B48E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MrEnMtvD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796287695;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=z/3I5BzNlMe6DfT3rFBIADki47Re3waPREVo+9CV0ek=;
	b=MrEnMtvDG9HTYQSMrCIRgPbmQbb+XaG394lYxMfrn50XCZ7cSuq/YGfM6uqXBsibYk3k+l
	D6xtfkhI2K9oxtE2Pt/mKFksIaIZnJcOn/T06+peFsapNfHD6ECKFxgb3GK0cjD15eG8TF
	bYax2jLEQ4BvWx0wQGRHZYqN84Ns/Es=
X-MC-Rep: binary re single
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-345-h2CvkR5UPaeo_ib3mYrtLQ-1; Thu, 3 Dec 2026 08:48:14 +0000
X-MC-Unique: h2CvkR5UPaeo_ib3mYrtLQ-1
X-Mimecast-MFC-AGG-ID: h2CvkR5UPaeo_ib3mYrtLQ_1796287693
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bb9379a835so78937285e9.3
        for <virtualization@lists.linux.dev>; Thu, 03 Dec 2026 00:48:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287693; x=1796892493;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z/3I5BzNlMe6DfT3rFBIADki47Re3waPREVo+9CV0ek=;
        b=2RGiIeEJcj93bcRk4mh+EfhD3uWfsKKYGN7mfNaReE6X2VANKpBFjwNl/2V9MnFU8J
         19g9Wp1n+Vke3v9eRczzs7z5GWYpKBCwlLPaJ5ygiWpxyW1gb25cWMd99DkmRbkzfv+i
         iTTJDy+H3RshPy1HprWR5emqHgd7sgthxNejK42IZIQtYK2LCpxisU8s/est373XcsCH
         gU+IGy2VFPBEcJAxKdXgds6JdxpbFBZamOGCWy2DZOIdSTJiL7wn94ClLXZssSKROL4j
         hQ5fEGfm5fWtF4m8a0lac/Pn8kxJ0n/ezmrrMjXpeJojRQv4FG6L6r7fMJ8h9hKbNmk3
         YBHg==
X-Forwarded-Encrypted: i=1; AL+hErHTKGgLyf5HsFi+LogdxpkUL0dR74YBOvX1DqA2sxpxrOopidnyS5enOmSkAE+xnZ7KJffvE0UCPGjMyo/cZQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8Ad1TGExqrWHT2AMZHLRH596vQ2C5qBeK2FM8aKvwH6CATF2oQ
	bbTnOKzKNxxZGvurkvyefzOp9ZEbmGlfbRMITSxbaUg1TzLBA6gQ0KQpVTMQtoc2Xsgw/qmYDxI
	0clfb5Z5zKRDxLToNk+S9zzTc3qN91zxwL9zcWGyWtLIooaPQw4E4LK7jy/d5kqIBvsgpwrR9YO
	YN
X-Gm-Gg: AZFdTZcRP+OhDT8I6fn0FfjCVv9P6Sr1kR4/F/P7R6S1HHw4cJuThvCAfEz0+TZi8WT
	sppSf77da0BdfRutRsHDBG1188DuZizlUiTo9cJtzoqfjtAG5bp862nSpFDTYhDNDCcRoKsNK1S
	4x0zVy33NR7EqlYq0btC/PsbGbY+fOwN9VxqmRStBAiDL8ODDnD+ddlt2w7rQ+uO+4uHfiaBsW4
	35mZO9xvHyo4NfFDUpjEZK8GIIp/yKp8YJm40aBQqD1yOhWnXMUoHzPnPuEpas3t20NdUTvH/1j
	eh/dYdZ/xcmLLCExUEFfb83EVfO+3mP1+xG5qqxmD09ye2zxlOpfa5iZx9zolc6tTLlzut6GrAA
	CT3Uwl9LcZu+4iVLvf/Gx8iI597fQXSiTZom8LHF2qw==
X-Received: by 2002:a05:600c:8b83:b0:4a3:59c9:a747 with SMTP id 5b1f17b1804b1-4bb8880642cmr804708945e9.17.1796287692202;
        Thu, 03 Dec 2026 00:48:12 -0800 (PST)
X-Received: by 2002:a05:600c:8b83:b0:4a3:59c9:a747 with SMTP id 5b1f17b1804b1-4bb8880642cmr804708225e9.17.1796287691613;
        Thu, 03 Dec 2026 00:48:11 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:153a:4c00:6468:7acf:febf:a046])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906635c7sm805296885e9.2.2026.12.03.00.48.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:48:10 -0800 (PST)
Date: Thu, 3 Dec 2026 03:48:07 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: forfortuna@naver.com
Cc: Harald Mommer <harald.mommer@oss.qualcomm.com>,
	Matias Ezequiel Vara Larsen <mvaralar@redhat.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Mikhail Golubev-Ciuchea <mikhail.golubev-ciuchea@oss.qualcomm.com>,
	Francesco Valla <francesco@valla.it>,
	virtualization@lists.linux.dev, linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org, Jason Wang <jasowangio@gmail.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] can: virtio: fix virtqueue use before DRIVER_OK
Message-ID: <20261203033538-mutt-send-email-mst@kernel.org>
References: <20261120-virtio-can-ready-v2-0-0defda2af8cb@naver.com>
 <20261120-virtio-can-ready-v2-2-0defda2af8cb@naver.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261120-virtio-can-ready-v2-2-0defda2af8cb@naver.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: yDcpkikqWLuuJ59DWhG0thChd-THidr_-eHR5iRksdU_1796287693
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Fri, Nov 20, 2026 at 03:56:04PM +0900, Seonghyeon Lim via B4 Relay wrote:
> From: Seonghyeon Lim <forfortuna@naver.com>
> 
> virtio_can_probe() and virtio_can_restore() fill the RX virtqueue and
> kick it before the device is set DRIVER_OK. The virtio specification
> does not allow the driver to notify the device before DRIVER_OK.
> 
> In restore, if the interface was up, virtio_can_open() then sends a
> START control message and waits for the reply. DRIVER_OK is only set
> by the virtio core after restore returns, so the device may never
> handle the request and the wait never completes, which hangs system
> resume:
> 
>   task:kworker/u4:5 state:D
>   Workqueue: async async_run_entry_fn
>   Call Trace:
>    __wait_for_common
>    virtio_can_send_ctrl_msg
>    virtio_can_open
>    virtio_can_restore
>    virtio_device_restore_priv
>    dpm_run_callback
>    device_resume
> 
> In probe, an ndo_open() right after register_candev() can likewise
> send the START message before DRIVER_OK.
> 
> Call virtio_device_ready() before the first virtqueue use in both
> probe and restore, as virtio-net does. Config change callbacks are
> still deferred by the virtio core until probe or restore returns, and
> virtqueue callbacks that arrive before NAPI is enabled are handled in
> virtio_can_napi_enable().
> 
> Fixes: 083082a4e6d8 ("can: virtio: Add virtio CAN driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Seonghyeon Lim <forfortuna@naver.com>
> ---
>  drivers/net/can/virtio_can.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/drivers/net/can/virtio_can.c b/drivers/net/can/virtio_can.c
> index 9055d7e43235..549e8d789d74 100644
> --- a/drivers/net/can/virtio_can.c
> +++ b/drivers/net/can/virtio_can.c
> @@ -925,6 +925,9 @@ static int virtio_can_probe(struct virtio_device *vdev)
>  		err = -ENOMEM;
>  		goto on_failure;
>  	}
> +
> +	virtio_device_ready(vdev);
> +
>  	virtio_can_populate_rx_vq(vdev);
>  
>  	err = register_virtio_can_dev(dev);


But this means device is now enabled on register failure.
You have to reset it on failure then.


> @@ -979,6 +982,9 @@ static int __maybe_unused virtio_can_restore(struct virtio_device *vdev)
>  		virtio_can_del_vq(vdev);
>  		return -ENOMEM;
>  	}
> +
> +	virtio_device_ready(vdev);
> +
>  	virtio_can_populate_rx_vq(vdev);
>  
>  	if (netif_running(ndev)) {
> 
> -- 
> 2.43.0
> 
