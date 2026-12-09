Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827722;
	b=kNpO53NBFW6087aTmIjAEtffc+6gQnKKr88Rd3Zg4nIX/SurYqWCrUrB5I7uRoDdHUvU
	 UJkT7yNTLQgDxU0Bvrh5Dx13L5nF3Dzt52eInNyuXI/oAbkk024xCE6gAbXhEYhpSfFhP
	 euubZXbGrHLP3N6k8yhyJq+40G40s5Rolu2SDcab3q6A8GOcNR9AxT6MOTvDFItji6j6y
	 rCcHOElV7t86ARSgRJJ9dXfYLxzoMjp5rC0v15S/lhqGiOsYyOkOKJzeSUOkENAyrxDAX
	 ki5Ou0Jox9Jj3Lm58XDnvPN57oTvQ0pPvEye1d44wgfYUyCiRHaxEPwgG9CbL+SuHsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827722;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=UZ5RvGbjUM6PxYAR+q5uAuF6e3VkWHnjUNXxD8bqask=;
	b=jHrrR85I6AL23oyWM5qRojAIDgxQ288ecUS79tAFXw0/icBau7weo7rlOioTgXk74vht
	 HWXOtJmamEEh6UOUysUqmrhM0zCsNKyniWlSWZGtHUi2Q1GNiE6SmeTkAz6fDPLwVcbNf
	 9DMf6eHmbelAuHrLyl5k4SQYjH96CPLV4pED4fWiRRYlUcM33+M6jeN4EhsIxUYyhrtPX
	 8IVQ44CXgAwkFuUcRLL5fRAGJVBvsfxOAofxWtSPoJhw1TO1w4ZdIyCQUneB0QC5Cu4Ca
	 8LigiDsGXqpVlGN9BuxiQeB0DfQmnw5Ru0Zx9PA4I4WtN7P1kKXeU0XsBSgs21X+7fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Xn1hDtUW;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FFFF606A33A
	for <virtualization@lists.linux.dev>; Wed,  9 Dec 2026 14:48:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FFFF606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Xn1hDtUW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796827721;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=UZ5RvGbjUM6PxYAR+q5uAuF6e3VkWHnjUNXxD8bqask=;
	b=Xn1hDtUWDZlH+QKCtybM+essn2by7EA7shUNyswSc1tpzlLju3DsXmzS2yqJcT/GbCj2YV
	ygE+Re4EnKNcXzSgHexU0vp99qTmn/JVVRWZ2mYQLogaNwwTiTsdHOTk5GR4z9fijl79uE
	j05YglvIs++4qrHl3HHEMkY9ooSyFHQ=
X-MC-Rep: binary re single
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-346-PwtpIR2GP5eVNMUNJpxM0Q-1; Wed, 9 Dec 2026 14:48:36 +0000
X-MC-Unique: PwtpIR2GP5eVNMUNJpxM0Q-1
X-Mimecast-MFC-AGG-ID: PwtpIR2GP5eVNMUNJpxM0Q_1796827716
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bb67b2c00cso15052805e9.1
        for <virtualization@lists.linux.dev>; Wed, 09 Dec 2026 06:48:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827715; x=1797432515;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UZ5RvGbjUM6PxYAR+q5uAuF6e3VkWHnjUNXxD8bqask=;
        b=AHtA3GGb9Tmy9q6Sjp949XqTpF03jtGetfNSvu1RIqxj/wgBb6uOfMdzG03fsf9pGk
         h13bpp2tbwdUO0/hiY/ibrPGR/Lq2B4SW2+bWiyRP5aT9RUiVVIBT54MSTc6rbxojYhc
         41z5JygNJODbKjLiIOSOU3ErELm6oeNpl+JzfheZQUjXB/2U/yNMGYsagvJz3dYQiDyE
         ylgWeduz5MLool/OP3dyX8bf4UZMYrrGqI0BppSeVHfYYvc3U8KMA1POkm6fxW0sx/RS
         YKJAabrO7EiWT6G8/du0E6SxypteGOSNEB0ie0Pi5UtFkO9an3HnxOEscyTvXxxMexlx
         DnYQ==
