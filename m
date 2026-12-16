Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444079;
	b=g67QMMoKhQEBXq++EjwSdgdAyOzL7A8dhitNGhYZdmXcMblyFUX//lTz3ta4EPSVNaPe
	 nXkowA4bAm2SDo6bNxRU8zCL9jvToihxNB674LKCUz1WUoo50qOPgRfLpNf67Q0cX3bMe
	 0vIg+rTiG2sKqcBXuF1x3BWNOfJmDHP37vgSwjguA9+RXRLGrvN5CGj8MqukmyH6opjHM
	 9vA6hPrPe1SYsWotI6nuNokLNoIEkj4S7xxObwLTB9mP81d87yuqe1LhndFW67cavU84K
	 E+kZ6ynvXApc6jMrIxBgBrYEimqhG3rKX3wPme0023h3YuJ2c4AXab1qsBJ5hEEgG0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444079;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=qVQ2bJNDUfMi6B+Uqhh9hy9hLa31JcZdMdyL40T+57U=;
	b=EFJ4sRQ6dx8O7vTBICPk61aG+lSnUXSDEzg8EA3egcwSrkQnF07d/gFllJmfmnwu4XBM
	 O3RqcDjqrN00veFWQEJ1V/CqN/avwUSjfwpyoetDueobAjqrCSbEa4q3zURTpXZERXoOI
	 TYO8jl1K5zRdjl0SqBKymvfStSW/72X4lNcXPmYOXnjF9f5tsJkprOxt+jx5f1TZVhqeK
	 NrVFzE9AYtbgd0bVgxcOgvm+iL5R+pYHtKFEegoHOiQU0tLyr4uHM3x4mFx6SdbSL8G6n
	 k0H62CDDMycdBg3s41/HFMq7xnTqPpxzQTxMZBYIV68ZrmeL89ghtlipo1I8zaaUluw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=b7ouzyOG;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10B50606A32F
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 18:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10B50606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=b7ouzyOG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797444076;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qVQ2bJNDUfMi6B+Uqhh9hy9hLa31JcZdMdyL40T+57U=;
	b=b7ouzyOGMhk5krSzqEHmEszUsCSZOLOdzXBhl7FcTP84e/OBjA07fMkGOUPIVwtH5d7OPC
	brgYsF3gGwhOOKE309fB16ND4iEaRi6o5WC/Ynmw7ZknNMJgKeXH//t1kIMo1fGjSICuNf
	QIDxU5RvLlLEBmwJlpafuirfjSWDQdo=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-627-jmwycTeoPvK6R4gqCNSW2w-1; Wed, 16 Dec 2026 18:01:14 +0000
X-MC-Unique: jmwycTeoPvK6R4gqCNSW2w-1
X-Mimecast-MFC-AGG-ID: jmwycTeoPvK6R4gqCNSW2w_1797444073
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-48e1d839ddaso1525813f8f.3
        for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 10:01:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797444073; x=1798048873;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qVQ2bJNDUfMi6B+Uqhh9hy9hLa31JcZdMdyL40T+57U=;
        b=p1VED5dcc6x8zj4y5LPKmlyt5WrL2fyhszoqBIp5vxCdPQthDMHI/07GbwAnzkxgNP
         RkDv3ScOVYLxrFPxoPsYcFaIedvoRzwLtal7w+TX7fRCmAQVh5/HfQkbHsayFhhPpwLQ
         GiQcJG455tFagPuZCHVKH+Ls52Xilm9AoZj6ZzNz3czqTU3U4LzJ6yB2T7tL/RhfFFhv
         e8AQ8wJ0COCd2sdmOVrCVaN82zLvU5YUAX3IrhY8aDxf1/IODVHWHfYax8wjN+GZvp9T
         egEJAmIY8GMHPuuqn7zuaJvZM13IRNyNwK6HA3hienLBS6PlUfa0mNy12DiimYyS/W2T
         J+kQ==
