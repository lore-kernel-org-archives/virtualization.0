Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719146;
	b=NmiiSh2qRrR4wm7auOazRqRmQqOtcb2R34LhHLdpl9vrGXH++V6jEjlTTXNw16fuDa7j
	 nBNJS+7auN3MKtvmRTcTpUHOstZI3LvjSTzvazU6U9d42sp5ni0cAKwLx8v9na6UIiUrv
	 I5zaV2qBXKc7bzvtt+eFtfgXDC3F4FpzWpW26g4/QwKhFDqxszmwZwA1u9FMLulnhZJ4q
	 HyDXM8YpIPIsI9KAVH8BUcVZxzJQI3qj4KAaNs3+U6ggWBmC7ocrvWraBzfx1jWT8xqhM
	 iYfshWlRFNusQ0BzlbWHm/wBuotTlsjtHTScsGH+55byN8bUzGk0+5KbSmnu9CUgAAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719146;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=3tNp80HbEeoq8IVMTg1XBGwnYFyaU97Bu8DU+3i1cGI=;
	b=RPCIDDQRf9Db8q3cZbXmwQ8Z+pMu2DgwCKJ5sHKti+KkL61sY/DSvjQzBof+m639WeUo
	 JVbz19/MKgMeGPVaSC7anq8X0JNxHL6Z4qTINJkNZ2LfoDnMPlzmZu9r4BCOSEjk4khGE
	 lmk1vIz+O0Ttg1eKn1KiyT6rjb/6LCXgBgqU8IL6XDVFdmRyheTGq8+ewDfvmimDWt0g5
	 wTjB852/6M/hjjw+ZTeUMH7g0t7S+zNhPHnG+1nsKU8PS34R+xwRlJDgIbwNnqXNuH4TD
	 jYKNSh0dQrY4IXXpoPp5uC4+FnTsGyf2euvarfWC3lX6GFUeyqI9mzMnj3vyjI7tR8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Ro/PRMPP";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EAC7606A686
	for <virtualization@lists.linux.dev>; Tue,  8 Dec 2026 08:39:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EAC7606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ro/PRMPP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796719144;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=3tNp80HbEeoq8IVMTg1XBGwnYFyaU97Bu8DU+3i1cGI=;
	b=Ro/PRMPPP/JfSTAXnkI+FVanpKJtjqcFFlJCPQtHGunbkz3ucNgP6n3wO5GATubvW9hEeu
	9FANlMO4wWq9u6dNLoFxmev3H/9du2tW+Aztd6GAbCNHMFA7lhNQey39iMOCj3YtZinjeT
	l1xmSf0S4kjf/h4Qw4RiHqR3hvvcfZo=
X-MC-Rep: binary re single
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-99-j8FcOZgUM8-eIG7a7U1vjA-1; Tue, 8 Dec 2026 08:39:02 +0000
X-MC-Unique: j8FcOZgUM8-eIG7a7U1vjA-1
X-Mimecast-MFC-AGG-ID: j8FcOZgUM8-eIG7a7U1vjA_1796719141
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bc0a182ed9so2202485e9.0
        for <virtualization@lists.linux.dev>; Tue, 08 Dec 2026 00:39:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796719141; x=1797323941;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3tNp80HbEeoq8IVMTg1XBGwnYFyaU97Bu8DU+3i1cGI=;
        b=Vl2BwR2ZXJdziYRcJMvFLTh+2tS9FOIwht8ImIE3QrS4gmUJCrtXmAuBITOhbCLUN8
         8YiJ2Btnihb+6ioEqDOB0DkJgf5qS1LccRY9K5xRYVYALQgCOpLecapFMezA65yWP/+b
         Yb4ua1/9PIclchniFy9URf7yAm1FnkArpHOOLxcQ8I6kYRvafUgvgXKxAd00ViddbaEh
         9ccEVgcXkFZukoo4lBFFOhkJjMbhnEmNRtflcvQWPpOLZlukxsQBOuoLIopNFIOouYe5
         NYDVhXVEhPEzG0vUhkWOJ9V6nKPR1mjZjvN0sbtiLAvVBsN8XbEkPySK6SbfaTND1APz
         rRdA==
X-Forwarded-Encrypted: i=1; AL+hErHCbiTic2bQTE0K9G+hzvHwlpAzmGxfWtHV2T+QtY/prFDP/Hq4ayICikNnBqZ8pRON36JAXfkrrjdnI3jDwQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+cev8BdTsO6tyTliMDdqul7xlyV7KCv9yC8/Kf3tt1BPxJsbpj
	khrpMN6KAWfKGnuju4I8gHxEudblJNKuCcWjmk7H36vkPYQ0B6VVDf7xLBqQR9fll2TOLw5U5lu
	f9O280+le9VNdQelP20r1cC1h8YcJCLX6DDL9UsULzmO9LEsjQIpF1kKzXMk+9ohFspcq
X-Gm-Gg: AZFdTZdeQdlTPWkD2tfgrIgFN4YWy4fTPnXIdotcL8E9HB+UvkzdNNEbWzNUUmWWQMM
	NCYsaq6Wt383N3jtCfEQwE8H0iutWikDrNU/hXvvD3a0oV96yIQCIxYr5ZjxVfmojb1YxuL9Pyw
	TkLc6z8OgiGN0AKnL57EJIOKw9/H6z2hfqYPWTg8G8GiZAOkpIXyMiz8uvTiLK9FkZVSQfSChuv
	SYWCkBCzm+IaYE9FQKtcIWzNgf1aoXpL0TZjwEyKLb35EOkR0EPp5hFVEUOXXYuQr1xyvzVbdUu
	BbdzSrzCOx1BzewIjDmkFV9OmV1C37HIdCoVl3gcllBoP7mEONMiUt1IymviA4xv5BFwYVpGkgY
	p9dJvptZvR10Dj/zoo/eUusZ8NMfyorpzIpOcfoAs