X-Forwarded-Encrypted: i=1; AL+hErHiMo6qamm01IDEdn4wXIanVzRdn7NRLsk+uGwa03Pi50PArN0zNnWvm9uJNQeSoWH0St4jPnHfVXzsuF9Wdg==@lists.linux.dev
X-Gm-Message-State: APuU4Z/SKvOqdCsi/1Mi+a/m2X/2QpzBlFOkKkz0jM4rdc+wFKYJNPwN
	oC1saTtJk0Z4guoce9hsg3LYTHo4OdnGORv05QzwUYvoMO4KBkcy0k9WtvpfyKi23wC3wYiPUBX
	+gUR7FpvfELiGYBNRrOWWZ/yIH4aREkn8sz71pgKpwjbhVHE2j+UKOT9zB0bqM0k8v1CM
X-Gm-Gg: AZFdTZcmkDpGVJ9th4j/IfbvTEttBs408FHok1bS1cCbkL1hv2jjKdJ0YZnxW25nODF
	gPZEtYp6acs3MseEb2GyzwSQhuP23JWbTFqnp0+kB2bHD7GAccVIn8HEXyRWHHuauNk6AW2fqlU
	Cu0fVcCSEZx4DcvgECaC4DJhflOOjGw8wiGleAG7FzE4PeQCpeh6Wbk7ZijwGs6p9Dkee+wD5ya
	62CD+SEypTSKQp+O8yVzU0zUoIglKcSd009uMYHYxFQbLkA2xxDyBUmpHzWO+pIqw2wGaWG1QGT
	TEk2pDNjq6T8omo78JBYHwfSDUYkZgh8fuDmq510vtu2Qhx7axJ4YDCELSF7C3E8Zb8AE3RU47G
	BTyARR/d04h7ij4EF8atVojqycFhm956DMrAEG2xl
X-Received: by 2002:a05:600c:354c:b0:4bb:ab2c:67f7 with SMTP id 5b1f17b1804b1-4bc0ed1c1d4mr58569175e9.8.1796827715334;
        Wed, 09 Dec 2026 06:48:35 -0800 (PST)
X-Received: by 2002:a05:600c:354c:b0:4bb:ab2c:67f7 with SMTP id 5b1f17b1804b1-4bc0ed1c1d4mr58568815e9.8.1796827714738;
        Wed, 09 Dec 2026 06:48:34 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11c83dacsm35585895e9.2.2026.12.09.06.48.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:48:34 -0800 (PST)
Date: Wed, 9 Dec 2026 09:48:31 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>
Cc: amit@kernel.org, arnd@arndb.de, gregkh@linuxfoundation.org,
	rusty@rustcorp.com.au, virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] virtio_console: don't leave dangling virtqueues after a
 failed restore
Message-ID: <20261209094812-mutt-send-email-mst@kernel.org>
References: <20261209071029.1626-1-zhaimingbing@cmss.chinamobile.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261209071029.1626-1-zhaimingbing@cmss.chinamobile.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: tfJe_X6IDJyHsO86ZuBIsxlOXvdqeLAg5zDIlrEKHis_1796827716
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 09, 2026 at 03:10:29PM +0800, Mingbing Zhai wrote:
> virtcons_freeze() tears down the virtqueues with remove_vqs(), but the
> ports and the portdev keep their queue pointers.  When
> virtcons_restore() then fails in init_vqs(), the driver stays bound and
> the pointers keep referencing the freed queues: closing a port sends a
> control message through portdev->c_ovq, unbinding the device drains the
> queues again through get_inbuf() and reclaim_consumed_buffers(), and
> remove_vqs() itself is called a second time, freeing portdev->in_vqs and
> portdev->out_vqs again.
> 
> Clear the queue pointers along with the teardown, make remove_vqs() a
> no-op once the queues are gone, and let the buffer paths return empty
> instead of touching a freed queue.
> 
> Fixes: 2b8f41d84699 ("virtio: console: Add freeze and restore handlers to support S4")
> Cc: stable@vger.kernel.org
> Signed-off-by: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>

Quite intrusive.  A simpler way to handle this?

