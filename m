Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319452;
	b=xAPnBFT7vJaXzUyZbCrDQBEuInChyEZdUoaMtQrQ42FavTkEJs8JJS4YmG2AViTrnTGV
	 XrzM8SMJe7sZ3SwJaiCEkyqlFXFwHb0WFWr/kdgmyUDPfGKMLLZi/wvwIVR+xOI6+lNkN
	 C1BxdkHP7SXSra3jpY9xoz/u52MmUMFFcZFb2yFPkeJkrqBqz6rJpWnmAuOPCSzeQB+dI
	 5Gvc5PC2IOgABbxCJqN4W7bbVWW336qLlh0XDjKeJki/sfhQKcfDof3HvCygoSdE0lJ4y
	 qk9vucd6AcbonwTdxcX0ynZ0tRJRbEZvmbxoIKAs7h85z4sQI/i2hnCwG3H8Q32izbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319452;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=ZQ3czM6C2JOxxxle3p12Ars3p8vObi7I5+541ztQfLc=;
	b=oKhtPE5k/6c2VVM5/yASoL3UOPyDF1s/PvVlY/rAsAhwIiDRX0HJnedfYP0SNP/kUYXE
	 p7emDQA0UIr73VexTHvSD8sac6Y4lsPf7vFCRJ85MgKLhYzeiiAPYEYfqIEYJ7qxrZR/s
	 tRqZCtb0QbpKx7HHfM7T6CKKGdyh9/veKsQhn8MbFpbS5zr8VxQuPwuZFVuhHCTvrmT+Y
	 mv7wxaiJ9VKkhn5Pm4HyhUUod6Weh6R6/a/6XbMWtGkz43ttWf38C+5gG30xrdpfW2qgO
	 Z+xyiRUqvxL5SB2TjCawSMCGRj/JCzdenR/11xRItPYyH0Lv0wNMzYoBQThlfin6pFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Otv5GTsa;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7B72606A33D
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 07:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7B72606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Otv5GTsa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797319450;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ZQ3czM6C2JOxxxle3p12Ars3p8vObi7I5+541ztQfLc=;
	b=Otv5GTsatTG0dom0JV2b+uGAiKcVR8XNoOc7sgot3x7E1Q9YkU9CbNSa9IAbrbTj36y/Yb
	UXiBfJ0UNAqKDOwPKZqdHOxd4rAjvAYBdSxWaEJ2Mrgi0tMriq9MJKvHO+O8QvPUSHjdO1
	1E+jqu94146Xuvx5FK6mUFBdI3WTy/c=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-299-T_RxixVPNrm-3wY5wCBfyA-1; Tue, 15 Dec 2026 07:24:08 +0000
X-MC-Unique: T_RxixVPNrm-3wY5wCBfyA-1
X-Mimecast-MFC-AGG-ID: T_RxixVPNrm-3wY5wCBfyA_1797319448
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bc3441999fso6214195e9.0
        for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 23:24:08 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797319448; x=1797924248;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZQ3czM6C2JOxxxle3p12Ars3p8vObi7I5+541ztQfLc=;
        b=s2GgQIeb50AVnLoyrH2S9JPqKBc1E77Zt2SVhzbuP1soO3onSU0qzz/rdXPsqfXRAM
         OXQce9rdy66Eeun2VhVz/brPlS3J7noQdgqojqCGj/U8lgUsLkz6yoNXvz5XuSEMb64K
         LbXmas5ZzHbXdTiC2Eg8817sW6eh1kaRD72EDamfGXZ5c/tAuBQLQcLkZ9MsfMYmDw4R
         TTTyraDNz85rFGxnkotqa2sUx0SkXOnJMFQ12F0s/scGUtHYp/jiUoHlvAcosg2Xr0W3
         2P5uaR/OgfP8Vx6b+ALQo8wJ1yyaFMc08B0bLe7i0PZldKlb2mMxC8TH/18yin7rL6Ev
         Ps1A==
