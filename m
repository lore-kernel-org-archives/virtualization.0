Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796775330;
	b=hn9/m+vn02P4dfdDPYrtn2OPgXuSKJRNMgk7MDJbnhEV8nV3ll1lvNwI1HIR5rtrMNRV
	 l1uBtk1TnZ3G7FXtIRk7yUnFuas9aa8Z3doL0SH2FQBvZt21GLaxKUkLItmgjAx/+ccMf
	 Ycpw2vtIT+j+pyWAWysx/0/pBLXEvguL7p0Y0/0L0lykL2kdn2uJUsIgqoN3cX3BFWwZZ
	 +0CPibeQnNtuqDARCs21XSxnDtN743Lkv0llA7SX6QbmLYa3wZEu+3ETFUsmrgcBUEbKY
	 km/0YdQZf50tnke77sRNS9IHPctpg/hPzwgRfp8RUeRgX0TcIjs4X8viRZJVlnk+5sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796775330;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=4kYboArKorjqRk9l/EpRh74S9n2QeATs/xw7mTVYYAc=;
	b=4lD8MBRVjN0XB52AYK02JmwWUvr23GpOsn5GrYcAh+QxMSkVOM9V9Otr0LnmPVLps0PF
	 mECTzsdH77Qp5J/6PVTjGQdKwm3OYjZh2XDrUe3i6g3XJqzlsfAM+lFCKC5yUq9d41iyo
	 sik151mjHetyotkH1e//k/O5BMRZjg+0V7Zoi7SbgnC8D+HtPRLEl8UisBp9IFFd7StHP
	 2uA050LcHvzNmaRBboowHbn0nN+omfjbGppi+1xwaVj5KBuH/l3mGxjWRhZ4rfbfHjJ9i
	 Rs18kAgrol3iBMxsVyB+pdp1WyVfzN6hfXh89JFFMqkR9kAkij0QT8tIFyncxZzIPFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RWlSn1CI;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 229FB606A33F
	for <virtualization@lists.linux.dev>; Wed,  9 Dec 2026 00:15:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 229FB606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RWlSn1CI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796775329;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=4kYboArKorjqRk9l/EpRh74S9n2QeATs/xw7mTVYYAc=;
	b=RWlSn1CIpfM5qbQzT3PN7mHczxADDL54aVvhsMdwVtVO2SMBFITyT4KmsB1/ZJ6CafsmXD
	vJr8NeN8E1NCpIQHM/zKEKPkQNVSb2Go6bVHidDKAGJ79Z3unNXzI3EpmhiOpOk2t3Abms
	RQ8vUCJtD93gVsNrqo9JNS1nNbdZvpA=
X-MC-Rep: binary re single
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-691-0JPjI8bONRaIV0H7etvPPw-1; Wed, 9 Dec 2026 00:15:25 +0000
X-MC-Unique: 0JPjI8bONRaIV0H7etvPPw-1
X-Mimecast-MFC-AGG-ID: 0JPjI8bONRaIV0H7etvPPw_1796775324
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-49953abe51fso1159495e9.1
        for <virtualization@lists.linux.dev>; Tue, 08 Dec 2026 16:15:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796775324; x=1797380124;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4kYboArKorjqRk9l/EpRh74S9n2QeATs/xw7mTVYYAc=;
        b=tKfvNb6egJlg9Jp9mZi60pQMJ8nTIvhcyiiMW1F575Yx+Ys1NbERkvmDdSp106OrR9
         Zccb+FC8raMt8OPGID3LFD6PRYJennLosOJOwyPaS0jkMEv+prO8M79SyYYWwjbop3pp
         pmEIolDZSa+obLT69J6Du6Bu8mYe9+XUG9fATDP6uu7so39k46vm1VI8S60ZfLm5cGyq
         /ao2J4+ysSky4salYQF41RXt9Oc+GCtuK8zkuxf8WfMdYeAjbuC9dYlPfKLUgllkHZS/
         3IEJAqcTaUK5JgHSh0s3r52IXqR1Xkstq/+oaOEo9z4IF6E3k18gyNcmqz0FDaZBKksb
         DxYQ==
X-Forwarded-Encrypted: i=1; AL+hErFNLiz6Nyp90H1p6p3z2+jj7T3hOlH6n+1IncH0/6xG5NTo6DujXdq60XCToxrHCsAS5cIx2webRhOhM/349w==@lists.linux.dev
X-Gm-Message-State: APuU4Z9CE+6O0/XVTC5CyUi/fqrGMQ3mKmEx6ZZ71/aPJlpkZwuIXWag
	Zq44vPr6ckJxNgFn1v9FlKaEwwi86k6x1sK8dHDbEOpm0LGH75wYsHLeKCIIa6aXJpZK5pBpwVZ
	rD/wNETj+A7m8QRnjZHLBKqI4jUmIsASKHDwQKzCr9MyTFrrgrCBK7YYKQVu5ME7bFvHNEcLaQy
	hq
