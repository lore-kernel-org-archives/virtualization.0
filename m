Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986463;
	b=amqYeVhTAwtlhnRTtrKzZ4NS678AAjg+Od4Iy1Dxh7h20Vcqe4nl8YcrlF0/Kpix9pqg
	 G+OnFuFWQrEsdLieqLcpch+BspbsMs2im3Z97m5UDp8j6mdUP9le2+j9SBkMC6xShE2MF
	 xB1GrMI+1GoZC40spHSuHIxWYQGu0jvn0vREvZEnreZNa3A13ELKQiqIWPAXcam/d9qTd
	 EY7MSXs3SDxA+8fPvfcYd6mws2rY7ObKs/8lpj1s8u/h40HUKMXkrorNWthboJt5KQpap
	 tFobhPJ1j/XSPO0H4Py5gJG9eGz2Sq/QDsHLGO9mq9vO1DgbwsQbMhgTvK8ybrrZHGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986463;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=kBuO1EZxEHcYuI3aU/AKCOOsieRnl4MrJlnm7g/LxJY=;
	b=AdbxpU5wBNxk+KedVJXzc42w68069mt/V5yx7HgtNW4Ud74oXpjbumnCCQkPdoKpqYn5
	 Q0MBGfguDYgnrFzO9vkxCZozTcWU0V6wgsckW0HZ5jlP0o0aq7X6j/jXfjUstYFPMYt25
	 JiZXbK414IarPACqoDcGGUMxNaowe3hT5BhUVOHAtvSbMmdi6k7Wh/UwP7cdeYIuQfPm5
	 DJjvnkhY6Z7OwVVymnD441UZfr9EtzELHCV623lf1AXdBiUCtHPocahu77lrqNDx3GI8Q
	 T0lmuCuTPLnBiFl4uJRgzp48JAMapV1GtDKKrSAvu/MhVrw9/mfIGzMKIWT7Dt1udJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iqEhFiPh;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADF2E606A331
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 10:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADF2E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iqEhFiPh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796986462;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kBuO1EZxEHcYuI3aU/AKCOOsieRnl4MrJlnm7g/LxJY=;
	b=iqEhFiPhzq85/ZnYHIgvik6y4C/4UewPuvng3ujGKA6r8Uki+p70x4xXzLweVDwfNJtum0
	ZXOkzDoDrNqzjIUg86cugBYnLUA+dTiZxFVjtq3+zwpJNIZFLqXw+6t10mz5pyWvBtwH2j
	cl2QjbF9x3BDZ08mKrbPvDIm/i52doE=
X-MC-Rep: binary re single
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-606-_uR86XVcNSa7mDTVZQTkKw-1; Fri, 11 Dec 2026 10:54:20 +0000
X-MC-Unique: _uR86XVcNSa7mDTVZQTkKw-1
X-Mimecast-MFC-AGG-ID: _uR86XVcNSa7mDTVZQTkKw_1796986459
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a17741243eso4344725e9.0
        for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 02:54:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986459; x=1797591259;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kBuO1EZxEHcYuI3aU/AKCOOsieRnl4MrJlnm7g/LxJY=;
        b=WRmTgjTsMIbtO5GznQYBho1OAgEx7vt6ui2/Fpr3jGaTd/ekq3fZSA6wlQHz9Y8Bw9
         pc+gBcjDaWWj5wy3J41FQzU4Mwm/5gICiUYFAzHVVEDoDooWsl04sEjeNIlh1ikG1Ol1
         NGKicYN1ZgbU3PF7YpuV6ErSRqh4C4tZfYClzwADliFUpC4qlSHIT0g4KaBw/vshDA/Q
         FAvv5/K6mhUYfLyn/YD1v13GGuNRS/DWTL4kKJyGWBMqxzoL1Cme7TLtP/MKdX7DAwVy
         VdevJDFHaxjyH2HC6SCC0mWn64QNtpqR1gwwSG5VvAVaPbAFbsqcuKMQnU20DoxUlYDi
         cT+g==
X-Forwarded-Encrypted: i=1; AL+hErGSMg4uTZsrUKGMTl6AUcJN/ewXKbTivh/qfIQJJOudwWI5f+4gsyA0M03J4WMAQih0fJp+VcTfPiYGFtKmPw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+axC1dcyxPbaPsBF2dIxxd5BboOeTB8IMjVKfsZJuwXwndZWxW
	pqhVavjnHV0oSWkOQ2uyz7ze8r4hTIi/4SmOeaMU0QJOVCXY02sTl8u/9tbyvSBQvU05d/2M3EB
	FpkPawkZwPRmQRkU+kxVhBNyxOG46A2QLPlkb4CCXzT3fnMbuDLn+/e4SAZtiVMvqGxN4