> ---
>  drivers/char/virtio_console.c | 32 +++++++++++++++++++++++++++-----
>  1 file changed, 27 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/char/virtio_console.c b/drivers/char/virtio_console.c
> index b1b1aaf43e07e..4c3aba0b82b3b 100644
> --- a/drivers/char/virtio_console.c
> +++ b/drivers/char/virtio_console.c
> @@ -478,6 +478,8 @@ static struct port_buffer *get_inbuf(struct port *port)
>  	if (port->inbuf)
>  		return port->inbuf;
>  
> +	if (!port->in_vq)
> +		return NULL;
>  	buf = virtqueue_get_buf(port->in_vq, &len);
>  	if (buf) {
>  		buf->len = min_t(size_t, len, buf->size);
> @@ -559,6 +561,9 @@ static ssize_t __send_control_msg(struct ports_device *portdev, u32 port_id,
>  	if (!use_multiport(portdev))
>  		return 0;
>  
> +	if (!portdev->c_ovq)
> +		return 0;
> +
>  	vq = portdev->c_ovq;
>  
>  	spin_lock(&portdev->c_ovq_lock);
> @@ -600,6 +605,8 @@ static void reclaim_consumed_buffers(struct port *port)
>  		/* Device has been unplugged.  vqs are already gone. */
>  		return;
>  	}
> +	if (!port->out_vq)
> +		return;
>  	while ((buf = virtqueue_get_buf(port->out_vq, &len))) {
>  		free_buf(buf, false);
>  		port->outvq_full = false;
> @@ -1193,7 +1200,8 @@ static ssize_t get_chars(u32 vtermno, u8 *buf, size_t count)
>  		return -EPIPE;
>  
>  	/* If we don't have an input queue yet, we can't get input. */
> -	BUG_ON(!port->in_vq);
> +	if (!port->in_vq)
> +		return -EPIPE;
>  
>  	return fill_readbuf(port, (__force u8 __user *)buf, count, false);
>  }
> @@ -1955,6 +1963,9 @@ static void remove_vqs(struct ports_device *portdev)
>  	struct virtqueue *vq;
>  	bool multiport = use_multiport(portdev);
>  
> +	if (!portdev->in_vqs)
> +		return;
> +
>  	virtio_device_for_each_vq(portdev->vdev, vq) {
>  		struct port_buffer *buf;
>  		unsigned int len;
> @@ -1980,6 +1991,8 @@ static void remove_vqs(struct ports_device *portdev)
>  	portdev->vdev->config->del_vqs(portdev->vdev);
>  	kfree(portdev->in_vqs);
>  	kfree(portdev->out_vqs);
> +	portdev->in_vqs = NULL;
> +	portdev->out_vqs = NULL;
>  }
>  
>  static void virtcons_remove(struct virtio_device *vdev)
> @@ -2203,7 +2216,7 @@ static int virtcons_freeze(struct virtio_device *vdev)
>  
>  	virtio_reset_device(vdev);
>  
> -	if (use_multiport(portdev))
> +	if (portdev->c_ivq && use_multiport(portdev))
>  		virtqueue_disable_cb(portdev->c_ivq);
>  	cancel_work_sync(&portdev->control_work);
>  	cancel_work_sync(&portdev->config_work);
> @@ -2211,12 +2224,14 @@ static int virtcons_freeze(struct virtio_device *vdev)
>  	 * Once more: if control_work_handler() was running, it would
>  	 * enable the cb as the last step.
>  	 */
> -	if (use_multiport(portdev))
> +	if (portdev->c_ivq && use_multiport(portdev))
>  		virtqueue_disable_cb(portdev->c_ivq);
>  
>  	list_for_each_entry(port, &portdev->ports, list) {
> -		virtqueue_disable_cb(port->in_vq);
> -		virtqueue_disable_cb(port->out_vq);
> +		if (port->in_vq) {
> +			virtqueue_disable_cb(port->in_vq);
> +			virtqueue_disable_cb(port->out_vq);
> +		}
>  		/*
>  		 * We'll ask the host later if the new invocation has
>  		 * the port opened or closed.
> @@ -2226,6 +2241,13 @@ static int virtcons_freeze(struct virtio_device *vdev)
>  	}
>  	remove_vqs(portdev);
>  
> +	list_for_each_entry(port, &portdev->ports, list) {
> +		port->in_vq = NULL;
> +		port->out_vq = NULL;
> +	}
> +	portdev->c_ivq = NULL;
> +	portdev->c_ovq = NULL;
> +
>  	return 0;
>  }
>  
> -- 
> 2.43.0
> 
> 