X-Gm-Gg: AZFdTZcB5vmXz3K8iCIXf5cG/BJATq3W1tS/h9WaddoKWgA1tcKkP5dc015ZN1mdr4M
	an59rvH62gC1aONBUP7wm88V/cb8nKKhEG1v+WT/62gDJAtN9qdt6lwWNiOxTm7RQEG4kheXRp7
	gq2/s1roQ1C3IuXbzIM65Tj12HfH8EqYkreaNjwiAmcqo/PO4WCmUJLSsMa171mkNGjc7UnDOfN
	9lIwi/BGMG9ROvIOvqNqoJ39AUhx4npGladXcBN1wr8bFKkkatmITFALasMwEVbh+TyhFHC/21J
	hCyik9cfY+gUt25g7ZNG1gRkEQUwUSPdOeIFRGbIocUpYLsLiWqJVRrBp+d991/7qTx9USprt58
	6Y8ALCmbmJmkUAbxwrlF2PesKIi59gLwY8Q9Ti7kY
X-Received: by 2002:a05:600c:3114:b0:4a1:d459:db4b with SMTP id 5b1f17b1804b1-4bc0ed2dfffmr22004885e9.24.1796775323982;
        Tue, 08 Dec 2026 16:15:23 -0800 (PST)
X-Received: by 2002:a05:600c:3114:b0:4a1:d459:db4b with SMTP id 5b1f17b1804b1-4bc0ed2dfffmr22004425e9.24.1796775323495;
        Tue, 08 Dec 2026 16:15:23 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c3adf7sm116765195e9.9.2026.12.08.16.15.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 16:15:22 -0800 (PST)
Date: Tue, 8 Dec 2026 19:15:20 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Elkin Cruz <elkin@google.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	virtualization@lists.linux.dev, llvm@lists.linux.dev,
	irogers@google.com, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] virtio_pci: clear vqs[] on error in
 vp_find_vqs_{msix,intx}()