X-Forwarded-Encrypted: i=1; AL+hErG17CjIlEdXEyQ+NiO6y7YF8FcgV4QGlhzGLfZuu7VMkzrVVK9pNfSIj5ZJiFn2mgROJBxFU42ABf1bykGJTQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFOResCKoqyJAU30vE4OvgqhiQ7E1N/gc8TBKcXG16/f+o8wT6Q
	qBE5rQh7L6qsDHeh0wFEokvGASVj1vJ9vI24GD9GVIs/OykpJAy9Js8hTYyb0IFC9F7f/IBAxiI
	ssiJjA9stJVLQ/AuVYoQ+XFFSZ3hoyAWXFDIyeQC1X9WSYmcNoacGOJCxAcxdEKV9zJP7UsvIv/
	ik
X-Gm-Gg: AZFdTZc3SZ8ZnrsppwIcBPeySjDXmH73yE40mICdW4ujjiz1p+WSgjYOMsS2rJ24lHH
	yCP13k842VXgzRB0StgVUDlOkM9jM1gr+698n58pKzTOEi9wIA9QZ+MO7yhSZzexgnk5o2XAx7t
	Gx1kVVDl0lR0Xe7nKGowf4TShCdKe5aSSRt8uugb5r7n87yAKlBjpbkLNBm9eCgu3zbx8AHfydJ
	HMHi/FR/JC7BC1gyCyIg9CUWNvBZDyo1dCPykgzdePH73mTCsHOKZ3s0E1tOjHn+ayF6OzwDmkb
	V27zGEXFNEh/adjT3Td4fkJ2QeGgikYLpyL9JHvMLM7w4cFsB9fH3sKfwRQmUVPY+prXjRunaLU
	AA4zR7wq8bXTKidIJqIbtsYrHPA7BQHVJuqIZWr4nWV0TFs3nad15
X-Received: by 2002:a5d:584b:0:b0:4e1:af87:644e with SMTP id ffacd0b85a97d-4ea58d32872mr6974931f8f.1.1797444072810;
        Wed, 16 Dec 2026 10:01:12 -0800 (PST)
X-Received: by 2002:a5d:584b:0:b0:4e1:af87:644e with SMTP id ffacd0b85a97d-4ea58d32872mr6974830f8f.1.1797444072116;
        Wed, 16 Dec 2026 10:01:12 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5d4cdsm6990469f8f.31.2026.12.16.10.01.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:01:11 -0800 (PST)
Date: Wed, 16 Dec 2026 13:01:08 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Elkin Cruz <elkin@google.com>
Cc: Harald Mommer <harald.mommer@oss.qualcomm.com>,
	Matias Ezequiel Vara Larsen <mvaralar@redhat.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	virtualization@lists.linux.dev, linux-can@vger.kernel.org,
	llvm@lists.linux.dev, irogers@google.com,
	linux-kernel@vger.kernel.org, kuba@kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] can: virtio: clear vqs[] on error and reset device in
 del_vq()
Message-ID: <20261216125638-mutt-send-email-mst@kernel.org>
References: <20261216175511.99239-1-elkin@google.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261216175511.99239-1-elkin@google.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: jtPZ6fSmzLnUqPTm_a0pLNfx_FZsnRZN9GrBmWsg_Ik_1797444073
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 16, 2026 at 05:55:10PM +0000, Elkin Cruz wrote:
> virtio_find_vqs() makes no guarantees about the contents of the vqs[]
> array when it fails: transports such as virtio_pci can leave an
> ERR_PTR() or freed virtqueue pointer in priv->vqs[] on partial setup
> failure.
> 
> If virtio_can_find_vqs() fails during virtio_can_restore(), the device
> remains bound while priv->vqs[VIRTIO_CAN_QUEUE_TX] is non-NULL. A
> subsequent virtio_can_remove() or virtio_can_freeze() calls
> virtio_can_del_vq(), bypasses its `if (!vq)` guard, and passes the
> ERR_PTR() or dangling virtqueue pointer to virtqueue_detach_unused_buf().
> 
> Clear priv->vqs[] when virtio_find_vqs() fails, matching the cleanup in
> virtio_can_del_vq(). Also move virtio_reset_device(vdev) ahead of the
> `if (!vq)` return in virtio_can_del_vq() so a subsequent unbind after
> any failed restore (whether in virtio_can_find_vqs(), devm_krealloc(),
> or virtio_can_open(), after virtio_device_restore_priv() sets
> VIRTIO_CONFIG_S_FAILED) still resets the device before
> virtio_dev_remove() checks WARN_ON_ONCE(dev->config->get_status(dev)).