X-Forwarded-Encrypted: i=1; AL+hErE8L5lo6lJzQyY6vmc0yVueWfx0msRs1wG9xJVLthAsS82zbE40qKQbCu0avAIMLYjGP6zx/xuONqqgBJvCLg==@lists.linux.dev
X-Gm-Message-State: APuU4Z+UvmD8luO0PXHnofO+iJIubAp/kIpbePjPZMVMsMmWFolt6Mra
	KRYAzExKZKUNDzcO9Z5UHKi8ZFcYxNp+eNuvGmGjj1T7thv6lKmksISXbrBzs8474RupV+m691U
	1eRlVZvrr5WaOzby+jIqST98zfJbBSkxsBz6i7kvObP7EKq1wnPzuJhTg6rYkgFjfEfNyIrZ2BZ
	x1
X-Gm-Gg: AZFdTZcEarAepMBJXZOOWF1jS0G+Gm5YvoznfoihGnYrPmYNNxJarQb9SK9Ol9zuLBr
	po+v+qoWno9pkpzqH4chOKjhEKfVQzGNphzxW7algvomQZ/b3jhzIjmjZkkKEYb82+86MjKERf8
	bw1NIQgdOnNH+b7z8hUiwNUb/YsoUYZnTVDPx7yE8nSQ+2vBmwH/Xss0bCYc5bax/D97uaH+jSX
	90SHHAdw7AnvsbQ3YelJUTyD1uxT8BqrsTuC+2TJE/2jAoJUQ5cmhjl+iiVyQzpMEwiZ+h0Dlv8
	GQPWilHkH3cHF+Sa+jRvrdIO5KmG5fL07E4zpbe/+LbMZVg4gjTNJwz9xY/bjOJD3Rf6t3+inzD
	TtfMe9x01WNID6Fyta5QfgmLJuZR9pf+ikNUhN4vOkA==
X-Received: by 2002:a05:600c:4f04:b0:4bd:8802:bf39 with SMTP id 5b1f17b1804b1-4bd8b66dd48mr25768185e9.0.1797319447370;
        Mon, 14 Dec 2026 23:24:07 -0800 (PST)
X-Received: by 2002:a05:600c:4f04:b0:4bd:8802:bf39 with SMTP id 5b1f17b1804b1-4bd8b66dd48mr25767705e9.0.1797319446762;
        Mon, 14 Dec 2026 23:24:06 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c55dsm54772075e9.3.2026.12.14.23.24.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:24:06 -0800 (PST)
Date: Tue, 15 Dec 2026 02:24:03 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>
Cc: Amit Shah <amit@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rusty Russell <rusty@rustcorp.com.au>,
	Jiaming Fan <fan.jiaming@hotmail.com>,
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org, Jia Jia <physicalmtea@gmail.com>,
	Stjepan Poljak <stjepan.poljak@gmail.com>
Subject: Re: [PATCH v3] virtio_console: treat the ports as unplugged after a
Message-ID: <20261215022235-mutt-send-email-mst@kernel.org>
References: <20261214023313.477-1-zhaimingbing@cmss.chinamobile.com>
 <20261215030407.370-1-zhaimingbing@cmss.chinamobile.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261215030407.370-1-zhaimingbing@cmss.chinamobile.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 6PmuisFkEABMu5uOP_ksuujThFKCVQtE7Ck_3BloDcQ_1797319448
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Tue, Dec 15, 2026 at 11:04:06AM +0800, Mingbing Zhai wrote:
> virtcons_freeze() frees the virtqueues, but the ports keep their
> in_vq/out_vq pointers.  If virtcons_restore() then fails in
> init_vqs(), the driver stays bound and those pointers dangle.
> 
> Mark the ports unplugged in the restore error path, like unplug_port()
> does: the buffer paths already bail out on !port->portdev.  Plug them
> back in on a later successful restore, make remove_vqs() idempotent,
> skip the freeze() teardown when it has already run, and guard the paths
> that dereference port->portdev unconditionally (unplug_port(),
> resize_console(), splice_write -- the latter even on a plain unplug).
> 
> Fixes: 2b8f41d84699 ("virtio: console: Add freeze and restore handlers to support S4")
> Cc: stable@vger.kernel.org
> Signed-off-by: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>

I am confused by all the warring patches here.