Message-ID: <20261208191342-mutt-send-email-mst@kernel.org>
References: <20261208234408.1910503-1-elkin@google.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261208234408.1910503-1-elkin@google.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 7XMJYNX3rgC-lvYOSKJLwg0sAUMQw0Pk1zEU15DfiCo_1796775324
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Tue, Dec 08, 2026 at 11:44:08PM +0000, Elkin Cruz wrote:
> vp_find_vqs_msix() and vp_find_vqs_intx() write the return value of
> vp_find_one_vq_msix() and vp_setup_vq() directly into caller-supplied
> vqs[i], and on failure call vp_del_vqs(vdev) without clearing either the
> ERR_PTR() stored in vqs[i] or the freed struct virtqueue pointers in
> vqs[0..i-1].
> 
> Virtio drivers that tear down virtqueues across freeze/restore (such as
> virtio_can in drivers/net/can/virtio_can.c, or virtio_transport prior
> to commit 2a24ba1694f1 ("vsock/virtio: clear vqs[] to avoid a UAF on a
> failed PM restore")) clear their vqs[] array on freeze and re-populate
> it via virtio_find_vqs() on restore. If vp_find_vqs() fails during
> virtio_can_restore() while the device remains bound, a subsequent
> virtio_can_remove() or freeze calls virtio_can_del_vq(), which bypasses
> if (!vq) return and passes the ERR_PTR() or dangling virtqueue pointers
> into virtqueue_detach_unused_buf().
> 
> Stage each virtqueue pointer in a local variable before storing it into
> vqs[i], and clear all populated vqs[0..i-1] slots to NULL after
> vp_del_vqs() on the error unwind paths.
> 
> Fixes: d2a7ddda9ffb ("virtio: find_vqs/del_vqs virtio operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Elkin Cruz <elkin@google.com>
> ---
> 
> I am trying out new Clang static analysis checks for kernel bug
> classes, and they flagged this code as possibly buggy. The findings
> were triaged/fixed and commit descriptions were drafted with help of AI,
> then checked against linux-next (not runtime-tested on hardware).
> 
> Thanks,
> Elkin

If a find vqs call fails, no guarantees are made on the contents
of the vqs array. Just fix virtio can (which is very new)
instead of this mess in core, please.


>  drivers/virtio/virtio_pci_common.c | 33 ++++++++++++++++++------------
>  1 file changed, 20 insertions(+), 13 deletions(-)
> 
> diff --git a/drivers/virtio/virtio_pci_common.c b/drivers/virtio/virtio_pci_common.c
> index 79d3395f3705..fb68c7cb7477 100644
> --- a/drivers/virtio/virtio_pci_common.c
> +++ b/drivers/virtio/virtio_pci_common.c
> @@ -387,7 +387,7 @@ static int vp_find_vqs_msix(struct virtio_device *vdev, unsigned int nvqs,
>  	struct virtio_pci_device *vp_dev = to_vp_device(vdev);
>  	struct virtio_pci_admin_vq *avq = &vp_dev->admin_vq;
>  	struct virtqueue_info *vqi;
> -	int i, err, nvectors, allocated_vectors, queue_idx = 0;
> +	int i = 0, err, nvectors, allocated_vectors, queue_idx = 0;
>  	struct virtqueue *vq;
>  	bool per_vq_vectors;
>  	u16 avq_num = 0;
> @@ -419,6 +419,7 @@ static int vp_find_vqs_msix(struct virtio_device *vdev, unsigned int nvqs,
>  		nvectors = 2;
>  	}
>  
> +	i = 0;
>  	err = vp_request_msix_vectors(vdev, nvectors, per_vq_vectors, desc);
>  	if (err)
>  		goto error_find;
> @@ -431,15 +432,16 @@ static int vp_find_vqs_msix(struct virtio_device *vdev, unsigned int nvqs,
>  			vqs[i] = NULL;
>  			continue;
>  		}
> -		vqs[i] = vp_find_one_vq_msix(vdev, queue_idx, vqi->callback,
> -					     vqi->name, vqi->ctx, false,
> -					     &allocated_vectors, vector_policy,
> -					     &vp_dev->vqs[queue_idx]);
> +		vq = vp_find_one_vq_msix(vdev, queue_idx, vqi->callback,
> +					 vqi->name, vqi->ctx, false,
> +					 &allocated_vectors, vector_policy,
> +					 &vp_dev->vqs[queue_idx]);
>  		queue_idx++;
> -		if (IS_ERR(vqs[i])) {
> -			err = PTR_ERR(vqs[i]);
> +		if (IS_ERR(vq)) {
> +			err = PTR_ERR(vq);
>  			goto error_find;
>  		}
> +		vqs[i] = vq;
>  	}
>  
>  	if (!avq_num)
> @@ -457,6 +459,8 @@ static int vp_find_vqs_msix(struct virtio_device *vdev, unsigned int nvqs,
>  
>  error_find:
>  	vp_del_vqs(vdev);
> +	while (--i >= 0)
> +		vqs[i] = NULL;
>  	return err;
>  }
>  
> @@ -466,7 +470,7 @@ static int vp_find_vqs_intx(struct virtio_device *vdev, unsigned int nvqs,
>  {
>  	struct virtio_pci_device *vp_dev = to_vp_device(vdev);
>  	struct virtio_pci_admin_vq *avq = &vp_dev->admin_vq;
> -	int i, err, queue_idx = 0;
> +	int i = 0, err, queue_idx = 0;
>  	struct virtqueue *vq;
>  	u16 avq_num = 0;
>  
> @@ -494,14 +498,15 @@ static int vp_find_vqs_intx(struct virtio_device *vdev, unsigned int nvqs,
>  			vqs[i] = NULL;
>  			continue;
>  		}
> -		vqs[i] = vp_setup_vq(vdev, queue_idx, vqi->callback,
> -				     vqi->name, vqi->ctx,
> -				     VIRTIO_MSI_NO_VECTOR, &vp_dev->vqs[queue_idx]);
> +		vq = vp_setup_vq(vdev, queue_idx, vqi->callback,
> +				 vqi->name, vqi->ctx,
> +				 VIRTIO_MSI_NO_VECTOR, &vp_dev->vqs[queue_idx]);
>  		queue_idx++;
> -		if (IS_ERR(vqs[i])) {
> -			err = PTR_ERR(vqs[i]);
> +		if (IS_ERR(vq)) {
> +			err = PTR_ERR(vq);
>  			goto out_del_vqs;
>  		}
> +		vqs[i] = vq;
>  	}
>  
>  	if (!avq_num)
> @@ -518,6 +523,8 @@ static int vp_find_vqs_intx(struct virtio_device *vdev, unsigned int nvqs,
>  	return 0;
>  out_del_vqs:
>  	vp_del_vqs(vdev);
> +	while (--i >= 0)
> +		vqs[i] = NULL;
>  	return err;
>  }
>  
> -- 
> 2.56.1.987.g2ec0ab4260-goog
> 