X-Gm-Gg: AZFdTZcNevGzzbuneF52n3kiaLCUlMSRmq4PeVz9vo84Vvo5sVVwfj3dKqWEj5i1en4
	HNwyOZjF5EylFb5yYSZeceLTyFEyWkyU/X9X3lU5lqzlBYhZ3h0gXH3+oE6Qe4PHcIbFzKgg3vu
	9FOQ6yZrNIi3LxrT9UvgotFlOAH/i3aUS20FYTNGwszFzXGw29nOsYEj1QODKgtGRYxxzsVxF9I
	7CYOln8psgYEm2rN+Dt0lrjEVsx+mTkedERbe0tbLaOvRRFmrhcDGqEDT/oO304RvLmCpnY6wLg
	g+piwy6X6qho0VkIaaXadvSuvGyQuKHEfek/792CG1vjJDQ8ivonO8iX7/RerQLLsjTnVcS/h1B
	B0EiPcr5xybubzsnlfwPxy+Hep6jFORJScOt1sMc4Cb4dbXI3HYGwQA==
X-Received: by 2002:a05:600c:3b8e:b0:4bc:2aa7:a6ef with SMTP id 5b1f17b1804b1-4bc2aa7a9c9mr33471585e9.27.1796986458744;
        Fri, 11 Dec 2026 02:54:18 -0800 (PST)
X-Received: by 2002:a05:600c:3b8e:b0:4bc:2aa7:a6ef with SMTP id 5b1f17b1804b1-4bc2aa7a9c9mr33471195e9.27.1796986458341;
        Fri, 11 Dec 2026 02:54:18 -0800 (PST)
Received: from sgarzare-redhat ([80.116.143.202])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a774f7dsm40139555e9.3.2026.12.11.02.54.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:54:17 -0800 (PST)
Date: Fri, 11 Dec 2026 11:54:12 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Stefan Hajnoczi <stefanha@redhat.com>, 
	Bobby Eshleman <bobbyeshleman@meta.com>, kvm@vger.kernel.org, virtualization@lists.linux.dev, 
	netdev@vger.kernel.org
Subject: Re: [PATCH v2 2/5] vhost: let an IOTLB message write be done without
 waiting
