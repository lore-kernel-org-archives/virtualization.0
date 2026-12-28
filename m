Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798472445;
	b=ZkC82vBLZJlIM3caLbwCk+sKNInNLLaAjuQwkTt3oITWXFFp6zrElszdJajq49jIGLr/
	 mjOAvZf7HS56L0L9kmSWCPRS3U2ke1hdlQnBOs1y7cfKMvJW/liSuHVaIPV2IykQpboZ6
	 rEZBFPo0cX+7L1EqRxYC3TZ2AZ1c6vfLjKTV8McM+0GZMv1Z18OqzRkXgMz/NJktmdP9g
	 Rs7nijor7gBSPUE7tDuZ/V4uyIF1oQ5EYO5wCSvrEkRU8W1op+3qjgNdKZ2GIjX8aHy0i
	 Z98b+KoP/LC1stTdsvxEBOKE+r2pJQBW460MFrxc5It/Vs3s9wfXKpiKLNLJS6WpMcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798472445;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=cEcMtzZT41BKnGvcG0vowEWUHz0SMmHhGjBNcMgYr7Q=;
	b=AXfylKxCJTPGci6H0PHAmWjaQ3j6zx7NUZ9sVsjDgO8yHHuNKLKFF4LiDd/oQYh0ua5W
	 PxQf2F+laPO+qfxQEj7yDpJrWII8orMUGyUOnJfrqNRcqRdqm9Qq01l2RLoCgXYlJHkin
	 lX6QC4XNNq/YlRAHq8SRCYsawl5yQWH32rJXfF0hP+9GFgx/FVKtRNNbsxwXurIuKs/lM
	 VMHepriaQJUkAGi4oV9CZQZLHNhpyr0hJX2NJl+VR3gxzGSUa+XU7DWpf5fDsugknfw4C
	 arjphDdrbrfVkAm8NgVNEUM8mgm7rJOwavBvfsvGBJYVOTHBpDpirMFQk3bYd1XSp4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ad3wmN+5;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88542606A31F
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 15:40:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88542606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ad3wmN+5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798472441;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=cEcMtzZT41BKnGvcG0vowEWUHz0SMmHhGjBNcMgYr7Q=;
	b=ad3wmN+5qtCtflzENfqWLVI1/ifL4EDtdAkDyJw96OaAsOgCT7/GOUqfKcDInfk2NW2WPz
	6szjrjBapK3R14vSqH8+GsdMzyn7Miwg61QnJe0qrD+gPLNRQOA8JQElV3zF8LlNJIPiDk
	Y/R7UKI+nesQkYbRbrfc11hDtEznmQo=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-632-D_6RIT-YN0-E488j_YbEPQ-1; Mon, 28 Dec 2026 15:40:35 +0000
X-MC-Unique: D_6RIT-YN0-E488j_YbEPQ-1
X-Mimecast-MFC-AGG-ID: D_6RIT-YN0-E488j_YbEPQ_1798472428
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4efeee02543so3402332f8f.1
        for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 07:40:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798472428; x=1799077228;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cEcMtzZT41BKnGvcG0vowEWUHz0SMmHhGjBNcMgYr7Q=;
        b=uHnPQz/K57uYOq03YXPaUYakjCdB6jxWWpDlUlwRFCES3NLvgjt7lhHt0f7kqJY69o
         xjr3S7w4ScSIFd+AzCp5+9SQiHl6jB5miHPt2yeTh/DA+8JXK2yaovcYsc0PaK2k/opD
         b9/PYfhtGJTHZ2IAC8zLLo/SmbhVQQn5u8yQuyNYgHRGJyFMdOdnGHhvs3ilJLELuGYC
         GMVRbVXEOD2nrFX6QpK8EUa1jk4lijExr2Ptwj5op1d4pXxPK+LY3f6+wgMw5KYPCEnZ
         xJAhftfPG5xkFMk1fWoOol2Gk/TycqD8UogOqkxnnsKa1eQED7CoGypoLDZBr9AE/xyJ
         WvrA==
X-Forwarded-Encrypted: i=1; AL+hErFBD3JPcYsy7+jjHx1MOJv9dNmI4B6XwHWSdALGWyo+N8RUZ3of5cJHr4gvfSFzkGcY/18+jdCLsyJaiUbkIQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGZbPjBOP1Z4wGnmQP36Sn9BbXHLhT0U5jauF06bDgqHok1avCA
	c80/FowW2relUkOZqgWHk/RJaDn30vqUTnqjcvl2qd8jNYqEpd6uyZbUyGXWu+ENNjQecHtzQHP
	CJEpUVZx/nu3mDV5ddRG1No/A2/vhx7wOgD8Yw2VN4jeloE7h8YfovUE8OWJyTn7AH+cztuQ4wj
	Xe
X-Gm-Gg: AZFdTZdO1VmlfM4q4xX7Vxu72dKQX1AeQp9c5seT2cprPZ86ElMYexcTTt7JSEK0e6g
	cpmz3qbAlMqOXIXT1zpfDYqePg/3w70Tu4EnMqfrKnqoZ0zuzKNh0s6xg9qvH9mTPtvHriQq/NR
	eI8FjrOlWqGL8BqwB5Yg+s1QwFY57u/z7FQZQOhUHXsVBanKZEaReVbtKEuvuekWNq3LJtiFZi7
	g699glyqtCWdXzfUdbjhAARAh1dRZLFNTZlJg5rK0Fq4cIHyUm9BRxQdcOByS3ALkz4rt/b+vBg
	ELMK8MmZ9ThJ5iAndMZkCHGVDXTz6upS543I14MiuHax9sMQEpfuHdUwUt5q77TaVhjIHua4iDY
	CguT19X4Up1N/BxRuejR/F/avufzTE+2s9nXGT0cba3tV7OuSpph1GrBL
X-Received: by 2002:a5d:6608:0:b0:4e8:f317:f845 with SMTP id ffacd0b85a97d-4f00dc04037mr26648427f8f.23.1798472428499;
        Mon, 28 Dec 2026 07:40:28 -0800 (PST)
X-Received: by 2002:a5d:6608:0:b0:4e8:f317:f845 with SMTP id ffacd0b85a97d-4f00dc04037mr26648393f8f.23.1798472428090;
        Mon, 28 Dec 2026 07:40:28 -0800 (PST)
Received: from redhat.com ([37.168.8.201])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f16fd8fdc8sm2415209f8f.12.2026.12.28.07.40.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 07:40:27 -0800 (PST)
Date: Mon, 28 Dec 2026 16:40:18 +0100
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
Subject: Re: [PATCH v2 2/2] can: virtio: fix virtqueue use before DRIVER_OK
Message-ID: <azKC4sNaUUXhVsKT@redhat.com>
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
X-Mimecast-MFC-PROC-ID: 7_L3louxjejn9AvB4phrp9UpVyInkswTVkHlRbODr6k_1798472428
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Thanks for this!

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

Reviewed-by: Matias Ezequiel Vara Larsen <mvaralar@redhat.com>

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
> 