How is this related to the issues reported by Jia Jia
and Stjepan?

> ---
> The bot review of v2 found the holes this closes: unplug_port() and
> resize_console() dereference port->portdev unconditionally, and a
> later successful restore never plugged the ports back in (in_intr()
> NULL deref).  The unplugged store is now WRITE_ONCE, to match the
> READ_ONCE in __send_to_port().
> 
>  drivers/char/virtio_console.c | 29 +++++++++++++++++++++++++----
>  1 file changed, 25 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/char/virtio_console.c b/drivers/char/virtio_console.c
> index 69046ae583ba..9cc7dd98165b 100644
> --- a/drivers/char/virtio_console.c
> +++ b/drivers/char/virtio_console.c
> @@ -935,6 +935,9 @@ static ssize_t port_fops_splice_write(struct pipe_inode_info *pipe,
>  	};
>  	unsigned int occupancy;
>  
> +	if (!port->portdev)
> +		return -ENODEV;
> +
>  	/*
>  	 * Rproc_serial does not yet support splice. To support splice
>  	 * pipe_to_sg() must allocate dma-buffers and copy content from
> @@ -1205,6 +1208,8 @@ static void resize_console(struct port *port)
>  	/* The port could have been hot-unplugged */
>  	if (!port || !is_console_port(port))
>  		return;
> +	if (!port->portdev)
> +		return;
>  
>  	vdev = port->portdev->vdev;
>  
> @@ -1522,9 +1527,11 @@ static void remove_port_data(struct port *port)
>   */
>  static void unplug_port(struct port *port)
>  {
> -	spin_lock_irq(&port->portdev->ports_lock);
> -	list_del(&port->list);
> -	spin_unlock_irq(&port->portdev->ports_lock);
> +	if (port->portdev) {
> +		spin_lock_irq(&port->portdev->ports_lock);
> +		list_del(&port->list);
> +		spin_unlock_irq(&port->portdev->ports_lock);
> +	}
>  
>  	spin_lock_irq(&port->inbuf_lock);
>  	if (port->guest_connected) {
> @@ -1962,6 +1969,9 @@ static void remove_vqs(struct ports_device *portdev)
>  	struct virtqueue *vq;
>  	bool multiport = use_multiport(portdev);
>  
> +	if (!portdev->in_vqs)
> +		return;
> +
>  	virtio_device_for_each_vq(portdev->vdev, vq) {
>  		struct port_buffer *buf;
>  		unsigned int len;
> @@ -1987,6 +1997,8 @@ static void remove_vqs(struct ports_device *portdev)
>  	portdev->vdev->config->del_vqs(portdev->vdev);
>  	kfree(portdev->in_vqs);
>  	kfree(portdev->out_vqs);
> +	portdev->in_vqs = NULL;
> +	portdev->out_vqs = NULL;
>  }
>  
>  static void virtcons_remove(struct virtio_device *vdev)
> @@ -2188,6 +2200,9 @@ static int virtcons_freeze(struct virtio_device *vdev)
>  
>  	portdev = vdev->priv;
>  
> +	if (!portdev->in_vqs)
> +		return 0;
> +
>  	/*
>  	 * Block TX paths (put_chars, __send_to_port) before resetting the
>  	 * device and tearing down virtqueues.  This prevents races with
> @@ -2245,12 +2260,18 @@ static int virtcons_restore(struct virtio_device *vdev)
>  	portdev = vdev->priv;
>  
>  	ret = init_vqs(portdev);
> -	if (ret)
> +	if (ret) {
> +		list_for_each_entry(port, &portdev->ports, list)
> +			WRITE_ONCE(port->portdev, NULL);
> +		portdev->in_vqs = NULL;
> +		portdev->out_vqs = NULL;
>  		return ret;
> +	}
>  
>  	virtio_device_ready(portdev->vdev);
>  
>  	list_for_each_entry(port, &portdev->ports, list) {
> +		port->portdev = portdev;
>  		port->in_vq = portdev->in_vqs[port->id];
>  		port->out_vq = portdev->out_vqs[port->id];
>  
> -- 
> 2.53.0.windows.1
> 
> 