Message-ID: <axvU9rmoRiwV2OHP@sgarzare-redhat>
References: <20261209-nowait-vhost-v2-0-4fdb58124b3c@kernel.dk>
 <20261209-nowait-vhost-v2-2-4fdb58124b3c@kernel.dk>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261209-nowait-vhost-v2-2-4fdb58124b3c@kernel.dk>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: uc4BOZd2SS8HuvD_P4tcHmTM9eiKZT77SKBcRWS87Rw_1796986459
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=iso-8859-1; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Wed, Dec 09, 2026 at 11:35:50AM -0700, Jens Axboe wrote:
>Processing an IOTLB message takes dev->mutex and the mutex of every
>vq, and a vq mutex is held for as long as the worker handles that vq.
>Add a nowait argument to vhost_chr_write_iter(), which uses trylocks
>and returns -EAGAIN if any of them is taken. Nothing else in there
>waits, the IOTLB update itself is done with a GFP_ATOMIC allocation.
>
>No functional change, all callers pass false. vhost-vdpa has its own
>message handler and stays that way.
>
>Cc: "Michael S. Tsirkin" <mst@redhat.com>
>Cc: Jason Wang <jasowangio@gmail.com>
>Cc: "Eugenio Pérez" <eperezma@redhat.com>
>Cc: Stefan Hajnoczi <stefanha@redhat.com>
>Cc: Stefano Garzarella <sgarzare@redhat.com>
>Cc: kvm@vger.kernel.org
>Cc: virtualization@lists.linux.dev
>Cc: netdev@vger.kernel.org
>Signed-off-by: Jens Axboe <axboe@kernel.dk>
>---
> drivers/vhost/net.c   |  2 +-
> drivers/vhost/vdpa.c  |  2 +-
> drivers/vhost/vhost.c | 39 +++++++++++++++++++++++++++++++++------
> drivers/vhost/vhost.h |  2 +-
> drivers/vhost/vsock.c |  2 +-
> 5 files changed, 37 insertions(+), 10 deletions(-)
>
>diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
>index 4b325e771645..8612f050185d 100644
>--- a/drivers/vhost/net.c
>+++ b/drivers/vhost/net.c
>@@ -1864,7 +1864,7 @@ static ssize_t vhost_net_chr_write_iter(struct kiocb *iocb,
> 	struct vhost_net *n = file->private_data;
> 	struct vhost_dev *dev = &n->dev;
>
>-	return vhost_chr_write_iter(dev, from);
>+	return vhost_chr_write_iter(dev, from, false);
> }
>
> static __poll_t vhost_net_chr_poll(struct file *file, poll_table *wait)
>diff --git a/drivers/vhost/vdpa.c b/drivers/vhost/vdpa.c
>index c912ac40ca37..6622e30fcb50 100644
>--- a/drivers/vhost/vdpa.c
>+++ b/drivers/vhost/vdpa.c
>@@ -1414,7 +1414,7 @@ static ssize_t vhost_vdpa_chr_write_iter(struct kiocb *iocb,
> 	struct vhost_vdpa *v = file->private_data;
> 	struct vhost_dev *dev = &v->vdev;
>
>-	return vhost_chr_write_iter(dev, from);
>+	return vhost_chr_write_iter(dev, from, false);
> }
>
> static int vhost_vdpa_alloc_domain(struct vhost_vdpa *v)
>diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
>index 9f145a9dc7c4..0dc1d42820a1 100644
>--- a/drivers/vhost/vhost.c
>+++ b/drivers/vhost/vhost.c
>@@ -1564,6 +1564,30 @@ static void vhost_dev_unlock_vqs(struct vhost_dev *d)
> 		mutex_unlock(&d->vqs[i]->mutex);
> }
>
>+/* Lock the device and all vqs, without waiting for any of them if @nowait */
>+static int vhost_dev_lock_iotlb(struct vhost_dev *d, bool nowait)
>+{
>+	int i;
>+
>+	if (!nowait) {
>+		mutex_lock(&d->mutex);
>+		vhost_dev_lock_vqs(d);
>+		return 0;
>+	}
>+
>+	if (!mutex_trylock(&d->mutex))
>+		return -EAGAIN;
>+	for (i = 0; i < d->nvqs; i++) {
>+		if (mutex_trylock(&d->vqs[i]->mutex))
>+			continue;
>+		while (i--)
>+			mutex_unlock(&d->vqs[i]->mutex);
>+		mutex_unlock(&d->mutex);
>+		return -EAGAIN;
>+	}
>+	return 0;
>+}
>+
> static inline int vhost_get_avail_idx(struct vhost_virtqueue *vq)
> {
> 	__virtio16 idx;
>@@ -1669,15 +1693,16 @@ static bool umem_access_ok(u64 uaddr, u64 size, int access)
> }
>
> static int vhost_process_iotlb_msg(struct vhost_dev *dev, u32 asid,
>-				   struct vhost_iotlb_msg *msg)
>+				   struct vhost_iotlb_msg *msg, bool nowait)
> {
> 	int ret = 0;
>
> 	if (asid != 0)
> 		return -EINVAL;
>
>-	mutex_lock(&dev->mutex);
>-	vhost_dev_lock_vqs(dev);
>+	ret = vhost_dev_lock_iotlb(dev, nowait);
>+	if (ret)
>+		return ret;
> 	switch (msg->type) {
> 	case VHOST_IOTLB_UPDATE:
> 		if (!dev->iotlb) {
>@@ -1721,7 +1746,7 @@ static int vhost_process_iotlb_msg(struct vhost_dev *dev, u32 asid,
> 	return ret;
> }
> ssize_t vhost_chr_write_iter(struct vhost_dev *dev,
>-			     struct iov_iter *from)
>+			     struct iov_iter *from, bool nowait)
> {
> 	struct vhost_iotlb_msg msg;
> 	size_t offset;
>@@ -1774,9 +1799,11 @@ ssize_t vhost_chr_write_iter(struct vhost_dev *dev,
> 	if (dev->msg_handler)
> 		ret = dev->msg_handler(dev, asid, &msg);
> 	else
>-		ret = vhost_process_iotlb_msg(dev, asid, &msg);
>+		ret = vhost_process_iotlb_msg(dev, asid, &msg, nowait);
> 	if (ret) {
>-		ret = -EFAULT;
>+		/* nothing was done if the locks couldn't be had */
>+		if (!nowait || ret != -EAGAIN)

Sashiko reported something interesting about always returning -EAGAIN 
here and the previus patch always reporting EPOLLOUT:
https://lore.kernel.org/virtualization/sashiko-outbox-261858@kernel.org/

IMHO it's not a big issue, but maybe worth a comment.

That said LGTM:

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>