X-Received: by 2002:a05:600c:5027:b0:4bb:6626:5a25 with SMTP id 5b1f17b1804b1-4bbeb8be480mr275822265e9.20.1796719141246;
        Tue, 08 Dec 2026 00:39:01 -0800 (PST)
X-Received: by 2002:a05:600c:5027:b0:4bb:6626:5a25 with SMTP id 5b1f17b1804b1-4bbeb8be480mr275821725e9.20.1796719140673;
        Tue, 08 Dec 2026 00:39:00 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c3adf7sm60134205e9.9.2026.12.08.00.38.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 00:38:59 -0800 (PST)
Date: Tue, 8 Dec 2026 03:38:57 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Zhang Yuwei <zhangyuwei20@huawei.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	virtualization@lists.linux.dev, stable@vger.kernel.org,
	chenjun102@huawei.com
Subject: Re: [PATCH 1/1] virtio-mmio: free the IRQ before tearing down the
 virtqueues
Message-ID: <20261208033829-mutt-send-email-mst@kernel.org>
References: <20261207104833.1048288-1-zhangyuwei20@huawei.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261207104833.1048288-1-zhangyuwei20@huawei.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: l232zvGXyJU9iAkyra9hlq5o0G6fg8QjV6sueCRsKac_1796719141
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 07, 2026 at 06:48:33PM +0800, Zhang Yuwei wrote:
> vm_interrupt() walks vdev->vqs without any locking to dispatch
> vring_interrupt() for every virtqueue of the device.  The virtqueues,
> however, are unlinked from that list and freed by
> vring_del_virtqueue(), which only takes vqs_list_lock against other
> users that also take it; the lockless interrupt handler is not
> serialized against them.
> 
> Since vm_del_vqs() frees the IRQ only after deleting all virtqueues,
> the interrupt line stays enabled for the whole teardown.  If the
> device raises an interrupt while another CPU is in vm_del_vq(), the
> handler can iterate over a list entry that is being unlinked, or
> dereference (and call the driver callback of) a virtqueue that is
> freed underneath it, resulting in a use-after-free:
> 
>   CPU0 (vm_del_vqs)              CPU1 (vm_interrupt)
>   vm_del_vq(vq)
>     vring_del_virtqueue(vq)
>       list_del(&vq->list)
>                                  list_for_each_entry(... vdev->vqs ...)
>       kfree(vq)
>                                  vring_interrupt(irq, vq)  // UAF
> 
> Before commit 564a69ad90d1 ("virtio-mmio: Remove virtqueue list from
> mmio device") this traversal was protected by vm_dev->lock, taken by
> both the handler and the deletion path; the removal of the private
> virtqueue list dropped that protection.
> 
> Fix this by freeing the IRQ (and dropping the wake setting) at the
> top of vm_del_vqs(), before any virtqueue is deleted.  Once
> free_irq() returns, vm_interrupt() can no longer run, so the
> lockless traversal cannot race with the teardown anymore.
> synchronize_irq() alone would not be sufficient as the line would
> stay enabled and new interrupts could arrive right after it returns,
> and taking vqs_list_lock in the handler would deadlock against the
> non-irqsave spin_lock() users in the virtio core.
> 
> Fixes: 564a69ad90d1 ("virtio-mmio: Remove virtqueue list from mmio device")
> Cc: stable@vger.kernel.org

You cc stable but was the bug observed or theoretical? If observed
then how?

> Signed-off-by: Zhang Yuwei <zhangyuwei20@huawei.com>
> ---
>  drivers/virtio/virtio_mmio.c | 13 ++++++++++---
>  1 file changed, 10 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/virtio/virtio_mmio.c b/drivers/virtio/virtio_mmio.c
> index c403a025006e..def2f11b3b4f 100644
> --- a/drivers/virtio/virtio_mmio.c
> +++ b/drivers/virtio/virtio_mmio.c
> @@ -341,15 +341,22 @@ static void vm_del_vqs(struct virtio_device *vdev)
>  	struct virtqueue *vq, *n;
>  	int irq = platform_get_irq(vm_dev->pdev, 0);
>  
> -	list_for_each_entry_safe(vq, n, &vdev->vqs, list)
> -		vm_del_vq(vq);
> -
>  	if (vm_dev->wake_irq_enabled) {
>  		disable_irq_wake(irq);
>  		vm_dev->wake_irq_enabled = false;
>  	}
>  
> +	/*
> +	 * vm_interrupt() traverses vdev->vqs without locking, while
> +	 * vring_del_virtqueue() unlinks a virtqueue from that list and
> +	 * frees it. Free the IRQ before tearing down the virtqueues so
> +	 * that the handler cannot observe (or be running against) a
> +	 * virtqueue being freed underneath it.
> +	 */
>  	free_irq(irq, vm_dev);
> +
> +	list_for_each_entry_safe(vq, n, &vdev->vqs, list)
> +		vm_del_vq(vq);
>  }
>  
>  static void vm_synchronize_cbs(struct virtio_device *vdev)
> -- 
> 2.22.0