Please rewrite commit log yourself. I just can't read this style
extremely verbose and skipping important detail.
Format to follow:

	Currently ABC this is a problem if DEF because GHI but JKL as a result
	MNO. To fix this do PQR as a result STU.


> Fixes: 083082a4e6d8 ("can: virtio: Add virtio CAN driver")
> Cc: stable@vger.kernel.org
> Suggested-by: Michael S. Tsirkin <mst@redhat.com>
> Signed-off-by: Elkin Cruz <elkin@google.com>
> ---
> 
> Changes in v2:
> - Move virtio_reset_device(vdev) ahead of the `if (!vq)` check in
>   virtio_can_del_vq() so unbinding after a failed restore (find_vqs,
>   devm_krealloc, or virtio_can_open) resets the device before
>   virtio_dev_remove() checks WARN_ON_ONCE(dev->config->get_status(dev)),
>   per netdev Sashiko+Claude review.
> - Rebase onto next-20261215.
> 
> v1: https://lore.kernel.org/r/20261214224801.2508494-1-elkin@google.com
> 
> I am trying out new Clang static analysis checks for kernel bug
> classes, and they flagged this code as possibly buggy. The findings
> were triaged/fixed and commit descriptions were drafted with help of AI,
> then checked against linux-next (not runtime-tested on hardware).
> 
> Thanks,
> Elkin
> 
>  drivers/net/can/virtio_can.c | 15 ++++++++++-----
>  1 file changed, 10 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/net/can/virtio_can.c b/drivers/net/can/virtio_can.c
> index f67d0bf09681..2326b9bf4813 100644
> --- a/drivers/net/can/virtio_can.c
> +++ b/drivers/net/can/virtio_can.c
> @@ -778,10 +778,15 @@ static int virtio_can_find_vqs(struct virtio_can_priv *priv)
>  		{ "can-rx", virtio_can_rx_intr },
>  		{ "can-state-ctrl", virtio_can_control_intr },
>  	};
> +	int err;
>  
>  	/* Find the queues. */
> -	return virtio_find_vqs(priv->vdev, VIRTIO_CAN_QUEUE_COUNT, priv->vqs,
> -			       vqs_info, NULL);
> +	err = virtio_find_vqs(priv->vdev, VIRTIO_CAN_QUEUE_COUNT, priv->vqs,
> +			      vqs_info, NULL);

so init directly with the declaration?

> +	if (err)
> +		memset(priv->vqs, 0, sizeof(priv->vqs));
> +
> +	return err;
>  }
>  
>  /* Function must not be called before virtio_can_find_vqs() has been run */
> @@ -792,12 +797,12 @@ static void virtio_can_del_vq(struct virtio_device *vdev)
>  	struct virtio_can_tx *can_tx_msg;
>  	int q;
>  
> -	if (!vq)
> -		return;
> -
>  	/* Reset the device */
>  	virtio_reset_device(vdev);
>  
> +	if (!vq)
> +		return;
> +
>  	/* From here we have dead silence from the device side so no locks
>  	 * are needed to protect against device side events.
>  	 */
> -- 
> 2.98.0.rc1.299.g237ac43ce3-goog
> 
